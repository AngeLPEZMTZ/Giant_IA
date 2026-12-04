<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    String rolSesion = (String) session.getAttribute("rol");
    if (!"admin".equals(rolSesion)) {
        if (conexion != null) conexion.close();
        response.sendRedirect("login.jsp");
        return;
    }

    int idRecurso = Integer.parseInt(request.getParameter("id"));
    st = conexion.prepareStatement("DELETE FROM recursos_ia WHERE id_recurso = ?");
    st.setInt(1, idRecurso);
    st.executeUpdate();

    st.close();
    conexion.close();

    response.sendRedirect("admin.jsp?eliminado=1");
%>