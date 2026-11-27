/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.xamana.hMongo;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoCursor;
import com.mongodb.client.MongoDatabase;
import com.mongodb.client.model.Filters;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.bson.Document;
import org.json.JSONArray;
import org.json.JSONObject;
import org.primefaces.model.file.UploadedFile;
import org.primefaces.model.file.UploadedFiles;
import org.xamana.datos.AccesoDatos;
import org.xamana.datos.AccesoDatosMG;
import org.xamana.db.Atributo;
import org.xamana.db.bd;
import org.xamana.dhf.model.Fragment;

/**
 *
 * @author pipe
 */
public class HMongo {

    private List<Fragment> esquema;
    private List<ArrayList<String>> MCRUD;
    private List<ArrayList<String>> ALP;
    UploadedFiles files;
    bd oBD;

    public HMongo(bd aThis, UploadedFiles files) {
        this.oBD = aThis;
        this.files = files;
        esquema = new ArrayList<>();
    }

    public void crearEsquema() {
        //MCRUD
        HashMap<String, costoSitio> predicadoCosto = new HashMap<>();
        this.MCRUD = new ArrayList<>();
        for (UploadedFile f : files.getFiles()) {
            if (f != null && !"".equals(f.getFileName())) {
                try ( BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(f.getInputStream(), "UTF-8"))) {
                    String actual = "";
                    String ipLinea = "";
                    while ((actual = bufferedReader.readLine()) != null) {
                        if (actual.toLowerCase().contains("command") && actual.toLowerCase().contains(this.oBD.getTabla().getNombre().toLowerCase())) {
                            JSONObject j = new JSONObject(actual);
                            String c = j.get("c").toString().toLowerCase().trim();
                            JSONObject j2 = new JSONObject(j.get("attr").toString());
                            JSONObject j3 = new JSONObject(j2.get("command").toString());
                            String ns = "";
                            int ValorAsignadoOperacion = this.VAO(j2.get("command").toString());
                            if (ValorAsignadoOperacion == 2) {
                                if (j3.has("delete")) {
                                    ns = j3.get("delete").toString().toLowerCase();
                                } else if (j3.has("insert")) {
                                    ns = j3.get("insert").toString().toLowerCase();
                                }
                            } else {
                                ns = (ValorAsignadoOperacion == 1) ? j3.get("find").toString().toLowerCase() : j3.get("update").toString().toLowerCase();
                            }
                            if (ValorAsignadoOperacion != 0 && c.compareTo("command") == 0 && ns.compareTo(this.oBD.getTabla().getNombre().toLowerCase()) == 0) {
                                j2 = new JSONObject(j.get("attr").toString());
                                String remote = j2.get("remote").toString().toLowerCase().trim();
                                ipLinea = remote.substring(0, remote.indexOf(":"));
                                System.out.println(actual);
                                System.out.println("SITIO: " + ipLinea);
                                String where = this.where_statement(actual);
                                System.out.println("WHERE: " + where);
                                for (Atributo a : this.oBD.getTabla().getAtributos()) {
                                    if (where.contains(a.getNombre())) {
                                        Pattern pattern = Pattern.compile(a.getNombre());
                                        Matcher matcher = pattern.matcher(where);
                                        while (matcher.find()) {
                                            String r = where.substring(matcher.start(), where.indexOf("}", matcher.start()));
                                            if (r.contains("$eq") || r.contains("$gt") || r.contains("$gte")
                                                    || r.contains("$in") || r.contains("$lt")
                                                    || r.contains("$lte") || r.contains("$ne")
                                                    || r.contains("$nin") || r.contains("$oid")) {
                                                ArrayList<String> item = new ArrayList<>();
                                                item.add("" + ValorAsignadoOperacion);
                                                item.add(ipLinea);
                                                String p = "{\"" + r;
                                                Long nLlaves = p.chars().filter(x -> x == '{').count();
                                                p = p + (new String(new char[nLlaves.intValue()]).replace("\0", "}"));
                                                item.add(p);
                                                double tuplas = this.nTuplas(p);
                                                item.add("" + tuplas);
                                                double costoOpe = (ipLinea.compareTo(this.soloIp(this.oBD.getDirbd())) == 0)
                                                        ? ValorAsignadoOperacion * 1 * tuplas : ValorAsignadoOperacion * 2 * tuplas;
                                                item.add("" + costoOpe);
                                                if (predicadoCosto.containsKey(p)) {
                                                    if (predicadoCosto.get(p).getCostoSitio().containsKey(ipLinea)) {
                                                        predicadoCosto.get(p).getCostoSitio().put(ipLinea, predicadoCosto.get(p).getCostoSitio().get(ipLinea) + costoOpe);
                                                    } else {
                                                        predicadoCosto.get(p).getCostoSitio().put(ipLinea, costoOpe);
                                                    }
                                                } else {
                                                    costoSitio cs = new costoSitio();
                                                    cs.getCostoSitio().put(ipLinea, costoOpe);
                                                    predicadoCosto.put(p, cs);
                                                }
                                                this.getMCRUD().add(item);
                                            } else {
                                                ArrayList<String> item = new ArrayList<>();
                                                item.add("" + ValorAsignadoOperacion);
                                                item.add(ipLinea);
                                                String p = "{\"" + r + "}";
                                                item.add(p);
                                                double tuplas = this.nTuplas(p);
                                                item.add("" + tuplas);
                                                double costoOpe = (ipLinea.compareTo(this.soloIp(this.oBD.getDirbd())) == 0)
                                                        ? ValorAsignadoOperacion * 1 * tuplas : ValorAsignadoOperacion * 2 * tuplas;
                                                item.add("" + costoOpe);
                                                if (predicadoCosto.containsKey(p)) {
                                                    if (predicadoCosto.get(p).getCostoSitio().containsKey(ipLinea)) {
                                                        predicadoCosto.get(p).getCostoSitio().put(ipLinea, predicadoCosto.get(p).getCostoSitio().get(ipLinea) + costoOpe);
                                                    } else {
                                                        predicadoCosto.get(p).getCostoSitio().put(ipLinea, costoOpe);
                                                    }
                                                } else {
                                                    costoSitio cs = new costoSitio();
                                                    cs.getCostoSitio().put(ipLinea, costoOpe);
                                                    predicadoCosto.put(p, cs);
                                                }
                                                this.getMCRUD().add(item);
                                            }
                                        }
                                    }

                                }
                            }
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
        HashMap<String, Double> atributoValor = new HashMap<>();
        
        //IMP predicadoCosto
        for (String clave : predicadoCosto.keySet()) {
            String i=clave+"\t";
            for(String sitio :predicadoCosto.get(clave).getCostoSitio().keySet()){
                i += sitio+"\t"+predicadoCosto.get(clave).getCostoSitio().get(sitio);
            }
            System.out.println(i);
        }
        
        //ALP
        if (!predicadoCosto.isEmpty()) {

            for (Atributo a : this.oBD.getTabla().getAtributos()) {
                for (String clave : predicadoCosto.keySet()) {
                    if (clave.contains(a.getNombre())) {
                        //sumar valores de sitios por predicado
                        double costoPredicadoSitio = 0.0;
                        for (String sitio : predicadoCosto.get(clave).getCostoSitio().keySet()) {
                            costoPredicadoSitio += predicadoCosto.get(clave).getCostoSitio().get(sitio);
                        }
                        if (atributoValor.containsKey(a.getNombre())) {
                            atributoValor.put(a.getNombre(), atributoValor.get(a.getNombre()) + costoPredicadoSitio);
                        } else {
                            atributoValor.put(a.getNombre(), costoPredicadoSitio);
                        }
                    }
                }
            }
        }
        String atributo = "";

        this.ALP = new ArrayList<>();
        if (!atributoValor.isEmpty()) {
            double valor = 0.0;
            for (String clave : atributoValor.keySet()) {
                ArrayList<String> item2 = new ArrayList<>();
                item2.add(clave);
                item2.add("" + atributoValor.get(clave));
                this.ALP.add(item2);
                if (atributoValor.get(clave) >= valor) {
                    atributo = clave;
                    valor = atributoValor.get(clave);
                }
            }
        }
        System.out.println("Atributo que define: " + atributo);
        //Tabla final
        HashMap<String, costoSitio> predicadoCostoFiltrado = new HashMap<>();
        if (!atributo.isEmpty()) {
            for (String clave : predicadoCosto.keySet()) {
                if (clave.contains(atributo)) {
                    predicadoCostoFiltrado.put(clave, predicadoCosto.get(clave));
                }
            }
        }
        if (!predicadoCostoFiltrado.isEmpty()) {
            for (String clave : predicadoCostoFiltrado.keySet()) {
                Fragment f = new Fragment();
                f.setPredicate(clave);
                //donde asignar
                double sitioMasCostoso = 0.0;
                double costoFragmento = 0.0;
                String sitioAsignacion = "";
                for (String s : predicadoCostoFiltrado.get(clave).getCostoSitio().keySet()) {
                    if (predicadoCostoFiltrado.get(clave).getCostoSitio().get(s) >= sitioMasCostoso) {
                        sitioMasCostoso = predicadoCostoFiltrado.get(clave).getCostoSitio().get(s);
                        sitioAsignacion = s;
                    }
                    costoFragmento += predicadoCostoFiltrado.get(clave).getCostoSitio().get(s);
                }
                f.setPerformance(costoFragmento);
                f.setSite(sitioAsignacion);
                this.esquema.add(f);
            }
        }
        System.out.println("TAMAÑOS");
        System.out.println("Esquema: " + this.esquema.size());
        this.setEsquema(this.filtrado(0));
        System.out.println("Esquema despues del filtrado: " + this.esquema.size());
        //traslape, filtrado y fragmento sin predicado
        this.traslapeV2(0);
        //this.traslape();
        this.nombrar();
        this.setEsquema(this.filtrado(1));
        this.traslapeV2(1);
        System.out.println("ESQUEMA HORIZONTAL");
        this.esquema.forEach(x -> System.out.println(x.getPredicate() + " " + x.getPredicadoTraslape()));
    }

    /**
     * Devuelve solo la parte IP de una dirección, descartando el puerto si
     * lo tiene (p.ej. "127.0.0.1:27017" -> "127.0.0.1"). "remote" en el log
     * de mongod siempre viene como ip:puerto y ya se recorta así (ver
     * ipLinea más arriba); getDirbd() en cambio puede venir con o sin
     * puerto según cómo se haya configurado el sitio local, así que antes
     * de compararla contra ipLinea hay que normalizarla del mismo modo.
     */
    private String soloIp(String direccion) {
        if (direccion == null) {
            return "";
        }
        int i = direccion.indexOf(":");
        return (i >= 0) ? direccion.substring(0, i) : direccion;
    }

    int VAO(String linea) {
        int ret = 0;
        JSONObject j3 = null;
        try {
            j3 = new JSONObject(linea);
            if (j3.has("find")) {
                ret = 1;
            } else if (j3.has("delete") || j3.has("insert")) {
                ret = 2;
            } else if (j3.has("update")) {
                ret = 3;
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return ret;
    }

    private String where_statement(String actual) {
        String ret = "";
        //mongo
        JSONObject j;
        try {
            j = new JSONObject(actual);
            String c = j.get("c").toString().toLowerCase().trim();
            JSONObject j2 = new JSONObject(j.get("attr").toString());
            JSONObject j3 = new JSONObject(j2.get("command").toString());
            if (j3.has("find")) {
                if (j3.has("filter")) {
                    JSONObject j4 = new JSONObject(j3.get("filter").toString());
                    ret = j4.toString();
                }
            } else if (j3.has("delete")) {
                if (j3.has("deletes")) {
                    JSONArray j4 = j3.getJSONArray("deletes");
                    if (j4.length() >= 0) {
                        JSONObject j5 = new JSONObject(j4.get(0) + "");
                        if (j5.has("q")) {
                            ret = j5.get("q").toString();
                        }
                    }
                }
            } else if (j3.has("insert")) {
                //insert one
                if (j3.has("documents")) {
                    JSONArray arr = j3.getJSONArray("documents");
                    if (arr.length() >= 0) {
                        ret = arr.get(0).toString();
                    }
                }
            } else if (j3.has("update")) {
                if (j3.has("updates")) {
                    JSONArray j4 = j3.getJSONArray("updates");
                    if (j4.length() >= 0) {
                        JSONObject j5 = new JSONObject(j4.get(0) + "");
                        if (j5.has("q")) {
                            ret = j5.get("q").toString();
                        }
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return ret;
    }

    private double nTuplas(String predicado) {
        System.out.println("Contar tuplas de: " + predicado);
        double count1 = 0.0;
        try {
            //mongo
            if (this.oBD.getAccexternomongo().conectar()) {
                MongoCollection<Document> doc = this.oBD.getAccexternomongo().getMongoClient().getDatabase(this.oBD.getNombd()).getCollection(this.oBD.getTabla().getNombre());
                Document d = Document.parse((this.oBD.isNullorEmpty(predicado)) ? "{}" : predicado);
                count1 = doc.countDocuments(d);
                this.oBD.getAccexternomongo().getMongoClient().close();
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return count1;
    }

    /**
     * @return the esquema
     */
    public List<Fragment> getEsquema() {
        return esquema;
    }

    /**
     * @param esquema the esquema to set
     */
    public void setEsquema(List<Fragment> esquema) {
        this.esquema = esquema;
    }

    private void nombrar() {
        for (int i = 0; i < this.getEsquema().size(); i++) {
            this.getEsquema().get(i).setName(this.oBD.getTabla().getNombre() + "_f" + i);
        }
    }

    private List<Fragment> filtrado(int modo) {//0 predicado 1 predicadotraslape
        ArrayList<Fragment> arr = new ArrayList<>();
        //eliminar fragmentos que no contienen tuplas
        for (Fragment f : this.esquema) {
            String predicado = "";
            if (modo == 0) {
                predicado = f.getPredicate();
            } else if (modo == 1) {
                predicado = f.getPredicadoTraslape();
            }
            if (!this.oBD.isNullorEmpty(predicado)) {
                if (this.nTuplas(predicado) > 0) {
                    arr.add(f);
                }
            }
        }
        return arr;
    }

    private void traslape() {
        Collections.sort(this.esquema, (Fragment f1, Fragment f2) -> new Double(f2.getPerformance()).compareTo(new Double(f1.getPerformance())));
        //producir predicados con traslape
        String negado = "";
        for (Fragment f : this.esquema) {
            if (f.getPredicate().contains(":")) {
                String campo = f.getPredicate().substring(1, f.getPredicate().indexOf(":"));
                String valor = f.getPredicate().substring(f.getPredicate().indexOf(":") + 1, f.getPredicate().length() - 1);
                if (negado.isEmpty()) {
                    if (!valor.contains("$eq") && !valor.contains("$gt") && !valor.contains("$gte")
                            && !valor.contains("$in") && !valor.contains("$lt")
                            && !valor.contains("$lte") && !valor.contains("$ne")
                            && !valor.contains("$nin")) {
                        valor = "{$eq:" + valor + "}";
                        f.setPredicadoTraslape("{" + campo + ":" + valor + "}");
                    } else {
                        f.setPredicadoTraslape("{" + campo + ":" + valor + "}");
                    }
                } else {
                    f.setPredicadoTraslape(negado + f.getPredicate());
                }
                if (!valor.contains("$eq") && !valor.contains("$gt") && !valor.contains("$gte")
                        && !valor.contains("$in") && !valor.contains("$lt")
                        && !valor.contains("$lte") && !valor.contains("$ne")
                        && !valor.contains("$nin")) {
                    valor = "{$eq:" + valor + "}";
                }
                negado = "{" + campo + ":{$not:" + valor + "}}," + negado;
            }
        }
        for (Fragment f2 : this.esquema) {
            if (f2.getPredicadoTraslape() != null) {
                if (f2.getPredicadoTraslape().length() >= 1 && f2.getPredicadoTraslape().charAt(f2.getPredicadoTraslape().length() - 1) == ',') {
                    f2.setPredicadoTraslape(f2.getPredicadoTraslape().substring(0, f2.getPredicadoTraslape().length() - 1).toLowerCase());
                    f2.setTuples((long) this.nTuplas(f2.getPredicadoTraslape()));
                }
                f2.setPredicadoTraslape("{$and:[" + f2.getPredicadoTraslape() + "]}");
                f2.setTuples((long) this.nTuplas(f2.getPredicadoTraslape()));
            }
        }
        if (negado.length() >= 1 && negado.charAt(negado.length() - 1) == ',') {
            negado = negado.substring(0, negado.length() - 1).toLowerCase();
        }
        //frag Sin predicado
        String and = "{$and:[" + negado + "]}";
        double tuplas = this.nTuplas(and);
        if (tuplas > 0) {
            Fragment fsp = new Fragment();
            fsp.setName("Sin predicado");
            fsp.setPerformance(0);
            fsp.setPredicate(negado);
            fsp.setPredicadoTraslape(negado);
            fsp.setTuples((long) tuplas);
            this.getEsquema().add(fsp);
        }

    }

    private void traslapeV2(int modo) {//0 no incluir sin predicado 1 incluirlo
        Collections.sort(this.esquema, (Fragment f1, Fragment f2) -> new Double(f2.getPerformance()).compareTo(new Double(f1.getPerformance())));
        //producir predicados con traslape
        String negado = "";
        for (Fragment f : this.esquema) {
            if (f.getPredicate().contains(":")) {

                String[] camposValores = f.getPredicate().substring(1, f.getPredicate().length() - 1).split(",");
                if (negado.isEmpty()) {
                    String valorFuera = "";
                    for (String campoValorDentro : camposValores) {
                        String campo = campoValorDentro.substring(0, campoValorDentro.indexOf(":"));
                        String valor = campoValorDentro.substring(campoValorDentro.indexOf(":") + 1);
                        if (!valor.contains("$eq") && !valor.contains("$gt") && !valor.contains("$gte")
                                && !valor.contains("$in") && !valor.contains("$lt")
                                && !valor.contains("$lte") && !valor.contains("$ne")
                                && !valor.contains("$nin")) {
                            valorFuera += campo + ":{$eq:" + valor + "},";
                        } else {
                            valorFuera += campo + ":" + valor + ",";
                        }
                    }
                    valorFuera = valorFuera.substring(0, valorFuera.length() - 1);
                    f.setPredicadoTraslape("{" + valorFuera + "}");
                } else {
                    //corrección de llaves
                    f.setPredicate(f.getPredicate().replace("}", ""));
                    Long nLlaves = f.getPredicate().chars().filter(x -> x == '{').count();
                    f.setPredicate(f.getPredicate() + (new String(new char[nLlaves.intValue()]).replace("\0", "}")));

                    f.setPredicadoTraslape(negado + f.getPredicate());
                }
                String valorFuera = "";
                for (String campoValorDentro : camposValores) {
                    String campo = campoValorDentro.substring(0, campoValorDentro.indexOf(":"));
                    String valor = campoValorDentro.substring(campoValorDentro.indexOf(":") + 1);
                    if (!valor.contains("$eq") && !valor.contains("$gt") && !valor.contains("$gte")
                            && !valor.contains("$in") && !valor.contains("$lt")
                            && !valor.contains("$lte") && !valor.contains("$ne")
                            && !valor.contains("$nin")) {
                        String temp = "{" + campo + ":{$not:{$eq:" + valor;

                        //corrección de llaves
                        temp = temp.replace("}", "");
                        Long nLlaves = temp.chars().filter(x -> x == '{').count();
                        temp = (temp + (new String(new char[nLlaves.intValue()]).replace("\0", "}"))) + ",";

                        valorFuera += temp;
                    } else {
                        String temp = "{" + campo + ":{$not:" + valor;

                        //corrección de llaves
                        temp = temp.replace("}", "");
                        Long nLlaves = temp.chars().filter(x -> x == '{').count();
                        temp = (temp + (new String(new char[nLlaves.intValue()]).replace("\0", "}"))) + ",";

                        valorFuera += temp;
                    }
                }
                valorFuera = valorFuera.substring(0, valorFuera.length() - 1);
                negado = "{$or:[" + valorFuera + "]}," + negado;
            }
        }
        for (Fragment f2 : this.esquema) {
            if (f2.getPredicadoTraslape() != null) {
                if (f2.getPredicadoTraslape().length() >= 1 && f2.getPredicadoTraslape().charAt(f2.getPredicadoTraslape().length() - 1) == ',') {
                    f2.setPredicadoTraslape(f2.getPredicadoTraslape().substring(0, f2.getPredicadoTraslape().length() - 1));
                    f2.setTuples((long) this.nTuplas(f2.getPredicadoTraslape()));
                }
                f2.setPredicadoTraslape("{$and:[" + f2.getPredicadoTraslape() + "]}");
                f2.setTuples((long) this.nTuplas(f2.getPredicadoTraslape()));
            }
        }
        if (negado.length() >= 1 && negado.charAt(negado.length() - 1) == ',') {
            negado = negado.substring(0, negado.length() - 1);
        }
        //frag Sin predicado
        if (modo == 1) {
            String and = "{$and:[" + negado + "]}";
            double tuplas = this.nTuplas(and);
            if (tuplas > 0) {
                Fragment fsp = new Fragment();
                fsp.setName("Sin predicado");
                fsp.setPerformance(0);
                fsp.setPredicate(negado);
                fsp.setPredicadoTraslape(and);
                fsp.setTuples((long) tuplas);
                fsp.setSite(this.oBD.getDirbd());
                this.getEsquema().add(fsp);
            }
        }

    }

    public void aplicarEsquema() {
        try {
            this.oBD.setProgress1(1);
            int percent = 100 / this.esquema.size();
            this.oBD.guardarDatos();
            String sql = "";
            for (Fragment ta : this.esquema) {
                AccesoDatosMG accDestino = new AccesoDatosMG(ta.getSite() + ":" + this.oBD.getPortbd(), this.oBD.getNombd(), this.oBD.getTabla().getNombre(), this.oBD.getUsubd(), this.oBD.getPassbd());
                AccesoDatosMG accOrigen = new AccesoDatosMG(this.oBD.getDirbd() + ":" + this.oBD.getPortbd(), this.oBD.getPortbd(), this.oBD.getTabla().getNombre(), this.oBD.getUsubd(), this.oBD.getPassbd());
                if (accDestino.conectar() && accOrigen.conectar()) {
                    //Destino
                    MongoDatabase dbDestino = accDestino.getMongoClient().getDatabase(this.oBD.getNombd());
                    MongoCollection<Document> docDestino = dbDestino.getCollection(ta.getName());
                    dbDestino.createCollection(ta.getName());

                    //Origen
                    MongoDatabase dbOrigen = accOrigen.getMongoClient().getDatabase(this.oBD.getNombd());
                    MongoCollection<Document> docOrigen = dbOrigen.getCollection(this.oBD.getTabla().getNombre());

                    Document d = Document.parse((ta.getPredicadoTraslape().isEmpty()) ? "{}" : ta.getPredicadoTraslape());
                    MongoCursor<Document> resultado = docOrigen.find(d).iterator();
                    while (resultado.hasNext()) {
                        docDestino.insertOne(resultado.next());
                    }

                }
                //Insertar a XAMANA
                //SITIO
                String id_sitio = "";
                String idFragmento = "";

                AccesoDatos accXamana = new AccesoDatos();
                if (accXamana.conectar()) {
                    sql = "insert into Sitio (direccion) "
                            + "select * from (select '" + ta.getSite() + "' as direccion ) as tmp "
                            + "where not exists (select direccion from Sitio where direccion='" + ta.getSite() + "') limit 1;";
                    accXamana.ejecutarComando(sql);
                    sql = "select id_sitio from Sitio where direccion='" + ta.getSite() + "'";

                    id_sitio = "" + ((ArrayList) accXamana.ejecutarConsulta(sql).get(0)).get(0);

                    //FRAGMENTO
                    accXamana.ejecutarComando("insert into Fragmento(nombre, id_tabla, id_sitio, noperaciones, ndesempenio, isCBIR) value ('"
                            + ta.getName() + "', " + this.oBD.getTabla().getIdTabla()
                            + ", " + id_sitio + ",0," + ta.getPerformance() + ",0)");
                    idFragmento = "" + ((ArrayList) accXamana.ejecutarConsulta("Select LAST_INSERT_ID()").get(0)).get(0);
                }
                this.oBD.setProgress1(this.oBD.getProgress1() + percent);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        this.oBD.setProgress1(100);
    }

    /**
     * @return the MCRUD
     */
    public List<ArrayList<String>> getMCRUD() {
        return MCRUD;
    }

    /**
     * @param MCRUD the MCRUD to set
     */
    public void setMCRUD(List<ArrayList<String>> MCRUD) {
        this.MCRUD = MCRUD;
    }

    /**
     * @return the ALP
     */
    public List<ArrayList<String>> getALP() {
        return ALP;
    }

    /**
     * @param ALP the ALP to set
     */
    public void setALP(List<ArrayList<String>> ALP) {
        this.ALP = ALP;
    }

}
