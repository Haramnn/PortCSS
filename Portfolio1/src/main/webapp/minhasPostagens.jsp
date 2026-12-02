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
            <h1>Minhas postagens</h1>
            <p>Crie, edite e exclua as publicações que você escreveu.</p>
        </div>
        <a class="btn btn-primary" href="novaPostagem">Nova postagem</a>
    </div>

    <% if (session.getAttribute("successMessage") != null) { %>
        <div class="alert alert-success" role="status">
            <c:out value="${sessionScope.successMessage}" />
        </div>
        <% session.removeAttribute("successMessage"); %>
    <% } %>

    <% if (postagens == null || postagens.isEmpty()) { %>
        <div class="empty">
            <h2>Você ainda não possui postagens</h2>
            <p>Escreva sua primeira notícia ou artigo e ele será publicado na página de notícias.</p>
            <a class="btn btn-primary" href="novaPostagem">Escrever postagem</a>
        </div>
    <% } else { %>
        <div class="toolbar">
            <input class="form-control" type="search" placeholder="Buscar pelo título"
                   aria-label="Buscar postagens" data-filter-input data-filter-target="#tabelaPostagens">
            <span class="count"><%= postagens.size() %> <%= postagens.size() == 1 ? "postagem" : "postagens" %></span>
        </div>

        <div class="data-wrap">
            <table class="table table-hover align-middle data-table" id="tabelaPostagens">
                <thead>
                    <tr>
                        <th scope="col">Título</th>
                        <th scope="col">Data</th>
                        <th scope="col">Status</th>
                        <th class="text-end" scope="col">Ações</th>
                    </tr>
                </thead>
                <tbody>
                <% for (Postagem postagem : postagens) {
                       String titulo = postagem.getTitulo();
                       String inicial = (titulo != null && !titulo.trim().isEmpty()) ? titulo.trim().substring(0, 1).toUpperCase() : "?";
                       boolean temImagem = postagem.getImagem() != null && !postagem.getImagem().trim().isEmpty();
                       boolean publicada = "PUBLICADA".equalsIgnoreCase(postagem.getStatus());
                %>
                    <tr data-filter-row>
                        <td data-label="Título">
                            <div class="cell-with-thumb">
                                <% if (temImagem) { %>
                                    <img class="thumb" src="<c:out value='<%= postagem.getImagem() %>' />" alt="" loading="lazy">
                                <% } else { %>
                                    <div class="thumb thumb-empty" aria-hidden="true"><c:out value="<%= inicial %>" /></div>
                                <% } %>
                                <span class="cell-title"><c:out value="<%= titulo %>" /></span>
                            </div>
                        </td>
                        <td data-label="Data"><%= new SimpleDateFormat("dd/MM/yyyy HH:mm").format(postagem.getDataPublicacao()) %></td>
                        <td data-label="Status">
                            <span class="status <%= publicada ? "status-ok" : "status-other" %>"><c:out value="<%= postagem.getStatus() %>" /></span>
                        </td>
                        <td data-label="">
                            <div class="cell-actions">
                                <a class="btn btn-sm btn-primary" href="editarPostagem?id=<%= postagem.getId() %>">Editar</a>
                                <form id="formExcluirPostagem<%= postagem.getId() %>" action="excluirPostagem" method="post">
                                    <input type="hidden" name="id" value="<%= postagem.getId() %>">
                                    <button class="btn btn-sm btn-ghost-danger" type="button" onclick="confirmDeletePostagem(<%= postagem.getId() %>)">Excluir</button>
                                </form>
                            </div>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
            <div class="no-results" data-filter-empty>Nenhuma postagem corresponde à busca.</div>
        </div>
    <% } %>
</div>

<div class="modal fade" id="confirmDeletePostagemModal" tabindex="-1" aria-labelledby="confirmDeletePostagemModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="confirmDeletePostagemModalLabel">Excluir postagem</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Fechar"></button>
            </div>
            <div class="modal-body">
                Tem certeza de que deseja excluir esta postagem? A imagem anexada também será removida.
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="button" class="btn btn-danger" id="confirmDeletePostagemButton">Excluir</button>
            </div>
        </div>
    </div>
</div>

<script src="assets/js/confirmacao.js"></script>
<jsp:include page="footer.jsp" />
