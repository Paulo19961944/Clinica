<#import "../layout/base.ftl" as layout>

<@layout.layout title="Consultas Agendadas | VidaPlena Clínica">
    <div class="container py-5">
        
        <!-- Cabeçalho da Página -->
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
            <div>
                <h2 class="fw-bold text-primary-dark mb-1">Consultas Agendadas</h2>
                <p class="text-muted small mb-0">Gerencie e acompanhe os atendimentos marcados na clínica.</p>
            </div>
            <a href="/agendamentos/novo" class="btn btn-teal rounded-pill px-4 fw-semibold shadow-sm">
                <i class="bi bi-plus-lg me-1"></i> Novo Agendamento
            </a>
        </div>

        <#if sucesso??>
            <div class="alert alert-success border-0 rounded-3 shadow-sm d-flex align-items-center gap-2 mb-4" role="alert">
                <i class="bi bi-check-circle-fill fs-5"></i>
                <div>${sucesso}</div>
            </div>
        </#if>

        <!-- Card da Tabela -->
        <div class="card border-0 shadow-sm rounded-4 overflow-hidden bg-white">
            <div class="p-3 p-md-4 border-bottom bg-light-subtle d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-2">
                <span class="fw-semibold text-dark small">
                    <i class="bi bi-calendar-check text-teal me-1"></i>
                    Total: <span class="badge bg-teal-soft text-teal rounded-pill">${(agendamentos?size)!0}</span>
                </span>
                <div class="input-group input-group-sm" style="max-width: 280px;">
                    <span class="input-group-text bg-white border-end-0"><i class="bi bi-search text-muted"></i></span>
                    <input type="text" id="filtroTabela" class="form-control border-start-0" placeholder="Buscar paciente ou especialidade...">
                </div>
            </div>

            <#if agendamentos?? && (agendamentos?size > 0)>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0" id="tabelaAgendamentos">
                        <thead class="table-light text-muted small text-uppercase">
                            <tr>
                                <th class="ps-4">Paciente</th>
                                <th>Especialidade</th>
                                <th>Data e Horário</th>
                                <th>Contato</th>
                                <th class="text-end pe-4">Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <#list agendamentos as item>
                                <tr>
                                    <td class="ps-4">
                                        <div class="d-flex align-items-center gap-2">
                                            <div class="avatar-circle bg-teal-soft text-teal fw-bold">
                                                ${(item.nomePaciente?substring(0,1))!'P'}
                                            </div>
                                            <div>
                                                <div class="fw-semibold text-dark">${item.nomePaciente!'-'}</div>
                                                <#if item.observacoes?? && item.observacoes?has_content>
                                                    <small class="text-muted d-block text-truncate" style="max-width: 220px;">${item.observacoes}</small>
                                                </#if>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="badge bg-primary-soft text-primary-dark rounded-pill px-3 py-2 fw-medium">
                                            ${item.especialidade!'Consulta'}
                                        </span>
                                    </td>
                                    <td>
                                        <div class="fw-medium text-dark"><i class="bi bi-calendar3 text-teal me-1"></i> ${item.data!'-'}</div>
                                        <small class="text-muted"><i class="bi bi-clock me-1"></i> ${item.hora!'-'}</small>
                                    </td>
                                    <td class="text-muted small">${item.telefone!'-'}</td>
                                    <td class="text-end pe-4">
                                        <span class="badge bg-success-subtle text-success rounded-pill px-3 py-1">
                                            <i class="bi bi-dot"></i> Confirmado
                                        </span>
                                    </td>
                                </tr>
                            </#list>
                        </tbody>
                    </table>
                </div>
            <#else>
                <div class="text-center py-5 px-3">
                    <div class="icon-box bg-teal-soft text-teal rounded-circle mx-auto mb-3" style="width: 64px; height: 64px;">
                        <i class="bi bi-calendar-x fs-2"></i>
                    </div>
                    <h5 class="fw-bold text-dark">Nenhum agendamento encontrado</h5>
                    <p class="text-muted small mb-4">Ainda não há consultas marcadas no sistema. Clique abaixo para criar a primeira.</p>
                    <a href="/agendamentos/novo" class="btn btn-teal rounded-pill px-4 fw-semibold">
                        Agendar Primeira Consulta
                    </a>
                </div>
            </#if>
        </div>
    </div>
</@layout.layout>