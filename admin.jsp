<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    String rolSesion = (String) session.getAttribute("rol");
    String usuarioSesion = (String) session.getAttribute("usuario");

    if (!"admin".equals(rolSesion)) {
        if (conexion != null) conexion.close();
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel Administrador - GIANT IA </title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/font-awesome.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #f4f6f9;">

<nav class="navbar navbar-inverse" style="border-radius: 0;">
    <div class="container-fluid">
        <div class="navbar-header">
            <a class="navbar-brand" href="index.jsp"><i class="fa fa-microchip"></i> GIANT IA  - Admin</a>
        </div>
        <ul class="nav navbar-nav navbar-right">
            <li><a href="index.jsp"><i class="fa fa-eye"></i> Ver Sitio Público</a></li>
            <li><a href="#"><i class="fa fa-user"></i> <%= usuarioSesion %></a></li>
            <li><a href="cerrarSesion.jsp"><i class="fa fa-sign-out"></i> Cerrar Sesión</a></li>
        </ul>
    </div>
</nav>

<div class="container">
    <div class="panel panel-default">
        <div class="panel-heading clearfix">
            <h4 class="pull-left" style="margin: 5px 0;">Gestión de Recursos de IA</h4>
            <a href="formularioRecurso.jsp" class="btn btn-success pull-right">
                <i class="fa fa-plus"></i> Nuevo Recurso
            </a>
        </div>
        <div class="panel-body">
            <% if ("1".equals(request.getParameter("guardado"))) { %>
                <div class="alert alert-success">Recurso guardado correctamente.</div>
            <% } %>
            <% if ("1".equals(request.getParameter("eliminado"))) { %>
                <div class="alert alert-warning">Recurso eliminado del sistema.</div>
            <% } %>

            <div class="table-responsive">
                <table class="table table-bordered table-striped table-hover">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Título</th>
                            <th>Categoría</th>
                            <th>Tipo de IA</th>
                            <th>Fecha</th>
                            <th style="width: 180px;">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            st = conexion.prepareStatement(
                                "SELECT r.id_recurso, r.titulo, r.tipo_ia, r.fecha_publicacion, c.nombre_categoria " +
                                "FROM recursos_ia r INNER JOIN categorias c ON r.id_categoria = c.id_categoria " +
                                "ORDER BY r.id_recurso DESC"
                            );
                            rs = st.executeQuery();
                            while (rs.next()) {
                                int id = rs.getInt("id_recurso");
                        %>
                        <tr>
                            <td><%= id %></td>
                            <td><%= rs.getString("titulo") %></td>
                            <td><%= rs.getString("nombre_categoria") %></td>
                            <td><span class="label label-primary"><%= rs.getString("tipo_ia") %></span></td>
                            <td><%= rs.getDate("fecha_publicacion") %></td>
                            <td>
                                <a href="formularioRecurso.jsp?id=<%= id %>" class="btn btn-warning btn-xs">
                                    <i class="fa fa-pencil"></i> Editar
                                </a>
                                <a href="eliminarRecurso.jsp?id=<%= id %>" class="btn btn-danger btn-xs" 
                                   onclick="return confirm('¿Seguro que deseas eliminar este recurso?');">
                                    <i class="fa fa-trash"></i> Eliminar
                                </a>
                            </td>
                        </tr>
                        <%
                            }
                            rs.close();
                            st.close();
                            conexion.close();
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script src="js/jquery.min.js"></script>
<script src="js/bootstrap.min.js"></script>
</body>
</html>