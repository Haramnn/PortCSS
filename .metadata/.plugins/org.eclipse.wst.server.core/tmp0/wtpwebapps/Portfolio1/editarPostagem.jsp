<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="header.jsp" />
<div class="container">
    <div class="page-head">
        <div>
            <h1>Editar postagem</h1>
            <p>Altere o texto ou troque a imagem e salve para atualizar a publicação.</p>
        </div>
    </div>

    <div class="panel panel-narrow">
        <form action="editarPostagem" method="post" enctype="multipart/form-data">
            <input type="hidden" name="id" value="<c:out value='${postagem.id}'/>">
            <div class="mb-3">
                <label class="form-label" for="titulo">Título <span class="counter" data-counter-for="titulo"></span></label>
                <input class="form-control" type="text" id="titulo" name="titulo" maxlength="180" value="<c:out value='${postagem.titulo}'/>" required>
            </div>
            <div class="mb-3">
                <label class="form-label" for="conteudo">Conteúdo</label>
                <textarea class="form-control" id="conteudo" name="conteudo" rows="9" required><c:out value="${postagem.conteudo}"/></textarea>
            </div>
            <div class="mb-3">
                <label class="form-label" for="imagem">Trocar imagem</label>
                <c:if test="${not empty postagem.imagem}">
                    <img class="img-preview" id="previewImagem" src="<c:out value='${postagem.imagem}'/>" alt="Imagem atual da postagem">
                </c:if>
                <c:if test="${empty postagem.imagem}">
                    <img class="img-preview" id="previewImagem" alt="Pré-visualização da imagem escolhida" hidden>
                </c:if>
                <input class="form-control" type="file" id="imagem" name="imagem" accept=".jpg,.jpeg,.png,.gif" data-preview="#previewImagem">
                <div class="form-text">Deixe em branco para manter a imagem atual.</div>
            </div>
            <div class="form-actions">
                <button class="btn btn-primary" type="submit">Salvar alterações</button>
                <a class="btn btn-secondary" href="minhasPostagens">Cancelar</a>
            </div>
        </form>
    </div>
</div>
<jsp:include page="footer.jsp" />
