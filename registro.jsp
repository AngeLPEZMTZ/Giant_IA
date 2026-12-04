<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro - GIANT IA</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/font-awesome.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #f4f6f9;">

<div class="container" style="margin-top: 50px;">
    <div class="row">
        <div class="col-md-6 col-md-offset-3">
            <div class="panel panel-default">
                <div class="panel-heading text-center">
                    <h4><i class="fa fa-user-plus"></i> Crear Cuenta en GIANT IA </h4>
                </div>
                <div class="panel-body">
                    <% if ("1".equals(request.getParameter("error"))) { %>
                        <div class="alert alert-danger">El correo ya está registrado o hubo un error al guardar.</div>
                    <% } %>

                    <form action="guardarUsuario.jsp" method="POST">
                        <div class="form-group">
                            <label>Nombre completo:</label>
                            <input type="text" name="nombre" class="form-control" placeholder="Ej. Juan Pérez López" required>
                        </div>
                        <div class="form-group">
                            <label>Correo electrónico:</label>
                            <input type="email" name="correo" class="form-control" placeholder="usuario@correo.com" required>
                        </div>
                        <div class="form-group">
                            <label>Contraseña:</label>
                            <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                        </div>
                        <div class="checkbox">
                            <label>
                                <input type="checkbox" required> Acepto las normativas de uso ético y privacidad de la plataforma.
                            </label>
                        </div>
                        <button type="submit" class="btn btn-primary btn-block">Registrarme</button>
                    </form>
                </div>
                <div class="panel-footer text-center">
                    ¿Ya tienes cuenta? <a href="login.jsp">Inicia sesión aquí</a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="js/jquery.min.js"></script>
<script src="js/bootstrap.min.js"></script>
</body>
</html>