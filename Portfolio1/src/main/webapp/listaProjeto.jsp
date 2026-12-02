<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="model.Projeto"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="header.jsp" />

<%
    List<?> listaprojt = (List<?>) request.getAttribute("listarProjeto");
    int total = (listaprojt == null) ? 0 : listaprojt.size();
%>

<div class="container">
    <div class="page-head">
        <div>
            <h1>Lista de projetos cadastrados</h1>
            <p>Edite ou exclua os projetos do seu portfólio.</p>
        </div>
        <a class="btn btn-primary" href="cadastroProjeto">Novo projeto</a>
    </div>

    <% if (session.getAttribute("successMessage") != null) { %>
        <div class="alert alert-success" role="status">
            <c:out value="${sessionScope.successMessage}" />
            <% session.removeAttribute("successMessage"); %>
        </div>
    <% } %>

    <% if (session.getAttribute("errorMessage") != null) { %>
        <div class="alert alert-danger" role="alert">
            <c:out value="${sessionScope.errorMessage}" />
            <% session.removeAttribute("errorMessage"); %>
        </div>
    <% } %>

    <% if (total == 0) { %>
        <div class="empty">
            <h2>Nenhum projeto cadastrado</h2>
            <p>Cadastre o primeiro projeto para que ele apareça aqui.</p>
            <a class="btn btn-primary" href="cadastroProjeto">Cadastrar projeto</a>
        </div>
    <% } else { %>
        <div class="toolbar">
            <input class="form-control" type="search" placeholder="Buscar projetos"
                   aria-label="Buscar projetos" data-filter-input data-filter-target="#tabelaProjetos">
            <span class="count"><%= total %> <%= total == 1 ? "projeto" : "projetos" %></span>
        </div>

        <div class="data-wrap">
            <table class="table table-hover align-middle data-table" id="tabelaProjetos">
                <thead>
                    <tr>
                        <th scope="col">Id</th>
                        <th scope="col">Título</th>
                        <th scope="col">Descrição</th>
                        <th scope="col">Data</th>
                        <th class="text-end" scope="col">Ações</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    for (int i = 0; i < listaprojt.size(); i++) {
                        Projeto projeto = (Projeto) listaprojt.get(i);
                        String link = projeto.getLink();
                        boolean linkSeguro = link != null && (link.startsWith("http://") || link.startsWith("https://"));
                        String tecnologias = projeto.getTecnologias();
                %>
                    <tr data-filter-row>
                        <td class="cell-id" data-label="Id"><%= projeto.getId() %></td>
                        <td data-label="Título">
                            <div class="cell-title"><c:out value="<%= projeto.getTitulo() %>" /></div>
                            <% if (tecnologias != null && !tecnologias.trim().isEmpty()) { %>
                                <div class="chips">
                                    <% for (String t : tecnologias.split(",")) { if (!t.trim().isEmpty()) { %>
                                        <span class="chip"><c:out value="<%= t.trim() %>" /></span>
                                    <% } } %>
                                </div>
                            <% } %>
                            <% if (linkSeguro) { %>
                                <a class="small d-inline-block mt-2" href="<c:out value='<%= link %>' />" target="_blank" rel="noopener noreferrer">Abrir projeto</a>
                            <% } %>
                        </td>
                        <td data-label="Descrição"><div class="cell-desc"><c:out value="<%= projeto.getDescricao() %>" /></div></td>
                        <td data-label="Data"><c:out value="<%= projeto.getData_criacao() %>" /></td>
                        <td data-label="">
                            <div class="cell-actions">
                                <a class="btn btn-sm btn-primary" href="selecaoProjeto?id=<%= projeto.getId() %>">Editar</a>
                                <button type="button" class="btn btn-sm btn-ghost-danger" onclick="confirmDelete(<%= projeto.getId() %>)">Excluir</button>
                            </div>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
            <div class="no-results" data-filter-empty>Nenhum projeto corresponde à busca.</div>
        </div>
    <% } %>
</div>

<!-- Modal de confirmação de exclusão -->
<div class="modal fade" id="confirmDeleteModal" tabindex="-1" aria-labelledby="confirmDeleteModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="confirmDeleteModalLabel">Excluir projeto</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Fechar"></button>
            </div>
            <div class="modal-body">
                Tem certeza de que deseja excluir este projeto? Essa ação não pode ser desfeita.
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="button" class="btn btn-danger" id="confirmDeleteButton">Excluir</button>
            </div>
        </div>
    </div>
</div>

<script src="assets/js/confirmacao.js"></script>
<jsp:include page="footer.jsp" />
