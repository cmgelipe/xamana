package org.xamana.gridfs;

import java.io.BufferedWriter;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * CSV de tiempos (System.nanoTime()) de la transferencia de fragmentos
 * verticales de MongoDB, para el artículo: una fila por etapa de cada
 * fragmento (copia de documentos, copia de GridFS, verificación,
 * borrado de archivos origen) y por el "unset" final de la colección
 * original. Un archivo por corrida, con la fecha/hora en el nombre, en
 * una ruta configurable (ver bd.getRutaRegistroTiempos()).
 */
public class RegistroTiempos implements AutoCloseable {

    private final BufferedWriter escritor;
    private final Path ruta;

    public RegistroTiempos(String rutaDirectorio) throws IOException {
        String nombreArchivo = "transferencia_"
                + new SimpleDateFormat("yyyyMMdd-HHmmss").format(new Date()) + ".csv";
        this.ruta = Paths.get(rutaDirectorio, nombreArchivo);
        Path padre = this.ruta.getParent();
        if (padre != null) {
            Files.createDirectories(padre);
        }
        this.escritor = Files.newBufferedWriter(this.ruta, StandardCharsets.UTF_8);
        this.escritor.write("fragmento,etapa,nanos,milisegundos,documentos,archivos,bytes\n");
        this.escritor.flush();
    }

    public Path getRuta() {
        return ruta;
    }

    public synchronized void registrar(String fragmento, String etapa, long nanos, long documentos, long archivos, long bytes) {
        try {
            this.escritor.write(csv(fragmento) + "," + csv(etapa) + "," + nanos + "," + (nanos / 1_000_000.0)
                    + "," + documentos + "," + archivos + "," + bytes + "\n");
            this.escritor.flush();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private String csv(String valor) {
        if (valor == null) {
            return "";
        }
        if (valor.contains(",") || valor.contains("\"")) {
            return "\"" + valor.replace("\"", "\"\"") + "\"";
        }
        return valor;
    }

    @Override
    public void close() throws IOException {
        this.escritor.close();
    }
}
