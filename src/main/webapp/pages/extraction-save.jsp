<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.dao.ExtractionDAO" %>

<%
  request.setCharacterEncoding("UTF-8");

  String idCarriereS = request.getParameter("id_carriere");
  String valeurExtractS = request.getParameter("valeur_extract");

  if (idCarriereS == null || valeurExtractS == null ||
      idCarriereS.trim().isEmpty() || valeurExtractS.trim().isEmpty()) {
    response.sendRedirect("extraction-form.jsp");
    return;
  }

  String error = null;

  try {
    int idCarriere = Integer.parseInt(idCarriereS.trim());
    double valeurExtract = Double.parseDouble(valeurExtractS.trim());

    new ExtractionDAO().saveExtraction(idCarriere, valeurExtract);

    response.sendRedirect("resultats.jsp");
    return;

  } catch (Exception e) {
    error = e.getMessage();
  }
%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Save Extraction</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
  <div class="alert alert-danger">
    Erreur enregistrement extraction: <%= error %>
  </div>
  <a class="btn btn-secondary" href="extraction-form.jsp">Retour</a>
</div>
</body>
</html>
