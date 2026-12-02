<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page = "header.jsp" />
<div class="container">
    <div class="page-head">
        <div>
            <h1>Cadastro de projetos</h1>
            <p>Registre um novo trabalho do seu portfólio.</p>
        </div>
        <a class="btn btn-secondary" href="listaProjeto">Ver projetos cadastrados</a>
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

    <div class="panel panel-narrow">
        <form action="cadastroProjeto" method="post">
            <div class="mb-3">
                <label class="form-label" for="titulo">Título</label>
                <input type="text" class="form-control" id="titulo" name="titulo" maxlength="100" required>
            </div>

            <div class="mb-3">
                <label class="form-label" for="descricao">Descrição</label>
                <textarea class="form-control" id="descricao" name="descricao" rows="4" required></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label" for="link">Link</label>
                <input class="form-control" id="link" name="link" maxlength="250" placeholder="https://" required>
            </div>

            <div class="mb-3">
                <label class="form-label" for="tecnologias">Tecnologias</label>
                <input class="form-control" id="tecnologias" name="tecnologias" maxlength="250" placeholder="Java, JSP, Bootstrap" required>
                <div class="form-text">Separe as tecnologias por vírgula.</div>
            </div>

            <div class="mb-3">
                <label class="form-label" for="data">Data</label>
                <input class="form-control" id="data" name="data" maxlength="10" placeholder="dd/mm/aaaa" required>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">Cadastrar projeto</button>
                <a class="btn btn-secondary" href="listaProjeto">Cancelar</a>
            </div>
        </form>
    </div>
</div>
<jsp:include page = "footer.jsp" />
