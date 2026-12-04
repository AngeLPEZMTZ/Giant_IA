<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    request.setCharacterEncoding("UTF-8");
    String nombre = request.getParameter("nombre");
    String correo = request.getParameter("correo");
    String password = request.getParameter("password");

    try {
        st = conexion.prepareStatement("INSERT INTO usuarios (nombre, correo, password, rol) VALUES (?, ?, ?, 'usuario')");
        st.setString(1, nombre);
        st.setString(2, correo);
        st.setString(3, password);
        st.executeUpdate();

        st.close();
        conexion.close();
        response.sendRedirect("login.jsp?registrado=1");
    } catch (Exception e) {
        if (conexion != null) conexion.close();
        response.sendRedirect("registro.jsp?error=1");
    }
%>