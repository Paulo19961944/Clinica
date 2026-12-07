<#import "../layout/base.ftl" as layout>

<@layout.layout title="Página não encontrada | VidaPlena Clínica">
    <div class="container py-5 my-auto text-center">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <h1 class="display-1 fw-bold text-teal mb-0">404</h1>
                <h3 class="fw-bold text-primary-dark mt-2">Página não encontrada</h3>
                <p class="text-muted mb-4">
                    ${mensagem!"O endereço que você tentou acessar não existe ou foi movido."}
                </p>
                <a href="/" class="btn btn-teal rounded-pill px-4 fw-semibold">
                    <i class="bi bi-house-door me-1"></i> Voltar para o Início
                </a>
            </div>
        </div>
    </div>
</@layout.layout>