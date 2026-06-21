<%@ page contentType="text/html;charset=UTF-8" %>
<link rel="stylesheet" href="<%=request.getContextPath()%>/src/main/webapp/css/bootstrap.min.css">
<script src="<%=request.getContextPath()%>/src/main/webapp/js/bootstrap.bundle.min.js"></script>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand" href="<%=request.getContextPath()%>/index.jsp">Carrière d'Or</a>
    <div class="navbar-nav">
      <a class="nav-link" href="<%=request.getContextPath()%>/pages/carrieres.jsp">Carrières</a>
      <a class="nav-link" href="<%=request.getContextPath()%>/pages/extraction-form.jsp">Extraction</a>
      <a class="nav-link" href="<%=request.getContextPath()%>/pages/resultats.jsp">Résultats</a>
      <a class="nav-link" href="<%=request.getContextPath()%>/pages/exploitation-form.jsp">Exploitation</a>

    </div>
  </div>
</nav>
