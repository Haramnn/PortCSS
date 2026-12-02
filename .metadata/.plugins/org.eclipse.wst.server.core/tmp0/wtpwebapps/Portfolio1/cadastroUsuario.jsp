<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<div class="container">
    <div class="auth">
        <div class="mini-record" aria-hidden="true"></div>
        <h1>Criar usuário</h1>
        <p class="sub">Cadastre-se para publicar suas próprias postagens.</p>

        <c:if test="${not empty erro}">
            <div class="alert alert-danger" role="alert">
                <c:out value="${erro}" />
            </div>
        </c:if>

        <div class="panel">
            <form action="cadastroUsuario" method="post">
                <div class="mb-3">
                    <label class="form-label" for="nome">Nome</label>
                    <input class="form-control" type="text" id="nome" name="nome" autocomplete="name" maxlength="100" required>
                </div>

                <div class="mb-3">
                    <label class="form-label" for="email">E-mail</label>
                    <input class="form-control" type="email" id="email" name="email" autocomplete="email" maxlength="150" placeholder="voce@exemplo.com" required>
                </div>

                <div class="mb-3">
                    <label class="form-label" for="senha">Senha</label>
                    <input class="form-control" type="password" id="senha" name="senha" autocomplete="new-password" minlength="6" required>
                    <div class="form-text">Use pelo menos 6 caracteres.</div>
                </div>

                <div class="form-actions">
                    <button class="btn btn-primary" type="submit">Cadastrar</button>
                    <a class="btn btn-secondary" href="login">Voltar</a>
                </div>
            </form>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
