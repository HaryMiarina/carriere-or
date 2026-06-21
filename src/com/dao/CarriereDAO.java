package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Vector;

import com.carriere.config.Db;
import com.model.Carriere;

public class CarriereDAO {

    public Vector<Carriere> findAll() throws Exception {
        Vector<Carriere> list = new Vector();
        String sql = "SELECT id_carriere, nom_carriere, surface, id_unite, pourcentage_gold, pourcentage_cuivre FROM carriere ORDER BY id_carriere";

        try (Connection c = Db.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Carriere ca = new Carriere();
                ca.setIdCarriere(rs.getInt("id_carriere"));
                ca.setNomCarriere(rs.getString("nom_carriere"));
                ca.setSurface(rs.getDouble("surface"));
                ca.setIdUnite(rs.getInt("id_unite"));
                ca.setPourcentageGold(rs.getDouble("pourcentage_gold"));
                ca.setPourcentageCuivre(rs.getDouble("pourcentage_cuivre"));
                list.add(ca);
            }
        }
        return list;
    }

    public void update(int id, double surface, int idUnite, double pgold, double pcuivre) throws Exception {
        String sql = """
            UPDATE carriere
            SET surface = ?, id_unite = ?, pourcentage_gold = ?, pourcentage_cuivre = ?
            WHERE id_carriere = ?
        """;
        try (Connection c = Db.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setDouble(1, surface);
            ps.setInt(2, idUnite);
            ps.setDouble(3, pgold);
            ps.setDouble(4, pcuivre);
            ps.setInt(5, id);
            ps.executeUpdate();
        }
    }

    public void insert(String nom, double surface, int idUnite, double pgold, double pcuivre) throws Exception {
        String sql = """
            INSERT INTO carriere (nom_carriere, surface, id_unite, pourcentage_gold, pourcentage_cuivre)
            VALUES (?, ?, ?, ?, ?)
        """;
        try (Connection c = Db.getConnection();
            PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, nom);
            ps.setDouble(2, surface);
            ps.setInt(3, idUnite);
            ps.setDouble(4, pgold);
            ps.setDouble(5, pcuivre);
            ps.executeUpdate();
        }
    }

}
