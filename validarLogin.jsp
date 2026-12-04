<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    request.setCharacterEncoding("UTF-8");
    String correo = request.getParameter("correo");
    String password = request.getParameter("password");

    st = conexion.prepareStatement("SELECT id_usuario, nombre, rol FROM usuarios WHERE correo = ? AND password = ?");
    st.setString(1, correo);
    st.setString(2, password);
    rs = st.executeQuery();

    if (rs.next()) {
        session.setAttribute("id_usuario", rs.getInt("id_usuario"));
        session.setAttribute("usuario", rs.getString("nombre"));
        session.setAttribute("rol", rs.getString("rol"));

        String rol = rs.getString("rol");
        rs.close();
        st.close();
        conexion.close();

        if ("admin".equals(rol)) {
            response.sendRedirect("admin.jsp");
        } else {
            response.sendRedirect("index.jsp");
        }
    } else {
        rs.close();
        st.close();
        conexion.close();
        response.sendRedirect("login.jsp?error=1");
    }
%>