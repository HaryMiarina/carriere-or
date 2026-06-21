<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.lang.reflect.Method" %>
<%@ page import="com.dao.CarriereDAO" %>

<%
  request.setCharacterEncoding("UTF-8");

  String idS = request.getParameter("id_carriere");
  String surfaceS = request.getParameter("surface");
  String idUniteS = request.getParameter("id_unite");
  String pgS = request.getParameter("pourcentage_gold");
  String pcS = request.getParameter("pourcentage_cuivre");

  if (idS == null || surfaceS == null || idUniteS == null || pgS == null || pcS == null) {
    response.sendRedirect("carrieres.jsp");
    return;
  }

  String error = null;

  try {
    long idL = Long.parseLong(idS.trim());
    double surface = Double.parseDouble(surfaceS.trim());
    long idUniteL = Long.parseLong(idUniteS.trim());
    double pg = Double.parseDouble(pgS.trim());
    double pc = Double.parseDouble(pcS.trim());

    CarriereDAO dao = new CarriereDAO();

    // ✅ Compatible avec update(long, double, long, double, double) OU update(int, double, int, double, double)
    Method m;
    try {
      // Essaye signature long
      m = dao.getClass().getMethod("update", long.class, double.class, long.class, double.class, double.class);
      m.invoke(dao, idL, surface, idUniteL, pg, pc);
    } catch (NoSuchMethodException ex) {
      // Sinon signature int
      m = dao.getClass().getMethod("update", int.class, double.class, int.class, double.class, double.class);
      m.invoke(dao, (int) idL, surface, (int) idUniteL, pg, pc);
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
  <title>Update carrière</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
  <div class="alert alert-danger">
    Erreur update: <%= error %>
  </div>
  <a class="btn btn-secondary" href="carrieres.jsp">Retour</a>
</div>
</body>
</html>
