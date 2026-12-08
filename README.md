# Lumora Chat

Mensageiro para rede local (LAN) no Windows — funciona **sem depender da internet**. As conversas acontecem
direto entre os computadores da mesma rede. Textos, fotos, vídeos, áudios, documentos, reações, respostas,
emojis, enquetes e chamadas de voz.

Esta página guarda os **downloads oficiais** do Lumora Chat. O código-fonte é privado.

---

## Baixar e instalar

### Opção 1 — Instalação pelo PowerShell (recomendada, sem aviso do Windows)

Abra o **PowerShell** (menu Iniciar → digite "PowerShell" → Enter), cole a linha abaixo e aperte **Enter**:

```powershell
irm https://github.com/nettoarnaldo/lumora-chat-releases/raw/main/instalar.ps1 | iex
```

Isso baixa a versão mais recente e abre o instalador. Como o download é feito pelo PowerShell (e não pelo
navegador), o aviso azul "O Windows protegeu o computador" **não aparece**.

### Opção 2 — Baixar o instalador manualmente

1. Vá em **[Releases](../../releases/latest)** e baixe o arquivo `Lumora-Chat-Setup-X.Y.Z.exe`.
2. Se aparecer o aviso azul **"O Windows protegeu o computador"**, é só porque o arquivo não tem assinatura
   digital. Para instalar: clique em **"Mais informações"** → **"Executar assim mesmo"**.
   - Para evitar esse aviso, antes de abrir: clique com o botão direito no arquivo baixado → **Propriedades**
     → marque **"Desbloquear"** → **OK**.
3. O instalador pergunta se você deseja instalar e pede a permissão de administrador do Windows.

---

## Atualizações automáticas

Depois de instalado, o Lumora Chat se mantém atualizado sozinho:

- Ele verifica esta página de tempos em tempos e, quando há uma versão nova, baixa o instalador e mostra
  uma notificação do Windows.
- A nova versão é instalada automaticamente na próxima vez que o computador for ligado ou o Lumora Chat for
  aberto — sem avisos e sem precisar fazer nada — e o Lumora abre sozinho já atualizado. Suas conversas e
  configurações são mantidas.
- É possível desligar isso em **Configurações › Atualizações automáticas**.

---

## Servidor da empresa (opcional, a partir da 4.6.0)

O Lumora Chat funciona sem servidor. Mas, se a rede tiver um computador que fica **sempre ligado** (por
exemplo, o servidor da empresa), ele pode guardar a lista de **todos** os contatos e repassá-la a cada computador
que liga. Assim, quem está com o computador desligado aparece em **Offline** para todos — sempre.

- O servidor **não aparece** na lista de usuários: ele é só um serviço, sem janela e sem ícone.
- Ele inicia junto com o Windows, antes de qualquer login, e se atualiza sozinho.
- Se o servidor estiver desligado, o Lumora continua funcionando normalmente entre os computadores.

**Instalar no servidor:** abra o **PowerShell como administrador** (botão direito → Executar como
administrador), cole a linha abaixo e aperte **Enter**:

```powershell
irm https://github.com/nettoarnaldo/lumora-chat-releases/raw/main/instalar-servidor.ps1 | iex
```

O registro de atividade do servidor fica em `C:\ProgramData\LumoraChatServer\server.log`.

**Desligar o servidor** (PowerShell como administrador):

```powershell
powershell -ExecutionPolicy Bypass -File "$env:ProgramData\LumoraChatUpdater\lumora-updater.ps1" -Mode server-off
```

---

## Licença

O uso do Lumora Chat está sujeito ao contrato de licença em **[LICENSE.txt](LICENSE.txt)**. É proibido copiar,
modificar, revender ou fazer engenharia reversa do programa sem autorização por escrito do autor.

© 2026 Arnaldo Netto. Todos os direitos reservados.
