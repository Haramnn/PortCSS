<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="header.jsp" />

<% List<Postagem> postagens = (List<Postagem>) request.getAttribute("postagens"); %>

<div class="container">
    <div class="page-head">
        <div>
            <h1>Notícias e artigos</h1>
            <p>Publicações da comunidade.</p>
        </div>
        <% if (session.getAttribute("usuarioLogado") != null) { %>
            <a class="btn btn-primary" href="novaPostagem">Nova postagem</a>
        <% } %>
    </div>

    <% if (postagens == null || postagens.isEmpty()) { %>
        <div class="empty">
            <h2>Ainda não existem publicações</h2>
            <p>Quando alguém publicar uma notícia ou artigo, ele aparece aqui.</p>
            <% if (session.getAttribute("usuarioLogado") != null) { %>
                <a class="btn btn-primary" href="novaPostagem">Publicar a primeira postagem</a>
            <% } else { %>
                <a class="btn btn-primary" href="login">Entrar para publicar</a>
            <% } %>
        </div>
    <% } else { %>
        <ul class="sleeves">
        <% for (Postagem postagem : postagens) {
               String titulo = postagem.getTitulo();
               String inicial = (titulo != null && !titulo.trim().isEmpty()) ? titulo.trim().substring(0, 1).toUpperCase() : "?";
               boolean temImagem = postagem.getImagem() != null && !postagem.getImagem().trim().isEmpty();
        %>
            <li>
                <article class="sleeve">
                    <div class="cover">
                        <% if (temImagem) { %>
                            <img src="<c:out value='<%= postagem.getImagem() %>' />" alt="Imagem da postagem: <c:out value='<%= titulo %>' />" loading="lazy">
                        <% } else { %>
                            <div class="cover-fallback" aria-hidden="true"><c:out value="<%= inicial %>" /></div>
                        <% } %>
                    </div>
                    <h2><c:out value="<%= titulo %>" /></h2>
                    <p class="meta">
                        Publicado por <strong><c:out value="<%= postagem.getAutorNome() %>" /></strong>
                        em <%= new SimpleDateFormat("dd/MM/yyyy HH:mm").format(postagem.getDataPublicacao()) %>
                    </p>
                    <p class="sleeve-text"><c:out value="<%= postagem.getConteudo() %>" /></p>
                    <button type="button" class="more" data-expand>Ler tudo</button>
                </article>
            </li>
        <% } %>
        </ul>
    <% } %>
</div>
<jsp:include page="footer.jsp" />
