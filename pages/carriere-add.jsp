<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.lang.reflect.Method" %>
<%@ page import="com.dao.CarriereDAO" %>

<%
  request.setCharacterEncoding("UTF-8");

  String nom = request.getParameter("nom_carriere");
  String surfaceS = request.getParameter("surface");
  String idUniteS = request.getParameter("id_unite");
  String pgS = request.getParameter("pourcentage_gold");
  String pcS = request.getParameter("pourcentage_cuivre");

  if (nom == null || surfaceS == null || idUniteS == null || pgS == null || pcS == null ||
      nom.trim().isEmpty() || surfaceS.trim().isEmpty() || idUniteS.trim().isEmpty() ||
      pgS.trim().isEmpty() || pcS.trim().isEmpty()) {
    response.sendRedirect("carrieres.jsp");
    return;
  }

  String error = null;

  try {
    double surface = Double.parseDouble(surfaceS.trim());
    long idUniteL = Long.parseLong(idUniteS.trim());
    double pg = Double.parseDouble(pgS.trim());
    double pc = Double.parseDouble(pcS.trim());

    CarriereDAO dao = new CarriereDAO();

    // insert(String, double, long/int, double, double)
    Method m;
    try {
      m = dao.getClass().getMethod("insert", String.class, double.class, long.class, double.class, double.class);
      m.invoke(dao, nom.trim(), surface, idUniteL, pg, pc);
    } catch (NoSuchMethodException ex) {
      m = dao.getClass().getMethod("insert", String.class, double.class, int.class, double.class, double.class);
      m.invoke(dao, nom.trim(), surface, (int) idUniteL, pg, pc);
    }

    response.sendRedirect("carrieres.jsp");
    return;

  } catch (Exception e) {
    error = e.getMessage();
  }
%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Ajouter carrière</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
  <div class="alert alert-danger">
    Erreur ajout carrière: <%= error %>
  </div>
  <a class="btn btn-secondary" href="carrieres.jsp">Retour</a>
</div>
</body>
</html>
