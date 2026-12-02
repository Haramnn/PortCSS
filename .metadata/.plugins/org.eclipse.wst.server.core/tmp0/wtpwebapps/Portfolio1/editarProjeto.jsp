<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page = "header.jsp" />
<div class="container">
    <div class="page-head">
        <div>
            <h1>Edição de projetos</h1>
            <p>Altere os dados do projeto e salve para atualizar a lista.</p>
        </div>
    </div>

    <div class="panel panel-narrow">
        <form action="editarProjeto" method="post">
            <input type="hidden" id="id" name="id" value="<c:out value='${id}'/>">

            <div class="mb-3">
                <label class="form-label" for="titulo">Título</label>
                <input type="text" class="form-control" id="titulo" name="titulo" maxlength="100" value="<c:out value='${titulo}'/>" required>
            </div>

            <div class="mb-3">
                <label class="form-label" for="descricao">Descrição</label>
                <textarea class="form-control" id="descricao" name="descricao" rows="4" required><c:out value="${descricao}"/></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label" for="link">Link</label>
                <input class="form-control" id="link" name="link" maxlength="250" placeholder="https://" value="<c:out value='${link}'/>" required>
            </div>

            <div class="mb-3">
                <label class="form-label" for="tecnologias">Tecnologias</label>
                <input class="form-control" id="tecnologias" name="tecnologias" maxlength="250" value="<c:out value='${tecnologias}'/>" required>
                <div class="form-text">Separe as tecnologias por vírgula.</div>
            </div>

            <div class="mb-3">
                <label class="form-label" for="data">Data</label>
                <input class="form-control" id="data" name="data" maxlength="10" placeholder="dd/mm/aaaa" value="<c:out value='${data_criacao}'/>" required>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">Salvar alterações</button>
                <a class="btn btn-secondary" href="listaProjeto">Cancelar</a>
            </div>
        </form>
    </div>
</div>
<jsp:include page = "footer.jsp" />
