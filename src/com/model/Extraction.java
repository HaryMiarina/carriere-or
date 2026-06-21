package com.model;

import java.sql.Timestamp;

public class Extraction {
    int idExtraction;
    Timestamp dateCreation;
    int idCarriere;
    double valeurExtract;
    double valeurGold;
    double valeurCuivre;
    double coutTotalExploitation;
    
    public int getIdExtraction() {
        return idExtraction;
    }
    public void setIdExtraction(int idExtraction) {
        this.idExtraction = idExtraction;
    }
    public Timestamp getDateCreation() {
        return dateCreation;
    }
    public void setDateCreation(Timestamp dateCreation) {
        this.dateCreation = dateCreation;
    }
    public int getIdCarriere() {
        return idCarriere;
    }
    public void setIdCarriere(int idCarriere) {
        this.idCarriere = idCarriere;
    }
    public double getValeurExtract() {
        return valeurExtract;
    }
    public void setValeurExtract(double valeurExtract) {
        this.valeurExtract = valeurExtract;
    }
    public double getValeurGold() {
        return valeurGold;
    }
    public void setValeurGold(double valeurGold) {
        this.valeurGold = valeurGold;
    }
    public double getValeurCuivre() {
        return valeurCuivre;
    }
    public void setValeurCuivre(double valeurCuivre) {
        this.valeurCuivre = valeurCuivre;
    }
    public double getCoutTotalExploitation() {
        return coutTotalExploitation;
    }
    public void setCoutTotalExploitation(double coutTotalExploitation) {
        this.coutTotalExploitation = coutTotalExploitation;
    }
}
