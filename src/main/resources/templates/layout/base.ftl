<#macro layout title="Clínica Médica | Agendamento Online">
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title}</title>
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
    
    <!-- Google Fonts: Plus Jakarta Sans -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- Bootstrap 5.3 & Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    
    <!-- CSS Customizado -->
    <link rel="stylesheet" href="/css/style.css">
</head>
<body class="d-flex flex-column min-vh-100">

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg sticky-top navbar-glass">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center gap-2 fw-bold text-primary-dark" href="/">
                <img src="/img/logo.png" alt="Logo Clínica" height="40" class="rounded-2 object-fit-contain" onerror="this.style.display='none'">
                <span>Vida<span class="text-teal">Plena</span> Clínica</span>
            </a>
            <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto align-items-lg-center gap-lg-2">
                    <li class="nav-item">
                        <a class="nav-link fw-medium" href="/"><i class="bi bi-house-door me-1"></i> Início</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link fw-medium" href="/agendamentos"><i class="bi bi-calendar2-week me-1"></i> Consultas</a>
                    </li>
                    <li class="nav-item ms-lg-2 mt-2 mt-lg-0">
                        <a class="btn btn-teal rounded-pill px-4 fw-semibold shadow-sm" href="/agendamentos/novo">
                            <i class="bi bi-plus-circle me-1"></i> Agendar Consulta
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Conteúdo Principal -->
    <main class="flex-grow-1">
        <#nested>
    </main>

    <!-- Rodapé -->
    <footer class="footer-modern mt-auto py-4">
        <div class="container">
            <div class="row align-items-center gy-3">
                <div class="col-md-6 text-center text-md-start">
                    <span class="fw-semibold text-dark">VidaPlena Clínica Médica</span>
                    <p class="text-muted small mb-0">Cuidado humanizado, tecnologia e agilidade no seu atendimento.</p>
                </div>
                <div class="col-md-6 text-center text-md-end text-muted small">
                    <span><i class="bi bi-clock me-1 text-teal"></i> Seg à Sex: 07h às 19h</span>
                    <span class="mx-2">|</span>
                    <span><i class="bi bi-telephone me-1 text-teal"></i> (11) 4002-8922</span>
                </div>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/js/app.js"></script>
</body>
</html>
</#macro>