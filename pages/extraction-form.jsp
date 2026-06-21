<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="com.dao.CarriereDAO" %>
<%@ page import="com.model.Carriere" %>

<jsp:include page="includes/header.jsp" />

<div class="container mt-4">
  <h3>Nouvelle extraction</h3>

  <%
    Vector<Carriere> carrieres = null;
    String error = null;

    try {
      carrieres = new CarriereDAO().findAll();   // ✅ DAO (pas de SQL ici)
    } catch (Exception e) {
      error = e.getMessage();
    }
  %>

  <% if (error != null) { %>
    <div class="alert alert-danger">
      Erreur chargement carrières: <%= error %>
    </div>
  <% } else { %>

    <form method="post" action="extraction-save.jsp" class="card p-3">
      <div class="mb-3">
        <label class="form-label">Carrière</label>
        <select class="form-select" name="id_carriere" required>
          <%
            for (Carriere c : carrieres) {
          %>
            <option value="<%= c.getIdCarriere() %>">
              <%= c.getNomCarriere() %>
            </option>
          <%
            }
          %>
        </select>
      </div>

      <div class="mb-3">
        <label class="form-label">Valeur extraite (T)</label>
        <input type="number" step="0.01" class="form-control" name="valeur_extract" required>
      </div>

      <button class="btn btn-primary">Enregistrer</button>
      <a class="btn btn-secondary ms-2" href="resultats.jsp">Voir résultats</a>
    </form>

  <% } %>
</div>
