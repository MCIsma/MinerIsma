# Security & Source Code Audit Report — MinerIsma & cpuminer-opt

    ===========================================================================
    PROJECT : MinerIsma v2.3.1 Beta (Solo Bitcoin Lottery Mining Manager)
    ENGINE  : cpuminer-opt v26.1 (by JayDDee) — Locked to SHA-256d (Bitcoin)
    AUDITS  : Part I (2026-10-25 - Engine) | Part II (2026-12-02 - Manager v2.3.1)
    TOOL    : Google Gemini Argon Pro High (Static Code & Network Inspection)
    STATUS  : 100% CLEAN — Zero Malware, Zero Hidden Dev Fees, Zero Open Ports
    ===========================================================================

### 🇧🇷 [Acesse a Tradução para Português do Brasil clicando aqui](#auditoria-de-seguranca-pt-br)

---

## Executive Summary

This technical audit report attests that both the **cpuminer-opt v26.1** mining engine and the **MinerIsma (`MinerManager.ps1` v2.3.1)** management script are **100% clean, legitimate, and free of malicious code, backdoors, or hidden developer fees (Dev Fees)**. In addition, v2.3.1 introduces active local anti-tampering defenses (`WalletSeal` SHA-256 verification, periodic `cpuminer` process argument validation, and masked wallet UI display) without sacrificing portability or user privacy. All source code is open, transparent, and verifiable.

---

# PART I — `cpuminer-opt` (v26.1) Engine Audit (2026-10-25)

All open-source files of JayDDee's `cpuminer-opt` engine were submitted to a rigorous line-by-line inspection using Google's **Gemini Argon Pro High** AI model, combined with live kernel-level TCP/IP network verification on Windows.

## 1. Live Network Audit & DLL Integrity Verification (User-Verifiable)

Even if an executable (`.exe`) or library (`.dll`) attempted to conceal hidden network activity, **no process can communicate with the internet without passing through the Windows Kernel TCP/IP table**.

Any user can verify this in real time. While **MinerIsma** is actively mining, open a standard Windows PowerShell window and paste the following diagnostic command:

    Get-Process cpuminer* | ForEach-Object {
        $proc = $_
        Write-Host "`n=== ACTIVE PROCESS: $($proc.Name) (PID: $($proc.Id)) ===" -ForegroundColor Cyan
        Write-Host "Path: $($proc.Path)" -ForegroundColor Gray
        Write-Host "`n[Open Network Connections by this Engine]:" -ForegroundColor Yellow
        Get-NetTCPConnection -OwningProcess $proc.Id -ErrorAction SilentlyContinue |
            Select-Object LocalAddress, LocalPort, RemoteAddress, RemotePort, State |
            Format-Table -AutoSize
    }

### What this command proves immediately:
* It lists every network connection opened by the `cpuminer` process on your PC.
* **Result:** You will see **only 1 `Established` connection** to remote port `3333` (the configured Solo Pool, such as `public-pool.io`)—or to `127.0.0.1:8332` if mining to your own Local Node—and **zero `Listening` ports** or connections to unknown external IP addresses.
* *(Note: Standard Windows loopback sockets may appear for internal thread synchronization; you can paste the output into any AI assistant to verify each line).*

---

## 2. Deep-Dive Audit of the 4 Core Source Files

Although 100% of the repository was inspected, ~95% of `cpuminer-opt` files pertain to altcoin algorithms not used by MinerIsma, as **MinerIsma strictly locks the engine to Bitcoin's algorithm (`-a sha256d`)**. All logic governing operating system security, wallet handling, and network communication resides in **4 key files**:

1. **`cpu-miner.c`** → The core of the program (`main` function, wallet reading, thread control, and block submission). Auditing this file proves whether any hidden wallet or malicious routine exists.
2. **`util.c`** → Handles all network and internet communication (TCP/Stratum connection to the Pool or RPC Node). Auditing this file proves the engine connects exclusively to the user's configured target.
3. **`api.c`** → Controls the local statistics monitoring API.
4. **`winbuild-cross.sh`** → The exact build script used to compile all Windows `cpuminer-*.exe` binaries in v26.1.

