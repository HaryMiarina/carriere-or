package com.model;

import java.sql.Timestamp;

public class Materiaux {
    int idMateriaux;
    String nomMateriaux;
    double prixUnitaire;
    int idUnite;
    Timestamp dateCreation;
    
    public int getIdMateriaux() {
        return idMateriaux;
    }
    public void setIdMateriaux(int idMateriaux) {
        this.idMateriaux = idMateriaux;
    }
    public String getNomMateriaux() {
        return nomMateriaux;
    }
    public void setNomMateriaux(String nomMateriaux) {
        this.nomMateriaux = nomMateriaux;
    }
    public double getPrixUnitaire() {
        return prixUnitaire;
    }
    public void setPrixUnitaire(double prixUnitaire) {
        this.prixUnitaire = prixUnitaire;
    }
    public int getIdUnite() {
        return idUnite;
    }
    public void setIdUnite(int idUnite) {
        this.idUnite = idUnite;
    }
    public Timestamp getDateCreation() {
        return dateCreation;
    }
    public void setDateCreation(Timestamp dateCreation) {
        this.dateCreation = dateCreation;
    }
}
