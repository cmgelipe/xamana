/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package org.xamana.verticalCBIR.model;

import java.util.ArrayList;
import java.util.Set;
import java.util.stream.Collectors;
import org.bson.types.ObjectId;
import org.xamana.db.Atributo;

/**
 *
 * @author aldoo
 */
public class TablaCosto {

    String sitio;
    Atributo atributo;
    double costo;
    String nombre;
    ArrayList<Atributo> arrAtri;
    private boolean multimedia;
    /**
     * Bucket GridFS cuyos archivos ya se copiaron y verificaron para
     * este fragmento (null si no aplica), y los ObjectId copiados.
     * Los puebla bd.crearTablaVerticalMongo() y los consume
     * bd.fragmentarVertical() para borrar del origen solo después de
     * que TODOS los fragmentos pasaron su verificación.
     */
    private String bucketGridFSTransferido;
    private Set<ObjectId> idsGridFSTransferidos;

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public ArrayList<Atributo> getArrAtri() {
        return arrAtri;
    }

    public void setArrAtri(ArrayList<Atributo> arrAtri) {
        this.arrAtri = arrAtri;
    }

    public double getCosto() {
        return costo;
    }

    public void setCosto(double costo) {
        this.costo = costo;
    }

    public String getSitio() {
        return sitio;
    }

    public void setSitio(String sitio) {
        this.sitio = sitio;
    }

    public Atributo getAtributo() {
        return atributo;
    }

    public void setAtributo(Atributo atributo) {
        this.atributo = atributo;
    }

    public String getAtributosxComa() {
        String cad = "";
        for (Atributo at : this.getArrAtri()) {
            cad+=at.getNombre()+",";
        }
        if(cad.length()>1){
            return cad.substring(0, cad.length()-1);
        }else{
            return "";
        }
        
    }
    
    public ArrayList<String> getAtributosxLista() {
        ArrayList<String> cad = new ArrayList<>();
        for (Atributo at : this.getArrAtri()) {
            cad.add(at.getNombre());
        }
        return cad;
        
    }

    /**
     * @return the multimedia
     */
    public boolean isMultimedia() {
        return multimedia;
    }

    /**
     * @param multimedia the multimedia to set
     */
    public void setMultimedia(boolean multimedia) {
        this.multimedia = multimedia;
    }

    public String getBucketGridFSTransferido() {
        return bucketGridFSTransferido;
    }

    public void setBucketGridFSTransferido(String bucketGridFSTransferido) {
        this.bucketGridFSTransferido = bucketGridFSTransferido;
    }

    public Set<ObjectId> getIdsGridFSTransferidos() {
        return idsGridFSTransferidos;
    }

    public void setIdsGridFSTransferidos(Set<ObjectId> idsGridFSTransferidos) {
        this.idsGridFSTransferidos = idsGridFSTransferidos;
    }
}
