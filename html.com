<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <meta name="theme-color" content="#6d4aff">
  <title>LogoCraft — Crie seu Logo e Cartão Digital em Minutos</title>
  <style>
    :root {
      --ink: #172033;
      --muted: #667085;
      --line: #e7e9f0;
      --brand: #6d4aff;
      --brand-dark: #5837da;
      --soft: #f7f8fc;
      --accent: #ede9fe;
      --ok: #15803d;
    }
    * { box-sizing: border-box; }
    html { scroll-behavior: smooth; }
    body {
      margin: 0;
      font-family: Inter, ui-sans-serif, system-ui, -apple-system, Segoe UI, Arial, sans-serif;
      color: var(--ink);
      background: #fff;
    }
    a { text-decoration: none; color: inherit; }
    .wrap { max-width: 1080px; margin: auto; padding: 0 20px; }

    .topbar {
      position: sticky;
      top: 0;
      z-index: 10;
      background: #fff;
      border-bottom: 1px solid var(--line);
    }
    .nav {
      height: 70px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 16px;
    }
    .brand { display: flex; align-items: center; gap: 10px; }
    .brand-mark {
      width: 36px;
      height: 36px;
      border-radius: 10px;
      background: var(--brand);
      color: #fff;
      display: grid;
      place-items: center;
      font-size: 20px;
    }
    .brand b { display: block; font-size: 17px; }
    .brand small { display: block; font-size: 11px; color: var(--muted); }
    .nav-links { display: flex; align-items: center; gap: 20px; font-size: 14px; color: #475467; }

    .btn {
      border: 0;
      border-radius: 10px;
      padding: 12px 18px;
      font-weight: 750;
      font-size: 14px;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
    }
    .btn.primary { background: var(--brand); color: #fff; }
    .btn.primary:hover { background: var(--brand-dark); }
    .btn.secondary { background: #eef0f7; color: var(--ink); }
    .btn.full { width: 100%; }

    .hero {
      background: linear-gradient(135deg, #f4f1ff, #ffffff 62%);
      padding: 72px 0;
    }
    .hero-grid {
      display: grid;
      grid-template-columns: 1.15fr 0.85fr;
      gap: 44px;
      align-items: center;
    }
    .eyebrow {
      font-size: 11px;
      font-weight: 800;
      letter-spacing: 1.5px;
      color: var(--brand);
      text-transform: uppercase;
    }
    h1 {
      font-size: clamp(34px, 4.8vw, 54px);
      line-height: 1.05;
      letter-spacing: -1.6px;
      margin: 12px 0 16px;
    }
    .hero p { font-size: 17px; color: var(--muted); line-height: 1.6; margin: 0 0 24px; }
    .hero-actions { display: flex; gap: 12px; flex-wrap: wrap; }

    .showcase-card {
      background: #fff;
      border: 1px solid var(--line);
      border-radius: 24px;
      padding: 24px;
      box-shadow: 0 24px 60px rgba(109, 74, 255, 0.12);
      display: grid;
      gap: 16px;
    }
    .mini-logo {
      background: var(--accent);
      border: 2px solid var(--brand);
      border-radius: 16px;
      padding: 18px;
      text-align: center;
    }
    .prism-badge {
      width: 64px;
      height: 64px;
      margin: 0 auto 10px;
      background: var(--brand);
      color: #fff;
      display: grid;
      place-items: center;
      font-size: 28px;
      clip-path: polygon(18% 0%, 82% 0%, 100% 50%, 82% 100%, 18% 100%, 0% 50%);
    }
    .mini-card {
      border: 2px dashed var(--brand);
      border-radius: 16px;
      padding: 16px;
      display: flex;
      align-items: center;
      gap: 14px;
      background: #fff;
    }
    .mini-avatar {
      width: 52px;
      height: 52px;
      border-radius: 50%;
      background: var(--brand);
      color: #fff;
      display: grid;
      place-items: center;
      font-weight: 800;
      flex-shrink: 0;
    }

    .section { padding: 72px 0; }
    .section.light { background: var(--soft); }
    .section-head { text-align: center; max-width: 620px; margin: 0 auto 40px; }
    .section-head h2 { font-size: 34px; letter-spacing: -1px; margin: 8px 0 10px; }
    .section-head p { color: var(--muted); margin: 0; line-height: 1.6; }

    .features-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 18px;
    }
    .feature-box {
      background: #fff;
      border: 1px solid var(--line);
      border-radius: 18px;
      padding: 22px;
    }
    .feature-box b { display: block; font-size: 16px; margin-bottom: 6px; }
    .feature-box p { font-size: 14px; color: var(--muted); margin: 0; line-height: 1.55; }

    .plans-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 20px;
      align-items: stretch;
    }
    .plan-card {
      background: #fff;
      border: 1px solid var(--line);
      border-radius: 22px;
      padding: 28px 24px;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      position: relative;
    }
    .plan-card.featured {
      border: 2px solid var(--brand);
      box-shadow: 0 20px 50px rgba(109, 74, 255, 0.14);
    }
    .badge {
      position: absolute;
      top: -12px;
      right: 20px;
      background: var(--brand);
      color: #fff;
      font-size: 11px;
      font-weight: 800;
      padding: 5px 10px;
      border-radius: 999px;
    }
    .plan-title { font-size: 18px; font-weight: 800; margin: 0 0 6px; }
    .plan-desc { font-size: 13px; color: var(--muted); margin: 0 0 18px; }
    .price { font-size: 38px; font-weight: 900; letter-spacing: -1px; margin-bottom: 18px; }
    .price small { font-size: 13px; font-weight: 600; color: var(--muted); }
    .plan-list { list-style: none; padding: 0; margin: 0 0 24px; display: grid; gap: 10px; font-size: 14px; }
    .plan-list li::before { content: "✓ "; color: var(--ok); font-weight: 800; }

    .steps-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 18px;
    }
    .step-card {
      background: #fff;
      border: 1px solid var(--line);
      border-radius: 16px;
      padding: 22px;
    }
    .step-badge {
      width: 32px;
      height: 32px;
      border-radius: 50%;
      background: var(--accent);
      color: var(--brand);
      font-weight: 800;
      display: grid;
      place-items: center;
      margin-bottom: 12px;
    }

    footer {
      background: var(--ink);
      color: #fff;
      padding: 28px 0;
      font-size: 13px;
    }
    footer .wrap { display: flex; justify-content: space-between; flex-wrap: wrap; gap: 10px; }

    /* MODAL PIX */
    .modal-backdrop {
      position: fixed;
      inset: 0;
      background: rgba(16, 24, 40, 0.55);
      display: none;
      align-items: center;
      justify-content: center;
      padding: 16px;
      z-index: 30;
    }
    .modal-backdrop.open { display: flex; }
    .modal {
      background: #fff;
      border-radius: 20px;
      max-width: 460px;
      width: 100%;
      padding: 24px;
      box-shadow: 0 24px 60px rgba(16, 24, 40, 0.25);
    }
    .modal-head {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 12px;
    }
    .close-btn {
      border: 0;
      background: #f2f4f7;
      width: 32px;
      height: 32px;
      border-radius: 50%;
      cursor: pointer;
      font-weight: 700;
    }
    .pix-box {
      background: var(--soft);
      border: 1px dashed #c9c2ff;
      border-radius: 12px;
      padding: 14px;
      margin: 14px 0;
      font-size: 13px;
    }
    .pix-key {
      font-family: monospace;
      font-size: 14px;
      font-weight: 700;
      background: #fff;
      border: 1px solid var(--line);
      padding: 10px;
      border-radius: 8px;
      margin: 8px 0;
      word-break: break-all;
    }
    .modal-actions { display: grid; gap: 10px; margin-top: 14px; }

    @media (max-width: 820px) {
      .hero-grid, .features-grid, .plans-grid, .steps-grid { grid-template-columns: 1fr; }
      .nav-links a.hide-sm { display: none; }
    }
  </style>
</head>
<body>
  <header class="topbar">
    <div class="wrap nav">
      <a class="brand" href="#topo">
        <span class="brand-mark">✦</span>
        <span><b>LogoCraft</b><small>Estúdio de Logo e Cartão Digital</small></span>
      </a>
      <div class="nav-links">
        <a class="hide-sm" href="#recursos">Recursos</a>
        <a class="hide-sm" href="#planos">Valores</a>
        <a class="btn primary" href="index.html">Testar prévia grátis</a>
      </div>
    </div>
  </header>

  <main id="topo">
    <section class="hero">
      <div class="wrap hero-grid">
        <div>
          <span class="eyebrow">PRONTO PARA USAR NO CELULAR OU PC</span>
          <h1>Seu logo e cartão digital prontos em poucos minutos.</h1>
          <p>Teste na hora sem complicação: escolha molduras arredondadas, forma de prisma, bordas personalizadas, combinações de cores ou envie sua própria foto e pague apenas pelo que precisar.</p>
          <div class="hero-actions">
            <a class="btn primary" href="#planos">Escolher pacote de uso</a>
            <a class="btn secondary" href="index.html">Abrir estúdio e testar</a>
          </div>
        </div>

        <div class="showcase-card">
          <div class="mini-logo">
            <div class="prism-badge">✦</div>
            <strong>Ateliê &amp; Estilo</strong>
            <div style="font-size:12px;color:#667085;margin-top:4px;">Moldura prisma + combinação harmônica</div>
          </div>
          <div class="mini-card">
            <div class="mini-avatar">CM</div>
            <div>
              <strong>Carlos Mendes</strong>
              <div style="font-size:12px;color:#6d4aff;font-weight:700;">Cartão Digital Interativo</div>
              <div style="font-size:12px;color:#667085;margin-top:4px;">📱 WhatsApp • 🔗 Instagram • Baixe em PNG/JPG</div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section id="recursos" class="section light">
      <div class="wrap">
        <div class="section-head">
          <span class="eyebrow">2 FERRAMENTAS EM 1</span>
          <h2>Tudo para apresentar seu negócio com profissionalismo</h2>
          <p>Você monta na tela, vê o resultado em tempo real e libera o download quando estiver satisfeito.</p>
        </div>
        <div class="features-grid">
          <div class="feature-box">
            <b>Criador de Logotipos</b>
            <p>Estilos pronto para usar, ícones, quadros arredondados, forma de prisma, redondos e quadros simples.</p>
          </div>
          <div class="feature-box">
            <b>Criador de Cartão Digital</b>
            <p>Layouts horizontal, vertical ou com faixa lateral para enviar no WhatsApp e redes sociais.</p>
          </div>
          <div class="feature-box">
            <b>Bordas, Cores e Sua Imagem</b>
            <p>Bordas sólida, tracejada, pontilhada ou dupla, combinações prontas de cores e upload de foto ou logo.</p>
          </div>
        </div>
      </div>
    </section>

    <section id="planos" class="section">
      <div class="wrap">
        <div class="section-head">
          <span class="eyebrow">PAGUE CONFORME O USO</span>
          <h2>Escolha o plano ideal para o seu momento</h2>
          <p>Sem mensalidade obrigatória. Liberação rápida via Pix com código de acesso.</p>
        </div>

        <div class="plans-grid">
          <article class="plan-card">
            <div>
              <h3 class="plan-title">Uso Avulso</h3>
              <p class="plan-desc">Ideal para baixar 1 logo ou 1 cartão digital na hora.</p>
              <div class="price">R$ 4,00 <small>/ 1 arte</small></div>
              <ul class="plan-list">
                <li>1 download em PNG ou JPG</li>
                <li>Vale para Logo ou Cartão Digital</li>
                <li>Upload de foto ou logotipo próprio</li>
                <li>Todas as bordas e formatos (incluindo prisma)</li>
              </ul>
            </div>
            <button class="btn secondary full" type="button" onclick="openPixModal('Uso Avulso (1 arte)', 'R$ 4,00')">Liberar por R$ 4,00</button>
          </article>

          <article class="plan-card featured">
            <span class="badge">MAIS ESCOLHIDO</span>
            <div>
              <h3 class="plan-title">Pacote 10 Unidades</h3>
              <p class="plan-desc">Perfeito para testar variações de logo e montar vários cartões.</p>
              <div class="price">R$ 19,00 <small>/ 10 artes</small></div>
              <ul class="plan-list">
                <li>10 downloads (R$ 1,90 por arte)</li>
                <li>Use entre Logo e Cartão Digital</li>
                <li>Combinações de cores e molduras livres</li>
                <li>Sem prazo curto para gastar seus créditos</li>
              </ul>
            </div>
            <button class="btn primary full" type="button" onclick="openPixModal('Pacote 10 Unidades', 'R$ 19,00')">Liberar por R$ 19,00</button>
          </article>

          <article class="plan-card">
            <div>
              <h3 class="plan-title">Passe Livre 7 Dias</h3>
              <p class="plan-desc">Para quem quer criar e baixar à vontade durante 1 semana.</p>
              <div class="price">R$ 34,90 <small>/ 7 dias</small></div>
              <ul class="plan-list">
                <li>Criações e downloads ilimitados por 7 dias</li>
                <li>Ideal para campanhas, eventos ou vários negócios</li>
                <li>Acesso completo ao LogoCraft</li>
                <li>Suporte rápido para ativação</li>
              </ul>
            </div>
            <button class="btn secondary full" type="button" onclick="openPixModal('Passe Livre 7 Dias', 'R$ 34,90')">Liberar por R$ 34,90</button>
          </article>
        </div>
      </div>
    </section>

    <section class="section light">
      <div class="wrap">
        <div class="section-head">
          <span class="eyebrow">SIMPLES ASSIM</span>
          <h2>Como funciona a liberação</h2>
        </div>
        <div class="steps-grid">
          <div class="step-card">
            <div class="step-badge">1</div>
            <b>Teste no estúdio</b>
            <p style="font-size:14px;color:var(--muted);">Abra o app, monte seu logo ou cartão digital e veja a prévia antes de pagar.</p>
          </div>
          <div class="step-card">
            <div class="step-badge">2</div>
            <b>Faça o Pix do pacote</b>
            <p style="font-size:14px;color:var(--muted);">Escolha avulso, 10 unidades ou 7 dias e envie o comprovante para receber sua senha.</p>
          </div>
          <div class="step-card">
            <div class="step-badge">3</div>
            <b>Baixe e compartilhe</b>
            <p style="font-size:14px;color:var(--muted);">Salve em PNG ou JPG e envie direto no WhatsApp, Instagram ou gráfica.</p>
          </div>
        </div>
      </div>
    </section>
  </main>

  <footer>
    <div class="wrap">
      <b>LogoCraft</b>
      <span>Criador de Logotipos e Cartão Digital • Pagamento simples via Pix</span>
    </div>
  </footer>

  <!-- MODAL PIX -->
  <div id="pixModal" class="modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="modalPlanTitle">
    <div class="modal">
      <div class="modal-head">
        <strong id="modalPlanTitle">Liberar Acesso</strong>
        <button class="close-btn" type="button" onclick="closePixModal()">✕</button>
      </div>
      <p style="font-size:14px;color:var(--muted);margin:0;">
        Plano selecionado: <b id="modalPlanName" style="color:var(--ink);"></b> — <b id="modalPlanPrice" style="color:var(--brand);"></b>
      </p>

      <div class="pix-box">
        <div><b>Chave Pix para pagamento:</b></div>
        <!-- SUBSTITUA APENAS LOCALMENTE ANTES DE PUBLICAR -->
        <div id="pixKeyText" class="pix-key">SUA_CHAVE_PIX_AQUI</div>
        <button class="btn secondary full" type="button" onclick="copyPixKey()">Copiar chave Pix</button>
      </div>

      <p style="font-size:13px;color:var(--muted);margin:0;">
        Após o pagamento, envie o comprovante para receber sua senha/código de liberação na hora.
      </p>

      <div class="modal-actions">
        <!-- SUBSTITUA SEU_LINK_DE_CONTATO_AQUI PELO SEU LINK DE WHATSAPP OU CONTATO -->
        <a id="sendReceiptLink" class="btn primary full" href="SEU_LINK_DE_CONTATO_AQUI" target="_blank" rel="noopener">Enviar comprovante e pedir senha</a>
        <a class="btn secondary full" href="index.html">Já tenho senha • Abrir Estúdio</a>
      </div>
    </div>
  </div>

  <script>
    function openPixModal(planName, planPrice) {
      document.getElementById('modalPlanName').textContent = planName;
      document.getElementById('modalPlanPrice').textContent = planPrice;
      document.getElementById('pixModal').classList.add('open');
    }

    function closePixModal() {
      document.getElementById('pixModal').classList.remove('open');
    }

    function copyPixKey() {
      const key = document.getElementById('pixKeyText').textContent.trim();
      navigator.clipboard?.writeText(key).then(() => {
        alert('Chave Pix copiada!');
      }).catch(() => {
        alert('Copie manualmente a chave exibida na caixa.');
      });
    }

    document.getElementById('pixModal').addEventListener('click', e => {
      if (e.target.id === 'pixModal') closePixModal();
    });
  </script>
</body>
</html>
