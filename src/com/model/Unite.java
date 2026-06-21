package com.model;

import java.sql.Timestamp;

public class Unite {
    int idUnite;
    String valeur;
    Timestamp dataCreation;
    
    public int getIdUnite() {
        return idUnite;
    }
    public void setIdUnite(int idUnite) {
        this.idUnite = idUnite;
    }
    public String getValeur() {
        return valeur;
    }
    public void setValeur(String valeur) {
        this.valeur = valeur;
    }
    public Timestamp getDataCreation() {
        return dataCreation;
    }
    public void setDataCreation(Timestamp dataCreation) {
        this.dataCreation = dataCreation;
    }
}
