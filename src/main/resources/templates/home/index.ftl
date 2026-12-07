<#import "../layout/base.ftl" as layout>

<@layout.layout title="Início | VidaPlena Clínica">
    <!-- Hero Section -->
    <section class="hero-section py-5">
        <div class="container py-lg-4">
            <div class="row align-items-center g-5">
                <div class="col-lg-6">
                    <span class="badge bg-teal-soft text-teal rounded-pill px-3 py-2 mb-3 fw-semibold">
                        <i class="bi bi-shield-check me-1"></i> Atendimento Ágil e Humanizado
                    </span>
                    <h1 class="display-5 fw-bold text-primary-dark mb-3 lh-sm">
                        Sua saúde em primeiro lugar, sem filas e sem complicação.
                    </h1>
                    <p class="lead text-muted mb-4">
                        Agende sua consulta médica em poucos cliques. Acompanhe seus horários marcados e tenha acesso rápido aos nossos especialistas.
                    </p>
                    <div class="d-flex flex-wrap gap-3">
                        <a href="/agendamentos/novo" class="btn btn-teal btn-lg rounded-pill px-4 fw-semibold shadow">
                            <i class="bi bi-calendar-plus me-2"></i>Marcar Consulta Agora
                        </a>
                        <a href="/agendamentos" class="btn btn-outline-secondary btn-lg rounded-pill px-4 fw-semibold">
                            <i class="bi bi-list-check me-2"></i>Ver Agendamentos
                        </a>
                    </div>

                    <div class="row g-3 mt-4 pt-3 border-top">
                        <div class="col-4">
                            <h4 class="fw-bold text-primary-dark mb-0">+15</h4>
                            <small class="text-muted">Especialidades</small>
                        </div>
                        <div class="col-4">
                            <h4 class="fw-bold text-primary-dark mb-0">100%</h4>
                            <small class="text-muted">Online e Rápido</small>
                        </div>
                        <div class="col-4">
                            <h4 class="fw-bold text-primary-dark mb-0">4.9 <i class="bi bi-star-fill text-warning fs-6"></i></h4>
                            <small class="text-muted">Satisfação</small>
                        </div>
                    </div>
                </div>

                <div class="col-lg-6">
                    <div class="hero-image-wrapper position-relative">
                        <img src="/img/medico-1.jpg" alt="Médico especialista da clínica" class="img-fluid rounded-4 shadow-lg w-100 object-fit-cover" style="max-height: 460px;">
                        <div class="floating-card shadow rounded-4 p-3 bg-white d-flex align-items-center gap-3">
                            <div class="icon-box bg-teal-soft text-teal rounded-circle">
                                <i class="bi bi-heart-pulse-fill fs-4"></i>
                            </div>
                            <div>
                                <p class="fw-bold mb-0 text-dark small">Confirmação Imediata</p>
                                <span class="text-muted" style="font-size: 0.78rem;">Sistema integrado em tempo real</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Diferenciais -->
    <section class="py-5 bg-white border-top">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="fw-bold text-primary-dark">Como funciona o atendimento</h2>
                <p class="text-muted">Simples, transparente e organizado para o seu dia a dia.</p>
            </div>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm rounded-4 p-4 card-hover">
                        <div class="icon-box bg-teal-soft text-teal rounded-3 mb-3">
                            <i class="bi bi-1-circle-fill fs-4"></i>
                        </div>
                        <h5 class="fw-bold text-primary-dark">Escolha a Especialidade</h5>
                        <p class="text-muted small mb-0">Selecione o profissional ou área médica desejada e informe seus dados básicos.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm rounded-4 p-4 card-hover">
                        <div class="icon-box bg-teal-soft text-teal rounded-3 mb-3">
                            <i class="bi bi-2-circle-fill fs-4"></i>
                        </div>
                        <h5 class="fw-bold text-primary-dark">Defina Data e Horário</h5>
                        <p class="text-muted small mb-0">Escolha o melhor dia e horário disponível conforme a sua rotina.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm rounded-4 p-4 card-hover">
                        <div class="icon-box bg-teal-soft text-teal rounded-3 mb-3">
                            <i class="bi bi-3-circle-fill fs-4"></i>
                        </div>
                        <h5 class="fw-bold text-primary-dark">Acompanhe na Lista</h5>
                        <p class="text-muted small mb-0">Consulte todos os agendamentos registrados de forma clara e organizada.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>
</@layout.layout>