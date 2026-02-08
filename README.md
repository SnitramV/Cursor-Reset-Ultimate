# 🚀 Cursor Reset Tool - Ultimate Edition

<div align="center">

[![Version](https://img.shields.io/badge/VERSION-2.0.0-blue?style=for-the-badge&logo=github)](README.md)
[![Platform](https://img.shields.io/badge/PLATFORM-WIN%20%7C%20MAC%20%7C%20LINUX-0078D6?style=for-the-badge&logo=linux)](README.md)
[![License](https://img.shields.io/badge/LICENSE-MIT-green?style=for-the-badge)](LICENSE)
[![Safety](https://img.shields.io/badge/SAFETY-100%25-success?style=for-the-badge&color=green)](README.md)

[🇺🇸 English](README_EN.md) • [🇧🇷 Português](README.md) • [🇨🇳 中文](README_CN.md)

**A solução definitiva, segura, inteligente e multiplataforma para redefinir o Trial do Cursor.**
<br>
*Zero injeção de código. Zero risco. Backup automático das suas configurações.*

[📥 Download Mais Recente](https://github.com/SnitramV/Cursor-Reset-Ultimate/archive/refs/heads/main.zip) • [⚡ Guia Rápido](#-como-usar) • [🆚 Comparativo Técnico](#-por-que-este-script-é-superior)

</div>

---

## 🧐 O que faz este projeto?

O **Cursor Reset Ultimate** é uma ferramenta de engenharia reversa focada na privacidade. Ela remove os identificadores de rastreio (fingerprints) que o Cursor utiliza para vincular o seu hardware a uma conta expirada.

Diferente de scripts instáveis que injetam código no núcleo do programa, esta ferramenta atua **apenas nos ficheiros de configuração e registo**, garantindo que o seu editor nunca quebre após uma atualização.

### ⚙️ Como funciona (Fluxo Seguro)

```mermaid
graph TD
    A[Início: Script Launcher] --> B{Verifica Permissões}
    B -- Sim --> C[🛑 Fecha Processos do Cursor]
    B -- Não --> Z[❌ Pede Admin/Sudo]
    C --> D["💾 BACKUP: Settings, Keybindings, Extensões"]
    D --> E["🧹 LIMPEZA: Logs, GPUCache, MachineID, Blob"]
    E --> F["🆔 REGENERAÇÃO: MachineGuid (Win) ou Storage.json (Unix)"]
    F --> G[♻️ RESTAURA: Recupera as suas configurações]
    G --> H[✅ FIM: Pronto para nova conta]
```

---

## ✨ Funcionalidades "Enterprise"

* 🛡️ **Backup Automático Inteligente:** As suas configurações (`settings.json`), atalhos, snippets e **Extensões** são preservados. O script cria uma "caixa-forte" temporária e restaura tudo no final.
* 🧹 **Deep Cleaning:** Remove rastros em pastas obscuras como `blob_storage` e `Code Cache`, que scripts comuns ignoram.
* 🚫 **Non-Invasive:** Não alteramos o binário `main.js`. O Cursor continua 100% original e atualizável.
* 🐧 **Multiplataforma:** Agora funciona nativamente em Windows, macOS e Linux.
* ☢️ **Modo Hard Reset:** Ferramentas nucleares incluídas (`tools/`) para casos onde o bloqueio persiste.

---

## 🆚 Por que este script é superior?

Comparação técnica direta com soluções baseadas em injeção (hooking):

| Funcionalidade | 🟢 Cursor Reset Ultimate (Este) | 🔴 Outros (Scripts Injetores) |
| :--- | :--- | :--- |
| **Arquitetura** | **Limpeza de Sistema & Identidade** | Injeção de Código (Hooking) |
| **Estabilidade** | **Alta** (Funciona em qualquer versão) | **Baixa** (Quebra se o código mudar) |
| **Segurança** | **100% Seguro** (Código Auditável) | ⚠️ Altera ficheiros do núcleo |
| **Meus Dados** | ✅ **Preserva Configurações e Extensões** | ❌ Perde tudo ou corrompe |
| **Requisitos** | **Windows, macOS e Linux** | Go, Python ou Compiladores |

---

## ⚡ Como Usar

### 🪟 Windows
1. Baixe o projeto e extraia a pasta.
2. Clique com o botão direito em `Win.bat` -> **"Executar como Administrador"**.
3. Aguarde o processo terminar.

### 🍎 macOS
1. Baixe o projeto e extraia a pasta.
2. Dê um clique duplo no arquivo `Mac.command`.
3. O terminal abrirá e fará o reset (pode pedir sua senha para limpar pastas protegidas).

### 🐧 Linux
1. Abra o terminal na pasta do projeto.
2. Execute o comando: 
   ```bash
   bash Linux.sh
   ```

> **Após o reset:** Abra o Cursor e crie uma nova conta com um **novo e-mail**.

---

## 📂 Estrutura do Repositório

```text
Cursor-Reset-Ultimate/
├── Win.bat                   # 🟢 Iniciador para Windows
├── Mac.command               # 🍎 Iniciador para macOS
├── Linux.sh                  # 🐧 Iniciador para Linux
├── so/
│   ├── cursor_reset_tool.ps1 # 🧠 Script Core (Windows)
│   └── cursor_reset.sh       # 🧠 Script Core (Unix)
├── tools/                    # ☢️ Ferramentas de Hard Reset (Limpeza total)
└── README.md                 # 📄 Este documento
```

---

## ❓ Perguntas Frequentes (FAQ)

<details>
<summary><strong>🔻 O meu antivírus detetou algo. É vírus?</strong></summary>
<br>
Não. Scripts que alteram o Registo do Windows (necessário para mudar o <code>MachineGuid</code>) podem gerar falsos positivos em alguns antivírus. O código é 100% aberto (Open Source) em PowerShell/Bash.
</details>

<details>
<summary><strong>🔻 O Cursor continua a pedir pagamento após o reset.</strong></summary>
<br>
Isso acontece por um de dois motivos:
1. Você fez login com a <strong>mesma conta de e-mail</strong> antiga. O reset limpa a identidade da máquina, mas a conta continua bloqueada no servidor deles. Crie uma conta nova.
2. O reset "soft" não foi suficiente. Tente usar o <strong>Hard Reset</strong> (veja abaixo).
</details>

<details>
<summary><strong>🔻 Corro o risco de ser banido?</strong></summary>
<br>
<strong>Sim!</strong> Não, diferente de scripts instáveis que injetam código no núcleo do programa, esta ferramenta atua **apenas nos ficheiros de configuração e registo, portanto é indetectável.
</details>

---

### ☢️ Solução de Problemas (Hard Reset)

Se o bloqueio persistir ou tiver algum outro problema, use as ferramentas da pasta `tools/`.
* **Windows:** Execute `tools/hard_reset_cursor_win.ps1`
* **Mac/Linux:** Execute `bash tools/hard_reset_cursor.sh`

> ⚠️ **Atenção:** Uma reinicialização completa apaga todas as extensões e o histórico local para simular um novo computador. Lembre-se de fazer backup dos seus arquivos.

---

## 📈 Histórico do Projeto

[![Star History Chart](https://api.star-history.com/svg?repos=SnitramV/Cursor-Reset-Ultimate&type=Date)](https://star-history.com/#SnitramV/Cursor-Reset-Ultimate&Date)

---

## 📝 Changelog

* **v2.0.0** - Melhoria de qualidade de vida
* **v1.5.0** - Adicionado suporte total para macOS e Linux.
* **v1.2.0** - Melhoria na limpeza de `blob_storage`.
* **v1.0.0** - Lançamento inicial.

---

## ☕ Apoie o Projeto

Se esta ferramenta o ajudou a poupar centenas de dólares, considere apoiar a manutenção!

* **PIX:** `3a65e4d1-e6e4-4bb9-9544-8e71f0e7143f`
* **BTC:** `Em breve`

---

<div align="center">
    <i>Este projeto é para fins educacionais. Se obtém valor comercial do Cursor, por favor considere pagar uma subscrição.</i>
</div>