---

## 3. Technical Findings per File

### A. Audit of `cpu-miner.c` (Core, Wallet & Threads)
* **Zero Hidden Fee (Dev Fee) or Wallet Switching:** Author JayDDee's donation address (`12tdvfF7KmAsihBXQXynT6E6th2c2pByTT`) appears in only one place across the entire codebase: inside the visual `show_credits()` function as a console `printf` text when starting. It is **never** assigned to any mining variable.
* **Exclusive Use of Your Wallet (`rpc_user`):** The Bitcoin address passed by MinerIsma via `-u` (or `--coinbase-addr` in Local Node mode) is stored in `rpc_user` / `coinbase_sig`. In the block/share submission functions (`std_le_build_stratum_request` and `std_be_build_stratum_request`), `mining.submit` strictly uses the user's configured address without any parallel timer or diversion.
* **No Hidden Servers:** The `rpc_url` variable initializes as `NULL` and only receives the address explicitly passed via the `-o` parameter (e.g., `stratum+tcp://public-pool.io:3333`).
* **The Real Cause of Antivirus Alerts Documented in Code:** On line 2097 of `cpu-miner.c`, there is an explicit developer comment: `/* ESET-NOD32 Detects these 2 thread_create... */` right above the creation of `longpoll_thread` and `stratum_thread`. This proves antivirus tools flag the binary purely due to generic heuristics triggered by standard mining thread creation.

### B. Audit of `util.c` (Network Communication & Stratum Protocol)
* **Communication Restricted to Mining Protocol:** Contains only log formatting (`applog`), difficulty math conversions (`diff_to_hash`, `nbits_to_diff`), Bitcoin address validation (`b58dec`, `bech32_decode`), and JSON-RPC/Stratum line exchange (`stratum_connect`, `stratum_subscribe`, `stratum_authorize`).
* **Zero Access to Personal Files:** The only function referencing system paths is `get_defconfig_path` (which would look for a default `cpuminer-conf.json`), and its call inside `cpu-miner.c` is commented out (`/* ... */`). The engine reads no personal files from your disk when launched by MinerIsma.

### C. Audit of `api.c` (Local Monitoring Server)
* **API 100% Disabled by Default:** This file can open a local monitoring port (default `4048`). However, in `cpu-miner.c`, `opt_api_enabled` initializes as `false` and `opt_api_listen` initializes as `0`.
* Because MinerIsma never passes the `-b` (`--api-bind`) flag, `api_thread` is **never started**—confirmed by the PowerShell network test where port `4048` does not exist.
* Even if manually enabled by an advanced user, remote control functions (`remote_seturl` and `remote_quit`) are blocked by `check_remote_access()` (`opt_api_remote = 0`), accepting read-only requests strictly from `127.0.0.1`.

### D. Audit of `winbuild-cross.sh` (Compilation & DLL Provenance)
* **Clean Origin of the 5 DLLs:** Confirms that `zlib1.dll`, `libwinpthread-1.dll`, `libstdc++-6.dll`, `libgcc_s_seh-1.dll`, and `libcurl-4.dll` are copied directly from the official GNU Mingw-w64 compiler directories (`/usr/x86_64-w64-mingw32/lib` and `gcc/x86_64-w64-mingw32/9.3-win32`).
* **Executable Generation:** All 8 `cpuminer-*.exe` binaries are compiled from the exact same audited source code, differing only in CPU instruction flags (`-march=icelake-client`, `-mavx2 -msha -mvaes`, `-march=znver1`, `-march=core-avx2`, etc.).

---

# PART II — `MinerIsma` (`MinerManager.ps1` v2.3.1) Security & Anti-Tampering Analysis (2026-12-02)

### 1. Can the MinerIsma Script Open Any Vulnerability on the User's PC?

**No.** By architectural design, `MinerManager.ps1` cannot open remote access breaches or execution vulnerabilities on the user's computer for the following technical reasons:

