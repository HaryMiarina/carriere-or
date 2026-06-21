package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.carriere.config.Db;

public class ExtractionDAO {

    public void saveExtraction(int idCarriere, double valeurExtractT) throws Exception {
        if (valeurExtractT <= 0) {
            throw new Exception("La valeur extraite (T) doit être > 0");
        }

        try (Connection c = Db.getConnection()) {

            // 1) Récupérer surface + % gold + % cuivre de la carrière
            double surface = 0.0; // m2
            double pg = 0.0;      // %
            double pc = 0.0;      // %

            String sqlCar = """
                SELECT surface, pourcentage_gold, pourcentage_cuivre
                FROM carriere
                WHERE id_carriere = ?
            """;
            try (PreparedStatement ps = c.prepareStatement(sqlCar)) {
                ps.setInt(1, idCarriere);
                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) {
                        throw new Exception("Carrière introuvable (id=" + idCarriere + ")");
                    }
                    surface = rs.getDouble("surface");
                    pg = rs.getDouble("pourcentage_gold");
                    pc = rs.getDouble("pourcentage_cuivre");
                }
            }

            // 2) Calcul gold/cuivre (en grammes) : T * % * 1_000_000 g/T
            double valeurGold = valeurExtractT * (pg / 100.0) * 1_000_000.0;
            double valeurCuivre = valeurExtractT * (pc / 100.0) * 1_000_000.0;

            // 3) Coût total exploitation DYNAMIQUE (uniquement pour cette carrière)
            double coutTotal = 0.0;

            String sqlExploit = """
                SELECT
                  e.depense_materiaux,
                  uexp.valeur  AS unite_depense,
                  m.prix_unitaire,
                  uprix.valeur AS unite_prix
                FROM exploitation e
                JOIN materiaux m ON m.id_materiaux = e.id_materiaux
                JOIN unite uexp  ON uexp.id_unite = e.id_unite
                JOIN unite uprix ON uprix.id_unite = m.id_unite
                WHERE e.id_carriere = ?
            """;

            try (PreparedStatement ps = c.prepareStatement(sqlExploit)) {
                ps.setInt(1, idCarriere);

                try (ResultSet rs = ps.executeQuery()) {
                    boolean hasRow = false;

                    while (rs.next()) {
                        hasRow = true;

                        double depense = rs.getDouble("depense_materiaux");
                        String uniteDepense = rs.getString("unite_depense"); // ex: L/m2/T, Ar/m2, L/T, Ar
                        double prix = rs.getDouble("prix_unitaire");
                        String unitePrix = rs.getString("unite_prix");       // ex: Ar/L, Ar

                        if (uniteDepense == null) uniteDepense = "";
                        if (unitePrix == null) unitePrix = "";

                        uniteDepense = uniteDepense.trim();
                        unitePrix = unitePrix.trim();

                        // ---- Cas 1 : L/m2/T + prix Ar/L  => cout = depense * surface * T * prix
                        if (uniteDepense.equalsIgnoreCase("L/m2/T")) {
                            if (!unitePrix.equalsIgnoreCase("Ar/L")) {
                                throw new Exception("Unité prix invalide: attendu Ar/L pour L/m2/T, trouvé: " + unitePrix);
                            }
                            coutTotal += depense * surface * valeurExtractT * prix;
                        }

                        // ---- Cas 2 : Ar/m2 => cout = depense * surface (prix unitaire pas nécessaire)
                        else if (uniteDepense.equalsIgnoreCase("Ar/m2")) {
                            coutTotal += depense * surface;
                        }

                        // ---- Cas 3 : L/T + prix Ar/L => cout = depense * T * prix
                        else if (uniteDepense.equalsIgnoreCase("L/T")) {
                            if (!unitePrix.equalsIgnoreCase("Ar/L")) {
                                throw new Exception("Unité prix invalide: attendu Ar/L pour L/T, trouvé: " + unitePrix);
                            }
                            coutTotal += depense * valeurExtractT * prix;
                        }

                        // ---- Cas 4 : Ar => coût fixe direct
                        else if (uniteDepense.equalsIgnoreCase("Ar")) {
                            coutTotal += depense;
                        }

                        // ---- Cas non géré
                        else {
                            throw new Exception("Unité exploitation non gérée: " + uniteDepense);
                        }
                    }

                    if (!hasRow) {
                        throw new Exception("Aucune exploitation définie pour la carrière id=" + idCarriere);
                    }
                }
            }

            // 4) Insert extraction (date_creation DEFAULT CURRENT_TIMESTAMP)
            String sqlIns = """
                INSERT INTO extraction
                  (id_carriere, valeur_extract, valeur_gold, valeur_cuivre, cout_totale_exploitation)
                VALUES (?, ?, ?, ?, ?)
            """;

            try (PreparedStatement ps = c.prepareStatement(sqlIns)) {
                ps.setInt(1, idCarriere);
                ps.setDouble(2, valeurExtractT);
                ps.setDouble(3, valeurGold);
                ps.setDouble(4, valeurCuivre);
                ps.setDouble(5, coutTotal);
                ps.executeUpdate();
            }
        }
    }
}
