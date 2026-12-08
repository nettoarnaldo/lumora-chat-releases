# Lumora Chat

> **Mensageiro para a rede local da empresa, sem depender de internet.**

O Lumora Chat é um aplicativo de conversas para **Windows**, feito para a comunicação interna entre pessoas que
trabalham no mesmo local: escritório, loja, fábrica, clínica ou escola. As mensagens vão **direto de um
computador para o outro pela rede interna** (cabo ou Wi-Fi da empresa). Nada passa por servidores na internet.

**Para que serve:**

- Conversar com os colegas mesmo quando a internet cai ou está lenta.
- Manter as conversas internas **dentro da empresa**, sem depender de WhatsApp, e-mail ou serviços de terceiros.
- Substituir o "vai lá na sala dele perguntar" por uma mensagem rápida, com aviso na tela.

> O Lumora Chat **não** conversa com pessoas fora da rede da empresa. Ele foi feito para comunicação interna.

---

## Recursos

- **Conversas individuais e em grupo**, com respostas, reações, mensagens fixadas e a opção "Apagar para todos".
- **Fotos, vídeos, áudios, documentos e mensagens de voz.** Os arquivos são transferidos na velocidade da rede
  local.
- **Lista de contatos automática.** Todos que têm o Lumora na rede aparecem sozinhos, sem cadastro, com status
  **Online**, **Ausente** ou **Offline**.
- **Confirmação de entrega e de leitura**, com o horário exato.
- **Nome do computador** no perfil de cada contato, para confirmar quem está realmente escrevendo.
- **Corretor ortográfico em português**, com correção automática de acentos.
- **Painel completo de emojis.**
- **Vários usuários do Windows no mesmo computador:** cada um tem seu próprio Lumora e suas próprias conversas.
- **Atualização automática** pela página de downloads oficial.
- Interface em **português** e **inglês**.

---

## Privacidade e segurança

- **Sem contas, sem senhas, sem internet.** O Lumora não envia dados para fora da rede da empresa.
- **Conexões criptografadas:** a conversa entre dois computadores é protegida (TLS), e cada computador tem a
  sua própria identidade digital. Isso impede que outro computador se passe por um colega.
- **Histórico opcional:** cada pessoa escolhe nas Configurações se as conversas ficam salvas no computador.
- O **servidor da empresa** (opcional, veja abaixo) guarda as mensagens de quem está desligado **criptografadas
  para o destinatário**. Nem quem administra o servidor consegue ler o conteúdo.

---

## Requisitos

- Windows 10 ou 11 (64 bits).
- Computadores na **mesma rede local** (mesmo roteador ou mesma rede da empresa).
- Permissão de administrador **apenas na instalação**. O instalador já libera o Lumora no Firewall do Windows
  (portas UDP 45454 e TCP 45455 a 45456).

---

## Baixar e instalar

### Opção 1: pelo PowerShell (recomendada)

Abra o **PowerShell** (menu Iniciar → digite "PowerShell" → Enter), cole a linha abaixo e aperte **Enter**:

```powershell
irm https://github.com/nettoarnaldo/lumora-chat-releases/raw/main/instalar.ps1 | iex
```

Esse comando baixa a versão mais recente e abre o instalador. Como o download é feito pelo PowerShell, e não
pelo navegador, o aviso azul "O Windows protegeu o computador" **não aparece**.

### Opção 2: baixar o instalador manualmente

1. Abra **[Releases](../../releases/latest)** e baixe o arquivo `Lumora-Chat-Setup-X.Y.Z.exe`.
2. Se aparecer o aviso azul **"O Windows protegeu o computador"**, é porque o arquivo não tem assinatura
   digital. Clique em **"Mais informações"** e depois em **"Executar assim mesmo"**.
   - Para evitar o aviso: antes de abrir, clique com o botão direito no arquivo → **Propriedades** → marque
     **"Desbloquear"** → **OK**.
3. Confirme a permissão de administrador do Windows.

Depois de instalado, o Lumora **inicia junto com o Windows para todos os usuários** do computador. Cada pessoa
pode desligar isso em **Configurações › Iniciar com o Windows**.

---

## Atualizações automáticas

- O Lumora verifica esta página periodicamente. Quando encontra uma versão nova, baixa o instalador e avisa com
  uma notificação do Windows.
- A atualização é instalada sozinha na próxima vez que o computador for ligado ou o Lumora for aberto. Conversas
  e configurações são mantidas.
- Para atualizar na hora: **Configurações › Buscar atualização** ou botão direito no ícone da bandeja. Quando
  houver versão nova, a opção muda para **"Atualizar agora"**.
- Para desligar: **Configurações › Atualizações automáticas**.

---

## Servidor da empresa (opcional)

O Lumora funciona **sem servidor**. Mas, se a empresa tiver um computador que fica **sempre ligado**, ele pode
ser transformado em servidor do Lumora. Com o servidor, a rede ganha duas coisas:

1. **Lista completa de contatos:** todos aparecem para todos, inclusive quem está com o computador desligado,
   em **Offline**.
2. **Mensagens para quem está desligado:** textos, reações e mensagens fixadas ficam guardados no servidor,
   criptografados, e são entregues assim que o destinatário ligar o computador. Fotos, vídeos e arquivos
   continuam sendo enviados quando os dois estiverem online.

Como o servidor funciona:

- Ele **não aparece** na lista de usuários. É só um serviço, sem janela e sem ícone.
- Inicia com o Windows, antes de qualquer login, e se atualiza sozinho.
- Se ficar desligado, o Lumora continua funcionando normalmente entre os computadores.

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

## Perguntas frequentes

**Funciona pela internet ou entre filiais diferentes?**
Não. O Lumora foi feito para uma rede local. Filiais só conseguem conversar entre si se estiverem ligadas na
mesma rede interna (por exemplo, por VPN).

**Um contato não aparece na lista. O que fazer?**
Confira se os dois computadores estão na mesma rede. Depois, use **Configurações › Diagnóstico de rede** e
**Verificar faixa de rede**. Algumas redes Wi-Fi de visitantes bloqueiam a comunicação entre computadores.

**O código-fonte está disponível?**
Não. Esta página guarda apenas os **downloads oficiais** e as instruções de instalação.

---

## Licença

O uso do Lumora Chat está sujeito ao contrato de licença em **[LICENSE.txt](LICENSE.txt)**. É proibido copiar,
modificar, revender ou fazer engenharia reversa do programa sem autorização por escrito do autor.

© 2026 Arnaldo Netto. Todos os direitos reservados.
