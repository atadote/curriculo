const WHATS = "5514996197273";
const EMAIL = "gabrieldpteixeira@gmail.com";

document.getElementById("btn-whats").href =
  `https://wa.me/${WHATS}?text=${encodeURIComponent("Olá Gabriel, vi seu currículo e gostaria de conversar.")}`;
document.getElementById("btn-mail").href =
  `mailto:${EMAIL}?subject=${encodeURIComponent("Contato pelo seu currículo")}`;

// Abas
const tabs = document.querySelectorAll(".tabs button");
tabs.forEach(t => t.addEventListener("click", () => {
  tabs.forEach(x => x.setAttribute("aria-selected", x === t));
  document.querySelectorAll(".panel").forEach(p => p.hidden = p.id !== t.dataset.tab);
}));

// Pontos fortes
const fortes = {
  prof: [
    ["Planejamento e controle de estoque", "Acompanhei a movimentação e a disponibilidade de materiais no Hospital Amaral Carvalho."],
    ["Análise de dados e indicadores", "Montei gráficos e indicadores para apoiar decisões de reposição e redução de custos."],
    ["Excel avançado", "Criei e mantive controles e planilhas de acompanhamento."],
    ["Base técnica em TI", "Técnico em Suporte e Manutenção de Informática (SENAC) e cursando Gestão da TI (FATEC)."],
    ["SQL e CRUD em MySQL", "Pratiquei INSERT, UPDATE, DELETE e consultas com JOIN e agregações na base Sakila."],
    ["Curso de Fundamentos do Python 1 - 30 horas - ministrado pela Cisco Academy.","Curso ministrado de forma EAD explicando sintaxe e usos gerais de Python com suas bibliotecas."]
  ],
  pess: [
    ["Constância", "Três anos no Piso Piro Calçados e três na Drogasil: costumo permanecer e evoluir onde estou."],
    ["Responsabilidade com valores e processos", "Controle e conferência de valores e cofre, seguindo procedimentos internos."],
    ["Organização", "Rotina de pedidos, notas fiscais, loja e controles sempre em ordem."],
    ["Aprendizado contínuo", "Do ensino técnico ao tecnólogo, sigo estudando enquanto trabalho."]
  ]
};
const lista = document.getElementById("lista-fortes");
function mostrarFortes(chave) {
  lista.innerHTML = "";
  fortes[chave].forEach(([t, d]) => {
    const el = document.createElement("div");
    el.className = "trait";
    el.innerHTML = `<b>${t}</b><span>${d}</span>`;
    lista.appendChild(el);
  });
}
document.querySelectorAll("#foco button").forEach(b => b.addEventListener("click", () => {
  document.querySelectorAll("#foco button").forEach(x => x.classList.toggle("on", x === b));
  mostrarFortes(b.dataset.foco);
}));
mostrarFortes("prof");

// Trajetória
const exp = {
  "Hospital Amaral Carvalho · 2025 – 05/2026": ["Assistente de Planejamento de Estoque", ["Planejamento e controle de estoques", "Análise de dados, gráficos e indicadores", "Acompanhamento da movimentação e disponibilidade de materiais", "Apoio à redução de custos e otimização logística", "Controles em Excel"]],
  "Raia Drogasil · 2022 – 2025": ["Atendente II", ["Atendimento ao cliente", "Controle e conferência de valores e cofre", "Organização da loja e rotinas operacionais", "Cumprimento de procedimentos internos"]],
  "Piso Piro Calçados · 2019 – 2022": ["Auxiliar", ["Emissão de notas fiscais", "Controle logístico", "Operação e acompanhamento de marketplaces", "Organização de pedidos e rotinas administrativas"]]
};
const sel = document.getElementById("exp");
Object.keys(exp).forEach(k => sel.add(new Option(k, k)));
function mostrarExp() {
  const [cargo, itens] = exp[sel.value];
  document.getElementById("cargo").textContent = cargo;
  document.getElementById("atividades").innerHTML = itens.map(i => `<li>${i}</li>`).join("");
}
sel.addEventListener("change", mostrarExp);
mostrarExp();

// Calculadora de reposição
const $ = id => document.getElementById(id);
function calcular() {
  const consumo = +$("consumo").value, prazo = +$("prazo").value, seg = +$("seg").value, atual = +$("atual").value || 0;
  $("v-consumo").textContent = consumo; $("v-prazo").textContent = prazo; $("v-seg").textContent = seg;
  const ponto = consumo * prazo + seg;
  $("r-ponto").textContent = ponto;
  $("r-cob").textContent = (atual / consumo).toFixed(1);
  const a = $("alerta");
  if (atual <= ponto) {
    a.className = "alerta ruim";
    a.textContent = `Hora de repor: o estoque atual (${atual}) está no ponto de reposição ou abaixo dele (${ponto}).`;
  } else {
    a.className = "alerta bom";
    a.textContent = `Estoque saudável: faltam ${atual - ponto} un. para atingir o ponto de reposição.`;
  }
}
["consumo", "prazo", "seg", "atual"].forEach(id => $(id).addEventListener("input", calcular));
calcular();
