<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    request.setCharacterEncoding("UTF-8");
    String rolSesion = (String) session.getAttribute("rol");
    Integer idUsuario = (Integer) session.getAttribute("id_usuario");

    // Verificar que haya iniciado sesión
    if (idUsuario == null) {
        if (conexion != null) conexion.close();
        response.sendRedirect("login.jsp");
        return;
    }

    int idRecurso = Integer.parseInt(request.getParameter("id_recurso"));
    String titulo = request.getParameter("titulo");
    int idCategoria = Integer.parseInt(request.getParameter("id_categoria"));
    String tipoIA = request.getParameter("tipo_ia");
    String contenido = request.getParameter("contenido");
    String ejemploPrompt = request.getParameter("ejemplo_prompt");

    if (idRecurso == 0) {
        // Cualquier usuario autenticado puede AGREGAR
        st = conexion.prepareStatement(
            "INSERT INTO recursos_ia (titulo, tipo_ia, contenido, ejemplo_prompt, fecha_publicacion, id_categoria, id_usuario) " +
            "VALUES (?, ?, ?, ?, CURDATE(), ?, ?)"
        );
        st.setString(1, titulo);
        st.setString(2, tipoIA);
        st.setString(3, contenido);
        st.setString(4, ejemploPrompt);
        st.setInt(5, idCategoria);
        st.setInt(6, idUsuario);
        st.executeUpdate();
    } else {
        // Solo el ADMIN puede EDITAR
        if (!"admin".equals(rolSesion)) {
            if (conexion != null) conexion.close();
            response.sendRedirect("index.jsp");
            return;
        }
        st = conexion.prepareStatement(
            "UPDATE recursos_ia SET titulo=?, tipo_ia=?, contenido=?, ejemplo_prompt=?, id_categoria=? WHERE id_recurso=?"
        );
        st.setString(1, titulo);
        st.setString(2, tipoIA);
        st.setString(3, contenido);
        st.setString(4, ejemploPrompt);
        st.setInt(5, idCategoria);
        st.setInt(6, idRecurso);
        st.executeUpdate();
    }

    st.close();
    conexion.close();

    // Redirigir según el rol
    if ("admin".equals(rolSesion)) {
        response.sendRedirect("admin.jsp?guardado=1");
    } else {
        response.sendRedirect("index.jsp?publicado=1");
    }
%>