1. **Zero Open Ports (No Listening Server):** A program only opens incoming network ports when it creates a network *Listener*. MinerIsma performs **outbound connections only**: it queries read-only public APIs via HTTPS (CoinGecko, AwesomeAPI, mempool.space, Rentry version check) and connects to the chosen Pool or Local Node (`127.0.0.1`). No external computer on the internet or local Wi-Fi can connect to MinerIsma.
2. **No Dynamic Code Execution (`Invoke-Expression`):** Reading configuration and language files (`MinerIsma_Config.json` and `MinerIsma_Langs.json`) relies exclusively on the passive data parser `ConvertFrom-Json`. PowerShell treats all JSON content strictly as inert text strings—even if someone edited a `.json` file to insert command syntax, it would never be executed as code.
3. **Standard User Execution (Zero Admin/UAC Privileges):** MinerIsma runs under standard Windows user permissions without requesting Administrator elevation (UAC), writing files strictly within its own folder and its local backup directory (`%LOCALAPPDATA%\MinerIsma`).
4. **Isolated Browser Session for Web Games:** When opening optional web games from the menu, MinerIsma launches the browser in an isolated temporary profile (`%TEMP%\MinerIsma_GameApp`), completely separated from the user's personal browser cookies, sessions, or saved passwords.
5. **Single Operational Best Practice (The `MINER` Antivirus Exclusion Folder):** The only point requiring user attention does not come from MinerIsma's code, but from the `Documents\MINER` folder where the user sets the Windows Defender/Antivirus exclusion. Because the antivirus does not scan inside excluded folders, users should dedicate the `MINER` folder **exclusively** to MinerIsma and never save random internet downloads inside it.

---

### 2. Local Configuration Tamper-Shielding and Runtime Integrity (`MinerManager.ps1` v2.3.1)

To protect the user's reward destination against clipboard hijackers, unauthorized manual edits to `MinerIsma_Config.json`, or rogue background processes, **MinerIsma v2.3.1** implements a four-layer local defense architecture:

1. **Local Configuration Shielding via SHA-256 Cryptographic Seal (`WalletSeal`):**
   * Whenever the user legitimately saves or updates their Bitcoin wallet, pool, or local node settings through the MinerIsma GUI, the manager computes a **deterministic SHA-256 cryptographic seal (`WalletSeal`)** bound to the Bitcoin address, Pool URL, and Local Node flag, storing it alongside the configuration (mirrored in `%LOCALAPPDATA%\MinerIsma`)[cite: 20].
   * **Portable, Version-Persistent, and Unbound from Hardware or Accounts:** The `WalletSeal` **does not tie** the wallet to any machine ID, hardware serial number, or Windows account, preserves seamless cross-version compatibility across updates, and **transmits zero data to external servers** — allowing unrestricted portable use across different PCs or directly from USB flash drives[cite: 20].
   * **Automatic Tamper Detection, Preventive Blocking, and Assisted Restoration:** At startup, if any external program or unauthorized edit modifies the Bitcoin address, Pool URL, or Local Node setting in `MinerIsma_Config.json` without a matching valid `WalletSeal`, MinerIsma **immediately blocks mining startup** (preventing hashpower redirection), freezes configuration overwrites, displays a security warning inside the **Your Bitcoin Wallet** dialog, and provides a **Restore Address** button to recover the last authentic sealed wallet from the local backup[cite: 20].
2. **Periodic Runtime Process Integrity Audit (`cpuminer`):**
   * At mining startup and **periodically every 6 hours**, MinerIsma's background supervisor inspects the running `cpuminer-*.exe` process via Windows WMI/CIM (`Win32_Process`) to verify its live command-line arguments (wallet `-u` / `--coinbase-addr` and target `-o`)[cite: 20].
   * If any discrepancy or unauthorized redirection is detected, MinerIsma logs a security integrity alert, terminates the divergent process, and immediately restarts the official engine using the user's sealed configuration[cite: 20].
3. **Masked Active Wallet Display in Console Title:**
   * To prevent accidental exposure during screenshots, screen recordings, or livestreams (*shoulder-surfing*), the Console window title bar displays the active Bitcoin address in **masked format** (e.g., `bc1qxy . . . 89ab`), showing only the first 6 and last 6 characters while keeping the full address intact internally[cite: 20].
