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
- A nova versão é instalada automaticamente **na próxima vez que o computador for ligado**, sem avisos e
  sem precisar fazer nada. Suas conversas e configurações são mantidas.
- É possível desligar isso em **Configurações › Atualizações automáticas**.

---

## Licença

O uso do Lumora Chat está sujeito ao contrato de licença em **[LICENSE.txt](LICENSE.txt)**. É proibido copiar,
modificar, revender ou fazer engenharia reversa do programa sem autorização por escrito do autor.

© 2026 Arnaldo Netto. Todos os direitos reservados.
