<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar Sesión - GIAN IA </title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/font-awesome.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #f4f6f9;">

<div class="container" style="margin-top: 60px;">
    <div class="row">
        <div class="col-md-4 col-md-offset-4">
            <div class="panel panel-default">
                <div class="panel-heading text-center">
                    <h4><i class="fa fa-microchip"></i> Acceso a GIANT IA </h4>
                </div>
                <div class="panel-body">
                    <% if ("1".equals(request.getParameter("error"))) { %>
                        <div class="alert alert-danger">Correo o contraseña incorrectos.</div>
                    <% } %>
                    <% if ("1".equals(request.getParameter("registrado"))) { %>
                        <div class="alert alert-success">Cuenta creada correctamente. Ya puedes iniciar sesión.</div>
                    <% } %>

                    <form action="validarLogin.jsp" method="POST">
                        <div class="form-group">
                            <label>Correo electrónico:</label>
                            <input type="email" name="correo" class="form-control" placeholder="usuario@correo.com" required>
                        </div>
                        <div class="form-group">
                            <label>Contraseña:</label>
                            <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                        </div>
                        <button type="submit" class="btn btn-primary btn-block">Entrar</button>
                    </form>
                </div>
                <div class="panel-footer text-center">
                    ¿No tienes cuenta? <a href="registro.jsp">Regístrate aquí</a><br>
                    <a href="index.jsp"><i class="fa fa-arrow-left"></i> Volver al inicio</a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="js/jquery.min.js"></script>
<script src="js/bootstrap.min.js"></script>
</body>
</html>