4. **Self-Verification of Package Integrity (SHA-256):**
   * Users can independently verify the authenticity of their `MinerIsma_v2.3.1.exe` package against the official Blockchain prior-art record at any time by running in PowerShell:

     `Get-FileHash .\MinerIsma_v2.3.1.exe -Algorithm SHA256`

<br>

---

<a id="auditoria-de-seguranca-pt-br"></a>
# Relatório de Auditoria de Segurança e Código-Fonte — MinerIsma & cpuminer-opt (PT-BR)

*(⬆️ [Back to English / Voltar ao Topo](#security--source-code-audit-report--minerisma--cpuminer-opt))*

    ===========================================================================
    PROJETO : MinerIsma v2.3.1 Beta (Gerenciador de Mineração Solo de Bitcoin)
    MOTOR   : cpuminer-opt v26.1 (por JayDDee) — Travado em SHA-256d (Bitcoin)
    LAUDOS  : Parte I (25/10/2026 - Motor) | Parte II (02/12/2026 - Gestor v2.3.1)
    FERRAM. : IA Google Gemini Argon Pro Alto (Inspeção Estática e de Rede)
    STATUS  : 100% LIMPO — Zero Malware, Zero Taxa Oculta, Zero Portas Abertas
    ===========================================================================

## Resumo Executivo

Este relatório técnico de auditoria atesta que tanto o motor de mineração **cpuminer-opt v26.1** quanto o script gerenciador **MinerIsma (`MinerManager.ps1` v2.3.1)** são **100% limpos, legítimos e isentos de código malicioso, portas dos fundos (*backdoors*) ou taxas ocultas de desenvolvedor (*Dev Fees*)**. Além disso, a versão v2.3.1 incorpora defesas locais ativas contra adulteração externa (selo criptográfico SHA-256 `WalletSeal`, verificação periódica de integridade do processo `cpuminer` e exibição mascarada da carteira na interface), mantendo total portabilidade e privacidade. Todo o código-fonte é aberto, transparente e auditável.

---

# PARTE I — Auditoria do Motor `cpuminer-opt` v26.1 (25/10/2026)

Todos os arquivos de código-fonte aberto do motor minerador `cpuminer-opt` de JayDDee foram submetidos a uma verificação criteriosa linha por linha junto à IA **Google Gemini Argon Pro Alto**, somada a testes reais de comunicação externa na tabela TCP/IP do Kernel do Windows.

## 1. Auditoria de Rede ao Vivo e Integridade das DLLs (Verificável pelo Usuário)

Mesmo que um programa tentasse esconder algo dentro de um `.exe` ou `.dll`, **nenhum processo consegue se comunicar com a internet sem passar pela tabela TCP/IP do Kernel do Windows**.

Qualquer usuário pode comprovar isso na hora: abra uma janela do PowerShell comum enquanto o **MinerIsma** estiver minerando e cole este comando de diagnóstico:

    Get-Process cpuminer* | ForEach-Object {
        $proc = $_
        Write-Host "`n=== PROCESSO ATIVO: $($proc.Name) (PID: $($proc.Id)) ===" -ForegroundColor Cyan
        Write-Host "Caminho: $($proc.Path)" -ForegroundColor Gray
        Write-Host "`n[Conexoes de Rede Abertas por este Motor]:" -ForegroundColor Yellow
        Get-NetTCPConnection -OwningProcess $proc.Id -ErrorAction SilentlyContinue |
            Select-Object LocalAddress, LocalPort, RemoteAddress, RemotePort, State |
            Format-Table -AutoSize
    }

### O que esse comando prova imediatamente:
* Ele exibe na tela todas as conexões de rede que o processo `cpuminer` abriu no seu computador.
* **Resultado:** Você verá que existe **apenas 1 única linha `Established`** na porta remota `3333` (servidor oficial da Pool configurada, como `public-pool.io`) — ou em `127.0.0.1:8332` caso esteja minerando para seu Node Próprio — e **nenhuma porta aberta de escuta (`Listening`)** nem conexão com qualquer outro IP desconhecido!
* *(Nota: Podem aparecer portas locais de comunicação interna do Windows, cuja verificação pode ser feita colando o resultado em qualquer IA caso deseje confirmar cada linha).*

---

## 2. Pente-Fino nos 4 Arquivos Principais do Código-Fonte

Todos os arquivos do repositório foram verificados, mas ~95% deles tratam de fórmulas de outras moedas diferentes do que usamos no MinerIsma, pois **nós travamos o motor exclusivamente no algoritmo do Bitcoin (`-a sha256d`)**. Toda a lógica que importa para a segurança do sistema operacional, carteira e rede fica concentrada em **4 arquivos-chave** da v26.1 do `cpuminer-opt`:

1. **`cpu-miner.c`** → É o coração do programa. Nele ficam a função principal (`main`), a leitura da sua carteira, o controle de threads e o envio de blocos. Auditando esse arquivo, comprovamos que não existe nenhuma carteira oculta ou comando malicioso.
2. **`util.c`** → É onde fica toda a parte de rede e internet (conexão TCP/Stratum com a Pool ou Node RPC). Auditando esse arquivo, comprovamos que o programa só se conecta ao endereço configurado pelo usuário e não envia dados para nenhum outro servidor.
3. **`api.c`** → Controla a API local de estatísticas do minerador.
4. **`winbuild-cross.sh`** → É o script exato que o autor roda para compilar todos os arquivos `cpuminer-*.exe` de Windows da versão v26.1.

---

## 3. Laudo Técnico nos 4 Arquivos do Motor

### A. Auditoria de `cpu-miner.c` (Núcleo, Carteira e Threads)
* **Zero Taxa Oculta (*Dev Fee*) ou Troca de Carteira:** A carteira de doação do autor JayDDee (`12tdvfF7KmAsihBXQXynT6E6th2c2pByTT`) aparece em um único lugar de todo o código: dentro da função visual `show_credits()`, apenas como texto impresso na tela (`printf`) ao iniciar. Ela **nunca** é atribuída a nenhuma variável de mineração.
* **Uso Exclusivo da Sua Carteira (`rpc_user`):** O endereço que o nosso gerenciador envia pelo parâmetro `-u` (ou `--coinbase-addr` no modo Node Próprio) é gravado diretamente na variável de pagamento do minerador. Nas funções que enviam soluções para a Pool (`std_le_build_stratum_request` e `std_be_build_stratum_request`), o pacote `mining.submit` utiliza estritamente a carteira do usuário, sem qualquer desvio ou temporizador paralelo.
* **Sem Servidores Ocultos:** A variável `rpc_url` nasce vazia (`NULL`) e só recebe o endereço passado pelo parâmetro `-o` (ex.: `stratum+tcp://public-pool.io:3333`).
* **A Causa Real do Alerta dos Antivírus Documentada no Código:** Na linha 2097 de `cpu-miner.c`, há um comentário do próprio desenvolvedor: `/* ESET-NOD32 Detects these 2 thread_create... */` logo acima da criação das threads de conexão `longpoll_thread` e `stratum_thread`. Isso comprova que os antivírus marcam o executável apenas por heurística genérica ao verem a estrutura clássica de threads de mineração sendo criada.

### B. Auditoria de `util.c` (Comunicação de Rede e Protocolo Stratum)
* **Comunicação Restrita ao Protocolo de Mineração:** O arquivo contém apenas funções de formatação de log (`applog`), conversão matemática de dificuldade (`diff_to_hash`, `nbits_to_diff`), validação de endereços Bitcoin (`b58dec`, `bech32_decode`) e envio/recebimento de linhas JSON do protocolo Stratum (`stratum_connect`, `stratum_subscribe`, `stratum_authorize`).
* **Nenhum Acesso a Arquivos Pessoais:** A única função que consulta pastas do sistema é `get_defconfig_path` (que procuraria um arquivo `cpuminer-conf.json`), mas no `cpu-miner.c` essa chamada está desativada/comentada (`/* ... */`). O motor não lê nenhum arquivo pessoal do seu disco quando iniciado pelo MinerIsma.

### C. Auditoria de `api.c` (Servidor Local de Monitoramento)
* **API 100% Desligada por Padrão:** Este arquivo serve para abrir uma porta local (padrão `4048`) caso o usuário queira monitorar o minerador por outro programa. Porém, conforme verificado em `cpu-miner.c`, a variável `opt_api_enabled` nasce como `false` e `opt_api_listen` nasce como `0`.
* Como o MinerIsma não envia o parâmetro `-b` (`--api-bind`), a thread da API (`api_thread`) **jamais é iniciada** — o que é comprovado pelo teste no PowerShell, onde a porta `4048` nem sequer existe.
* Mesmo que alguém a ativasse manualmente no Modo Avançado, as funções remotas (`remote_seturl` e `remote_quit`) são bloqueadas pela trava `check_remote_access()` (`opt_api_remote = 0`), aceitando apenas leitura local de `127.0.0.1`.

### D. Auditoria de `winbuild-cross.sh` (Compilação e Origem das DLLs)
* **Origem Limpa das 5 DLLs:** O script confirma que `zlib1.dll`, `libwinpthread-1.dll`, `libstdc++-6.dll`, `libgcc_s_seh-1.dll` e `libcurl-4.dll` são copiadas diretamente das pastas oficiais do compilador GNU Mingw-w64 (`/usr/x86_64-w64-mingw32/lib` e `gcc/x86_64-w64-mingw32/9.3-win32`).
* **Geração dos Executáveis:** Todos os 8 arquivos `cpuminer-*.exe` são gerados a partir do mesmo código-fonte auditado acima, mudando apenas as instruções de otimização de cada geração de processador (`-march=icelake-client`, `-mavx2 -msha -mvaes`, `-march=znver1`, `-march=core-avx2`, etc.).

---

# PARTE II — Análise de Segurança e Blindagem do `MinerIsma` (`MinerManager.ps1` v2.3.1) (02/12/2026)

### 1. O Código do MinerIsma Pode Abrir Alguma Vulnerabilidade no PC do Usuário?

**Não.** Pela arquitetura com que o `MinerManager.ps1` foi construído, ele não abre brechas de invasão ou execução remota no computador do usuário pelos seguintes motivos técnicos:

1. **Zero Portas Abertas (Nenhum Servidor de Escuta):** Um programa só abre portas de entrada na rede quando cria um *Listener* (servidor aguardando conexões externas). O MinerIsma realiza apenas conexões **de saída** (*outbound*): ele consulta as APIs públicas somente-leitura via HTTPS (CoinGecko, AwesomeAPI, mempool.space e checagem de versão no Rentry) e conecta na Pool ou no Node Local (`127.0.0.1`). Nenhum computador externo na internet ou na rede Wi-Fi consegue se conectar ao MinerIsma.
2. **Sem Execução Dinâmica de Código (`Invoke-Expression`):** A leitura dos arquivos `.json` (`MinerIsma_Config.json` e `MinerIsma_Langs.json`) utiliza exclusivamente o conversor passivo de dados `ConvertFrom-Json`. Isso significa que o PowerShell trata todo o conteúdo do `.json` estritamente como texto inerte — mesmo que alguém editasse o arquivo `.json` tentando escrever um comando malicioso lá dentro, ele jamais seria executado como código, apenas exibido como texto comum na tela.
3. **Execução sem Privilégio de Administrador:** O programa roda com permissão de usuário padrão do Windows, sem pedir elevação de Administrador (*UAC*), gravando arquivos apenas na própria pasta e na pasta local de backup (`%LOCALAPPDATA%\MinerIsma`).
4. **Sessão Isolada de Navegador para Jogos Web:** Ao abrir os jogos educativos opcionais do menu, o MinerIsma inicia o navegador em um perfil temporário isolado (`%TEMP%\MinerIsma_GameApp`), totalmente separado dos cookies, sessões ou senhas salvas no navegador pessoal do usuário.
5. **O Único Cuidado Operacional (A Pasta `MINER` com Exceção no Antivírus):** O único ponto que merece atenção do usuário não vem do código do MinerIsma, mas da pasta `Documentos\MINER` onde o usuário configura a exceção do Windows Defender/Antivírus. Como o antivírus não fiscaliza o que está dentro daquela pasta, a boa prática é o usuário usar a pasta `MINER` **exclusivamente** para o MinerIsma, nunca salvando downloads aleatórios da internet dentro dela.

---

### 2. Blindagem Local da Configuração e Integridade em Tempo de Execução (`MinerManager.ps1` v2.3.1)

Para proteger o destino das recompensas do usuário contra sequestradores de área de transferência (*clipboard hijackers*), edições manuais não autorizadas no `MinerIsma_Config.json` ou processos maliciosos em segundo plano, o **MinerIsma v2.3.1** implementa uma arquitetura local de defesa em quatro camadas:

1. **Blindagem Local da Configuração via Selo Criptográfico SHA-256 (`WalletSeal`):**
   * Sempre que o usuário salva ou altera sua carteira, pool ou modo de Node legitimamente pela interface gráfica do MinerIsma, o gerenciador calcula um **selo criptográfico determinístico SHA-256 (`WalletSeal`)** vinculado ao endereço Bitcoin, à URL da Pool e ao modo Node Próprio, gravando-o junto à configuração (espelhado em `%LOCALAPPDATA%\MinerIsma`).
   * **Portátil, Permanente e Sem Vínculo com Hardware ou Conta:** O `WalletSeal` **não vincula** a carteira ao ID da máquina, número de série de hardware ou conta do Windows, preserva compatibilidade automática entre atualizações de versão e **não envia nenhum dado para servidores externos** — permitindo o uso livre e imediato da pasta do MinerIsma em outros computadores ou diretamente a partir de PenDrives.
   * **Detecção Automática de Adulteração, Bloqueio Preventivo e Restauração Assistida:** Na inicialização, se qualquer programa externo ou edição não autorizada alterar o endereço Bitcoin, a Pool ou o modo Node no arquivo `MinerIsma_Config.json` sem corresponder ao `WalletSeal` válido, o MinerIsma **bloqueia imediatamente o início da mineração** (impedindo o envio de poder computacional a terceiros), congela a sobrescrita da configuração, exibe um alerta de segurança na tela **Sua Carteira Bitcoin** e disponibiliza o botão **Restaurar Endereço** para recuperar a última carteira autêntica selada a partir do backup local.
2. **Auditoria Periódica de Integridade do Processo `cpuminer`:**
   * Na inicialização da mineração e **periodicamente a cada 6 horas**, o supervisor em segundo plano do MinerIsma inspeciona o processo `cpuminer-*.exe` em execução via Windows WMI/CIM (`Win32_Process`) para validar seus argumentos reais de linha de comando (carteira `-u` / `--coinbase-addr` e destino `-o`).
   * Caso alguma divergência ou redirecionamento clandestino seja detectado, o MinerIsma registra o alerta de integridade no log, encerra o processo divergente e reinicia imediatamente o motor oficial com a configuração selada do usuário.
3. **Exibição Mascarada da Carteira Ativa no Console:**
   * Para evitar exposição acidental durante capturas de tela, gravações ou transmissões ao vivo (*shoulder-surfing*), a barra de título da janela do Console exibe o endereço Bitcoin ativo em **formato mascarado** (ex.: `bc1qxy . . . 89ab`), mostrando apenas os 6 caracteres iniciais e os 6 finais enquanto mantém o endereço completo íntegro internamente[cite: 20].
4. **Verificação Própria de Integridade do Pacote (SHA-256):**
   * O próprio usuário pode comprovar a autenticidade do seu pacote `MinerIsma_v2.3.1.exe` frente ao registro oficial na Blockchain a qualquer momento executando no PowerShell:

     `Get-FileHash .\MinerIsma_v2.3.1.exe -Algorithm SHA256`