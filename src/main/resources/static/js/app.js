document.addEventListener("DOMContentLoaded", () => {
    // 1. Filtro de busca na tabela de agendamentos
    const filtroInput = document.getElementById("filtroTabela");
    const tabela = document.getElementById("tabelaAgendamentos");

    if (filtroInput && tabela) {
        filtroInput.addEventListener("keyup", () => {
            const termo = filtroInput.value.toLowerCase();
            const linhas = tabela.querySelectorAll("tbody tr");

            linhas.forEach((linha) => {
                const texto = linha.textContent.toLowerCase();
                linha.style.display = texto.includes(termo) ? "" : "none";
            });
        });
    }

    // 2. Impede selecionar datas anteriores a hoje no input[type="date"]
    const campoData = document.getElementById("data");
    if (campoData) {
        const hoje = new Date().toISOString().split("T")[0];
        campoData.setAttribute("min", hoje);
    }
});