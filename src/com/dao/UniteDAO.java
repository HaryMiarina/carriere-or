package com.dao;

import com.carriere.config.Db;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Vector;

public class UniteDAO {

    public static class UniteItem {
        private int idUnite;
        private String valeur;

        public UniteItem(int idUnite, String valeur) {
            this.idUnite = idUnite;
            this.valeur = valeur;
        }
        public int getIdUnite() { return idUnite; }
        public String getValeur() { return valeur; }
    }

    public Vector<UniteItem> findAll() throws Exception {
        Vector<UniteItem> v = new Vector<>();

        String sql = "SELECT id_unite, valeur FROM unite ORDER BY valeur";

        try (Connection c = Db.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                v.add(new UniteItem(rs.getInt("id_unite"), rs.getString("valeur")));
            }
        }
        return v;
    }
}
