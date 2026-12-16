# LogoCraft — Estúdio de Logo e Cartão Digital

Aplicação web leve em **arquivo HTML único** (HTML, CSS e JavaScript embutidos, sem dependências externas) para criação rápida de **logotipos** e **cartões digitais interativos**, hospedada no **Cloudflare Pages**.

🌐 **Site publicado:** `https://logo-craft.pages.dev/`

---

## ✨ Recursos Principais

### 1. Estúdio de Criação (`index.html`)
- **Criador de Logo:**
  - Personalização de nome do negócio e frase curta (slogan).
  - Estilos visuais: *Simples, Moderno, Clássico, Amigável, Profissional* e *Natural*.
  - Ícones embutidos ou **upload de imagem própria** (até 5 MB).
  - Formatos de moldura: *Quadro arredondado, Forma de prisma, Forma redonda* e *Quadro simples*.
  - Tipos de borda: *Sólida, Tracejada, Pontilhada, Dupla* e *Sem borda*.
  - Paleta de cores personalizada e combinações harmônicas prontas.
- **Criador de Cartão Digital:**
  - Layouts *Horizontal, Vertical* e com *Faixa lateral*.
  - Campos para nome/marca, especialidade, WhatsApp/telefone, rede social/e-mail e observação.
  - Upload de foto ou logo com ajuste automático de formato e borda.
  - Cópia rápida dos dados em texto para envio em mensagens.
- **Exportação e Liberação:**
  - Download direto em **PNG** e **JPG** em alta resolução.
  - Modal de liberação via **Pix** com chave copiável e link direto para envio de comprovante no WhatsApp.
  - Validação de senha de acesso do cliente antes do download, com controle automático de usos restantes e validade.

### 2. Central de Controle (`controle-logocraft.html`)
- Cadastro de pedidos com nome, WhatsApp e e-mail do comprador.
- Geração automática de senhas de liberação conforme o plano escolhido (`LC1`, `LC10` ou `LC7D`).
- Botões de envio com 1 clique via **WhatsApp** (`wa.me`) e **E-mail** (`mailto:`) já com a mensagem pronta.
- Acompanhamento de receita confirmada, acessos ativos e pedidos pendentes.
- Exportação e restauração de **backup em JSON** (persistência via `localStorage`).

---

## 💳 Planos Disponíveis

| Plano | Valor | Benefício |
| :--- | :--- | :--- |
| **Uso Avulso** | R$ 4,00 | 1 download em PNG ou JPG (Logo ou Cartão Digital) |
| **Pacote 10 Unidades** | R$ 19,00 | 10 downloads para testar variações e vários cartões |
| **Passe Livre 7 Dias** | R$ 34,90 | Criações e downloads livres durante 7 dias corridos |

---

## 📁 Estrutura de Arquivos

```text
/
├── index.html                 # Vitrine, estúdio de logo/cartão digital e modal Pix
├── controle-logocraft.html    # Painel administrativo local para gestão de pedidos e senhas
└── README.md                  # Documentação do projeto
