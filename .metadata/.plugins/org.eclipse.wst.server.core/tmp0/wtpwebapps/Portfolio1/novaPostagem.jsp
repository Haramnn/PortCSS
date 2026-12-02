<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp" />
<div class="container">
    <div class="page-head">
        <div>
            <h1>Nova postagem</h1>
            <p>Escreva uma notícia ou artigo. Ele será publicado assim que você salvar.</p>
        </div>
    </div>

    <div class="panel panel-narrow">
        <form action="novaPostagem" method="post" enctype="multipart/form-data">
            <div class="mb-3">
                <label class="form-label" for="titulo">Título <span class="counter" data-counter-for="titulo"></span></label>
                <input class="form-control" type="text" id="titulo" name="titulo" maxlength="180" required>
            </div>
            <div class="mb-3">
                <label class="form-label" for="conteudo">Conteúdo</label>
                <textarea class="form-control" id="conteudo" name="conteudo" rows="9" required></textarea>
            </div>
            <div class="mb-3">
                <label class="form-label" for="imagem">Imagem de capa (JPG, PNG ou GIF, até 5 MB)</label>
                <img class="img-preview" id="previewImagem" alt="Pré-visualização da imagem escolhida" hidden>
                <input class="form-control" type="file" id="imagem" name="imagem" accept=".jpg,.jpeg,.png,.gif" data-preview="#previewImagem">
                <div class="form-text">A imagem é opcional.</div>
            </div>
            <div class="form-actions">
                <button class="btn btn-primary" type="submit">Publicar</button>
                <a class="btn btn-secondary" href="minhasPostagens">Cancelar</a>
            </div>
        </form>
    </div>
</div>
<jsp:include page="footer.jsp" />
