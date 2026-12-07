<#import "../layout/base.ftl" as layout>

<@layout.layout title="Novo Agendamento | VidaPlena Clínica">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-7 col-xl-6">
                
                <div class="mb-4">
                    <a href="/agendamentos" class="text-decoration-none text-muted small fw-medium">
                        <i class="bi bi-arrow-left me-1"></i> Voltar para agendamentos
                    </a>
                    <h2 class="fw-bold text-primary-dark mt-2 mb-1">Novo Agendamento</h2>
                    <p class="text-muted small">Preencha os dados abaixo para reservar sua consulta.</p>
                </div>

                <#if erro??>
                    <div class="alert alert-danger border-0 rounded-3 shadow-sm d-flex align-items-center gap-2" role="alert">
                        <i class="bi bi-exclamation-triangle-fill fs-5"></i>
                        <div>${erro}</div>
                    </div>
                </#if>

                <div class="card border-0 shadow-sm rounded-4 p-4 p-md-5 bg-white">
                    <form action="/agendamentos" method="post" class="needs-validation" novalidate>
                        
                        <div class="mb-3">
                            <label for="nomePaciente" class="form-label fw-semibold small text-dark">Nome Completo do Paciente</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0 text-muted"><i class="bi bi-person"></i></span>
                                <input type="text" class="form-control border-start-0 ps-0" id="nomePaciente" name="nomePaciente" 
                                       value="${(form.nomePaciente)!''}" placeholder="Ex.: Maria Oliveira" required>
                            </div>
                        </div>

                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label for="telefone" class="form-label fw-semibold small text-dark">Telefone / WhatsApp</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light border-end-0 text-muted"><i class="bi bi-whatsapp"></i></span>
                                    <input type="tel" class="form-control border-start-0 ps-0" id="telefone" name="telefone" 
                                           value="${(form.telefone)!''}" placeholder="(11) 99999-9999" required>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label for="especialidade" class="form-label fw-semibold small text-dark">Especialidade</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light border-end-0 text-muted"><i class="bi bi-heart-pulse"></i></span>
                                    <select class="form-select border-start-0 ps-0" id="especialidade" name="especialidade" required>
                                        <option value="" disabled selected>Selecione...</option>
                                        <option value="Clínica Geral">Clínica Geral</option>
                                        <option value="Cardiologia">Cardiologia</option>
                                        <option value="Dermatologia">Dermatologia</option>
                                        <option value="Ortopedia">Ortopedia</option>
                                        <option value="Pediatria">Pediatria</option>
                                        <option value="Ginecologia">Ginecologia</option>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <div class="row g-3 mb-4">
                            <div class="col-md-6">
                                <label for="data" class="form-label fw-semibold small text-dark">Data da Consulta</label>
                                <input type="date" class="form-control" id="data" name="data" value="${(form.data)!''}" required>
                            </div>
                            <div class="col-md-6">
                                <label for="hora" class="form-label fw-semibold small text-dark">Horário</label>
                                <input type="time" class="form-control" id="hora" name="hora" value="${(form.hora)!''}" required>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label for="observacoes" class="form-label fw-semibold small text-dark">Observações (Opcional)</label>
                            <textarea class="form-control" id="observacoes" name="observacoes" rows="3" 
                                      placeholder="Sintomas, convênio ou informações adicionais...">${(form.observacoes)!''}</textarea>
                        </div>

                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <a href="/agendamentos" class="btn btn-light rounded-pill px-4 fw-medium">Cancelar</a>
                            <button type="submit" class="btn btn-teal rounded-pill px-5 fw-semibold shadow-sm">
                                <i class="bi bi-check2-circle me-1"></i> Confirmar Agendamento
                            </button>
                        </div>
                    </form>
                </div>

            </div>
        </div>
    </div>
</@layout.layout>