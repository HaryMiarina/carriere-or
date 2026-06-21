package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Vector;

import com.carriere.config.Db;
import com.model.ExtractionResult;

public class ResultatDAO {
    public Vector<ExtractionResult> findAll() throws Exception {
        Vector<ExtractionResult> list = new Vector<>();

        String sql = """
            SELECT
              e.id_extraction,
              e.date_creation,
              e.id_carriere,
              c.nom_carriere,
              e.valeur_extract,
              e.valeur_gold,
              e.valeur_cuivre,
              e.cout_totale_exploitation
            FROM extraction e
            JOIN carriere c ON c.id_carriere = e.id_carriere
            ORDER BY e.date_creation DESC
        """;

        try (Connection conn = Db.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ExtractionResult r = new ExtractionResult();

                r.setIdExtraction(rs.getInt("id_extraction"));
                r.setDateCreation(rs.getTimestamp("date_creation"));

                r.setIdCarriere(rs.getInt("id_carriere"));
                r.setNomCarriere(rs.getString("nom_carriere"));

                r.setValeurExtract(rs.getDouble("valeur_extract"));
                r.setValeurGold(rs.getDouble("valeur_gold"));
                r.setValeurCuivre(rs.getDouble("valeur_cuivre"));
                r.setCoutTotaleExploitation(rs.getDouble("cout_totale_exploitation"));

                list.add(r);
            }
        }

        return list;
    }
}
