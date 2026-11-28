package org.xamana.cli;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.json.JSONArray;
import org.json.JSONObject;
import org.primefaces.model.file.NIOUploadedFile;
import org.primefaces.model.file.UploadedFile;
import org.primefaces.model.file.UploadedFiles;
import org.xamana.datos.AccesoDatosMG;
import org.xamana.db.Atributo;
import org.xamana.db.Tabla;
import org.xamana.db.bd;
import org.xamana.verticalCBIR.model.TablaCosto;

/**
 * Herramienta de linea de comandos que ejecuta el mismo flujo que el boton
 * "Generate schema" de config.xhtml (fragmentacion vertical de Mongo sin
 * CBIR), usando exactamente los mismos metodos publicos que usa la interfaz
 * (bd.listaAtributosMongoDB, bd.crearEquemaVertical, bd.fragmentarVertical):
 * ningun calculo de afinidad ni de fragmentacion se reimplementa aqui.
 *
 * Uso: java org.xamana.cli.EsquemaVerticalMongoCLI ruta-config.json
 *
 * Ver ejemplo en xamana/ejemplos/esquemaVerticalMongoCLI_fase5.json.
 */
public class EsquemaVerticalMongoCLI {

    public static void main(String[] args) throws Exception {
        if (args.length < 1) {
            System.err.println("Uso: EsquemaVerticalMongoCLI <ruta-config.json>");
            System.exit(1);
        }
        JSONObject cfg = new JSONObject(new String(Files.readAllBytes(Paths.get(args[0])), "UTF-8"));
        new EsquemaVerticalMongoCLI().ejecutar(cfg);
    }

    public void ejecutar(JSONObject cfg) throws Exception {
        JSONObject origen = cfg.getJSONObject("origen");
        String ip = origen.getString("ip");
        String puerto = origen.getString("puerto");
        String basedatos = origen.getString("basedatos");
        String coleccion = origen.getString("coleccion");
        String usuario = origen.optString("usuario", "");
        String password = origen.optString("password", "");

        String rutaLog = cfg.getString("rutaLog");
        JSONObject tamanios = cfg.getJSONObject("tamanios");
        JSONObject attMultimedia = cfg.optJSONObject("atributoMultimedia");
        String rutaCSVTiempos = cfg.getString("rutaCSVTiempos");
        boolean aplicar = cfg.optBoolean("aplicar", false);
        String rutaReporte = cfg.optString("rutaReporte", null);

        bd oBD = new bd();
        oBD.setDirbd(ip);
        oBD.setPortbd(puerto);
        oBD.setNombd(basedatos);
        oBD.setUsubd(usuario);
        oBD.setPassbd(password);
        oBD.setTipoBD("d");
        oBD.setRutaRegistroTiempos(rutaCSVTiempos);

        Tabla tabla = new Tabla();
        tabla.setNombre(coleccion);
        tabla.setTipoFragment("b");
        tabla.setCBIR(false);
        oBD.setTabla(tabla);

        AccesoDatosMG acc = new AccesoDatosMG(ip + ":" + puerto, basedatos, coleccion, usuario, password);
        oBD.setAccexternomongo(acc);

        // Igual que BDJB.onTipoFragmentchange(): descubre los atributos
        // reales de la coleccion Mongo (incluida _id como llave).
        oBD.listaAtributosMongoDB();

        // Igual que el administrador llenando el dialogo "Size of
        // attributes" (config.xhtml, dtamanios): Atributo.setTamanio por
        // cada atributo descubierto.
        for (Atributo a : tabla.getAtributos()) {
            if (tamanios.has(a.getNombre())) {
                a.setTamanio(String.valueOf(tamanios.get(a.getNombre())));
            } else if (a.isPk()) {
                // _id no suele venir en la tabla de AS_j del articulo;
                // 72 bytes es el mismo valor razonable usado en la fase 4.
                a.setTamanio("72");
            } else {
                throw new IllegalArgumentException("Falta el tamanio (AS_j) del atributo " + a.getNombre() + " en la config.");
            }
            if (attMultimedia != null && a.getNombre().equals(attMultimedia.getString("nombre"))) {
                a.setMultimedia(true);
                a.setGridfsBucket(attMultimedia.getString("bucket"));
            }
        }

        // Igual que al subir el archivo de log en el mismo dialogo.
        Path logPath = Paths.get(rutaLog);
        NIOUploadedFile nio = new NIOUploadedFile(logPath, logPath.getFileName().toString(), "text/plain",
                Files.size(logPath), "UTF-8");
        List<UploadedFile> lista = new ArrayList<>();
        lista.add(nio);
        UploadedFiles files = new UploadedFiles(lista);

        Path dirEstatus = Files.createTempDirectory("xamana_cli_");

        // El mismo metodo que invoca BDJB.btnesquema() para Mongo vertical
        // sin CBIR.
        oBD.crearEquemaVertical(files, dirEstatus.toString());

        ArrayList<TablaCosto> esquema = oBD.getEsquemaVertical();

        StringBuilder reporte = new StringBuilder();
        reporte.append("Esquema propuesto (").append(esquema.size()).append(" fragmentos):\n");
        for (TablaCosto tc : esquema) {
            reporte.append(String.format("  %-20s sitio=%-15s costo=%12.1f atributos=%s%n",
                    tc.getNombre(), tc.getSitio(), tc.getCosto(), tc.getAtributosxLista()));
        }

        double[] costos = calcularCostos(tabla, esquema, ip);
        reporte.append(String.format("%nCosto centralizado (todo en %s): %.1f%n", ip, costos[0]));
        reporte.append(String.format("Costo del esquema propuesto: %.1f%n", costos[1]));
        reporte.append(String.format("Ahorro: %.1f (%.1f%%)%n", costos[0] - costos[1],
                100.0 * (costos[0] - costos[1]) / costos[0]));

        if (aplicar) {
            if (esquema.isEmpty()) {
                reporte.append("\naplicar=true pero el esquema esta vacio; no se llamo a fragmentarVertical.\n");
            } else {
                oBD.fragmentarVertical(esquema);
                if (oBD.getMensajeErrorTransferencia() != null) {
                    reporte.append("\nfragmentarVertical reporto un error: ")
                            .append(oBD.getMensajeErrorTransferencia()).append("\n");
                } else {
                    reporte.append("\nfragmentarVertical se ejecuto sin errores reportados; ver el CSV de ")
                            .append(rutaCSVTiempos).append(" para los tiempos y conteos de cada fragmento.\n");
                }
            }
        } else {
            reporte.append("\naplicar=false: solo se genero y reporto el esquema, no se llamo a fragmentarVertical.\n");
        }

        System.out.print(reporte);
        if (rutaReporte != null) {
            Files.createDirectories(Paths.get(rutaReporte).toAbsolutePath().getParent());
            Files.write(Paths.get(rutaReporte), reporte.toString().getBytes("UTF-8"));
        }
    }

