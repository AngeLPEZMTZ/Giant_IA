<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    String idParam = request.getParameter("id");
    int idRecurso = 0;
    try {
        idRecurso = Integer.parseInt(idParam);
    } catch (Exception e) {
        response.sendRedirect("index.jsp");
        return;
    }

    st = conexion.prepareStatement(
        "SELECT r.*, c.nombre_categoria, u.nombre AS autor " +
        "FROM recursos_ia r " +
        "INNER JOIN categorias c ON r.id_categoria = c.id_categoria " +
        "INNER JOIN usuarios u ON r.id_usuario = u.id_usuario " +
        "WHERE r.id_recurso = ?"
    );
    st.setInt(1, idRecurso);
    rs = st.executeQuery();

    if (!rs.next()) {
        rs.close();
        st.close();
        conexion.close();
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= rs.getString("titulo") %> - IA APRENDER</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/font-awesome.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #f4f6f9;">

<div class="container" style="margin-top: 30px;">
    <div class="row">
        <div class="col-md-8 col-md-offset-2">
            <div class="panel panel-default">
                <div class="panel-heading">
                    <span class="label label-primary"><%= rs.getString("tipo_ia") %></span>
                    <span class="label label-default"><%= rs.getString("nombre_categoria") %></span>
                    <span class="pull-right text-muted">Publicado: <%= rs.getDate("fecha_publicacion") %></span>
                </div>
                <div class="panel-body">
                    <h2><strong><%= rs.getString("titulo") %></strong></h2>
                    <p class="text-muted">Por: <%= rs.getString("autor") %></p>
                    <hr>
                    <p style="font-size: 16px; line-height: 1.7;"><%= rs.getString("contenido") %></p>

                    <% String ejemplo = rs.getString("ejemplo_prompt"); %>
                    <% if (ejemplo != null && !ejemplo.trim().isEmpty()) { %>
                        <div class="well" style="margin-top: 20px;">
                            <h5><strong><i class="fa fa-terminal"></i> Ejemplo práctico / Aplicación:</strong></h5>
                            <p style="font-family: monospace; margin-bottom: 0;"><%= ejemplo %></p>
                        </div>
                    <% } %>
                </div>
                <div class="panel-footer">
                    <a href="index.jsp" class="btn btn-default"><i class="fa fa-arrow-left"></i> Volver al catálogo</a>
                </div>
            </div>
        </div>
    </div>
</div>

<%
    rs.close();
    st.close();
    conexion.close();
%>
<script src="js/jquery.min.js"></script>
<script src="js/bootstrap.min.js"></script>
</body>
</html>