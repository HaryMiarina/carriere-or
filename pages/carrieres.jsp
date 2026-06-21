<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="com.dao.CarriereDAO" %>
<%@ page import="com.dao.UniteDAO" %>
<%@ page import="com.dao.UniteDAO.UniteItem" %>
<%@ page import="com.model.Carriere" %>

<jsp:include page="includes/header.jsp" />

<div class="container mt-4">

  <div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="mb-0">Liste des carrières</h3>
    <button class="btn btn-success" type="button" id="btnAdd">+ Ajouter une carrière</button>
  </div>

  <%
    Vector<Carriere> carrieres = null;
    Vector<UniteItem> unites = null;
    String error = null;

    try {
      carrieres = new CarriereDAO().findAll();
      unites = new UniteDAO().findAll();
    } catch (Exception e) {
      error = e.getMessage();
    }
  %>

  <% if (error != null) { %>
    <div class="alert alert-danger">Erreur: <%= error %></div>
  <% } else { %>

    <!-- ✅ Grille des carrières (en haut) -->
    <div class="card p-3 mb-3">
      <div class="row row-cols-2 row-cols-md-3 row-cols-lg-4 g-2">
        <%
          for (int i = 0; i < carrieres.size(); i++) {
            Carriere c = carrieres.get(i);
            int id = c.getIdCarriere();
            String nom = c.getNomCarriere();
        %>
          <div class="col">
            <div class="border rounded p-3 text-center carriere-card"
                 role="button"
                 style="cursor:pointer; user-select:none;"
                 data-id="<%= id %>"
                 data-nom="<%= nom %>"
                 data-surface="<%= c.getSurface() %>"
                 data-idunite="<%= c.getIdUnite() %>"
                 data-gold="<%= c.getPourcentageGold() %>"
                 data-cuivre="<%= c.getPourcentageCuivre() %>">
              <div class="fw-bold"><%= nom %></div>
              <small class="text-muted">ID: <%= id %></small>
            </div>
          </div>
        <%
          }
          if (carrieres.size() == 0) {
        %>
          <div class="col-12">
            <div class="text-muted">Aucune carrière enregistrée.</div>
          </div>
        <%
          }
        %>
      </div>
    </div>

    <!-- ✅ Tableau des carrières -->
    <table class="table table-hover">
      <thead>
        <tr>
          <th>ID</th><th>Nom</th><th>Surface</th><th>% Gold</th><th>% Cuivre</th>
        </tr>
      </thead>
      <tbody>
        <%
          for (int i = 0; i < carrieres.size(); i++) {
            Carriere c = carrieres.get(i);
            int id = c.getIdCarriere();
            String nom = c.getNomCarriere();
        %>
          <tr class="row-carriere"
              style="cursor:pointer;"
              data-id="<%= id %>"
              data-nom="<%= nom %>"
              data-surface="<%= c.getSurface() %>"
              data-idunite="<%= c.getIdUnite() %>"
              data-gold="<%= c.getPourcentageGold() %>"
              data-cuivre="<%= c.getPourcentageCuivre() %>">
            <td><%= id %></td>
            <td><%= nom %></td>
            <td><%= c.getSurface() %></td>
            <td><%= c.getPourcentageGold() %></td>
            <td><%= c.getPourcentageCuivre() %></td>
          </tr>
        <%
          }
        %>
      </tbody>
    </table>

    <!-- ✅ Modal MODIFIER -->
    <div class="modal fade" id="editModal" tabindex="-1">
      <div class="modal-dialog">
        <form class="modal-content" method="post" action="carriere-update.jsp">
          <div class="modal-header">
            <h5 class="modal-title">Modifier carrière</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>

          <div class="modal-body">
            <input type="hidden" name="id_carriere" id="m_id">

            <div class="mb-2">
              <label class="form-label">Nom carrière</label>
              <input class="form-control" id="m_nom" disabled>
            </div>

            <div class="row">
              <div class="col-7 mb-2">
                <label class="form-label">Surface</label>
                <input type="number" step="0.01" class="form-control" name="surface" id="m_surface" required>
              </div>

              <!-- ✅ Unité en SELECT (affiche valeur, renvoie id_unite) -->
              <div class="col-5 mb-2">
                <label class="form-label">Unité</label>
                <select class="form-select" name="id_unite" id="m_idunite" required>
                  <option value="" disabled>-- choisir --</option>
                  <%
                    for (int i = 0; i < unites.size(); i++) {
                      UniteItem u = unites.get(i);
                  %>
                    <option value="<%= u.getIdUnite() %>"><%= u.getValeur() %></option>
                  <%
                    }
                  %>
                </select>
              </div>
            </div>

            <div class="row">
              <div class="col mb-2">
                <label class="form-label">% Gold</label>
                <input type="number" step="0.01" class="form-control" name="pourcentage_gold" id="m_gold" required>
              </div>
              <div class="col mb-2">
                <label class="form-label">% Cuivre</label>
                <input type="number" step="0.01" class="form-control" name="pourcentage_cuivre" id="m_cuivre" required>
              </div>
            </div>
          </div>

          <div class="modal-footer">
            <button class="btn btn-secondary" type="button" data-bs-dismiss="modal">Annuler</button>
            <button class="btn btn-primary" type="submit">Enregistrer</button>
          </div>
        </form>
      </div>
    </div>

    <!-- ✅ Modal AJOUTER -->
    <div class="modal fade" id="addModal" tabindex="-1">
      <div class="modal-dialog">
        <form class="modal-content" method="post" action="carriere-add.jsp">
          <div class="modal-header">
            <h5 class="modal-title">Ajouter une carrière</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>

          <div class="modal-body">
            <div class="mb-2">
              <label class="form-label">Nom carrière</label>
              <input class="form-control" name="nom_carriere" id="a_nom" required>
            </div>

            <div class="row">
              <div class="col-7 mb-2">
                <label class="form-label">Surface</label>
                <input type="number" step="0.01" class="form-control" name="surface" id="a_surface" required>
              </div>

              <!-- ✅ Unité en SELECT (affiche valeur, renvoie id_unite) -->
              <div class="col-5 mb-2">
                <label class="form-label">Unité</label>
                <select class="form-select" name="id_unite" id="a_idunite" required>
                  <option value="" selected disabled>-- choisir --</option>
                  <%
                    for (int i = 0; i < unites.size(); i++) {
                      UniteItem u = unites.get(i);
                  %>
                    <option value="<%= u.getIdUnite() %>"><%= u.getValeur() %></option>
                  <%
                    }
                  %>
                </select>
              </div>
            </div>

            <div class="row">
              <div class="col mb-2">
                <label class="form-label">% Gold</label>
                <input type="number" step="0.01" class="form-control" name="pourcentage_gold" id="a_gold" required>
              </div>
              <div class="col mb-2">
                <label class="form-label">% Cuivre</label>
                <input type="number" step="0.01" class="form-control" name="pourcentage_cuivre" id="a_cuivre" required>
              </div>
            </div>
          </div>

          <div class="modal-footer">
            <button class="btn btn-secondary" type="button" data-bs-dismiss="modal">Annuler</button>
            <button class="btn btn-success" type="submit">Ajouter</button>
          </div>
        </form>
      </div>
    </div>

  <% } %>
