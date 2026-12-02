<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="header.jsp" />
<div class="container">
    <div class="auth">
        <div class="mini-record" aria-hidden="true"></div>
        <h1>Entrar</h1>
        <p class="sub">Acesse para publicar notícias e gerenciar seus projetos.</p>

        <% if (session.getAttribute("successMessage") != null) { %>
            <div class="alert alert-success" role="status">
                <c:out value="${sessionScope.successMessage}" />
            </div>
            <% session.removeAttribute("successMessage"); %>
        <% } %>

        <% if (request.getAttribute("erro") != null) { %>
            <div class="alert alert-danger" role="alert">
                <c:out value="${requestScope.erro}" />
            </div>
        <% } %>

        <div class="panel">
            <form action="login" method="post">
                <div class="mb-3">
                    <label class="form-label" for="email">E-mail</label>
                    <input class="form-control" type="email" id="email" name="email" autocomplete="email" placeholder="voce@exemplo.com" required>
                </div>
                <div class="mb-3">
                    <label class="form-label" for="senha">Senha</label>
                    <input class="form-control" type="password" id="senha" name="senha" autocomplete="current-password" required>
                </div>
                <div class="form-actions">
                    <button class="btn btn-primary" type="submit">Entrar</button>
                    <a class="btn btn-secondary" href="cadastroUsuario">Criar usuário</a>
                </div>
            </form>
        </div>
    </div>
</div>
<jsp:include page="footer.jsp" />
