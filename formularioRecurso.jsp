<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    String rolSesion = (String) session.getAttribute("rol");
    Integer idUsuarioSesion = (Integer) session.getAttribute("id_usuario");

    // 1. Si no ha iniciado sesión, mandarlo al login
    if (idUsuarioSesion == null) {
        if (conexion != null) conexion.close();
        response.sendRedirect("login.jsp");
        return;
    }

    String idParam = request.getParameter("id");
    int idRecurso = 0;
    String titulo = "";
    String tipoIA = "IA Generativa";
    String contenido = "";
    String ejemploPrompt = "";
    int idCategoria = 1;

    if (idParam != null && !idParam.isEmpty()) {
        idRecurso = Integer.parseInt(idParam);
        
        // 2. Si intenta editar (idRecurso > 0) y NO es admin, bloquear y regresar a index
        if (idRecurso > 0 && !"admin".equals(rolSesion)) {
            if (conexion != null) conexion.close();
            response.sendRedirect("index.jsp");
            return;
        }

        st = conexion.prepareStatement("SELECT * FROM recursos_ia WHERE id_recurso = ?");
        st.setInt(1, idRecurso);
        rs = st.executeQuery();
        if (rs.next()) {
            titulo = rs.getString("titulo");
            tipoIA = rs.getString("tipo_ia");
            contenido = rs.getString("contenido");
            ejemploPrompt = rs.getString("ejemplo_prompt") != null ? rs.getString("ejemplo_prompt") : "";
            idCategoria = rs.getInt("id_categoria");
        }
        rs.close();
        st.close();
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= idRecurso > 0 ? "Editar" : "Nuevo" %> Recurso - IA APRENDER</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/font-awesome.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #f4f6f9;">

<div class="container" style="margin-top: 40px;">
    <div class="row">
        <div class="col-md-8 col-md-offset-2">
            <div class="panel panel-default">
                <div class="panel-heading">
                    <h4><i class="fa fa-edit"></i> <%= idRecurso > 0 ? "Editar Recurso de IA" : "Agregar Nuevo Recurso de IA" %></h4>
                </div>
                <div class="panel-body">
                    <form action="guardarRecurso.jsp" method="POST">
                        <input type="hidden" name="id_recurso" value="<%= idRecurso %>">

                        <div class="form-group">
                            <label>Título del recurso:</label>
                            <input type="text" name="titulo" class="form-control" value="<%= titulo %>" required>
                        </div>

                        <div class="row">
                            <div class="col-md-6 form-group">
                                <label>Categoría:</label>
                                <select name="id_categoria" class="form-control" required>
                                    <%
                                        st = conexion.prepareStatement("SELECT * FROM categorias");
                                        rs = st.executeQuery();
                                        while (rs.next()) {
                                            int catId = rs.getInt("id_categoria");
                                    %>
                                        <option value="<%= catId %>" <%= (catId == idCategoria) ? "selected" : "" %>>
                                            <%= rs.getString("nombre_categoria") %>
                                        </option>
                                    <%
                                        }
                                        rs.close();
                                        st.close();
                                        conexion.close();
                                    %>
                                </select>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Tipo de IA:</label>
                                <select name="tipo_ia" class="form-control" required>
                                    <option value="IA Generativa" <%= "IA Generativa".equals(tipoIA) ? "selected" : "" %>>IA Generativa</option>
                                    <option value="IA Agentica" <%= "IA Agentica".equals(tipoIA) ? "selected" : "" %>>IA Agéntica</option>
                                    <option value="General" <%= "General".equals(tipoIA) ? "selected" : "" %>>General / Ética</option>
                                </select>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Contenido educativo o normativa:</label>
                            <textarea name="contenido" class="form-control" rows="6" required><%= contenido %></textarea>
                        </div>

                        <div class="form-group">
                            <label>Ejemplo de Prompt o caso práctico (Opcional):</label>
                            <textarea name="ejemplo_prompt" class="form-control" rows="3"><%= ejemploPrompt %></textarea>
                        </div>

                        <div class="text-right">
                            <a href="admin.jsp" class="btn btn-default">Cancelar</a>
                            <button type="submit" class="btn btn-primary"><i class="fa fa-save"></i> Guardar Recurso</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="js/jquery.min.js"></script>
<script src="js/bootstrap.min.js"></script>
</body>
</html>