<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    // Descobre qual p&#225;gina est&#225; aberta para marcar o item do menu como ativo
    String __uri = request.getRequestURI();
    String __pg = __uri.substring(__uri.lastIndexOf('/') + 1);
    if (__pg.endsWith(".jsp")) {
        __pg = __pg.substring(0, __pg.length() - 4);
    }
    if (__pg.isEmpty()) {
        __pg = "index";
    }
    Object __usuario = session.getAttribute("usuarioLogado");
    boolean __logado = (__usuario != null);
    boolean __painel = __pg.equals("minhasPostagens") || __pg.equals("novaPostagem") || __pg.equals("editarPostagem")
                    || __pg.equals("cadastroProjeto") || __pg.equals("listaProjeto") || __pg.equals("editarProjeto");
%>
<!doctype html>
<html lang="pt-br" data-bs-theme="dark">
    <head>
        <title>Postagens e Not&#237;cias</title>
        <meta charset="UTF-8">
        <base href="<%= request.getContextPath() %>/">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="theme-color" content="#1a1021">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,400..700;1,9..144,400..700&family=Instrument+Sans:wght@400;500;600&display=swap" rel="stylesheet">
        <script src="assets/js/jquery-3.7.1.min.js" type="text/javascript"></script>
        <script src="assets/js/bootstrap.bundle.min.js" type="text/javascript"></script>
        <script src="assets/js/app.js" type="text/javascript" defer></script>
        <link href="assets/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="assets/css/estilos.css"/>
        <link rel="shortcut icon" href="assets/img/cursos.png" type="image/x-icon">
    </head>
    <body>
        <header class="site-nav">
            <div class="container">
                <nav class="navbar navbar-expand-lg px-0" aria-label="Navega&#231;&#227;o principal">
                    <a class="brand" href="index">
                        <img src="assets/img/cursos.png" alt="" width="46" height="46">
                        <span class="brand-text">
                            <span class="brand-name">Postagens e Not&#237;cias</span>
                            <span class="brand-sub">Portf&#243;lio de projetos e artigos</span>
                        </span>
                    </a>
                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNavDropdown" aria-controls="navbarNavDropdown" aria-expanded="false" aria-label="Abrir menu">
                        <span class="navbar-toggler-icon"></span>
                    </button>
                    <div class="collapse navbar-collapse" id="navbarNavDropdown">
                        <ul class="navbar-nav ms-lg-auto align-items-lg-center gap-lg-1">
                            <% if (!__logado) { %>
                                <li class="nav-item">
                                    <a class="nav-link <%= __pg.equals("index") ? "active" : "" %>" <%= __pg.equals("index") ? "aria-current=\"page\"" : "" %> href="index">In&#237;cio</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link <%= __pg.equals("home") ? "active" : "" %>" <%= __pg.equals("home") ? "aria-current=\"page\"" : "" %> href="home">Home</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link <%= __pg.equals("contatos") ? "active" : "" %>" <%= __pg.equals("contatos") ? "aria-current=\"page\"" : "" %> href="contatos">Contatos</a>
                                </li>
                            <% } %>
                            <li class="nav-item">
                                <a class="nav-link <%= __pg.equals("postagens") ? "active" : "" %>" <%= __pg.equals("postagens") ? "aria-current=\"page\"" : "" %> href="postagens">Not&#237;cias e artigos</a>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle <%= __painel ? "active" : "" %>" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                    Op&#231;&#245;es
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end">
                                    <% if (__logado) { %>
                                        <li><h6 class="dropdown-header">Ol&#225;, <c:out value="${sessionScope.usuarioLogado.nome}"/></h6></li>
                                        <li><a class="dropdown-item" href="minhasPostagens">Minhas postagens</a></li>
                                        <li><a class="dropdown-item" href="novaPostagem">Nova postagem</a></li>
                                        <li><hr class="dropdown-divider"></li>
                                        <li><a class="dropdown-item" href="listaProjeto">Listar projetos</a></li>
                                        <li><a class="dropdown-item" href="cadastroProjeto">Inserir projetos</a></li>
                                        <li><hr class="dropdown-divider"></li>
                                        <li><a class="dropdown-item" href="logout">Sair</a></li>
                                    <% } else { %>
                                        <li><a class="dropdown-item" href="login">Iniciar sess&#227;o</a></li>
                                    <% } %>
                                </ul>
                            </li>
                        </ul>
                    </div>
                </nav>
            </div>
        </header>
        <main class="site-main">