    /**
     * Recalcula, con la misma formula que costoxSitioMongoV3 (ver seccion
     * 3.5 del informe de la fase 4), el costo centralizado (todo el tiempo
     * en el sitio de origen) y el costo del esquema ya asignado (cada
     * atributo en el sitio que le toco). Usa Atributo.getCostoAtributoxSitio
     * de cada atributo, que costoxSitioMongoV3 ya deja poblado en los
     * mismos objetos Atributo de la Tabla tras crearEquemaVertical.
     */
    private double[] calcularCostos(Tabla tabla, ArrayList<TablaCosto> esquema, String origen) {
        Map<String, String> sitioPorAtributo = new HashMap<>();
        for (TablaCosto tc : esquema) {
            for (Atributo a : tc.getArrAtri()) {
                if (!a.isPk()) {
                    sitioPorAtributo.put(a.getNombre(), tc.getSitio());
                }
            }
        }
        double centralizado = 0.0;
        double propuesto = 0.0;
        for (Atributo a : tabla.getAtributos()) {
            if (a.isPk()) {
                continue;
            }
            Map<String, Double> costoPorSitio = a.getCostoAtributoxSitio();
            if (costoPorSitio == null) {
                continue;
            }
            // "crudo" = TV * AS_j sin el factor de sitio remoto, para poder
            // reescalarlo contra cualquier sitio de referencia.
            Map<String, Double> crudo = new HashMap<>();
            for (Map.Entry<String, Double> e : costoPorSitio.entrySet()) {
                double factorOrigen = e.getKey().equals(origen) ? 1.0 : 2.0;
                crudo.put(e.getKey(), e.getValue() / factorOrigen);
                centralizado += e.getValue();
            }
            String sitioAsignado = sitioPorAtributo.getOrDefault(a.getNombre(), origen);
            for (Map.Entry<String, Double> e : crudo.entrySet()) {
                double factorAsignado = e.getKey().equals(sitioAsignado) ? 1.0 : 2.0;
                propuesto += e.getValue() * factorAsignado;
            }
        }
        return new double[]{centralizado, propuesto};
    }
}
