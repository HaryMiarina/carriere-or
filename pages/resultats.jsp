<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="com.dao.ResultatDAO" %>
<%@ page import="com.model.ExtractionResult" %>

<jsp:include page="includes/header.jsp" />

<div class="container mt-4">
  <h3>Résultats des extractions</h3>

  <%
    Vector<ExtractionResult> results = null;
    String error = null;

    try {
      results = new ResultatDAO().findAll();
    } catch (Exception e) {
      error = e.getMessage();
    }

    DecimalFormat df = new DecimalFormat("#,##0.00");
    double totalExtract = 0;
    double totalGold = 0;
    double totalCuivre = 0;
    double totalCout = 0;
  %>

  <% if (error != null) { %>
    <div class="alert alert-danger">
      Erreur chargement résultats: <%= error %>
    </div>
  <% } else { %>

    <div class="card p-3 mb-3">
      <div class="d-flex gap-2">
        <a class="btn btn-primary" href="extraction-form.jsp">Nouvelle extraction</a>
        <a class="btn btn-secondary" href="carrieres.jsp">Voir carrières</a>
      </div>
    </div>

    <table class="table table-striped table-hover">
      <thead>
        <tr>
          <th>Date</th>
          <th>Carrière</th>
          <th>Extract (T)</th>
          <th>Gold(g)</th>
          <th>Cuivre(g)</th>
          <th>Coût (Ar)</th>
        </tr>
      </thead>
      <tbody>
        <%
          for (ExtractionResult r : results) {
            totalExtract += r.getValeurExtract();
            totalGold += r.getValeurGold();
            totalCuivre += r.getValeurCuivre();
            totalCout += r.getCoutTotaleExploitation();
        %>
          <tr>
            <td><%= r.getDateCreation() %></td>
            <td><%= r.getNomCarriere() %></td>
            <td><%= df.format(r.getValeurExtract()) %></td>
            <td><%= df.format(r.getValeurGold()) %></td>
            <td><%= df.format(r.getValeurCuivre()) %></td>
            <td><%= df.format(r.getCoutTotaleExploitation()) %></td>
          </tr>
        <%
          }
          if (results.size() == 0) {
        %>
          <tr>
            <td colspan="6" class="text-center text-muted">Aucune extraction enregistrée.</td>
          </tr>
        <%
          }
        %>
      </tbody>

      <%-- Totaux --%>
      <tfoot>
        <tr>
          <th colspan="2">TOTAL</th>
          <th><%= df.format(totalExtract) %></th>
          <th><%= df.format(totalGold) %></th>
          <th><%= df.format(totalCuivre) %></th>
          <th><%= df.format(totalCout) %></th>
        </tr>
      </tfoot>
    </table>

  <% } %>
</div>
