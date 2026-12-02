/* Pequenos comportamentos de interface do site (sem dependências além do navegador). */
document.addEventListener('DOMContentLoaded', function () {

    /* 1. Busca instantânea nas tabelas (projetos e minhas postagens) */
    document.querySelectorAll('[data-filter-input]').forEach(function (campo) {
        var tabela = document.querySelector(campo.dataset.filterTarget);
        if (!tabela) { return; }
        var linhas = tabela.querySelectorAll('[data-filter-row]');
        var aviso = tabela.parentElement.querySelector('[data-filter-empty]');

        campo.addEventListener('input', function () {
            var termo = campo.value.trim().toLowerCase();
            var visiveis = 0;
            linhas.forEach(function (linha) {
                var combina = linha.textContent.toLowerCase().indexOf(termo) !== -1;
                linha.hidden = !combina;
                if (combina) { visiveis++; }
            });
            if (aviso) { aviso.style.display = visiveis === 0 ? 'block' : 'none'; }
        });
    });

    /* 2. "Ler tudo" nas capas de notícia: só aparece se o texto for maior que a caixa */
    document.querySelectorAll('.sleeve').forEach(function (cartao) {
        var texto = cartao.querySelector('.sleeve-text');
        var botao = cartao.querySelector('[data-expand]');
        if (!texto || !botao) { return; }

        if (texto.scrollHeight > texto.clientHeight + 2) {
            cartao.classList.add('is-clamped');
        }
        botao.addEventListener('click', function () {
            var aberto = cartao.classList.toggle('is-open');
            botao.textContent = aberto ? 'Ler menos' : 'Ler tudo';
            botao.setAttribute('aria-expanded', aberto ? 'true' : 'false');
        });
    });

    /* 3. Pré-visualização da imagem escolhida nos formulários de postagem */
    document.querySelectorAll('input[type="file"][data-preview]').forEach(function (campo) {
        var img = document.querySelector(campo.dataset.preview);
        if (!img) { return; }
        campo.addEventListener('change', function () {
            var arquivo = campo.files && campo.files[0];
            if (!arquivo) { return; }
            img.src = URL.createObjectURL(arquivo);
            img.hidden = false;
        });
    });

    /* 4. Contador de caracteres do título */
    document.querySelectorAll('[data-counter-for]').forEach(function (rotulo) {
        var campo = document.getElementById(rotulo.dataset.counterFor);
        if (!campo) { return; }
        var max = campo.getAttribute('maxlength');
        function atualizar() { rotulo.textContent = campo.value.length + '/' + max; }
        campo.addEventListener('input', atualizar);
        atualizar();
    });
});
