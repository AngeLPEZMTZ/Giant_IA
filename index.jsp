<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    request.setCharacterEncoding("UTF-8");
    String busqueda = request.getParameter("buscar") != null ? request.getParameter("buscar").trim() : "";
    String categoriaParam = request.getParameter("categoria") != null ? request.getParameter("categoria") : "0";
    String tipoIA = request.getParameter("tipo") != null ? request.getParameter("tipo") : "";

    int categoriaId = 0;
    try {
        categoriaId = Integer.parseInt(categoriaParam);
    } catch (NumberFormatException e) {
        categoriaId = 0;
    }

    String usuarioSesion = (String) session.getAttribute("usuario");
    String rolSesion = (String) session.getAttribute("rol");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>GIANT IA - Plataforma Web de IA</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/font-awesome.min.css">
    <style>
        body { background-color: #f4f6f9; }
        .navbar-custom { background-color: #1f2937; border-radius: 0; border: none; }
        .navbar-custom .navbar-brand, .navbar-custom .navbar-nav > li > a { color: #ffffff; }
        .sidebar-box { background: #fff; padding: 15px; border-radius: 5px; border: 1px solid #ddd; margin-bottom: 20px; }
        .card-recurso { background: #fff; padding: 20px; border-radius: 5px; border: 1px solid #ddd; margin-bottom: 20px; }
        .badge-ia { background-color: #2563eb; color: #fff; padding: 4px 8px; border-radius: 4px; font-size: 12px; }
        .badge-cat { background-color: #4b5563; color: #fff; padding: 4px 8px; border-radius: 4px; font-size: 12px; }
    </style>
</head>
<body>

<!-- Barra de Navegación -->
<nav class="navbar navbar-inverse navbar-custom">
    <div class="container-fluid">
        <div class="navbar-header">
            <a class="navbar-brand" href="index.jsp"><i class="fa fa-microchip"></i> GIANT IA </a>
        </div>
        <ul class="nav navbar-nav">
            <li><a href="index.jsp">Inicio</a></li>
            <li><a href="index.jsp?categoria=2">Tips y Consejos</a></li>
            <li><a href="index.jsp?categoria=3">Normativas</a></li>
        </ul>

        <!-- Buscador -->
        <form class="navbar-form navbar-left" method="GET" action="index.jsp">
            <div class="form-group">
                <input type="text" name="buscar" class="form-control" placeholder="Buscar consejos o normas..." value="<%= busqueda %>">
            </div>
            <button type="submit" class="btn btn-primary"><i class="fa fa-search"></i></button>
        </form>

        <!-- Botones de Sesión -->
        <ul class="nav navbar-nav navbar-right">
            <% if (usuarioSesion != null) { %>
                <li><a href="#"><i class="fa fa-user"></i> <%= usuarioSesion %></a></li>
                <li>
                    <a href="formularioRecurso.jsp" class="btn btn-primary navbar-btn" style="color:#fff; margin-right:10px; padding:6px 12px;">
                        <i class="fa fa-plus"></i> Agregar Recurso
                    </a>
                </li>
                <% if ("admin".equals(rolSesion)) { %>
                    <li>
                        <a href="admin.jsp" class="btn btn-warning navbar-btn" style="color:#000; margin-right:10px; padding:6px 12px;">
                            <i class="fa fa-cog"></i> Panel Admin
                        </a>
                    </li>
                <% } %>
                <li><a href="cerrarSesion.jsp">Salir</a></li>
            <% } else { %>
                <li><a href="login.jsp"><i class="fa fa-sign-in"></i> Iniciar Sesión</a></li>
                <li><a href="registro.jsp"><i class="fa fa-user-plus"></i> Registrarse</a></li>
            <% } %>
        </ul>
    </div>
</nav>

<!-- Contenedor Principal de 3 Columnas -->
<div class="container-fluid" style="margin-top: 20px;">
    <div class="row">
        
        <!-- Columna Izquierda: Filtros -->
        <div class="col-md-3">
            <div class="sidebar-box">
                <h4><i class="fa fa-filter"></i> Filtrar por Tipo de IA</h4>
                <div class="list-group">
                    <a href="index.jsp" class="list-group-item">Todos los recursos</a>
                    <a href="index.jsp?tipo=IA Generativa" class="list-group-item">IA Generativa</a>
                    <a href="index.jsp?tipo=IA Agentica" class="list-group-item">IA Agéntica</a>
                    <a href="index.jsp?tipo=General" class="list-group-item">Políticas y Ética</a>
                </div>
            </div>
        </div>

        <!-- Columna Central: Catálogo de Contenidos -->
        <div class="col-md-6">
            <% if ("1".equals(request.getParameter("publicado"))) { %>
                <div class="alert alert-success">¡Tu recurso ha sido publicado exitosamente!</div>
            <% } %>

            <h3 style="margin-top:0;">Aprendizaje, Tips y Normativas de IA</h3>
            <%
                if (conexion != null) {
                    StringBuilder sql = new StringBuilder(
                        "SELECT r.*, c.nombre_categoria FROM recursos_ia r " +
                        "INNER JOIN categorias c ON r.id_categoria = c.id_categoria WHERE 1=1 "
                    );

                    if (!busqueda.isEmpty()) {
                        sql.append("AND (r.titulo LIKE ? OR r.contenido LIKE ?) ");
                    }
                    if (categoriaId > 0) {
                        sql.append("AND r.id_categoria = ? ");
                    }
                    if (!tipoIA.isEmpty()) {
                        sql.append("AND r.tipo_ia = ? ");
                    }
                    sql.append("ORDER BY r.fecha_publicacion DESC");

                    st = conexion.prepareStatement(sql.toString());
                    int paramIndex = 1;

                    if (!busqueda.isEmpty()) {
                        st.setString(paramIndex++, "%" + busqueda + "%");
                        st.setString(paramIndex++, "%" + busqueda + "%");
                    }
                    if (categoriaId > 0) {
                        st.setInt(paramIndex++, categoriaId);
                    }
                    if (!tipoIA.isEmpty()) {
                        st.setString(paramIndex++, tipoIA);
                    }

                    rs = st.executeQuery();
                    boolean hayRegistros = false;

                    while (rs.next()) {
                        hayRegistros = true;
                        String contenidoCompleto = rs.getString("contenido");
                        String resumen = contenidoCompleto.length() > 160 ? contenidoCompleto.substring(0, 160) + "..." : contenidoCompleto;
            %>
                        <div class="card-recurso">
                            <span class="badge-ia"><%= rs.getString("tipo_ia") %></span>
                            <span class="badge-cat"><%= rs.getString("nombre_categoria") %></span>
                            <h4><strong><%= rs.getString("titulo") %></strong></h4>
                            <p><%= resumen %></p>
                            <small class="text-muted">Publicado: <%= rs.getDate("fecha_publicacion") %></small>
                            <div class="text-right">
                                <a href="detalle.jsp?id=<%= rs.getInt("id_recurso") %>" class="btn btn-default btn-sm">
                                    Ver más <i class="fa fa-arrow-right"></i>
                                </a>
                            </div>
                        </div>
            <%
                    }
                    if (!hayRegistros) {
                        out.println("<div class='alert alert-info'>No se encontraron recursos con los filtros seleccionados.</div>");
                    }
                    rs.close();
                    st.close();
                    conexion.close();
                }
            %>
        </div>

        <!-- Columna Derecha: Accesos Rápidos -->
        <div class="col-md-3">
            <div class="sidebar-box">
                <h4>En esta página</h4>
                <ul class="list-unstyled">
                    <li><a href="index.jsp?categoria=1">• Guías de Aprendizaje</a></li>
                    <li><a href="index.jsp?categoria=2">• Últimos Tips y Prompts</a></li>
                    <li><a href="index.jsp?categoria=3">• Normativas Vigentes</a></li>
                </ul>
            </div>
        </div>

    </div>
</div>

<script src="js/jquery.min.js"></script>
<script src="js/bootstrap.min.js"></script>
</body>
</html>