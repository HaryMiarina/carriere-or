package com.model;

import java.sql.Timestamp;

public class ExtractionResult {
    int idExtraction;
    Timestamp dateCreation;

    int idCarriere;
    String nomCarriere;

    double valeurExtract;              // T
    double valeurGold;                 // g
    double valeurCuivre;               // g
    double coutTotaleExploitation;
         // Ar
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
    public String getNomCarriere() {
        return nomCarriere;
    }
    public void setNomCarriere(String nomCarriere) {
        this.nomCarriere = nomCarriere;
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
    public double getCoutTotaleExploitation() {
        return coutTotaleExploitation;
    }
    public void setCoutTotaleExploitation(double coutTotaleExploitation) {
        this.coutTotaleExploitation = coutTotaleExploitation;
    }

}