</div>

<script>
  const editModal = new bootstrap.Modal(document.getElementById('editModal'));
  const addModal  = new bootstrap.Modal(document.getElementById('addModal'));

  function openEditFromElement(el){
    document.getElementById('m_id').value = el.dataset.id;
    document.getElementById('m_nom').value = el.dataset.nom;
    document.getElementById('m_surface').value = el.dataset.surface;

    // ✅ select: on met l'id_unite dans la value => l'option correspondante se sélectionne
    document.getElementById('m_idunite').value = el.dataset.idunite;

    document.getElementById('m_gold').value = el.dataset.gold;
    document.getElementById('m_cuivre').value = el.dataset.cuivre;
    editModal.show();
  }

  // clic sur ligne tableau
  document.querySelectorAll('.row-carriere').forEach(tr => {
    tr.addEventListener('click', () => openEditFromElement(tr));
  });

  // clic sur case grille
  document.querySelectorAll('.carriere-card').forEach(card => {
    card.addEventListener('click', () => openEditFromElement(card));
  });

  // bouton ajouter
  const btnAdd = document.getElementById('btnAdd');
  if (btnAdd) {
    btnAdd.addEventListener('click', () => {
      document.getElementById('a_nom').value = '';
      document.getElementById('a_surface').value = '';
      document.getElementById('a_gold').value = '';
      document.getElementById('a_cuivre').value = '';
      // reset select unité
      document.getElementById('a_idunite').selectedIndex = 0;
      addModal.show();
    });
  }
</script>
