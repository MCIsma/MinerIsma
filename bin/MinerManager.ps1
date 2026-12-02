# ===============================================================================
# MinerIsma v2.3.1 Beta - MinerManager.ps1 - Gerenciador Miner Solo BTC Tray Icon
# ===============================================================================
#  PROOF OF EXISTENCE / PRIOR ART RECORD / INTELLECTUAL PROPERTY REGISTRATION
# -------------------------------------------------------------------------------
# Registered Previous Version : MinerIsma_v2.2.0.exe
# Consolidated File Hex Hash  : (0x)35AD052448BEA5CFA23609F84C156ED79A79ADAAD8BCA20CB2B5C387DC323E8E
# Blockchain Network          : Ethereum Mainnet
# Transaction ID (polygonscan): 0x9382bd53eb59f3728d51a067a3a2b96c9733c0660bc0f74e941355b6cfd2f6bd
# Link Verificador            : https://etherscan.io/tx/0x9382bd53eb59f3728d51a067a3a2b96c9733c0660bc0f74e941355b6cfd2f6bd
# Subscriber Wallet (Author)  : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
# Copyright (c) MCIsma / 2026 : GNU General Public License v3.0 - resources\LICENSE
# Algoritmo Hash              : SHA-256 (Get-FileHash) | Timestamp: 2026-11-16 19:41 UTC-03
# Historico detalhado disponivel em: resources\RELEASE_NOTES.md
# ===============================================================================

[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12

# ================================================================
#  1. CONFIGURACOES ESSENCIAIS E PADROES DE FABRICA
# ================================================================
$global:Wallet               = "minha_carteira.WORKER"   # <<< TROQUE pela sua Carteira e Trabalhador
$global:DefaultPoolUrl       = "stratum+tcp://public-pool.io:3333"
$global:DefaultExtraArgs     = "--cpu-priority=1"
$global:DefaultNodeRpcUrl    = "http://127.0.0.1:8332"
$global:DefaultNodeRpcAuth   = "user:senha123"

$global:PoolUrl              = $global:DefaultPoolUrl
$global:ExtraArgs            = $global:DefaultExtraArgs
$global:UseLocalNode         = $false
$global:NodeRpcUrl           = $global:DefaultNodeRpcUrl
$global:NodeRpcAuth          = $global:DefaultNodeRpcAuth
$global:UseHardMode          = $false
$global:SavedHardExtraArgs   = ""

$global:MinerExeName         = "cpuminer-avx2-sha.exe"
$global:LauncherFileName     = "START_MinerIsma.exe"
$global:TutorialFileName     = "Tutorial.html"
$global:CustomIconFileName   = "iconeMinerIsmaFull4b.ico"
$global:DonateQrFileName     = "QRcode-LNURL-BTC_On-EVM-1800x580_450dpi.png"
$global:LangPacksFileName    = "MinerIsma_Langs.json"
$global:CpuTempDirName       = "temperature"

$global:SoundFileKMS         = "alerta_de_bloco-KMS.mp3"
$global:SoundFileSenna       = "alerta_de_bloco-Senna.mp3"
$global:SoundFileMforN       = "alerta_de_bloco-MforN.mp3"
$global:SoundFileCoins       = "alerta_de_bloco-Coins.mp3"
$global:SoundFileName        = $global:SoundFileKMS
$global:SfxDonateRing        = "Apoie_sanic-collect-ring.mp3"
$global:SfxShareHarpsichord  = "Compartilhar_freesound-winharpsichord.mp3"
$global:SfxCelebrateMario    = "Comemorar_Super_Mario_Victory.mp3"

$global:DefaultStartupDelay  = 5
$global:StartupDelaySeconds  = $global:DefaultStartupDelay
$global:TtfWarmupSeconds     = 60

# --- Enderecos Oficiais de Doacao e Links de Sistema / Fallback ---
$global:DonateAddrLightning  = "lnurl1dp68gurn8ghj7mnpd4jhxtnrda5kummn9e5k7tmvde6hymrs9a5hxmtp2alrwl"
$global:DonateAddrBtcOnChain = "bc1qy2wuwjz0c5hcw4r835erf9w7kjz9kmzprvgd7m"
$global:DonateAddrEvm        = "0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015"

$global:VersionCheckUrl      = "https://rentry.co/MinerIsma-V"
$global:BtcPriceUrl          = "https://api.coingecko.com/api/v3/simple/price?ids=bitcoin&vs_currencies=usd,brl,eur"
$global:FiatPriceUrl         = "https://economia.awesomeapi.com.br/last/USD-BRL,USD-EUR"
$global:UrlPoolDashboard     = "https://web.public-pool.io/#/app/"
$global:UrlDriveUpdates      = "https://drive.proton.me/urls/WF022MG27W#YknkVYHMQO4w"
$global:UrlMegaUpdates       = "https://mega.nz/folder/1pEAyJRB#ZsvFzL9K-00y0iPqmwc8mQ"
$global:UrlTutorial          = "https://github.com/MCIsma/MinerIsma"
$global:UrlBlueWallet        = "https://bluewallet.io/"
$global:UrlCoinGecko         = "https://www.coingecko.com/pt-br"
$global:UrlCalcConverter     = "https://coinmarketcap.com/pt-br/converter"
$global:UrlAffinityCalc      = "https://bitsum.com/tools/cpu-affinity-calculator"
$global:UrlFeedbackForm      = "https://docs.google.com/forms/d/e/1FAIpQLSe43fnq_EONpBqmIk37Shyf3j1WiWqDaPfECperMae3x2Purg/viewform?usp=publish-editor"
$global:UrlCoreTempZip       = "https://www.alcpu.com/CoreTemp/CoreTemp64.zip"
$global:UrlCoreTempSite      = "https://www.alcpu.com/CoreTemp"

$global:UrlHalving1          = "https://boletimbitcoin.com/halving-bitcoin/"
$global:UrlHalving2          = "https://br.investing.com/academy/crypto/halving-bitcoin/"
$global:UrlHalving3          = "https://bitcoin-org.translate.goog/en/halving?_x_tr_sl=en&_x_tr_tl=pt&_x_tr_hl=pt&_x_tr_pto=sge"
$global:UrlLightningInfo1    = "https://kriptobr.com/lightning-network-o-que-e-e-como-usar-bitcoin-no-dia-a-dia"
$global:UrlLightningInfo2    = "https://blog.areabitcoin.com.br/lightning-network"

# Limite de dias elegiveis para TTF (Fixado em 300 dias para 8, 10 ou mais Threads)
$global:TtfThresholds        = @{ 10 = 300; 8 = 300; 7 = 330; 6 = 365; 5 = 547; 4 = 730; 3 = 912; 2 = 1095; 1 = 1277 }

# ================================================================
#  2. INTELIGENCIA DE PERFIS DINAMICOS (Baseado na CPU)
# ================================================================
try {
    $global:LogicalCores = (Get-CimInstance Win32_ComputerSystem | Select-Object -First 1).NumberOfLogicalProcessors
} catch {
    $global:LogicalCores = 12
}

$arrSym = [string][char]0x2192
if ($global:LogicalCores -ge 24) {
    $global:PowerHeaderTitle = "Power  |  CPU 24+ Threads"
    $global:ThreadProfiles   = [ordered]@{ 10 = "0x555550"; 8 = "0x155540"; 6 = "0x155400"; 5 = "0x155000"; 4 = "0x154000"; 3 = "0x150000" }
    $global:ThreadLabels     = @{
        10 = "~48% $arrSym" + "10....!.!.!.!.!.!.!.!.!.!."
        8  = "~38% $arrSym 8......!.!.!.!.!.!.!.!..."
        6  = "~28% $arrSym 6..........!.!.!.!.!.!..."
        5  = "~24% $arrSym 5............!.!.!.!.!..."
        4  = "~20% $arrSym 4..............!.!.!.!..."
        3  = "~15% $arrSym 3................!.!.!..."
    }
} elseif ($global:LogicalCores -ge 16) {
    $global:PowerHeaderTitle = "Power | CPU 16+ Threads"
    $global:ThreadProfiles   = [ordered]@{ 7 = "0x5554"; 6 = "0x5550"; 5 = "0x5540"; 4 = "0x1540"; 3 = "0x1500"; 2 = "0x1400" }
    $global:ThreadLabels     = @{
        7 = "~50% $arrSym 7 ..!.!.!.!.!.!.!."
        6 = "~42% $arrSym 6 ....!.!.!.!.!.!."
        5 = "~36% $arrSym 5 ......!.!.!.!.!."
        4 = "~28% $arrSym 4 ......!.!.!.!..."
        3 = "~22% $arrSym 3 ........!.!.!..."
        2 = "~15% $arrSym 2 ..........!.!..."
    }
} elseif ($global:LogicalCores -ge 12) {
    $global:PowerHeaderTitle = "Power | CPU 12 Threads"
    $global:ThreadProfiles   = [ordered]@{ 5 = "0x554"; 4 = "0x550"; 3 = "0x150"; 2 = "0x50"; 1 = "0x010" }
    $global:ThreadLabels     = @{
        5 = "~46% $arrSym 5  ..!.!.!.!.!."
        4 = "~38% $arrSym 4  ....!.!.!.!."
        3 = "~28% $arrSym 3  ....!.!.!..."
        2 = "~20% $arrSym 2  ....!.!....."
        1 = "~10% $arrSym 1  ....!......."
    }
} else {
    $global:PowerHeaderTitle = "Power | CPU 10-Threads"
    $global:ThreadProfiles   = [ordered]@{ 4 = "0x154"; 3 = "0x54"; 2 = "0x50"; 1 = "0x010" }
    $global:ThreadLabels     = @{
        4 = "~45% $arrSym  4  ..!.!.!.!."
        3 = "~35% $arrSym  3  ..!.!.!..."
        2 = "~22% $arrSym  2  ....!.!..."
        1 = "~12% $arrSym  1  ....!....."
    }
}
$global:MaxProfileThreads = [int](($global:ThreadProfiles.Keys | Measure-Object -Maximum).Maximum)

# ================================================================
#  3. TABELA DE IDIOMAS UNIFICADA (Indice 0 = PT | 1 = EN | 2 = ES)
# ================================================================
$boltChar        = [string][char]0x26A1
$euroChar        = [string][char]0x20AC
$warnChar        = [string][char]0x26A0
$starChar        = [string][char]0x2605
$lblMissaoPT     = "Miss" + [char]0x00E3 + "o 1 Bitcoin"
$lblMissaoES     = "Misi" + [char]0x00F3 + "n 1 Bitcoin"
$lblRetireES     = "Jubilaci" + [char]0x00F3 + "n BTC"
$lblGpuMiner     = "GPU miner " + [char]0x2192 + " $$$"
$lblPrizeHdrPT   = "Pr" + [char]0x00EA + "mio Atual do Bloco"
$lblAvgHdrPT     = "Tempo M" + [char]0x00E9 + "dio Estimado"
$lblAvgSubPT     = "(at" + [char]0x00E9 + " um Bloco / Sorte)"
$lblHalvPT1      = "Pr" + [char]0x00F3 + "ximo Halving em "
$lblHalvES1      = "Pr" + [char]0x00F3 + "ximo Halving en "
$lblAreaPT       = "Link de download copiado para a " + [char]0x00E1 + "rea de transfer" + [char]0x00EA + "ncia!"
$lblUsefulPT     = "Links " + [char]0x00DA + "teis"
$lblUsefulES     = "Enlaces " + [char]0x00DA + "tiles"
$lblStatsMenuPT  = "Estat" + [char]0x00ED + "sticas: Sua Sorte"
$lblStatsMenuES  = "Estad" + [char]0x00ED + "sticas: Tu Suerte"
$lblBestCardPT   = "Melhor Aproxima" + [char]0x00E7 + [char]0x00E3 + "o"
$lblBestCardES   = "Mejor Aproximaci" + [char]0x00F3 + "n"
$lblSoloCardPT   = [char]0x00DA + "ltimo Bloco Minerado"
$lblSoloCardES   = [char]0x00DA + "ltimo Bloque Minado"
$lblSoloSubPT    = "(Por Minerador Solo igual a Voc" + [char]0x00EA + "!)"
$lblSoloPrizePT  = "Pr" + [char]0x00EA + "mio:"
$lblPadraoBtcPT  = "(BTC Padr" + [char]0x00E3 + "o)"
$lblPadraoBtcES  = "(BTC Est" + [char]0x00E1 + "ndar)"
$lblAddrCopiedPT = "Endere" + [char]0x00E7 + "o Copiado!"
$lblAddrCopiedES = "Direcci" + [char]0x00F3 + "n Copiada!"
$lblDonateCamPT  = "Certifique-se de que a c" + [char]0x00E2 + "mera capturou o QRcode da Rede desejada."
$lblDonateCamES  = "Aseg" + [char]0x00FA + "rate de que la c" + [char]0x00E1 + "mara captur" + [char]0x00F3 + " el QRcode de la Red deseada."
$lblLayer2Lgt    = "BTC Layer2:" + $boltChar + "Lightning"

$global:Language = "PT"
$global:LangTable = @{
    BtcUpdating       = @("itcoin agora: Atualizando...", "itcoin now: Updating...", "itcoin ahora: Actualizando...")
    BtcNowPrefix      = @("itcoin agora: US$ ", "itcoin now: US$ ", "itcoin ahora: US$ ")
    UsdUpdating       = @("Dolar agora: Atualizando...", "Dollar now: Updating...", "Dolar ahora: Actualizando...")
    UsdNowPrefix      = @("Dolar agora: R$", "Dollar now: $euroChar", "Dolar ahora: $euroChar")
    BtcLinks          = @("itcoin Links", "itcoin Links", "itcoin Links")
    MenuChannels      = @("Canais Cripto", "Crypto Channels", "Canales Cripto")
    MenuPortals       = @("Portais Cripto", "Crypto Portals", "Portales Cripto")
    UsefulLinksHdr    = @($lblUsefulPT, "Useful Links", $lblUsefulES)
    InspiringLinksHdr = @("Links Inspiradores", "Inspiring Links", "Enlaces Inspiradores")
    TradersHdr        = @("Cripto Traders", "Crypto Traders", "Cripto Traders")
    GameDesafios      = @("Cripto Desafios $", "Crypto Challenges $", "Desafios Cripto $")
    GameBoard         = @("TotheMoon Tabuleiro", "TotheMoon Board Game", "TotheMoon Juego de Mesa")
    MenuMinerPanel    = @("Painel do Minerador", "Miner Panel", "Panel del Minero")
    LinkPool          = @("Seu Miner na Pool", "Your Miner on Pool", "Tu Miner en la Pool")
    LinkUpdates       = @("Atualizacoes MinerIsma", "MinerIsma Updates", "Actualizaciones MinerIsma")
    LinkMempool       = @("Mempool Bitcoin", "Bitcoin Mempool", "Mempool Bitcoin")
    LinkTimeline      = @("TimeLine Bitcoin", "Bitcoin TimeLine", "TimeLine Bitcoin")
    LinkMonitor       = @("Monitor Cripto", "Crypto Monitor", "Monitor Cripto")
    LinkBlueWallet    = @("Blue Wallet", "Blue Wallet", "Blue Wallet")
    LinkHardWallet    = @("Hard Wallet", "Hard Wallet", "Hard Wallet")
    LinkP2pBtc        = @("P2P Bitcoin", "P2P Bitcoin", "P2P Bitcoin")
    LinkContaBtc      = @("Conta Bitcoin", "Bitcoin Account", "Cuenta Bitcoin")
    LinkAtomicBtc     = @("Troca Atomica BTC", "BTC Atomic Swap", "Intercambio Atomico BTC")
    LinkLearn         = @("Aprenda Bitcoin", "Learn Bitcoin", "Aprende Bitcoin")
    LinkBtcCore       = @("Bitcoin Core", "Bitcoin Core", "Bitcoin Core")
    LinkNews          = @("BitNoticias", "BitNoticias", "BitNoticias")
    LinkCoinGecko     = @("CoinGecko", "CoinGecko", "CoinGecko")
    LinkGlobalAcc     = @("Conta Global Cripto", "Crypto Global Account", "Cuenta Global Cripto")
    LinkMultiWallet   = @("Wallet Multimoedas", "Multi-coin Wallet", "Wallet Multimoneda")
    LinkAtomicSwap    = @("Troca Atomica", "Atomic Swap", "Intercambio Atomico")
    LinkRealizacao    = @("Realizacao Cripto", "Crypto Cashout", "Realizacion Cripto")
    LinkMinerEvolua   = @("Mineracao:Evolua!", "Mining:Evolve!", "Mineria:Evoluciona!")
    LinkMissao1Btc    = @($lblMissaoPT, "Mission 1 Bitcoin", $lblMissaoES)
    LinkRetireBtc     = @("Aposentadoria BTC", "BTC Retirement", $lblRetireES)
    LinkCalcCripto    = @("Calculadora Cripto", "Crypto Calculator", "Calculadora Cripto")
    LinkBtcMaps       = @("Bitcoin Maps", "Bitcoin Maps", "Bitcoin Maps")
    LinkWeb           = @("MinerIsma na web", "MinerIsma on the Web", "MinerIsma en la web")
    LinkLayer2Lgt     = @($lblLayer2Lgt, $lblLayer2Lgt, $lblLayer2Lgt)
    LinkWalletLgt     = @("Sua Wallet Lightning$boltChar", "Your Lightning Wallet$boltChar", "Tu Wallet Lightning$boltChar")
    LinkGpuMiner      = @($lblGpuMiner, $lblGpuMiner, $lblGpuMiner)
    LinkBubbles       = @("Crypto Bubbles", "Crypto Bubbles", "Crypto Bubbles")
    MsgWebSoon        = @("A pagina do MinerIsma na web sera disponibilizada em breve.", "The MinerIsma web page will be available soon.", "La pagina web de MinerIsma estara disponible pronto.")
    MenuStartup       = @("Iniciar com Windows", "Start with Windows", "Iniciar con Windows")
    DelayHeader       = @("Delay:", "Delay:", "Delay:")
    DelayDefault      = @("Padrao", "Default", "Por defecto")
    MenuWallet        = @("Sua Carteira Bitcoin", "Your Bitcoin Wallet", "Tu Billetera Bitcoin")
    MenuTestAlert     = @("Testar Alerta de Bloco", "Test Block Alert", "Probar Alerta de Bloque")
    MenuMute          = @("Mutar", "Mute", "Silenciar")
    MenuTtfStats      = @($lblStatsMenuPT, "Stats: Your Luck", $lblStatsMenuES)
    MenuDesktopIcon   = @("Criar Icone Desktop", "Create Desktop Icon", "Crear Icono Escritorio")
    MenuThreadsPc     = @("Suas Threads no Pc", "Your Threads on PC", "Tus Threads en el PC")
    MenuCpuTemp       = @("Temperatura CPU", "CPU Temperature", "Temperatura CPU")
    MenuAdvanced      = @("Avancado (PERIGO!)", "Advanced (DANGER!)", "Avanzado (PELIGRO!)")
    MenuCustomAdv     = @("Custom Avancado", "Custom Advanced", "Custom Avanzado")
    MenuSupport       = @("Apoie este Projeto", "Support this Project", "Apoya este Proyecto")
    MenuLanguage      = @("Idioma", "Language", "Idioma")
    MenuTutFeedback   = @("Tutorial e Feedback", "Tutorial & Feedback", "Tutorial y Feedback")
    MenuTutorial      = @("Tutorial MinerIsma", "MinerIsma Tutorial", "Tutorial MinerIsma")
    MenuFeedback      = @("Sugestao e Experiencia", "Suggestion & Experience", "Sugerencia y Experiencia")
    MenuShare         = @("Compartilhar MinerIsma", "Share MinerIsma", "Compartir MinerIsma")
    MenuCopyLink      = @("Copiar Link", "Copy Link", "Copiar Enlace")
    ShareCopiedShort  = @("Link copiado!", "Link copied!", "Enlace copiado!")
    ShareCopiedMsg    = @($lblAreaPT, "Download link copied to clipboard!", "Enlace de descarga copiado al portapapeles!")
    AddrCopiedShort   = @($lblAddrCopiedPT, "Address Copied!", $lblAddrCopiedES)
    DonateWinTitle    = @("Apoie o Projeto MinerIsma, Doe:", "Support the MinerIsma Project, Donate:", "Apoya el Proyecto MinerIsma, Dona:")
    DonateBtcSub      = @($lblPadraoBtcPT, "(BTC Standard)", $lblPadraoBtcES)
    DonateCamWarn     = @($lblDonateCamPT, "Make sure your camera captured the desired Network QR code.", $lblDonateCamES)
    TutorialWinTitle  = @("Tutorial", "Tutorial", "Tutorial")
    MenuShowHide      = @("Mostrar / Ocultar Miner", "Show / Hide Miner", "Mostrar / Ocultar Miner")
    MenuPause         = @("Pausar Mineracao", "Pause Mining", "Pausar Mineria")
    MenuResume        = @("Retomar Mineracao", "Resume Mining", "Reanudar Mineria")
    PauseManual       = @("Manual", "Manual", "Manual")
    Pause1h           = @("1 hora", "1 hour", "1 hora")
    Pause2h           = @("2 horas", "2 hours", "2 horas")
    Pulse2h           = @("Pulsar 2hx5", "Pulse 2hx5", "Pulsar 2hx5")
    Pulse4h           = @("Pulsar 4hx5", "Pulse 4hx5", "Pulsar 4hx5")
    MenuExit          = @("Fechar Mineracao", "Exit Mining", "Cerrar Mineria")
    TrayWaitStart     = @("Aguardando inicio...", "Waiting to start...", "Esperando inicio...")
    TrayWaitWallet    = @("AGUARDANDO CARTEIRA", "WAITING FOR WALLET", "ESPERANDO BILLETERA")
    TrayCalculating   = @("Calculando...", "Calculating...", "Calculando...")
    TrayPaused        = @("PAUSADO", "PAUSED", "PAUSADO")
    TrayPausedUntil   = @("PAUSADO (ate", "PAUSED (until", "PAUSADO (hasta")
    TrayPulsePause    = @("PAUSA (ate", "PAUSE (until", "PAUSA (hasta")
    TrayResuming      = @("Retomando...", "Resuming...", "Reanudando...")
    BalloonStart1     = @("Gerenciador na bandeja. Mineracao inicia em", "Manager in system tray. Mining starts in", "Administrador en bandeja. La mineria inicia en")
    BalloonStart2     = @("segundos.", "seconds.", "segundos.")
    BtnSave           = @("Salvar", "Save", "Guardar")
    BtnSaveImg        = @("Salvar Imagem", "Save Image", "Guardar Imagen")
    BtnResetTtf       = @("Zerar TTF", "Reset TTF", "Reiniciar TTF")
    BtnClose          = @("Fechar", "Close", "Cerrar")
    BtnCloseWin       = @("Fechar Janela", "Close Window", "Cerrar Ventana")
    BtnCreateWallet   = @("Criar Carteira", "Create Wallet", "Crear Billetera")
    BtnCelebrate      = @("Comemorar!", "Celebrate!", "Celebrar!")
    BtnSaveApply      = @("Salvar e Aplicar", "Save & Apply", "Guardar y Aplicar")
    BtnRestoreDef     = @("Restaurar Padrao", "Restore Default", "Restaurar Patron")
    BtnCancelRestore  = @("Restaurar Endereco", "Restore Address", "Restaurar Direccion")
    CfgTamperAlert    = @("Detectamos alteracao nao autorizada. Caso nao reconheca o endereco BTC, seu Pc pode estar sob ataque.", "Unauthorized change detected. If you do not recognize the BTC address, your PC may be under attack.", "Se detecto un cambio no autorizado. Si no reconoces la direccion BTC, tu PC podria estar bajo ataque.")
    CfgRestoredPref   = @("O endereco ", "The address ", "La direccion ")
    CfgRestoredSuf    = @(" foi restaurado!", " has been restored!", " fue restaurada!")
    MenuTimer         = @("Funcao Timer", "Timer Function", "Funcion Temporizador")
    TmrWinTitle       = @("Funcao Timer", "Timer Function", "Funcion Temporizador")
    TmrHeader         = @("Funcao Timer - Agendamento de Horarios e Potencia", "Timer Function - Schedule & Power Control", "Funcion Temporizador - Horarios y Potencia")
    TmrChkEnable      = @("Ativar Funcao Timer (agendamento automatico)", "Enable Timer Function (automatic scheduling)", "Activar Funcion Temporizador (programacion automatica)")
    TmrBaseLbl        = @("Faixa Base (restante do tempo / lacunas):", "Base Profile (remaining time / gaps):", "Franja Base (tiempo restante / huecos):")
    TmrHint           = @("Nome da Faixa, ex.: Comercial / Noturno / Game / Trabalho", "Range Name, e.g.: Work / Night / Gaming / Study", "Nombre de Franja, ej.: Trabajo / Noche / Juego / Estudio")
    TmrColOn          = @("On", "On", "On")
    TmrColName        = @("Faixa / Nome (Opcional)", "Range / Name (Optional)", "Franja / Nombre (Opcional)")
    TmrColFrom        = @("Das", "From", "De")
    TmrColTo          = @("Ate", "To", "A")
    TmrColAction      = @("Acao / Potencia", "Action / Power", "Accion / Potencia")
    TmrDaysLetters    = @("D,S,T,Q,Q,S,S", "S,M,T,W,T,F,S", "D,L,M,X,J,V,S")
    TmrDaysNames      = @("Dom,Seg,Ter,Qua,Qui,Sex,Sab", "Sun,Mon,Tue,Wed,Thu,Fri,Sat", "Dom,Lun,Mar,Mie,Jue,Vie,Sab")
    TmrAllDays        = @("Todos os dias", "Every day", "Todos los dias")
    TmrActPause       = @("Pausar Mineracao", "Pause Mining", "Pausar Mineria")
    TmrActHard        = @("Perfil Hard", "Hard Profile", "Perfil Hard")
    TmrPreviewLbl     = @("Somente Visualizacao (Resumo do Agendamento):", "Read-Only Preview (Schedule Summary):", "Solo Visualizacion (Resumen de Programacion):")
    TmrPreviewOff     = @("Funcao Timer DESATIVADA (a agenda abaixo fica guardada para quando reativar).", "Timer Function DISABLED (schedule below is kept saved until re-enabled).", "Funcion Temporizador DESACTIVADA (la agenda queda guardada para reactivarla).")
    TmrBaseTag        = @("Faixa Base", "Base Profile", "Franja Base")
    TmrSlotWord       = @("Faixa", "Range", "Franja")
    TmrSlotPrefix     = @("Fx", "Rg", "Fr")
    TmrOtherHours     = @("demais horarios", "other hours", "demas horarios")
    TmrErrTime        = @("Horario invalido na Faixa {0}. Use o formato 24h HH:MM (ex.: 08:00 ate 18:00).", "Invalid time in Range {0}. Use 24h HH:MM format (e.g., 08:00 to 18:00).", "Horario invalido en Franja {0}. Usa formato 24h HH:MM (ej.: 08:00 a 18:00).")
    TmrErrMinDur      = @("A Faixa {0} precisa ter duracao minima de 1 hora (60 min) para proteger a CPU contra ciclos termicos curtos.", "Range {0} must have a minimum duration of 1 hour (60 min) to protect the CPU from short thermal cycling.", "La Franja {0} debe durar al menos 1 hora (60 min) para proteger la CPU contra ciclos termicos cortos.")
    TmrErrNoDays      = @("Selecione pelo menos 1 dia da semana na Faixa {0}.", "Select at least 1 day of the week in Range {0}.", "Selecciona al menos 1 dia de la semana en la Franja {0}.")
    TmrErrOverlap     = @("Conflito de horario detectado entre a Faixa {0} e a Faixa {1}. Ajuste os horarios ou dias para que nao se sobreponham.", "Schedule conflict detected between Range {0} and Range {1}. Adjust times or days so they do not overlap.", "Conflicto de horario detectado entre Franja {0} y Franja {1}. Ajusta horarios o dias para evitar superposicion.")
    TmrErrNoHard      = @("Nenhum 'Perfil Hard' foi configurado ainda. Configure e salve um Perfil Hard no Modo Avancado primeiro, ou selecione outro perfil de potencia na lista.", "No 'Hard Profile' has been configured yet. Configure and save a Hard Profile in Advanced Mode first, or select another power profile from the list.", "Aun no hay un 'Perfil Hard' configurado. Configura y guarda un Perfil Hard en Modo Avanzado primero, o selecciona otro perfil de potencia en la lista.")
    TmrRestoreMsg     = @("Deseja restaurar a Funcao Timer para o padrao de fabrica (desativada e agenda limpa)?", "Do you want to restore Timer Function to factory defaults (disabled and cleared)?", "Deseas restaurar la Funcion Temporizador al patron de fabrica (desactivada y limpia)?")
    TmrTrayPaused     = @("Agenda em Pausa", "Schedule Paused", "Agenda en Pausa")
    TmrOffWarnTitle   = @("Funcao Timer Desmarcada", "Timer Function Unchecked", "Funcion Temporizador Desmarcada")
    TmrOffWarnMsg     = @("A caixa 'Ativar Funcao Timer (agendamento automatico)' esta desmarcada.`n`nA agenda configurada NAO sera aplicada enquanto essa opcao nao estiver marcada.`n`nO que voce deseja fazer?", "The 'Enable Timer Function (automatic scheduling)' box is unchecked.`n`nYour schedule will NOT be applied until this option is checked.`n`nWhat would you like to do?", "La casilla 'Activar Funcion Temporizador (programacion automatica)' esta desmarcada.`n`nLa agenda configurada NO se aplicara mientras esta opcion no este marcada.`n`nQue deseas hacer?")
    TmrBtnCheckApply  = @("Marcar e Aplicar", "Check & Apply", "Marcar y Aplicar")
    TmrBtnSaveOnly    = @("Apenas Salvar", "Save Only", "Solo Guardar")
    TmrBtnBack        = @("Voltar", "Back", "Volver")
    TempWinTitle      = @("Temperatura CPU (Suporte Core Temp)", "CPU Temperature (Core Temp Support)", "Temperatura CPU (Soporte Core Temp)")
    TempHeader        = @("Monitor de Temperatura da CPU (Core Temp)", "CPU Temperature Monitor (Core Temp)", "Monitor de Temperatura de CPU (Core Temp)")
    TempDesc1         = @("O MinerIsma oferece Suporte Inteligente ao Core Temp, renomado programa gratuito, portatil, leve e seguro, para exibir a temperatura da CPU na bandeja do sistema.", "MinerIsma offers Smart Support for Core Temp, a renowned free, portable, lightweight, and safe tool to display CPU temperature in the system tray.", "MinerIsma ofrece Soporte Inteligente para Core Temp, reconocido programa gratuito, portatil, ligero y seguro, para mostrar la temperatura de la CPU en la bandeja del sistema.")
    TempStep1         = @("1. Clique em 'Baixar Core Temp' para salvar o arquivo oficial (CoreTemp64.zip).", "1. Click 'Download Core Temp' to save the official file (CoreTemp64.zip).", "1. Haz clic en 'Descargar Core Temp' para guardar el archivo oficial (CoreTemp64.zip).")
    TempStep2         = @("2. Clique em 'Importar .zip Baixado', selecione o arquivo 'CoreTemp64.zip' e clique em Abrir: o MinerIsma extrai para a pasta 'temperature' e ja inicia o monitor configurado!", "2. Click 'Import Downloaded .zip', select 'CoreTemp64.zip' and click Open: MinerIsma extracts it to the 'temperature' folder and launches the configured monitor!", "2. Haz clic en 'Importar .zip Descargado', selecciona 'CoreTemp64.zip' y haz clic en Abrir: MinerIsma lo extrae a la carpeta 'temperature' e inicia el monitor configurado!")
    TempTrayTip       = @("Dica: Se a temperatura ficar oculta na seta (^) da bandeja, arraste o numero para a Barra de Tarefas para fixa-lo.", "Tip: If the temperature is hidden in the tray arrow (^), drag the number onto the Taskbar to pin it.", "Consejo: Si la temperatura queda oculta en la flecha (^) de la bandeja, arrastra el numero a la Barra de Tareas para fijarlo.")
    TempSiteLink      = @("Site oficial: alcpu.com/CoreTemp", "Official site: alcpu.com/CoreTemp", "Sitio oficial: alcpu.com/CoreTemp")
    TempBtnDownload   = @("1. Baixar Core Temp", "1. Download Core Temp", "1. Descargar Core Temp")
    TempBtnImport     = @("2. Importar .zip Baixado", "2. Import Downloaded .zip", "2. Importar .zip Descargado")
    TempNotFoundZip   = @("O arquivo selecionado nao contem o 'Core Temp.exe'. Selecione o arquivo CoreTemp64.zip oficial (ou o proprio Core Temp.exe).", "The selected file does not contain 'Core Temp.exe'. Select the official CoreTemp64.zip archive (or Core Temp.exe directly).", "El archivo seleccionado no contiene 'Core Temp.exe'. Selecciona el archivo CoreTemp64.zip oficial (o Core Temp.exe directamente).")
    TempImportErr     = @("Nao foi possivel extrair o arquivo .zip selecionado. Verifique se o download foi concluido corretamente.", "Could not extract the selected .zip file. Check if the download completed properly.", "No se pudo extraer el archivo .zip seleccionado. Verifica si la descarga termino correctamente.")
    TempImportOk      = @("Core Temp importado com sucesso para a pasta 'temperature'! Iniciando monitor de temperatura...", "Core Temp successfully imported to the 'temperature' folder! Launching temperature monitor...", "Core Temp importado con exito en la carpeta 'temperature'! Iniciando monitor de temperatura...")
    TempAlreadyRun    = @("O monitor de temperatura (Core Temp) ja esta em execucao na bandeja do sistema.", "The temperature monitor (Core Temp) is already running in the system tray.", "El monitor de temperatura (Core Temp) ya esta en ejecucion en la bandeja del sistema.")
    TempUacCanceled   = @("Execucao do Core Temp cancelada (permissao de administrador necessaria para ler sensores da CPU).", "Core Temp launch canceled (administrator permission is required to read CPU sensors).", "Ejecucion de Core Temp cancelada (se requiere permiso de administrador para leer sensores de la CPU).")
    AdvWinTitle       = @("Modo Avancado", "Advanced Mode", "Modo Avanzado")
    AdvDangerHdr      = @("$warnChar ZONA DE PERIGO - MODO AVANCADO", "$warnChar DANGER ZONE - ADVANCED MODE", "$warnChar ZONA DE PELIGRO - MODO AVANZADO")
    AdvWarn1          = @("- Atencao: Essas funcoes sao capazes de superaquecer ou desestabilizar o seu Pc!", "- Warning: These functions can overheat or destabilize your PC!", "- Atencion: Estas funciones pueden sobrecalentar o desestabilizar tu PC!")
    AdvWarn2          = @("So altere caso voce tenha certeza do que esta fazendo, e ciente de seu risco!", "Only change if you are sure of what you are doing and aware of the risk!", "Solo modifica si estas seguro de lo que haces y consciente del riesgo!")
    AdvWarn3          = @("* Mude Threads, Afinidades e Carteira somente nos menus proprios.", "* Change Threads, Affinity, and Wallet only in their respective menus.", "* Cambia Threads, Afinidad y Billetera solo en sus menus propios.")
    AdvLblPool        = @("Endereco da Pool Solo (Ex.: stratum+tcp://public-pool.io:3333):", "Solo Pool Address (e.g., stratum+tcp://public-pool.io:3333):", "Direccion de Pool Solo (Ej.: stratum+tcp://public-pool.io:3333):")
    AdvBtnPing        = @("Testar Latencia", "Test Latency", "Probar Latencia")
    AdvPingHint       = @("Clique em 'Testar Latencia' para medir a resposta da Pool/Node configurado.", "Click 'Test Latency' to measure the configured Pool/Node response.", "Haz clic en 'Probar Latencia' para medir la respuesta de la Pool/Node.")
    AdvPingTesting    = @("Testando conexao com", "Testing connection to", "Probando conexion con")
    AdvPingTier1      = @("Excelente! Ideal para mineracao Solo (<= 80ms).", "Excellent! Ideal for Solo mining (<= 80ms).", "Excelente! Ideal para mineria Solo (<= 80ms).")
    AdvPingTier2      = @("Bom! Latencia segura no padrao global (81-180ms).", "Good! Safe latency in global standard (81-180ms).", "Bueno! Latencia segura en estandar global (81-180ms).")
    AdvPingTier3      = @("Aceitavel, leve risco de atraso/stale (181-260ms).", "Acceptable, slight block delay/stale risk (181-260ms).", "Aceptable, leve riesgo de retraso/stale (181-260ms).")
    AdvPingTier4      = @("Ruim! Servidor distante ou rota lenta (> 260ms).", "Poor! Distant server or slow route (> 260ms).", "Malo! Servidor distante o ruta lenta (> 260ms).")
    AdvPingFail       = @("Sem resposta: Servidor ou porta inacessivel.", "No response: Server or port unreachable.", "Sin respuesta: Servidor o puerto inaccesible.")
    AdvNobleHdr       = @("$starChar Usuario Nobre $arrSym Node Proprio (Bitcoin Core RPC)", "$starChar Noble User $arrSym Own Node (Bitcoin Core RPC)", "$starChar Usuario Noble $arrSym Nodo Propio (Bitcoin Core RPC)")
    AdvNobleChk       = @("Habilitar Miner para Node Proprio (No Local / RPC)", "Enable Miner for Own Node (Local Node / RPC)", "Habilitar Miner para Nodo Propio (Nodo Local / RPC)")
    AdvNobleTip       = @("Dica: Ative o 'Modo Pulsar' (em Pausar Mineracao) para restaurar a memoria RAM periodicamente.", "Tip: Enable 'Pulse Mode' (in Pause Mining) to periodically restore RAM.", "Consejo: Activa el 'Modo Pulsar' (en Pausar Mineria) para restaurar la RAM periodicamente.")
    AdvLblNodeUrl     = @("Host RPC (Ex.: http://127.0.0.1:8332):", "RPC Host (e.g., http://127.0.0.1:8332):", "Host RPC (Ej.: http://127.0.0.1:8332):")
    AdvLblNodeAuth    = @("User:Senha RPC (Ex.: user:senha123):", "RPC User:Pass (e.g., user:pass123):", "User:Pass RPC (Ej.: user:clave123):")
    AdvInvalidNodeUrl = @("O Host RPC do Node deve comecar com 'http://' ou 'https://' (Ex.: http://127.0.0.1:8332).", "Node RPC Host must start with 'http://' or 'https://' (e.g., http://127.0.0.1:8332).", "El Host RPC del Nodo debe comenzar con 'http://' o 'https://' (Ej.: http://127.0.0.1:8332).")
    AdvInvalidNodeAuth= @("Insira as credenciais RPC no formato 'usuario:senha' (Ex.: user:senha123).", "Enter RPC credentials in 'user:password' format (e.g., user:senha123).", "Ingresa las credenciales RPC en formato 'usuario:contrasena' (Ej.: user:senha123).")
    AdvLblExtra       = @("Parametros Extras pertinentes ao motor cpuminer-opt:", "Extra Parameters for the cpuminer-opt engine:", "Parametros Extras pertinentes al motor cpuminer-opt:")
    AdvChkPriority    = @("Manter --cpu-priority=1", "Keep --cpu-priority=1", "Mantener --cpu-priority=1")
    AdvDuplicateArgs  = @("Foram detectados parametros duplicados de Threads (-t) ou Afinidade (--cpu-affinity) nos Parametros Extras. Deixe apenas uma definicao de cada.", "Duplicate Thread (-t) or Affinity (--cpu-affinity) flags detected in Extra Parameters. Keep only one of each.", "Se detectaron parametros duplicados de Threads (-t) o Afinidad (--cpu-affinity) en Parametros Extras. Deja solo uno de cada.")
    AdvHardHdr        = @("$boltChar Usuario Hard $arrSym Controle Manual de Threads e Afinidade", "$boltChar Hard User $arrSym Manual Threads & Affinity Control", "$boltChar Usuario Hard $arrSym Control Manual de Threads y Afinidad")
    AdvHardChk        = @('"Fritar" Meu Pc! (!PERIGO!)', '"Fry" My PC! (!DANGER!)', '"Freir" Mi PC! (!PELIGRO!)')
    AdvHardSubDefault = @("Ajuste manual '-t x --cpu-affinity 0x...' (Desbloqueia limite de Threads)", "Manual '-t x --cpu-affinity 0x...' setup (Unlocks Thread limit)", "Ajuste manual '-t x --cpu-affinity 0x...' (Desbloquea limite de Threads)")
    AdvHardSubActive  = @("Ativo: Insira '-t N' e '--cpu-affinity 0x...' acima (evite os primeiros threads e monitore temp.!)", "Active: Enter '-t N' & '--cpu-affinity 0x...' above (avoid first threads & monitor temp.!)", "Activo: Ingresa '-t N' y '--cpu-affinity 0x...' arriba (evita primeros threads y monitorea temp.!)")
    AdvBtnCalcAff     = @("Obter Afinidade Hex", "Get Hex Affinity", "Obtener Afinidad Hex")
    AdvBtnRecoverHard = @("Recuperar Perfil Hard", "Recover Hard Profile", "Recuperar Perfil Hard")
    AdvHardWarnMsg    = @("ADVERTENCIA DE RISCO EXTREMO:`n`nO modo 'Fritar Meu Pc' desbloqueia o controle manual de Threads (-t) e Afinidade (--cpu-affinity), podendo causar superaquecimento severo, travamentos e alto consumo eletrico.`n`n- Necessario inserir ao menos '-t N' no campo Parametros Extras.`n- Use '--cpu-affinity 0x...' para definir os nucleos (evite os primeiros threads).`n- E FORTEMENTE recomendado monitorar a temperatura da CPU com software dedicado!`n`nClique em OK para declarar ciencia por sua conta e risco, ou Cancelar.", "EXTREME RISK WARNING:`n`n'Fry My PC' mode unlocks manual Threads (-t) and Affinity (--cpu-affinity) control, which can cause severe overheating, system freezes, and high power consumption.`n`n- You must enter at least '-t N' in Extra Parameters.`n- Use '--cpu-affinity 0x...' to set cores (avoid the first threads).`n- Monitoring CPU temperature with dedicated software is STRONGLY recommended!`n`nClick OK to accept full responsibility at your own risk, or Cancel.", "ADVERTENCIA DE RIESGO EXTREMO:`n`nEl modo 'Freir Mi PC' desbloquea el control manual de Threads (-t) y Afinidad (--cpu-affinity), pudiendo causar sobrecalentamiento severo, bloqueos y alto consumo electrico.`n`n- Es necesario ingresar al menos '-t N' en Parametros Extras.`n- Usa '--cpu-affinity 0x...' para elegir nucleos (evita los primeros threads).`n- Se recomienda FUERTEMENTE monitorear la temperatura de la CPU con software dedicado!`n`nHaz clic en Aceptar bajo tu propio riesgo, o Cancelar.")
    AdvLblPreview     = @("Somente Visualizacao (Comando Completo):", "Read-Only Preview (Full Command):", "Solo Visualizacion (Comando Completo):")
    AdvConfirmMsg     = @("Confirmar alteracoes no Modo Avancado e reiniciar o minerador agora?", "Confirm Advanced Mode changes and restart the miner now?", "Confirmar cambios en Modo Avanzado y reiniciar el minero ahora?")
    AdvRestoreMsg     = @("Deseja restaurar a Pool, Node e Parametros Extras para o padrao de fabrica?", "Do you want to restore Pool, Node, and Extra Parameters to factory defaults?", "Deseas restaurar la Pool, Nodo y Parametros Extras al patron de fabrica?")
    AdvInvalidPool    = @("O endereco da Pool deve comecar com 'stratum+tcp://' ou 'stratum+ssl://'.", "Pool address must start with 'stratum+tcp://' or 'stratum+ssl://'.", "La direccion de la Pool debe comenzar con 'stratum+tcp://' o 'stratum+ssl://'.")
    AdvForbiddenArgs  = @("Nao insira parametros de Threads (-t), Afinidade, Pool (-o) ou Carteira (-u) nos Parametros Extras. Use os menus proprios (ou habilite o modo Usuario Hard para -t e afinidade).", "Do not insert Thread (-t), Affinity, Pool (-o), or Wallet (-u) flags in Extra Parameters. Use their own menus (or enable Hard User mode for -t and affinity).", "No ingreses parametros de Threads (-t), Afinidad, Pool (-o) o Billetera (-u) en Parametros Extras. Usa sus menus propios (o habilita el modo Usuario Hard para -t y afinidad).")
    AdvForbiddenHard  = @("No modo Usuario Hard, nao insira parametros de Pool (-o), Carteira (-u) ou Algoritmo (-a) nos Parametros Extras.", "In Hard User mode, do not insert Pool (-o), Wallet (-u), or Algorithm (-a) flags in Extra Parameters.", "En modo Usuario Hard, no ingreses parametros de Pool (-o), Billetera (-u) o Algoritmo (-a) en Parametros Extras.")
    WalletWinTitle    = @("Sua Carteira Bitcoin", "Your Bitcoin Wallet", "Tu Billetera Bitcoin")
    WalletHeader      = @("Configure endereco Bitcoin para iniciar Miner:", "Configure Bitcoin address to start Miner:", "Configura direccion Bitcoin para iniciar Miner:")
    WalletLblAddr     = @("Insira seu endereco de carteira Bitcoin (Ex.: bc1...):", "Enter your Bitcoin wallet address (e.g., bc1...):", "Ingresa tu direccion de billetera Bitcoin (Ej.: bc1...):")
    WalletLblWorker   = @("Insira seu Trabalhador (Ex.: Pc_Gamer):", "Enter your Worker name (e.g., Gaming_PC):", "Ingresa tu Trabajador (Ej.: Pc_Gamer):")
    WalletWarn1       = @("Endereco errado significa perder um possivel premio, confira!", "A wrong address means losing a possible reward, double-check!", "Una direccion erronea significa perder un posible premio, verifica!")
    WalletWarn2       = @("Para o Trabalhador, evite caracteres especiais, espacos e acentuacao", "For the Worker name, avoid special characters, spaces, and accents", "Para el Trabajador, evita caracteres especiales, espacios y acentos")
    WalletEmptyMsg    = @("Por favor, insira um endereco de carteira Bitcoin.", "Please enter a Bitcoin wallet address.", "Por favor, ingresa una direccion de billetera Bitcoin.")
    WalletInvalid1    = @("O endereco inserido nao parece ser uma carteira Bitcoin valida.", "The entered address does not look like a valid Bitcoin wallet.", "La direccion ingresada no parece ser una billetera Bitcoin valida.")
    WalletInvalid2    = @("Certifique-se de que ele comeca com '1', '3' ou 'bc1'.", "Make sure it starts with '1', '3', or 'bc1'.", "Asegurate de que comience con '1', '3' o 'bc1'.")
    TtfWaitAvg        = @("Aguardando...", "Waiting...", "Esperando...")
    TtfNoDataBox1     = @("Sem dados para estatistica.", "Not enough data for luck stats.", "Sin datos para estadisticas.")
    TtfNoDataBox2     = @("Deixe o MinerIsma rodando!", "Keep MinerIsma running!", "Deja MinerIsma corriendo!")
    TtfResetConfirm   = @("Deseja realmente zerar todo o historico de estatisticas TTF?", "Do you really want to reset all TTF statistics history?", "Realmente deseas reiniciar todo el historial de estadisticas TTF?")
    TtfWinTitle       = @("Estatisticas TTF (Estimativa do Bloco)", "TTF Statistics (Block Estimate)", "Estadisticas TTF (Estimacion de Bloque)")
    TtfPrizeHeader    = @($lblPrizeHdrPT, "Current Block Reward", "Premio Actual del Bloque")
    TtfPrizeBtc       = @("3.125 BTC", "3.125 BTC", "3.125 BTC")
    TtfPrizeUsdPref   = @("$ ~US$ ", "$ ~US$ ", "$ ~US$ ")
    TtfPrizeUsdWait   = @("$ Atualizando cotacao...", "$ Updating price...", "$ Actualizando cotizacion...")
    TtfDrawInfo       = @('"Sorteio" a cada ~10 min', '"Draw" every ~10 min', '"Sorteo" cada ~10 min')
    TtfHalving1       = @($lblHalvPT1, "Next Halving in ", $lblHalvES1)
    TtfHalving2       = @(" Blocos", " Blocks", " Bloques")
    TtfAvgHeader      = @($lblAvgHdrPT, "Estimated Average Time", "Tiempo Promedio Estimado")
    TtfAvgSub         = @($lblAvgSubPT, "(until a Block / Luck)", "(hasta un Bloque / Suerte)")
    TtfCountLbl       = @("Registros Elegiveis:", "Eligible Records:", "Registros Elegibles:")
    TtfBestLbl        = @($lblBestCardPT, "Closest Estimate", $lblBestCardES)
    TtfBestSub        = @("(Recorde de Sua Sorte)", "(Your Luck Record)", "(Record de Tu Suerte)")
    TtfSoloHeader     = @($lblSoloCardPT, "Latest Mined Block", $lblSoloCardES)
    TtfSoloSub        = @($lblSoloSubPT, "(By a Solo Miner just like You!)", "(Por un Minero Solo igual a Ti!)")
    TtfSoloBlockLbl   = @("Bloco:", "Block:", "Bloque:")
    TtfSoloPrizeLbl   = @($lblSoloPrizePT, "Reward:", "Premio:")
    TtfSoloWait       = @("Consultando rede Bitcoin...", "Querying Bitcoin network...", "Consultando red Bitcoin...")
    TtfDate           = @("Data:", "Date:", "Fecha:")
    TtfLuck           = @("Sua Sorte:", "Your Luck:", "Tu Suerte:")
    TtfPower          = @("Poder:", "Power:", "Poder:")
    AlertWinTitle     = @("SUCESSO ABSOLUTO", "ABSOLUTE SUCCESS", "EXITO ABSOLUTO")
    AlertHeader       = @("VOCE ENCONTROU UM BLOCO!!!", "YOU FOUND A BLOCK!!!", "ENCONTRASTE UN BLOQUE!!!")
    AlertBlockHeight  = @("Bloco (altura):", "Block (height):", "Bloque (altura):")
    AlertCheckWallet  = @("Confira a carteira", "Check wallet", "Verifica la billetera")
    AlertRewardInfo   = @("Seu premio em Bitcoin estara disponivel apos 100 Blocos (~24 horas).", "Your Bitcoin reward will be available after 100 Blocks (~24 hours).", "Tu premio en Bitcoin estara disponible tras 100 Bloques (~24 horas).")
    AlertLogInfo      = @("Confira o registro no Log", "Check the record in Log", "Verifica el registro en el Log")
    AlertInFolder     = @("na pasta do MinerIsma.", "in the MinerIsma folder.", "en la carpeta de MinerIsma.")
}

$global:ExtraLangPacks = @{}
$global:ExtraLangNames = [ordered]@{}

function Get-Text {
    param([string]$Key)
    if (($global:Language -notin @("PT", "EN", "ES")) -and ($null -ne $global:ExtraLangPacks) -and $global:ExtraLangPacks.ContainsKey($global:Language)) {
        $extDict = $global:ExtraLangPacks[$global:Language]
        if ($extDict.ContainsKey($Key) -and (-not [string]::IsNullOrWhiteSpace($extDict[$Key]))) {
            return [string]$extDict[$Key]
        }
    }
    $arr = $global:LangTable[$Key]
    if ($null -eq $arr) { return $Key }
    if ($arr -is [array]) {
        $idx = switch ($global:Language) { "PT" { 0 } "ES" { 2 } default { 1 } }
        $val = $arr[$idx]
        if ([string]::IsNullOrWhiteSpace($val)) { $val = $arr[1] }
        if ([string]::IsNullOrWhiteSpace($val)) { $val = $arr[0] }
        return [string]$val
    }
    return [string]$arr
}

function Get-BtcLineText {
    param([string]$Key, [string]$Suffix = "")
    $txt = Get-Text $Key
    $pref = if ($txt -match "^itcoin") { $global:BtcSym } else { "" }
    return "$pref$txt$Suffix"
}

# ================================================================
#  4. INICIALIZACAO DO SISTEMA E CAMINHOS
# ================================================================
Add-Type -AssemblyName System.Windows.Forms, System.Drawing, PresentationCore
[System.Windows.Forms.Application]::EnableVisualStyles()

$global:AppVersion          = "MinerIsma_v2.3.1 - Beta"
$global:VersionNumber       = "2.3.1"
$global:ShortVersion        = "MinerIsma v2.3.1"
$global:BtcSym              = [string][char]0x20BF
$global:BoltSym             = [string][char]0x26A1
$global:StarSym             = [string][char]0x2605
$global:BlockSym            = [string][char]0x25A0
$global:UpdateSym           = [string][char]0x27F3
$global:GlobeSym            = [char]::ConvertFromUtf32(0x1F310)
$global:UpdateAvailable     = $false
$global:LatestRemoteVersion = ""
$global:VersionCheckDone    = $false
$global:Theme               = "Dark"
$global:ColorObsidian       = [System.Drawing.Color]::FromArgb(16, 21, 28)
$global:ColorPearl          = [System.Drawing.Color]::FromArgb(244, 241, 234)
$global:ColorBronzeBorder   = [System.Drawing.Color]::FromArgb(90, 60, 24)

$global:BasePath         = $PSScriptRoot
$global:RootPath         = Split-Path -Parent $global:BasePath
$global:ResPath          = Join-Path $global:RootPath "resources"
$global:BackupDir        = Join-Path $env:LOCALAPPDATA "MinerIsma"
foreach ($dir in @($global:ResPath, $global:BackupDir)) {
    if (-not (Test-Path $dir)) { try { New-Item -ItemType Directory -Path $dir -Force | Out-Null } catch {} }
}

# Desbloqueia preventivamente todos os arquivos (.mp3, .html, .ico, .exe, .dll) contra restricoes Zone.Identifier do Windows
try { Get-ChildItem -Path $global:RootPath -Recurse -File -ErrorAction SilentlyContinue | Unblock-File -ErrorAction SilentlyContinue } catch {}

$global:MinerExe         = Join-Path $global:BasePath $global:MinerExeName
$global:LauncherPath     = Join-Path $global:RootPath $global:LauncherFileName
$global:LogFile          = Join-Path $global:RootPath "BLOCK_FOUND_LOG.txt"
$global:TtfLogFile       = Join-Path $global:ResPath "MinerIsma_TTF_LOG.txt"
$global:LegacyTtfLogFile = Join-Path $global:ResPath "TTF_BLOCO_LOG.txt"
$global:ErrorLog         = Join-Path $global:ResPath "MinerManager_ERROS.log"
$global:ConfigFile       = Join-Path $global:ResPath "MinerIsma_Config.json"
$global:TutorialFile     = Join-Path $global:ResPath $global:TutorialFileName
$global:CustomIconPath   = Join-Path $global:ResPath $global:CustomIconFileName
$global:DonateQrPath     = Join-Path $global:ResPath $global:DonateQrFileName
$global:LangPacksFile    = Join-Path $global:ResPath $global:LangPacksFileName
$global:CpuTempDir       = Join-Path $global:RootPath $global:CpuTempDirName
$global:CpuTempExe       = Join-Path $global:CpuTempDir "Core Temp.exe"

if (Test-Path -LiteralPath $global:LangPacksFile) {
    try {
        $rawLp = [System.IO.File]::ReadAllText($global:LangPacksFile, [System.Text.Encoding]::UTF8) | ConvertFrom-Json
        foreach ($langProp in $rawLp.PSObject.Properties) {
            $lCode = ([string]$langProp.Name).Trim().ToUpper()
            if (($lCode -notin @("PT", "EN", "ES")) -and (-not $lCode.StartsWith("_")) -and ($null -ne $langProp.Value)) {
                $dict = @{}
                foreach ($kProp in $langProp.Value.PSObject.Properties) {
                    $dict[[string]$kProp.Name] = [string]$kProp.Value
                }
                $global:ExtraLangPacks[$lCode] = $dict
                $global:ExtraLangNames[$lCode] = if (-not [string]::IsNullOrWhiteSpace($dict["_MenuName"])) { $dict["_MenuName"] } else { $lCode }
            }
        }
    } catch {}
}

$global:BackupConfigFile = Join-Path $global:BackupDir "MinerIsma_Config.json"
$global:BackupTtfLogFile = Join-Path $global:BackupDir "MinerIsma_TTF_LOG.txt"

try {
    if ((Test-Path -LiteralPath $global:LegacyTtfLogFile) -and (-not (Test-Path -LiteralPath $global:TtfLogFile))) {
        Move-Item -LiteralPath $global:LegacyTtfLogFile -Destination $global:TtfLogFile -Force -ErrorAction SilentlyContinue
    }
    if ((-not (Test-Path -LiteralPath $global:ConfigFile)) -and (Test-Path -LiteralPath $global:BackupConfigFile)) {
        Copy-Item -LiteralPath $global:BackupConfigFile -Destination $global:ConfigFile -Force -ErrorAction SilentlyContinue
    }
    if ((-not (Test-Path -LiteralPath $global:TtfLogFile)) -and (Test-Path -LiteralPath $global:BackupTtfLogFile)) {
        Copy-Item -LiteralPath $global:BackupTtfLogFile -Destination $global:TtfLogFile -Force -ErrorAction SilentlyContinue
    } elseif (Test-Path -LiteralPath $global:TtfLogFile) {
        Copy-Item -LiteralPath $global:TtfLogFile -Destination $global:BackupTtfLogFile -Force -ErrorAction SilentlyContinue
    }
} catch {}

$global:StartupFolder       = [Environment]::GetFolderPath("Startup")
$global:ShortcutPath        = Join-Path $global:StartupFolder "MinerIsma.lnk"
$global:DesktopFolder       = [Environment]::GetFolderPath("Desktop")
$global:DesktopShortcutPath = Join-Path $global:DesktopFolder "MinerIsma.lnk"
$global:RunRegKey           = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"
$global:RunRegName          = "MinerIsma"

$global:FactoryDefaultThreads = if ($global:LogicalCores -ge 16) { 4 } else { 3 }
$global:DefaultThreads        = $global:FactoryDefaultThreads
$global:ConfiguredDelay     = $global:DefaultStartupDelay
$global:StartupInitialized  = $false
$global:StartupEnabled      = $true
$global:SavedPulseMode      = ""
$global:CurrentBlockHeight  = 0
$global:LastSoloBlockHeight = 0
$global:LastSoloBlockTime   = ""
$global:LastSoloBlockPool   = ""
$global:LastSoloBlockReward = ""
$global:LoadedWalletSeal      = ""
$global:TimerEnabled          = $false
$global:TimerBaseAction       = ""
$global:LoadedTimerSlots      = $null
$global:TimerSlots            = @()
$global:ManualPauseActive     = $false
$global:TimerPausedBySchedule = $false
$global:LastTimerCheckMinute  = ""
$global:LastTimerSlotId       = ""
$global:TimerPendingApply     = $false

if (Test-Path $global:ConfigFile) {
    try {
        $cfg = Get-Content $global:ConfigFile -Raw | ConvertFrom-Json
        if (($null -ne $cfg.LastThreads) -and ($global:ThreadProfiles.Contains([int]$cfg.LastThreads))) { $global:DefaultThreads = [int]$cfg.LastThreads }
        if (-not [string]::IsNullOrWhiteSpace($cfg.Wallet)) {
            $savedAddr = ($cfg.Wallet -replace '\..*?$', '').Trim()
            if ((-not [string]::IsNullOrWhiteSpace($savedAddr)) -and ($savedAddr -ne "minha_carteira")) { $global:Wallet = [string]$cfg.Wallet }
        }
        if (-not [string]::IsNullOrWhiteSpace($cfg.PoolUrl)) { $global:PoolUrl = [string]$cfg.PoolUrl }
        if ($null -ne $cfg.ExtraArgs) { $global:ExtraArgs = [string]$cfg.ExtraArgs }
        if ($null -ne $cfg.UseLocalNode) { $global:UseLocalNode = [bool]$cfg.UseLocalNode }
        if (-not [string]::IsNullOrWhiteSpace($cfg.NodeRpcUrl)) { $global:NodeRpcUrl = [string]$cfg.NodeRpcUrl }
        if (-not [string]::IsNullOrWhiteSpace($cfg.NodeRpcAuth)) { $global:NodeRpcAuth = [string]$cfg.NodeRpcAuth }
        if ($null -ne $cfg.UseHardMode) { $global:UseHardMode = [bool]$cfg.UseHardMode }
        if ($null -ne $cfg.SavedHardExtraArgs) { $global:SavedHardExtraArgs = [string]$cfg.SavedHardExtraArgs }
        if ($null -ne $cfg.StartupDelay -and ([int]$cfg.StartupDelay -in @(5, 15, 30, 60))) { $global:ConfiguredDelay = [int]$cfg.StartupDelay }
        if ($cfg.SoundFileName -in @($global:SoundFileKMS, $global:SoundFileSenna, $global:SoundFileMforN, $global:SoundFileCoins, "MUTE")) { $global:SoundFileName = [string]$cfg.SoundFileName }
        if ($null -ne $cfg.StartupInitialized) { $global:StartupInitialized = [bool]$cfg.StartupInitialized }
        if ($null -ne $cfg.StartupEnabled) { $global:StartupEnabled = [bool]$cfg.StartupEnabled }
        if ($cfg.PulseMode -in @("2hx5", "4hx5")) { $global:SavedPulseMode = [string]$cfg.PulseMode }
        if (-not [string]::IsNullOrWhiteSpace($cfg.Language)) {
            $savedLang = ([string]$cfg.Language).Trim().ToUpper()
            if (($savedLang -in @("PT", "EN", "ES")) -or $global:ExtraLangPacks.ContainsKey($savedLang)) {
                $global:Language = $savedLang
                $global:LangLoadedFromCfg = $true
            }
        }
        if ($cfg.Theme -in @("Dark", "Light")) { $global:Theme = [string]$cfg.Theme }
        if (($null -ne $cfg.LastBlockHeight) -and ([int]$cfg.LastBlockHeight -gt 840000)) { $global:CurrentBlockHeight = [int]$cfg.LastBlockHeight }
        if (($null -ne $cfg.LastSoloBlockHeight) -and ([int]$cfg.LastSoloBlockHeight -gt 840000)) {
            $global:LastSoloBlockHeight = [int]$cfg.LastSoloBlockHeight
            $global:LastSoloBlockTime   = [string]$cfg.LastSoloBlockTime
            $global:LastSoloBlockPool   = [string]$cfg.LastSoloBlockPool
            $global:LastSoloBlockReward = [string]$cfg.LastSoloBlockReward
        }
        if (-not [string]::IsNullOrWhiteSpace([string]$cfg.WalletSeal)) {
            $global:LoadedWalletSeal = [string]$cfg.WalletSeal
        }
        if ($null -ne $cfg.TimerEnabled) { $global:TimerEnabled = [bool]$cfg.TimerEnabled }
        if (-not [string]::IsNullOrWhiteSpace([string]$cfg.TimerBaseAction)) { $global:TimerBaseAction = [string]$cfg.TimerBaseAction }
        if ($null -ne $cfg.TimerSlots) { $global:LoadedTimerSlots = @($cfg.TimerSlots) }
    } catch {}
}
if (-not $global:LangLoadedFromCfg) {
    try {
        $osLang = [System.Globalization.CultureInfo]::InstalledUICulture.TwoLetterISOLanguageName.ToUpper()
        if (($osLang -in @("PT", "EN", "ES")) -or $global:ExtraLangPacks.ContainsKey($osLang)) {
            $global:Language = $osLang
        } else {
            $global:Language = "EN"
        }
    } catch { $global:Language = "EN" }
}

$global:SoundFile = Join-Path $global:ResPath $global:SoundFileName

trap {
    $nl = [Environment]::NewLine
    $msg = "[{0}] ERRO CATCH: {1}{2}{3}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $_.Exception.Message, $nl, $_.InvocationInfo.PositionMessage
    try { Add-Content -Path $global:ErrorLog -Value $msg } catch {}
    continue
}

$global:CurrentProc         = $null
$global:IsPaused            = $false
$global:PauseResumeAt       = $null
$global:PulseMode           = ""
$global:PulseActiveMins     = 0
$global:PulsePauseMins      = 0
$global:PulseNextSwitch     = $null
$global:LastBtcUsdFormatted = ""
$global:LastBtcUsdValue     = 0.0
$global:LastUsdBrlFormatted = ""
$global:LastUsdEurFormatted = ""

# Referencias das janelas independentes (nao-modais)
$global:tutForm    = $null
$global:walletForm = $null
$global:statForm   = $null
$global:donForm    = $null
$global:advForm    = $null
$global:timerForm  = $null
$global:tempForm   = $null
$global:alertForm  = $null

if ($global:SavedPulseMode -in @("2hx5", "4hx5")) {
    $global:PulseMode       = $global:SavedPulseMode
    $global:PulseActiveMins = if ($global:SavedPulseMode -eq "2hx5") { 120 } else { 240 }
    $global:PulsePauseMins  = 5
    $global:PulseNextSwitch = (Get-Date).AddMinutes($global:PulseActiveMins)
}

$global:TtfLogAllowedAt    = (Get-Date).AddSeconds($global:TtfWarmupSeconds)
$global:Visible            = $false
$global:BlockFoundLine     = $null
$global:CurrentThreads     = $global:DefaultThreads
$global:RestartAt          = $null
$global:CrashNotified      = $false
$global:StopRequested      = $false
$global:SoundPlayer        = $null
$global:SfxPlayer          = $null
$global:LastTtfLogged      = ""
$global:DetectedMinerExe   = $global:MinerExeName
$global:WalletWarningShown = $false
$global:LogQueue           = New-Object System.Collections.Concurrent.ConcurrentQueue[string]
$global:RecentLines        = New-Object System.Collections.Generic.Queue[string]

function Play-EffectSound {
    param([string]$SfxFileName)
    if (($global:SoundFileName -eq "MUTE") -or [string]::IsNullOrWhiteSpace($SfxFileName)) { return }
    try {
        $sfxPath = Join-Path $global:ResPath $SfxFileName
        if (Test-Path -LiteralPath $sfxPath) {
            if ($null -ne $global:SfxPlayer) { try { $global:SfxPlayer.Stop(); $global:SfxPlayer.Close() } catch {} }
            $global:SfxPlayer = New-Object System.Windows.Media.MediaPlayer
            $global:SfxPlayer.Open([Uri]$sfxPath)
            $global:SfxPlayer.Play()
        }
    } catch {}
}

# ============================================================
# API DO WINDOWS (THREADS + RAM + DWM + ICONE + MENU E SCROLLBAR)
# ============================================================
Add-Type -ReferencedAssemblies System.Windows.Forms, System.Drawing -TypeDefinition @"
using System;
using System.Drawing;
using System.Windows.Forms;
using System.Runtime.InteropServices;

[StructLayout(LayoutKind.Sequential)]
public struct DwmRect { public int Left; public int Top; public int Right; public int Bottom; }

public class ProcCtl {
    [DllImport("kernel32.dll")] public static extern IntPtr OpenThread(int access, bool inherit, uint tid);
    [DllImport("kernel32.dll")] public static extern uint SuspendThread(IntPtr hThread);
    [DllImport("kernel32.dll")] public static extern int ResumeThread(IntPtr hThread);
    [DllImport("kernel32.dll")] public static extern bool CloseHandle(IntPtr h);
    [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
    [DllImport("psapi.dll")] public static extern bool EmptyWorkingSet(IntPtr hwProc);
    [DllImport("dwmapi.dll")] public static extern int DwmSetWindowAttribute(IntPtr hwnd, int attr, ref int attrValue, int attrSize);
    [DllImport("dwmapi.dll")] public static extern int DwmGetWindowAttribute(IntPtr hwnd, int attr, out DwmRect rect, int rectSize);
    [DllImport("user32.dll")] public static extern IntPtr SendMessage(IntPtr hWnd, int msg, IntPtr wParam, IntPtr lParam);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
    [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr hWnd, IntPtr hWndInsertAfter, int X, int Y, int cx, int cy, uint uFlags);
    [DllImport("user32.dll", SetLastError = true, CharSet = CharSet.Auto)]
    public static extern IntPtr LoadImage(IntPtr hinst, string lpszName, uint uType, int cxDesired, int cyDesired, uint fuLoad);
    [DllImport("shell32.dll", SetLastError = true)]
    public static extern int SetCurrentProcessExplicitAppUserModelID([MarshalAs(UnmanagedType.LPWStr)] string AppID);
}

public class ObsidianVScrollBar : Control {
    public RichTextBox TargetBox { get; set; }
    public bool IsLightMode { get; set; }
    private bool isDragging = false;
    private bool isHoverThumb = false;
    private int dragOffsetY = 0;
    private int arrowHeight = 16;
    private Color borderCol = Color.FromArgb(90, 60, 24);
    private Color arrowCol  = Color.FromArgb(247, 147, 26);

    public ObsidianVScrollBar() {
        this.SetStyle(ControlStyles.UserPaint | ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.ResizeRedraw, true);
        this.Width = 16;
        this.BackColor = Color.FromArgb(16, 21, 28);
    }
    private int GetVisibleLines() {
        if (TargetBox == null || TargetBox.Font == null) return 25;
        return Math.Max(1, TargetBox.ClientSize.Height / Math.Max(12, TargetBox.Font.Height));
    }
    private int GetTotalLines() {
        if (TargetBox == null || !TargetBox.IsHandleCreated) return 1;
        return Math.Max(1, (int)ProcCtl.SendMessage(TargetBox.Handle, 0x00BA, IntPtr.Zero, IntPtr.Zero));
    }
    private int GetFirstVisibleLine() {
        if (TargetBox == null || !TargetBox.IsHandleCreated) return 0;
        return Math.Max(0, (int)ProcCtl.SendMessage(TargetBox.Handle, 0x00CE, IntPtr.Zero, IntPtr.Zero));
    }
    private Rectangle GetThumbRect() {
        int trackTop = arrowHeight;
        int trackH = Math.Max(10, this.Height - (arrowHeight * 2));
        int total = GetTotalLines();
        int vis = GetVisibleLines();
        if (total <= vis) return new Rectangle(2, trackTop, this.Width - 4, trackH);
        int thumbH = Math.Max(26, (int)((double)vis / total * trackH));
        int maxFirst = Math.Max(1, total - vis);
        int first = Math.Min(maxFirst, GetFirstVisibleLine());
        int availH = Math.Max(1, trackH - thumbH);
        return new Rectangle(2, trackTop + (int)((double)first / maxFirst * availH), this.Width - 4, thumbH);
    }
    protected override void OnPaint(PaintEventArgs e) {
        Graphics g = e.Graphics;
        g.SmoothingMode = System.Drawing.Drawing2D.SmoothingMode.AntiAlias;
        Color trackCol      = IsLightMode ? Color.FromArgb(232, 226, 214) : Color.FromArgb(16, 21, 28);
        Color thumbCol      = IsLightMode ? Color.FromArgb(196, 176, 148) : Color.FromArgb(42, 32, 20);
        Color thumbHoverCol = IsLightMode ? Color.FromArgb(168, 142, 108) : Color.FromArgb(68, 48, 26);

        using (SolidBrush bTrack = new SolidBrush(trackCol)) { g.FillRectangle(bTrack, this.ClientRectangle); }
        using (Pen pBorder = new Pen(borderCol, 1)) {
            g.DrawLine(pBorder, 0, 0, 0, this.Height);
            g.DrawRectangle(pBorder, 0, 0, this.Width - 1, arrowHeight - 1);
            g.DrawRectangle(pBorder, 0, this.Height - arrowHeight, this.Width - 1, arrowHeight - 1);
        }
        using (SolidBrush bArrow = new SolidBrush(arrowCol)) {
            g.FillPolygon(bArrow, new Point[] { new Point(this.Width / 2, 4), new Point(4, arrowHeight - 4), new Point(this.Width - 4, arrowHeight - 4) });
            g.FillPolygon(bArrow, new Point[] { new Point(this.Width / 2, this.Height - 4), new Point(4, this.Height - arrowHeight + 4), new Point(this.Width - 4, this.Height - arrowHeight + 4) });
        }
        Rectangle tr = GetThumbRect();
        using (SolidBrush bThumb = new SolidBrush((isDragging || isHoverThumb) ? thumbHoverCol : thumbCol)) { g.FillRectangle(bThumb, tr); }
        using (Pen pThumb = new Pen(borderCol, 1)) { g.DrawRectangle(pThumb, tr.X, tr.Y, tr.Width - 1, tr.Height - 1); }
    }
    private void ScrollTargetLines(int deltaLines) {
        if (TargetBox == null || !TargetBox.IsHandleCreated || deltaLines == 0) return;
        ProcCtl.SendMessage(TargetBox.Handle, 0x00B6, IntPtr.Zero, (IntPtr)deltaLines);
        this.Invalidate();
    }
    protected override void OnMouseDown(MouseEventArgs e) {
        base.OnMouseDown(e);
        if (e.Button != MouseButtons.Left || TargetBox == null) return;
        if (e.Y < arrowHeight) { ScrollTargetLines(-3); return; }
        if (e.Y > this.Height - arrowHeight) { ScrollTargetLines(3); return; }
        Rectangle tr = GetThumbRect();
        if (tr.Contains(e.Location)) { isDragging = true; dragOffsetY = e.Y - tr.Y; this.Invalidate(); }
        else if (e.Y < tr.Y) { ScrollTargetLines(-GetVisibleLines()); }
        else if (e.Y > tr.Bottom) { ScrollTargetLines(GetVisibleLines()); }
    }
    protected override void OnMouseMove(MouseEventArgs e) {
        base.OnMouseMove(e);
        if (isDragging && TargetBox != null && TargetBox.IsHandleCreated) {
            int trackTop = arrowHeight;
            int trackH = Math.Max(10, this.Height - (arrowHeight * 2));
            Rectangle tr = GetThumbRect();
            int availH = Math.Max(1, trackH - tr.Height);
            int newThumbY = Math.Max(trackTop, Math.Min(trackTop + availH, e.Y - dragOffsetY));
            double ratio = (double)(newThumbY - trackTop) / availH;
            int maxFirst = Math.Max(1, GetTotalLines() - GetVisibleLines());
            ScrollTargetLines((int)Math.Round(ratio * maxFirst) - GetFirstVisibleLine());
        } else {
            bool hov = GetThumbRect().Contains(e.Location);
            if (hov != isHoverThumb) { isHoverThumb = hov; this.Invalidate(); }
        }
    }
    protected override void OnMouseUp(MouseEventArgs e) { base.OnMouseUp(e); if (isDragging) { isDragging = false; this.Invalidate(); } }
    protected override void OnMouseLeave(EventArgs e) { base.OnMouseLeave(e); if (isHoverThumb) { isHoverThumb = false; this.Invalidate(); } }
}

public class ObsidianMenuColors : ProfessionalColorTable {
    public static bool IsLightMode = false;
    public static string CurrentLangBadge = "BR";
    public static bool IsUpdateAvailable = false;
    public static bool IsAudioMuted = false;
    public static bool IsLoading = true;
    public static string LoadingChar = "\u27F3";

    private Color BgColor     { get { return IsLightMode ? Color.FromArgb(244, 241, 234) : Color.FromArgb(16, 21, 28); } }
    private Color MarginColor { get { return IsLightMode ? Color.FromArgb(232, 226, 214) : Color.FromArgb(10, 14, 20); } }
    private Color HoverColor  { get { return IsLightMode ? Color.FromArgb(255, 236, 209) : Color.FromArgb(40, 28, 14); } }
    private Color BtcOrange   { get { return Color.FromArgb(247, 147, 26); } }
    private Color BorderCol   { get { return Color.FromArgb(90, 60, 24); } }

    public override Color ToolStripDropDownBackground   { get { return BgColor; } }
    public override Color ImageMarginGradientBegin      { get { return MarginColor; } }
    public override Color ImageMarginGradientMiddle     { get { return MarginColor; } }
    public override Color ImageMarginGradientEnd        { get { return MarginColor; } }
    public override Color MenuBorder                    { get { return BorderCol; } }
    public override Color MenuItemBorder                { get { return BtcOrange; } }
    public override Color MenuItemSelected              { get { return HoverColor; } }
    public override Color MenuItemSelectedGradientBegin { get { return HoverColor; } }
    public override Color MenuItemSelectedGradientEnd   { get { return HoverColor; } }
    public override Color MenuItemPressedGradientBegin  { get { return HoverColor; } }
    public override Color MenuItemPressedGradientEnd    { get { return HoverColor; } }
    public override Color SeparatorDark                 { get { return BorderCol; } }
    public override Color SeparatorLight                { get { return BgColor; } }
    public override Color CheckBackground               { get { return HoverColor; } }
    public override Color CheckSelectedBackground       { get { return HoverColor; } }
    public override Color CheckPressedBackground        { get { return HoverColor; } }
}

public class ObsidianMenuRenderer : ToolStripProfessionalRenderer {
    public ObsidianMenuRenderer() : base(new ObsidianMenuColors()) { this.RoundedEdges = false; }

    private void DrawUpdateBadgeInLeftMargin(Graphics g, int itemHeight) {
        Rectangle rUpd = new Rectangle(1, (itemHeight - 24) / 2 - 1, 24, 24);
        Color updCol = ObsidianMenuColors.IsLightMode ? Color.FromArgb(0, 135, 175) : Color.Cyan;
        using (Font fUpd = new Font("Segoe UI Symbol", 13.5f, FontStyle.Bold)) {
            TextRenderer.DrawText(g, "\u27F3", fUpd, rUpd, updCol, TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
        }
    }

    protected override void OnRenderMenuItemBackground(ToolStripItemRenderEventArgs e) {
        if (e.Item != null && (e.Item.Name == "HeaderItem" || !e.Item.Enabled)) return;
        base.OnRenderMenuItemBackground(e);
    }
    protected override void OnRenderArrow(ToolStripArrowRenderEventArgs e) {
        e.ArrowColor = Color.FromArgb(247, 147, 26);
        base.OnRenderArrow(e);
    }
    protected override void OnRenderItemText(ToolStripItemTextRenderEventArgs e) {
        if (e.Item != null && e.Item.Name == "HeaderItem") {
            int leftAlignedX = Math.Max(28, e.TextRectangle.Left);
            e.TextRectangle = new Rectangle(leftAlignedX, 0, Math.Max(80, e.Item.Width - leftAlignedX - 74), e.Item.Height);
            e.TextFormat = TextFormatFlags.Left | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding;
            base.OnRenderItemText(e);

            Graphics g = e.Graphics;
            g.SmoothingMode = System.Drawing.Drawing2D.SmoothingMode.AntiAlias;
            int boxH = 20, boxY = (e.Item.Height - boxH) / 2, langW = 26, themeW = 24;
            int langX = e.Item.Width - langW - 18, themeX = langX - themeW - 4;
            Rectangle rTheme = new Rectangle(themeX, boxY, themeW, boxH);
            Rectangle rLang  = new Rectangle(langX, boxY, langW, boxH);

            if (ObsidianMenuColors.IsLoading && !string.IsNullOrEmpty(ObsidianMenuColors.LoadingChar)) {
                string cleanTitle = (e.Text ?? "").TrimEnd();
                int titleW = TextRenderer.MeasureText(g, cleanTitle, e.TextFont, new Size(300, e.Item.Height), TextFormatFlags.NoPadding).Width;
                int spinX = leftAlignedX + titleW + 6;
                int spinW = 20;
                if (spinX + spinW <= themeX - 2) {
                    Rectangle rSpin = new Rectangle(spinX, (e.Item.Height - 22) / 2 - 1, spinW, 22);
                    Color spinCol = ObsidianMenuColors.IsLightMode ? Color.FromArgb(0, 135, 175) : Color.Cyan;
                    using (Font fSpin = new Font("Segoe UI Symbol", 11.5f, FontStyle.Bold)) {
                        TextRenderer.DrawText(g, ObsidianMenuColors.LoadingChar, fSpin, rSpin, spinCol, TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
                    }
                }
            }

            Color boxBg  = ObsidianMenuColors.IsLightMode ? Color.FromArgb(232, 226, 214) : Color.FromArgb(26, 33, 44);
            Color symCol = ObsidianMenuColors.IsLightMode ? Color.FromArgb(205, 102, 0) : Color.FromArgb(247, 147, 26);

            using (SolidBrush b = new SolidBrush(boxBg)) { g.FillRectangle(b, rTheme); g.FillRectangle(b, rLang); }
            using (Pen p = new Pen(Color.FromArgb(90, 60, 24), 1)) {
                g.DrawRectangle(p, rTheme.X, rTheme.Y, rTheme.Width - 1, rTheme.Height - 1);
                g.DrawRectangle(p, rLang.X, rLang.Y, rLang.Width - 1, rLang.Height - 1);
            }
            TextRenderer.DrawText(g, ObsidianMenuColors.IsLightMode ? "\u2600" : "\u263E", e.TextFont, rTheme, symCol, TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
            using (Font fLang = new Font("Segoe UI", 8.25f, FontStyle.Bold)) {
                TextRenderer.DrawText(g, ObsidianMenuColors.CurrentLangBadge, fLang, rLang, symCol, TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
            }
            if (ObsidianMenuColors.IsUpdateAvailable) DrawUpdateBadgeInLeftMargin(g, e.Item.Height);
            return;
        }
        if (e.Item != null && e.Item.Name == "UpdateSubItem") {
            base.OnRenderItemText(e);
            if (ObsidianMenuColors.IsUpdateAvailable) {
                e.Graphics.SmoothingMode = System.Drawing.Drawing2D.SmoothingMode.AntiAlias;
                DrawUpdateBadgeInLeftMargin(e.Graphics, e.Item.Height);
            }
            return;
        }
        if (e.Item != null && e.Item.Name == "TestAlertItem") {
            base.OnRenderItemText(e);
            if (ObsidianMenuColors.IsAudioMuted) {
                Graphics g = e.Graphics;
                g.SmoothingMode = System.Drawing.Drawing2D.SmoothingMode.AntiAlias;
                int cx = 13, cy = e.Item.Height / 2;
                Color muteCol = ObsidianMenuColors.IsLightMode ? Color.FromArgb(205, 102, 0) : Color.FromArgb(247, 147, 26);
                Color haloCol = ObsidianMenuColors.IsLightMode ? Color.FromArgb(232, 226, 214) : Color.FromArgb(10, 14, 20);
                Point[] spk = new Point[] {
                    new Point(cx - 6, cy - 3), new Point(cx - 2, cy - 3),
                    new Point(cx + 3, cy - 7), new Point(cx + 3, cy + 7),
                    new Point(cx - 2, cy + 3), new Point(cx - 6, cy + 3)
                };
                using (SolidBrush bSpk = new SolidBrush(muteCol)) { g.FillPolygon(bSpk, spk); }
                using (Pen pHalo = new Pen(haloCol, 3.8f)) { g.DrawLine(pHalo, cx - 7, cy - 7, cx + 6, cy + 7); }
                using (Pen pSlash = new Pen(muteCol, 2.0f)) { g.DrawLine(pSlash, cx - 7, cy - 7, cx + 6, cy + 7); }
            }
            return;
        }
        if (e.Item != null && e.Item.Name == "ThreadItem") {
            string txt = e.Text;
            int dotIdx = txt.IndexOf('.');
            if (dotIdx > 0) {
                string prefix = txt.Substring(0, dotIdx), pattern = txt.Substring(dotIdx);
                int refPrefW = TextRenderer.MeasureText(e.Graphics, "~48% \u219210 ", e.TextFont, new Size(300, e.Item.Height), TextFormatFlags.NoPadding).Width;
                int stepX    = Math.Max(4, TextRenderer.MeasureText(e.Graphics, "!", e.TextFont, new Size(50, e.Item.Height), TextFormatFlags.NoPadding).Width + 1);

                TextRenderer.DrawText(e.Graphics, prefix, e.TextFont, new Rectangle(e.TextRectangle.Left, 0, refPrefW + 10, e.Item.Height), e.TextColor, TextFormatFlags.Left | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
                Color bangCol = ObsidianMenuColors.IsLightMode ? Color.FromArgb(205, 102, 0) : Color.FromArgb(247, 147, 26);
                int startX = e.TextRectangle.Left + refPrefW;
                for (int i = 0; i < pattern.Length; i++) {
                    string ch = pattern.Substring(i, 1);
                    TextRenderer.DrawText(e.Graphics, ch, e.TextFont, new Rectangle(startX + (i * stepX), 0, stepX + 4, e.Item.Height), (ch == "!") ? bangCol : e.TextColor, TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
                }
                return;
            }
        }
        if (e.Item != null && !e.Item.Enabled) {
            Color disCol = ObsidianMenuColors.IsLightMode ? Color.FromArgb(145, 135, 120) : Color.FromArgb(95, 105, 118);
            TextRenderer.DrawText(e.Graphics, e.Text, e.TextFont, e.TextRectangle, disCol, e.TextFormat);
            return;
        }
        base.OnRenderItemText(e);
    }
    protected override void OnRenderItemCheck(ToolStripItemImageRenderEventArgs e) {
        Graphics g = e.Graphics;
        g.SmoothingMode = System.Drawing.Drawing2D.SmoothingMode.AntiAlias;
        Rectangle r = e.ImageRectangle;
        using (SolidBrush b = new SolidBrush(ObsidianMenuColors.IsLightMode ? Color.FromArgb(255, 236, 209) : Color.FromArgb(40, 28, 14))) { g.FillRectangle(b, r); }
        using (Pen pBorder = new Pen(Color.FromArgb(247, 147, 26), 1)) { g.DrawRectangle(pBorder, r.X, r.Y, r.Width - 1, r.Height - 1); }
        using (Pen pCheck = new Pen(Color.FromArgb(247, 147, 26), 2)) {
            g.DrawLines(pCheck, new Point[] { new Point(r.Left + 3, r.Top + r.Height / 2), new Point(r.Left + r.Width / 2 - 1, r.Bottom - 4), new Point(r.Right - 3, r.Top + 4) });
        }
    }
}

public class ObsidianComboBox : ComboBox {
    public bool IsLightMode { get; set; }

    public ObsidianComboBox() {
        this.DrawMode = DrawMode.OwnerDrawFixed;
        this.DropDownStyle = ComboBoxStyle.DropDownList;
        this.FlatStyle = FlatStyle.Flat;
        this.ItemHeight = 20;
    }

    protected override void OnDrawItem(DrawItemEventArgs e) {
        if (e.Index < 0 || e.Index >= this.Items.Count) return;
        bool isEdit = ((e.State & DrawItemState.ComboBoxEdit) == DrawItemState.ComboBoxEdit);
        bool isSel  = ((e.State & DrawItemState.Selected) == DrawItemState.Selected) && !isEdit;

        Color bgCol  = IsLightMode
            ? (isSel ? Color.FromArgb(255, 236, 209) : Color.FromArgb(228, 222, 210))
            : (isSel ? Color.FromArgb(40, 28, 14)    : Color.FromArgb(9, 13, 18));
        Color txtCol = IsLightMode ? Color.FromArgb(180, 90, 0) : Color.Gold;

        using (SolidBrush bBg = new SolidBrush(bgCol)) {
            e.Graphics.FillRectangle(bBg, e.Bounds);
        }
        string txt = this.GetItemText(this.Items[e.Index]);
        Rectangle textRect = new Rectangle(e.Bounds.X + 4, e.Bounds.Y, Math.Max(10, e.Bounds.Width - 6), e.Bounds.Height);
        TextRenderer.DrawText(e.Graphics, txt, this.Font, textRect, txtCol, TextFormatFlags.Left | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
    }

    protected override void WndProc(ref Message m) {
        base.WndProc(ref m);
        if (m.Msg == 0x000F) {
            using (Graphics g = Graphics.FromHwnd(this.Handle)) {
                g.SmoothingMode = System.Drawing.Drawing2D.SmoothingMode.AntiAlias;
                Color bgCol     = IsLightMode ? Color.FromArgb(228, 222, 210) : Color.FromArgb(9, 13, 18);
                Color btnBgCol  = IsLightMode ? Color.FromArgb(232, 226, 214) : Color.FromArgb(22, 29, 38);
                Color borderCol = Color.FromArgb(90, 60, 24);
                Color arrowCol  = IsLightMode ? Color.FromArgb(205, 102, 0) : Color.FromArgb(247, 147, 26);

                int btnW = 20;
                Rectangle rBtn = new Rectangle(this.Width - btnW, 1, btnW - 1, this.Height - 2);

                using (Pen pInner = new Pen(bgCol, 2)) {
                    g.DrawRectangle(pInner, 1, 1, this.Width - 3, this.Height - 3);
                }
                using (SolidBrush bBtn = new SolidBrush(btnBgCol)) {
                    g.FillRectangle(bBtn, rBtn);
                }
                using (Pen pBorder = new Pen(borderCol, 1)) {
                    g.DrawLine(pBorder, this.Width - btnW, 1, this.Width - btnW, this.Height - 2);
                    g.DrawRectangle(pBorder, 0, 0, this.Width - 1, this.Height - 1);
                }
                int cx = rBtn.Left + (rBtn.Width / 2);
                int cy = this.Height / 2;
                using (SolidBrush bArr = new SolidBrush(arrowCol)) {
                    g.FillPolygon(bArr, new Point[] {
                        new Point(cx - 4, cy - 2),
                        new Point(cx + 4, cy - 2),
                        new Point(cx,     cy + 3)
                    });
                }
            }
        }
    }
}

public class NonStealingForm : Form {
    public bool SuppressActivation { get; set; }
    protected override bool ShowWithoutActivation {
        get { return this.SuppressActivation; }
    }
}
"@

try { [ProcCtl]::SetCurrentProcessExplicitAppUserModelID("MinerIsma.SoloMiner.v2.3.1") | Out-Null } catch {}

# ============================================================
# FUNCOES HELPER DE INTERFACE, TEMA E CONTROLES VISUAIS
# ============================================================
function Get-WindowBgColor      { if ($global:Theme -eq "Light") { return $global:ColorPearl } return $global:ColorObsidian }
function Get-CardBgColor        { if ($global:Theme -eq "Light") { return [System.Drawing.Color]::FromArgb(236, 231, 220) } return [System.Drawing.Color]::FromArgb(12, 17, 24) }
function Get-VisorBgColor       { if ($global:Theme -eq "Light") { return [System.Drawing.Color]::FromArgb(228, 222, 210) } return [System.Drawing.Color]::FromArgb(9, 13, 18) }
function Get-VisorDisabledBg    { if ($global:Theme -eq "Light") { return [System.Drawing.Color]::FromArgb(215, 210, 200) } return [System.Drawing.Color]::FromArgb(14, 18, 24) }
function Get-PrimaryTextColor   { if ($global:Theme -eq "Light") { return [System.Drawing.Color]::FromArgb(26, 20, 14) } return [System.Drawing.Color]::White }
function Get-SecondaryTextColor { if ($global:Theme -eq "Light") { return [System.Drawing.Color]::FromArgb(85, 70, 55) } return [System.Drawing.Color]::LightGray }
function Get-AccentOrangeColor  { if ($global:Theme -eq "Light") { return [System.Drawing.Color]::FromArgb(205, 102, 0) } return [System.Drawing.Color]::FromArgb(255, 247, 147, 26) }
function Get-GoldTextColor      { if ($global:Theme -eq "Light") { return [System.Drawing.Color]::FromArgb(180, 90, 0) } return [System.Drawing.Color]::Gold }
function Get-CyanTextColor      { if ($global:Theme -eq "Light") { return [System.Drawing.Color]::FromArgb(0, 130, 165) } return [System.Drawing.Color]::Cyan }
function Get-GreenTextColor     { if ($global:Theme -eq "Light") { return [System.Drawing.Color]::FromArgb(18, 125, 48) } return [System.Drawing.Color]::LimeGreen }
function Get-DangerTextColor    { if ($global:Theme -eq "Light") { return [System.Drawing.Color]::FromArgb(195, 30, 15) } return [System.Drawing.Color]::FromArgb(255, 85, 55) }

function New-UiLabel {
    param([string]$Text, [int]$X, [int]$Y, [int]$W = 0, [int]$H = 0, $Font, $ForeCol, $BackCol = $null)
    $lbl = New-Object System.Windows.Forms.Label
    $lbl.Text = $Text
    $lbl.Location = New-Object System.Drawing.Point($X, $Y)
    if ($W -gt 0 -and $H -gt 0) {
        $lbl.Size = New-Object System.Drawing.Size($W, $H)
        $lbl.AutoSize = $false
        $lbl.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
    } else {
        $lbl.AutoSize = $true
    }
    if ($null -ne $BackCol) { $lbl.BackColor = $BackCol }
    $lbl.ForeColor = $ForeCol
    $lbl.Font = $Font
    return $lbl
}

function Set-TutorialWebScrollbarTheme {
    if ($null -eq $script:tut_web -or $script:tut_web.IsDisposed) { return }
    try {
        $doc = $script:tut_web.Document
        if ($null -ne $doc) {
            $cssRules = if ($global:Theme -eq "Light") {
                "scrollbar-face-color: #C4B094 !important; scrollbar-track-color: #E8E2D6 !important; scrollbar-arrow-color: #F7931A !important; scrollbar-highlight-color: #5A3C18 !important; scrollbar-shadow-color: #5A3C18 !important; scrollbar-3dlight-color: #E8E2D6 !important; scrollbar-darkshadow-color: #5A3C18 !important;"
            } else {
                "scrollbar-face-color: #2A2014 !important; scrollbar-track-color: #10151C !important; scrollbar-arrow-color: #F7931A !important; scrollbar-highlight-color: #5A3C18 !important; scrollbar-shadow-color: #5A3C18 !important; scrollbar-3dlight-color: #10151C !important; scrollbar-darkshadow-color: #0A0E14 !important;"
            }
            if ($null -ne $doc.Body) { $doc.Body.Style = $cssRules }
            $htmlEls = $doc.GetElementsByTagName("html")
            if ($null -ne $htmlEls -and $htmlEls.Count -gt 0) { $htmlEls[0].Style = $cssRules }
            $styleEl = $doc.GetElementById("MinerIsmaScrollTheme")
            if ($null -eq $styleEl) {
                $styleEl = $doc.CreateElement("style")
                $styleEl.Id = "MinerIsmaScrollTheme"
                $heads = $doc.GetElementsByTagName("head")
                if ($null -ne $heads -and $heads.Count -gt 0) { $heads[0].AppendChild($styleEl) | Out-Null }
                elseif ($null -ne $doc.Body) { $doc.Body.AppendChild($styleEl) | Out-Null }
            }
            try { $styleEl.DomElement.styleSheet.cssText = "html, body { $cssRules }" } catch {}
        }
    } catch {}
}

function Set-WindowDarkTheme {
    param([System.Windows.Forms.Form]$Form)
    if ($null -eq $Form -or $Form.IsDisposed) { return }
    try {
        $isLight = ($global:Theme -eq "Light")
        $Form.BackColor = Get-WindowBgColor
        $Form.ShowIcon = $true
        if ($null -ne $global:AppIcon) { $Form.Icon = $global:AppIcon }
        $hwnd = $Form.Handle
        $hBig = if ($global:HIconBig -ne [IntPtr]::Zero) { $global:HIconBig } elseif ($null -ne $global:AppIcon) { $global:AppIcon.Handle } else { [IntPtr]::Zero }
        $hSml = if ($global:HIconSmall -ne [IntPtr]::Zero) { $global:HIconSmall } elseif ($null -ne $global:AppIcon) { $global:AppIcon.Handle } else { [IntPtr]::Zero }
        if ($hSml -ne [IntPtr]::Zero) { [ProcCtl]::SendMessage($hwnd, 0x0080, [IntPtr]0, $hSml) | Out-Null }
        if ($hBig -ne [IntPtr]::Zero) { [ProcCtl]::SendMessage($hwnd, 0x0080, [IntPtr]1, $hBig) | Out-Null }

        $dark = if ($isLight) { 0 } else { 1 }
        [ProcCtl]::DwmSetWindowAttribute($hwnd, 20, [ref]$dark, 4) | Out-Null
        [ProcCtl]::DwmSetWindowAttribute($hwnd, 19, [ref]$dark, 4) | Out-Null

        $borderColor  = if ($isLight) { 0x00183C5A } else { 0x0014202A }
        $captionColor = if ($isLight) { 0x00D6E2E8 } else { 0x00140E0A }
        $textColor    = if ($isLight) { 0x00005CC4 } else { 0x001A93F7 }
        [ProcCtl]::DwmSetWindowAttribute($hwnd, 34, [ref]$borderColor, 4) | Out-Null
        [ProcCtl]::DwmSetWindowAttribute($hwnd, 35, [ref]$captionColor, 4) | Out-Null
        [ProcCtl]::DwmSetWindowAttribute($hwnd, 36, [ref]$textColor, 4) | Out-Null
        if ($Form.Tag -is [scriptblock]) { & $Form.Tag }
        $Form.Invalidate($true)
        $Form.Refresh()
    } catch {}
}

function Copy-WindowScreenImage {
    param([System.Windows.Forms.Form]$Form, [System.Windows.Forms.Control]$FocusCtrl)
    if ($null -eq $Form) { return $null }
    try {
        if ($null -ne $FocusCtrl) { $FocusCtrl.Focus() | Out-Null }
        $Form.Refresh()
        [System.Windows.Forms.Application]::DoEvents()
        Start-Sleep -Milliseconds 60

        $dwmRect = New-Object DwmRect
        $res = [ProcCtl]::DwmGetWindowAttribute($Form.Handle, 9, [ref]$dwmRect, [System.Runtime.InteropServices.Marshal]::SizeOf($dwmRect))
        if (($res -eq 0) -and (($dwmRect.Right - $dwmRect.Left) -gt 100)) {
            $x = $dwmRect.Left; $y = $dwmRect.Top; $w = $dwmRect.Right - $dwmRect.Left; $h = $dwmRect.Bottom - $dwmRect.Top
        } else {
            $x = $Form.Bounds.X; $y = $Form.Bounds.Y; $w = $Form.Bounds.Width; $h = $Form.Bounds.Height
        }
        $bmp = New-Object System.Drawing.Bitmap($w, $h)
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        $g.CopyFromScreen($x, $y, 0, 0, (New-Object System.Drawing.Size($w, $h)))
        $g.Dispose()
        return $bmp
    } catch { return $null }
}

function Set-ObsidianButtonStyle {
    param([System.Windows.Forms.Button]$Btn, [bool]$IsAccent = $false)
    if ($null -eq $Btn) { return }
    $isLight = ($global:Theme -eq "Light")
    $Btn.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $Btn.FlatAppearance.BorderSize = 1
    $Btn.FlatAppearance.BorderColor = $global:ColorBronzeBorder
    if ($null -eq $Btn.AccessibleDescription) {
        $Btn.AccessibleDescription = "ObsidianBtn"
        $Btn.Add_Paint({
            param($sender, $e)
            if (-not $sender.Enabled) {
                $isL = ($global:Theme -eq "Light")
                $bgC = if ($isL) { [System.Drawing.Color]::FromArgb(218, 212, 202) } else { [System.Drawing.Color]::FromArgb(18, 24, 32) }
                $fgC = if ($isL) { [System.Drawing.Color]::FromArgb(120, 110, 98) }  else { [System.Drawing.Color]::FromArgb(115, 125, 138) }
                $bBg = New-Object System.Drawing.SolidBrush($bgC)
                $pBr = New-Object System.Drawing.Pen($global:ColorBronzeBorder, 1)
                $e.Graphics.FillRectangle($bBg, $sender.ClientRectangle)
                $e.Graphics.DrawRectangle($pBr, 0, 0, ($sender.Width - 1), ($sender.Height - 1))
                $flags = [System.Windows.Forms.TextFormatFlags]::HorizontalCenter -bor [System.Windows.Forms.TextFormatFlags]::VerticalCenter -bor [System.Windows.Forms.TextFormatFlags]::NoPadding
                [System.Windows.Forms.TextRenderer]::DrawText($e.Graphics, $sender.Text, $sender.Font, $sender.ClientRectangle, $fgC, $flags)
                $bBg.Dispose(); $pBr.Dispose()
            }
        })
    }
    if (-not $Btn.Enabled) {
        $Btn.BackColor = if ($isLight) { [System.Drawing.Color]::FromArgb(218, 212, 202) } else { [System.Drawing.Color]::FromArgb(18, 24, 32) }
        $Btn.ForeColor = [System.Drawing.Color]::Gray
        $Btn.Invalidate()
        return
    }
    if ($isLight) {
        $Btn.BackColor = [System.Drawing.Color]::FromArgb(232, 226, 214)
        $Btn.FlatAppearance.MouseOverBackColor = [System.Drawing.Color]::FromArgb(255, 236, 209)
        $Btn.FlatAppearance.MouseDownBackColor = [System.Drawing.Color]::FromArgb(245, 218, 180)
        $Btn.ForeColor = if ($IsAccent) { [System.Drawing.Color]::FromArgb(205, 102, 0) } else { [System.Drawing.Color]::FromArgb(26, 20, 14) }
    } else {
        $Btn.BackColor = [System.Drawing.Color]::FromArgb(22, 29, 38)
        $Btn.FlatAppearance.MouseOverBackColor = [System.Drawing.Color]::FromArgb(40, 28, 14)
        $Btn.FlatAppearance.MouseDownBackColor = [System.Drawing.Color]::FromArgb(62, 42, 20)
        $Btn.ForeColor = if ($IsAccent) { [System.Drawing.Color]::FromArgb(255, 247, 147, 26) } else { [System.Drawing.Color]::White }
    }
    $Btn.Invalidate()
}

function Set-MenuObsidianTheme {
    param([System.Windows.Forms.ToolStripDropDown]$MenuStrip)
    if ($null -eq $MenuStrip) { return }
    $isLight = ($global:Theme -eq "Light")
    [ObsidianMenuColors]::IsLightMode = $isLight
    [ObsidianMenuColors]::CurrentLangBadge = if ($global:Language -eq "PT") { "BR" } else { $global:Language }
    [ObsidianMenuColors]::IsUpdateAvailable = $global:UpdateAvailable

    $bgCol       = if ($isLight) { $global:ColorPearl } else { $global:ColorObsidian }
    $txtCol      = if ($isLight) { [System.Drawing.Color]::FromArgb(26, 20, 14) } else { [System.Drawing.Color]::FromArgb(230, 237, 243) }
    $btcCol      = if ($isLight) { [System.Drawing.Color]::FromArgb(205, 102, 0) } else { [System.Drawing.Color]::FromArgb(255, 247, 147, 26) }
    $lightOrgCol = if ($isLight) { [System.Drawing.Color]::FromArgb(215, 115, 20) } else { [System.Drawing.Color]::FromArgb(255, 185, 95) }
    $goldCol     = if ($isLight) { [System.Drawing.Color]::FromArgb(180, 95, 0) } else { [System.Drawing.Color]::FromArgb(255, 209, 102) }
    $updCyanCol  = if ($isLight) { [System.Drawing.Color]::FromArgb(0, 135, 175) } else { [System.Drawing.Color]::Cyan }

    $MenuStrip.Renderer  = New-Object ObsidianMenuRenderer
    $MenuStrip.BackColor = $bgCol
    $MenuStrip.ForeColor = $txtCol

    foreach ($item in $MenuStrip.Items) {
        $item.BackColor = $bgCol
        if ($item -eq $headerItem) { $item.ForeColor = $btcCol }
        elseif ($item -eq $global:btcPriceItem) { $item.ForeColor = $goldCol }
        elseif ($item -eq $global:lblPowerHeader) { $item.ForeColor = $lightOrgCol }
        else { $item.ForeColor = $txtCol }

        if ($item -is [System.Windows.Forms.ToolStripMenuItem] -and $item.HasDropDownItems) {
            $item.DropDown.BackColor = $bgCol
            $item.DropDown.ForeColor = $txtCol
            foreach ($sub in $item.DropDownItems) {
                $sub.BackColor = $bgCol
                if ($sub.Name -eq "SubHeaderLabel") { $sub.ForeColor = $lightOrgCol }
                elseif ($sub -eq $global:usdBrlPriceItem) { $sub.ForeColor = $goldCol }
                elseif (($sub -eq $global:lnkUpdates) -and $global:UpdateAvailable) { $sub.ForeColor = $updCyanCol }
                else { $sub.ForeColor = $txtCol }
            }
        }
    }
    $MenuStrip.Invalidate()
}

function Set-AppTheme {
    param([string]$NewTheme)
    if ($NewTheme -notin @("Dark", "Light")) { return }
    $global:Theme = $NewTheme
    Save-MinerConfig
    Set-MenuObsidianTheme $menu

    foreach ($frm in @($global:logForm, $global:tutForm, $global:walletForm, $global:statForm, $global:donForm, $global:advForm, $global:timerForm, $global:tempForm, $global:alertForm)) {
        if ($null -ne $frm -and (-not $frm.IsDisposed)) {
            Set-WindowDarkTheme $frm
        }
    }
    if ($null -ne $global:logScrollBar) {
        $global:logScrollBar.IsLightMode = ($global:Theme -eq "Light")
        $global:logScrollBar.Invalidate()
    }
    if (($null -ne $menu) -and $menu.Visible) {
        try {
            [ProcCtl]::SetForegroundWindow($menu.Handle) | Out-Null
            $menu.Focus() | Out-Null
        } catch {}
    }
    $global:LogQueue.Enqueue("[SISTEMA] Tema visual alterado para: $NewTheme")
}

# ============================================================
# REDE, TESTE DE LATENCIA (PING TCP/ICMP) E BLOCO SOLO
# ============================================================
function Test-InternetConnected {
    try { return [System.Net.NetworkInformation.NetworkInterface]::GetIsNetworkAvailable() } catch { return $true }
}

# --- Rede async (Runspace isolado) - nao bloqueia a UI ---
if ($null -eq $global:NetResultQueue) {
    $global:NetResultQueue = [System.Collections.Concurrent.ConcurrentQueue[object]]::new()
}
$global:BgPriceBusy       = $false
$global:BgUpdateBusy      = $false
$global:BgPriceStartedAt  = $null
$global:BgUpdateStartedAt = $null
$global:LastPriceUpdatedAt = $null

function Process-NetResultQueue {
    try {
        if ($global:BgPriceBusy -and $null -ne $global:BgPriceStartedAt) {
            if (((Get-Date) - $global:BgPriceStartedAt).TotalSeconds -gt 20) { $global:BgPriceBusy = $false }
        }
        if ($global:BgUpdateBusy -and $null -ne $global:BgUpdateStartedAt) {
            if (((Get-Date) - $global:BgUpdateStartedAt).TotalSeconds -gt 30) { $global:BgUpdateBusy = $false }
        }
    } catch {}

    $item = $null
    while ($global:NetResultQueue.TryDequeue([ref]$item)) {
        try {
            if ($null -eq $item) { continue }
            $kind = [string]$item.Kind
            if ($kind -eq "Price") {
                $global:BgPriceBusy = $false
                $global:LastPriceUpdatedAt = Get-Date
                if ([double]$item.Price -gt 0) {
                    $global:LastBtcUsdValue = [double]$item.Price
                    $global:LastBtcUsdFormatted = ([double]$item.Price).ToString("N2", [System.Globalization.CultureInfo]::InvariantCulture)
                    if ($null -ne $global:btcPriceItem) {
                        $global:btcPriceItem.Text = Get-BtcLineText "BtcNowPrefix" $global:LastBtcUsdFormatted
                    }
                    if ($null -ne $global:statForm -and (-not $global:statForm.IsDisposed) -and ($null -ne $script:stat_lblPrizeUsd)) {
                        $script:stat_lblPrizeUsd.Text = "$(Get-Text 'TtfPrizeUsdPref')$((3.125 * $global:LastBtcUsdValue).ToString('N2', [System.Globalization.CultureInfo]::InvariantCulture))"
                    }
                }
                if (([double]$item.BrlRate -gt 0) -or ([double]$item.EurRate -gt 0)) {
                    Set-FiatFormattedValues ([double]$item.BrlRate) ([double]$item.EurRate)
                }
                if ($null -ne $menu -and $menu.Visible) {
                    try { $menu.PerformLayout(); $menu.Invalidate() } catch {}
                    try {
                        if ($null -ne $global:itemPortalsMenu -and $global:itemPortalsMenu.DropDown.Visible) {
                            $global:itemPortalsMenu.DropDown.PerformLayout()
                            $global:itemPortalsMenu.DropDown.Invalidate()
                        }
                    } catch {}
                }
            }
            elseif ($kind -eq "PriceFail") {
                $global:BgPriceBusy = $false
            }
            elseif ($kind -eq "Update") {
                $global:BgUpdateBusy = $false
                $remoteVerStr = [string]$item.RemoteVer
                if ([string]::IsNullOrWhiteSpace($remoteVerStr)) { continue }
                if ([version]$remoteVerStr -gt [version]$global:VersionNumber) {
                    $wasAvail = $global:UpdateAvailable
                    $global:UpdateAvailable = $true
                    $global:LatestRemoteVersion = $remoteVerStr
                    [ObsidianMenuColors]::IsUpdateAvailable = $true
                    if ($null -ne $global:lnkUpdates) {
                        $global:lnkUpdates.Text = "$(Get-Text 'LinkUpdates') (v$remoteVerStr)"
                    }
                    if ($null -ne $menu) { Set-MenuObsidianTheme $menu }
                    if (-not $wasAvail) {
                        $global:LogQueue.Enqueue("[SISTEMA] Nova versao disponivel para download: v$remoteVerStr (atual: v$($global:VersionNumber))")
                    }
                } else {
                    $global:UpdateAvailable = $false
                    [ObsidianMenuColors]::IsUpdateAvailable = $false
                    if ($null -ne $global:lnkUpdates) { $global:lnkUpdates.Text = Get-Text "LinkUpdates" }
                    if ($null -ne $menu) { Set-MenuObsidianTheme $menu }
                    if (-not $global:VersionCheckDone) {
                        $global:LogQueue.Enqueue("[SISTEMA] Checagem de atualizacao: v$($global:VersionNumber) atualizada (remota: v$remoteVerStr)")
                    }
                }
                $global:VersionCheckDone = $true
            }
            elseif ($kind -eq "UpdateFail") {
                $global:BgUpdateBusy = $false
            }
        } catch {
            try { $global:BgPriceBusy = $false } catch {}
            try { $global:BgUpdateBusy = $false } catch {}
        }
    }
}

function Measure-PoolLatency {
    param([string]$RawTarget)
    if ([string]::IsNullOrWhiteSpace($RawTarget)) { return @{ Success = $false; Ms = 0; Host = "" } }
    $clean = $RawTarget.Trim()
    $targetHost = $clean
    $targetPort = 3333

    if ($clean -match "^(?:stratum\+(?:tcp|ssl)|https?)://([^:/\s]+)(?::(\d+))?") {
        $targetHost = $Matches[1]
        if (-not [string]::IsNullOrWhiteSpace($Matches[2])) { $targetPort = [int]$Matches[2] }
        elseif ($clean -match "^https://") { $targetPort = 443 }
        elseif ($clean -match "^http://")  { $targetPort = 8332 }
    } elseif ($clean -match "^([^:/\s]+):(\d+)$") {
        $targetHost = $Matches[1]
        $targetPort = [int]$Matches[2]
    }

    $hostLabel = "$targetHost`:$targetPort"
    $global:LogQueue.Enqueue("[SISTEMA] [LATENCIA] Iniciando teste de conexao para $hostLabel ...")
    [System.Windows.Forms.Application]::DoEvents()

    $samples = New-Object System.Collections.Generic.List[double]
    for ($i = 1; $i -le 3; $i++) {
        $tcp = New-Object System.Net.Sockets.TcpClient
        $sw  = [System.Diagnostics.Stopwatch]::StartNew()
        try {
            $iar = $tcp.BeginConnect($targetHost, $targetPort, $null, $null)
            if ($iar.AsyncWaitHandle.WaitOne(1800, $false) -and $tcp.Connected) {
                $sw.Stop()
                $msVal = [int][Math]::Max(1, [Math]::Round($sw.Elapsed.TotalMilliseconds))
                $samples.Add($msVal)
                $global:LogQueue.Enqueue("[SISTEMA] [LATENCIA] Disparo $i/3 (TCP $hostLabel): $msVal ms")
            } else {
                $global:LogQueue.Enqueue("[SISTEMA] [LATENCIA] Disparo $i/3 (TCP $hostLabel): Tempo esgotado")
            }
        } catch {
            $global:LogQueue.Enqueue("[SISTEMA] [LATENCIA] Disparo $i/3 (TCP $hostLabel): Falha de socket")
        } finally {
            try { $tcp.Close() } catch {}
        }
        [System.Windows.Forms.Application]::DoEvents()
        Start-Sleep -Milliseconds 80
    }

    if ($samples.Count -eq 0) {
        try {
            $pingObj = New-Object System.Net.NetworkInformation.Ping
            for ($i = 1; $i -le 2; $i++) {
                $rep = $pingObj.Send($targetHost, 1500)
                if ($rep.Status -eq [System.Net.NetworkInformation.IPStatus]::Success) {
                    $msIcmp = [int][Math]::Max(1, $rep.RoundtripTime)
                    $samples.Add([double]$msIcmp)
                    $global:LogQueue.Enqueue("[SISTEMA] [LATENCIA] Disparo Fallback ICMP $i/2 ($targetHost): $msIcmp ms")
                    [System.Windows.Forms.Application]::DoEvents()
                }
            }
            $pingObj.Dispose()
        } catch {}
    }

    if ($samples.Count -gt 0) {
        $avgMs = [int][Math]::Round(($samples | Measure-Object -Average).Average)
        return @{ Success = $true; Ms = [Math]::Max(1, $avgMs); Host = $hostLabel }
    }
    return @{ Success = $false; Ms = 0; Host = $hostLabel }
}

function Test-UrlReachable {
    param([string]$Url)
    if ([string]::IsNullOrWhiteSpace($Url) -or (-not (Test-InternetConnected))) { return $false }
    $cleanUrl = ($Url -replace '#.*$', '').Trim()
    $curlExe = Join-Path $env:SystemRoot "System32\curl.exe"
    if (Test-Path -LiteralPath $curlExe) {
        try {
            $httpCode = & $curlExe -s -L -o NUL -w "%{http_code}" --connect-timeout 2 --max-time 3 -A "Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/124.0.0.0" $cleanUrl 2>$null
            if ($httpCode -match "^(2\d\d|3\d\d)$") { return $true }
        } catch {}
    }
    try {
        $req = [System.Net.HttpWebRequest]::Create($cleanUrl)
        $req.Method = "GET"; $req.Timeout = 2000
        $req.UserAgent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/124.0.0.0"
        $res = $req.GetResponse(); $res.Close()
        return $true
    } catch {}
    return $false
}

function Get-BestUpdateUrl {
    if (Test-UrlReachable $global:UrlDriveUpdates) { return [string]$global:UrlDriveUpdates }
    if (-not [string]::IsNullOrWhiteSpace($global:UrlMegaUpdates)) { return [string]$global:UrlMegaUpdates }
    return [string]$global:UrlDriveUpdates
}

function Open-UpdateDownloadLink {
    $bestUrl = Get-BestUpdateUrl
    if (-not [string]::IsNullOrWhiteSpace($bestUrl)) { try { Start-Process $bestUrl } catch {} }
}

function Open-ActivePoolDashboard {
    if ($global:UseLocalNode) {
        if (-not $global:Visible) { Toggle-LogWindow } else { $global:logForm.Activate() }
        return
    }
    $addr = ($global:Wallet -replace '\..*?$', '').Trim()
    if ($global:PoolUrl -match "(?i)ckpool\.org") {
        Start-Process ("https://solostats.ckpool.org/users/" + $addr)
    } elseif ($global:PoolUrl -match "(?i)kano\.is") {
        Start-Process "https://kano.is/"
    } elseif ($global:PoolUrl -match "(?i)public-pool\.io") {
        Start-Process ($global:UrlPoolDashboard + $addr)
    } elseif ($global:PoolUrl -match "://([^:/]+)") {
        Start-Process ("https://" + $Matches[1])
    } else {
        Start-Process ($global:UrlPoolDashboard + $addr)
    }
}

$global:shareBalloonTimer = New-Object System.Windows.Forms.Timer
$global:shareBalloonTimer.Interval = 150
$global:shareBalloonTimer.Add_Tick({
    $global:shareBalloonTimer.Stop()
    try { $global:notifyIcon.ShowBalloonTip(3000, "$($global:ShortVersion)", (Get-Text "ShareCopiedShort"), [System.Windows.Forms.ToolTipIcon]::Info) } catch {}
})

function Invoke-ShareMinerIsma {
    try {
        Play-EffectSound $global:SfxShareHarpsichord
        $shareUrl = Get-BestUpdateUrl
        [System.Windows.Forms.Clipboard]::SetText([string]$shareUrl)
        if ($null -ne $global:itemCopyShareLink) { $global:itemCopyShareLink.Text = Get-Text "ShareCopiedShort" }
        $global:LogQueue.Enqueue("[SISTEMA] $(Get-Text 'ShareCopiedMsg') ($shareUrl)")
        $global:shareBalloonTimer.Stop(); $global:shareBalloonTimer.Start()
    } catch {}
}

function Open-FallbackUrlList {
    param([string[]]$Candidates)
    foreach ($u in $Candidates) {
        if (-not [string]::IsNullOrWhiteSpace($u) -and (Test-UrlReachable $u)) {
            try { Start-Process $u } catch {}
            return
        }
    }
    if ($Candidates.Count -gt 0 -and (-not [string]::IsNullOrWhiteSpace($Candidates[0]))) {
        try { Start-Process $Candidates[0] } catch {}
    }
}

function Open-HalvingLink        { Open-FallbackUrlList @($global:UrlHalving1, $global:UrlHalving2, $global:UrlHalving3) }
function Open-LightningIntroLink { Open-FallbackUrlList @($global:UrlLightningInfo1, $global:UrlLightningInfo2) }

function Fetch-UrlTextContent {
    param([string]$Url)
    if ([string]::IsNullOrWhiteSpace($Url) -or (-not (Test-InternetConnected))) { return "" }
    $curlExe = Join-Path $env:SystemRoot "System32\curl.exe"
    if (Test-Path -LiteralPath $curlExe) {
        try {
            $out = & $curlExe -s -L --connect-timeout 2 --max-time 3 -H "Cache-Control: no-cache" -H "Pragma: no-cache" -A "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36" $Url 2>$null
            if ($null -ne $out) {
                $txt = ($out -join "`n").Trim()
                if (-not [string]::IsNullOrWhiteSpace($txt)) { return $txt }
            }
        } catch {}
    }
    try {
        try { [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12 -bor 3072 -bor 12288 } catch {}
        $req = [System.Net.HttpWebRequest]::Create($Url)
        $req.Method = "GET"; $req.Timeout = 2500
        $req.UserAgent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36"
        $req.Headers.Add("Cache-Control", "no-cache")
        $res = $req.GetResponse(); $stream = $res.GetResponseStream()
        $reader = New-Object System.IO.StreamReader($stream)
        $txt = $reader.ReadToEnd()
        $reader.Close(); $stream.Close(); $res.Close()
        if (-not [string]::IsNullOrWhiteSpace($txt)) { return $txt.Trim() }
    } catch {}
    return ""
}

function Extract-VersionFromText {
    param([string]$Content)
    if ([string]::IsNullOrWhiteSpace($Content)) { return $null }
    $searchTarget = $Content
    if ($Content -match "(?i)<html|<!doctype") {
        if ($Content -match '(?is)<div[^>]*class="[^"]*entry-text[^"]*"[^>]*>(.*?)</div>') { $searchTarget = $Matches[1] -replace '<[^>]+>', ' ' }
        elseif ($Content -match '(?is)<article[^>]*>(.*?)</article>') { $searchTarget = $Matches[1] -replace '<[^>]+>', ' ' }
        elseif ($Content -match '(?is)<meta[^>]*name="description"[^>]*content="([^"]+)"') { $searchTarget = $Matches[1] }
        else { return $null }
    }
    if ($searchTarget -match "(?i)\bv?(\d+\.\d+(?:\.\d+)*)\b") { return $Matches[1] }
    return $null
}

function Check-MinerUpdate {
    if ($global:BgUpdateBusy) { return }
    if ([string]::IsNullOrWhiteSpace($global:VersionCheckUrl) -or (-not (Test-InternetConnected))) { return }

    $baseUrl = $global:VersionCheckUrl.Trim().TrimEnd('/')
    $urls = New-Object System.Collections.Generic.List[string]
    if ($baseUrl -match "^https?://rentry\.(co|org)/[^/]+$") {
        $altHost = if ($baseUrl -match "rentry\.co") { $baseUrl -replace "rentry\.co", "rentry.org" } else { $baseUrl -replace "rentry\.org", "rentry.co" }
        [void]$urls.Add("$baseUrl/raw"); [void]$urls.Add("$altHost/raw")
        [void]$urls.Add($baseUrl); [void]$urls.Add($altHost)
    } else {
        [void]$urls.Add($baseUrl)
    }

    $global:BgUpdateBusy = $true
    $global:BgUpdateStartedAt = Get-Date
    $urlArray = @($urls.ToArray())
    $queueRef = $global:NetResultQueue

    try {
        $runspace = [runspacefactory]::CreateRunspace()
        $runspace.Open()
        $ps = [powershell]::Create()
        $ps.Runspace = $runspace
        [void]$ps.AddScript({
            param([string[]]$UrlList)
            $remoteVer = $null
            foreach ($u in $UrlList) {
                if ([string]::IsNullOrWhiteSpace($u)) { continue }
                try {
                    $wc = New-Object System.Net.WebClient
                    $wc.Encoding = [System.Text.Encoding]::UTF8
                    $wc.Headers.Add("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/124.0.0.0")
                    $txt = $wc.DownloadString($u)
                    $wc.Dispose()
                    if ([string]::IsNullOrWhiteSpace($txt)) { continue }
                    $searchTarget = $txt
                    if ($txt -match "(?i)<html|<!doctype") {
                        if ($txt -match '(?is)<div[^>]*class="[^"]*entry-text[^"]*"[^>]*>(.*?)</div>') {
                            $searchTarget = $Matches[1] -replace '<[^>]+>', ' '
                        } elseif ($txt -match '(?is)<article[^>]*>(.*?)</article>') {
                            $searchTarget = $Matches[1] -replace '<[^>]+>', ' '
                        } else { continue }
                    }
                    if ($searchTarget -match "(?i)\bv?(\d+\.\d+(?:\.\d+)*)\b") {
                        $remoteVer = $Matches[1]
                        break
                    }
                } catch {}
            }
            return $remoteVer
        }).AddArgument($urlArray)

        $handle = $ps.BeginInvoke()
        if ($null -eq $global:UpdateAsyncState) {
            $global:UpdateAsyncState = [pscustomobject]@{ PS = $null; Handle = $null; RS = $null }
        }
        $global:UpdateAsyncState.PS = $ps
        $global:UpdateAsyncState.Handle = $handle
        $global:UpdateAsyncState.RS = $runspace
    } catch {
        $global:BgUpdateBusy = $false
    }
}

function Complete-MinerUpdateAsyncIfNeeded {
    try {
        if ($null -eq $global:UpdateAsyncState -or $null -eq $global:UpdateAsyncState.Handle) { return }
        if (-not $global:UpdateAsyncState.Handle.IsCompleted) { return }
        $ps = $global:UpdateAsyncState.PS
        $handle = $global:UpdateAsyncState.Handle
        $rs = $global:UpdateAsyncState.RS
        $global:UpdateAsyncState.PS = $null
        $global:UpdateAsyncState.Handle = $null
        $global:UpdateAsyncState.RS = $null
        $output = $null
        try { $output = $ps.EndInvoke($handle) } catch {}
        try { $ps.Dispose() } catch {}
        try { if ($null -ne $rs) { $rs.Close(); $rs.Dispose() } } catch {}
        $remoteVer = $null
        if ($null -ne $output -and $output.Count -gt 0) { $remoteVer = [string]$output[0] }
        if ([string]::IsNullOrWhiteSpace($remoteVer)) {
            [void]$global:NetResultQueue.Enqueue([pscustomobject]@{ Kind = "UpdateFail" })
        } else {
            [void]$global:NetResultQueue.Enqueue([pscustomobject]@{ Kind = "Update"; RemoteVer = $remoteVer })
        }
    } catch {
        $global:BgUpdateBusy = $false
    }
}

function Check-LastSoloBlock {
    if (-not (Test-InternetConnected)) { return }
    $soloPools = [ordered]@{
        "Public Pool" = "https://mempool.space/api/v1/mining/pool/public-pool/blocks"
        "Solo CK"     = "https://mempool.space/api/v1/mining/pool/solock/blocks"
        "Kano Solo"   = "https://mempool.space/api/v1/mining/pool/kano/blocks"
    }
    $bestHeight = $global:LastSoloBlockHeight; $bestTime = $global:LastSoloBlockTime
    $bestPool = $global:LastSoloBlockPool; $bestReward = $global:LastSoloBlockReward; $updatedNow = $false

    foreach ($entry in $soloPools.GetEnumerator()) {
        try {
            $rawJson = Fetch-UrlTextContent ([string]$entry.Value)
            if (-not [string]::IsNullOrWhiteSpace($rawJson) -and $rawJson.StartsWith("[")) {
                $blocks = $rawJson | ConvertFrom-Json
                if (($null -ne $blocks) -and ($blocks.Count -gt 0)) {
                    $b = $blocks[0]; $bHeight = [int]$b.height
                    if ($bHeight -gt $bestHeight) {
                        $bestHeight = $bHeight; $bestPool = [string]$entry.Key
                        $bestTime = ([DateTimeOffset]::FromUnixTimeSeconds([long]$b.timestamp)).LocalDateTime.ToString("yyyy-MM-dd HH:mm")
                        $bestReward = if (($null -ne $b.extras) -and ($null -ne $b.extras.reward)) {
                            (([double]$b.extras.reward) / 100000000.0).ToString("N3", [System.Globalization.CultureInfo]::InvariantCulture) + " BTC"
                        } else { "3.125+ BTC" }
                        $updatedNow = $true
                    }
                }
            }
        } catch {}
    }

    if ($updatedNow -and ($bestHeight -gt 0)) {
        $isNewDiscovery = ($global:LastSoloBlockHeight -gt 0) -and ($bestHeight -gt $global:LastSoloBlockHeight)
        $global:LastSoloBlockHeight = $bestHeight; $global:LastSoloBlockTime = $bestTime
        $global:LastSoloBlockPool = $bestPool; $global:LastSoloBlockReward = $bestReward
        Save-MinerConfig
        $global:LogQueue.Enqueue("[SISTEMA] Ultimo Bloco Miner Solo na rede: #$bestHeight ($bestPool) em $bestTime | Premio: $bestReward")
        if ($null -ne $global:statForm -and (-not $global:statForm.IsDisposed) -and ($null -ne $script:stat_populateVisors)) {
            try { & $script:stat_populateVisors } catch {}
        }
        if ($isNewDiscovery) {
            try { $global:notifyIcon.ShowBalloonTip(6000, "$($global:ShortVersion) - Bloco Solo na Rede!", "Um Minerador Solo ($bestPool) encontrou o Bloco #$bestHeight ($bestReward)!", [System.Windows.Forms.ToolTipIcon]::Info) } catch {}
        }
    }
}

function Open-GameWindow {
    param([string]$Url)
    if ([string]::IsNullOrWhiteSpace($Url)) { return }
    try {
        $workArea = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
        $winW = [Math]::Min(1024, [Math]::Max(800, $workArea.Width - 40))
        $winH = [Math]::Min(768, [Math]::Max(600, $workArea.Height - 40))
        $posX = [Math]::Max(10, [int](($workArea.Width - $winW) / 2))
        $posY = [Math]::Max(10, [int](($workArea.Height - $winH) / 2))

        $gameProfileDir = Join-Path $env:TEMP "MinerIsma_GameApp"
        $prefFile = Join-Path $gameProfileDir "Default\Preferences"
        if (Test-Path -LiteralPath $prefFile) { Remove-Item -LiteralPath $prefFile -Force -ErrorAction SilentlyContinue }

        $q = [char]34
        $appArgs = "--user-data-dir=$q$gameProfileDir$q --app=$q$Url$q --window-size=$winW,$winH --window-position=$posX,$posY --no-first-run --no-default-browser-check"
        $browsers = @(
            (Join-Path ${env:ProgramFiles(x86)} "Microsoft\Edge\Application\msedge.exe"),
            (Join-Path $env:ProgramFiles "Microsoft\Edge\Application\msedge.exe"),
            (Join-Path $env:ProgramFiles "Google\Chrome\Application\chrome.exe"),
            (Join-Path ${env:ProgramFiles(x86)} "Google\Chrome\Application\chrome.exe")
        )
        foreach ($bp in $browsers) {
            if (($null -ne $bp) -and (Test-Path -LiteralPath $bp)) { Start-Process -FilePath $bp -ArgumentList $appArgs; return }
        }
        Start-Process $Url
    } catch { try { Start-Process $Url } catch {} }
}

function Initialize-CpuDetection {
    try {
        $cpuName = (Get-CimInstance Win32_Processor | Select-Object -First 1).Name
        $global:LogQueue.Enqueue("[SISTEMA] Processador detectado: $cpuName ($($global:LogicalCores) Threads)")
        $bestExe = $global:MinerExeName

        if ($cpuName -match "AMD") {
            if ($cpuName -match "Ryzen.+ 7\d2\d")                                                                   { $bestExe = "cpuminer-avx2-sha.exe" }
            elseif ($cpuName -match "Ryzen.+ (7\d3\d|[56]\d{3})")                                                   { $bestExe = "cpuminer-avx2-sha-vaes.exe" }
            elseif ($cpuName -match "Ryzen.+ ([789]\d{3}|AI\b)")                                                    { $bestExe = "cpuminer-avx512-sha-vaes.exe" }
            elseif ($cpuName -match "Ryzen|EPYC|Threadripper|Athlon.*(2[0-4]0|3000|3050|3150|7[12]20|Gold|Silver)") { $bestExe = "cpuminer-avx2-sha.exe" }
            elseif ($cpuName -match "\bFX\b|\bA(4|6|8|10|12)-")                                                     { $bestExe = "cpuminer-avx.exe" }
        } elseif ($cpuName -match "Intel") {
            if ($cpuName -match "Xeon") {
                if ($cpuName -match "E-23\d{2}|W-13\d{2}|W\d?-[23][4-9]\d{2}|(Bronze|Silver|Gold|Platinum|Max)\s*\d[3-9]\d{2}") { $bestExe = "cpuminer-avx512-sha-vaes.exe" }
                elseif ($cpuName -match "E-2[4-9]\d{2}")                                                                        { $bestExe = "cpuminer-avx2-sha-vaes.exe" }
                elseif ($cpuName -match "v[3-6]\b|E-2[12]\d{2}|W-(12|21|22|31|32)\d{2}|(Bronze|Silver|Gold|Platinum)\s*\d[12]\d{2}|D-[12]\d{3}") { $bestExe = "cpuminer-avx2.exe" }
                else                                                                                                            { $bestExe = "cpuminer-avx.exe" }
            } elseif ($cpuName -match "Core.*(Ultra|\b[3579]\s+(processor\s+)?[1-9]\d{2})|i\d-(1[2-9]|[2-9]\d)\d{3}|\bN(9[57]|100|150|200|250|300|305|350|355)\b") { $bestExe = "cpuminer-avx2-sha-vaes.exe" }
            elseif ($cpuName -match "i\d-11\d{3}")                                                                  { $bestExe = "cpuminer-avx512-sha-vaes.exe" }
            elseif ($cpuName -match "i\d-(10|[4-9])\d{3}")                                                          { $bestExe = "cpuminer-avx2.exe" }
            elseif ($cpuName -match "i\d-[23]\d{3}")                                                                { $bestExe = "cpuminer-avx.exe" }
        }

        $testPath = Join-Path $global:BasePath $bestExe
        if (Test-Path $testPath) {
            $global:DetectedMinerExe = $bestExe; $global:MinerExe = $testPath
            $global:LogQueue.Enqueue("[SISTEMA] Motor Otimizado Selecionado: $bestExe")
        } else {
            $global:LogQueue.Enqueue("[SISTEMA] Motor ($bestExe) nao encontrado. Usando curinga: $($global:MinerExeName)")
            $global:DetectedMinerExe = $global:MinerExeName; $global:MinerExe = Join-Path $global:BasePath $global:DetectedMinerExe
        }
    } catch {
        $global:LogQueue.Enqueue("[SISTEMA] Falha na auto-deteccao de CPU. Usando curinga padrao.")
        $global:DetectedMinerExe = $global:MinerExeName; $global:MinerExe = Join-Path $global:BasePath $global:DetectedMinerExe
    }
}

function Test-WalletConfigured {
    if ([string]::IsNullOrWhiteSpace($global:Wallet)) { return $false }
    $addr = ($global:Wallet -replace '\..*?$', '').Trim()
    return ((-not [string]::IsNullOrWhiteSpace($addr)) -and ($addr -ne "minha_carteira"))
}

$global:ConfigTamperDetected = $false
$global:PreviousSafeWallet   = ""
$global:PreviousSafePool     = ""
$global:PreviousSafeNode     = $false
$global:NextProcessVerifyAt  = (Get-Date).AddHours(6)

function Get-WalletSeal {
    param(
        [string]$WalletVal,
        [string]$PoolVal,
        [bool]$NodeVal,
        [string]$SaltPrefix = "MinerIsma-WalletSeal-Core"
    )
    $sha = $null
    try {
        $raw   = "$SaltPrefix|$($WalletVal.Trim())|$($PoolVal.Trim())|$NodeVal"
        $bytes = [System.Text.Encoding]::UTF8.GetBytes($raw)
        $sha   = [System.Security.Cryptography.SHA256]::Create()
        $hash  = $sha.ComputeHash($bytes)
        return ([System.BitConverter]::ToString($hash) -replace '-', '').ToLower()
    } catch {
        return ""
    } finally {
        if ($null -ne $sha) { $sha.Dispose() }
    }
}

function Test-AnyValidWalletSeal {
    param([string]$SealHex, [string]$WalletVal, [string]$PoolVal, [bool]$NodeVal)
    if ([string]::IsNullOrWhiteSpace($SealHex)) { return $false }
    $cleanSeal = $SealHex.Trim().ToLower()
    foreach ($prefix in @("MinerIsma-WalletSeal-Core", "MinerIsma-Seal-v2.3.1", "MinerIsma-Seal-v2.3.0", "MinerIsma-Seal-v2.2.2")) {
        $candidate = Get-WalletSeal $WalletVal $PoolVal $NodeVal $prefix
        if ((-not [string]::IsNullOrWhiteSpace($candidate)) -and ($cleanSeal -eq $candidate)) {
            return $true
        }
    }
    return $false
}

function Format-MaskedWallet {
    param([string]$RawWallet)
    if ([string]::IsNullOrWhiteSpace($RawWallet)) { return "---" }
    $addr = ($RawWallet -replace '\..*?$', '').Trim()
    if ([string]::IsNullOrWhiteSpace($addr) -or ($addr -eq "minha_carteira")) { return $addr }
    if ($addr.Length -le 15) { return $addr }
    return ($addr.Substring(0, 6) + " . . . " + $addr.Substring($addr.Length - 6))
}

function Update-ConsoleTitleWallet {
    if ($null -ne $global:logForm -and (-not $global:logForm.IsDisposed)) {
        $global:logForm.Text = "$($global:ShortVersion) - Console | Carteira: $(Format-MaskedWallet $global:Wallet)$(Get-LoadingSuffix)"
    }
}

function Resolve-SafeThreadProfile {
    param([int]$RequestedThreads)
    if ($global:ThreadProfiles.Contains($RequestedThreads)) { return $RequestedThreads }
    $bestKey  = $global:FactoryDefaultThreads
    $bestDiff = 9999
    foreach ($k in $global:ThreadProfiles.Keys) {
        $ki   = [int]$k
        $diff = [Math]::Abs($ki - $RequestedThreads)
        if (($diff -lt $bestDiff) -or (($diff -eq $bestDiff) -and ($ki -lt $bestKey))) {
            $bestDiff = $diff
            $bestKey  = $ki
        }
    }
    return $bestKey
}

function Convert-HHMMToMinutes {
    param([string]$TimeStr)
    if ([string]::IsNullOrWhiteSpace($TimeStr)) { return -1 }
    if ($TimeStr.Trim() -match '^([01]?\d|2[0-3]):([0-5]\d)$') {
        return (([int]$Matches[1] * 60) + [int]$Matches[2])
    }
    return -1
}

function Format-HHMMString {
    param([string]$TimeStr)
    $mins = Convert-HHMMToMinutes $TimeStr
    if ($mins -lt 0) { return $TimeStr.Trim() }
    $h = [int][Math]::Floor($mins / 60)
    $m = [int]($mins % 60)
    return ("{0:D2}:{1:D2}" -f $h, $m)
}

function Get-SlotDurationMinutes {
    param([int]$StartMin, [int]$EndMin)
    if (($StartMin -lt 0) -or ($EndMin -lt 0) -or ($StartMin -eq $EndMin)) { return 0 }
    if ($EndMin -gt $StartMin) { return ($EndMin - $StartMin) }
    return ((1440 - $StartMin) + $EndMin)
}

function Get-DefaultTimerSlots {
    $keysSorted = @($global:ThreadProfiles.Keys | ForEach-Object { [int]$_ } | Sort-Object)
    $lowTh  = if ($keysSorted.Count -gt 0) { [string]$keysSorted[0] } else { [string]$global:FactoryDefaultThreads }
    $defTh  = [string]$global:FactoryDefaultThreads
    $highTh = if ($keysSorted.Count -gt 0) { [string]$keysSorted[$keysSorted.Count - 1] } else { [string]$global:MaxProfileThreads }
    return @(
        [ordered]@{ Enabled = $false; Name = ""; Start = "08:00"; End = "18:00"; Days = "0111110"; Action = $lowTh  },
        [ordered]@{ Enabled = $false; Name = ""; Start = "23:00"; End = "07:00"; Days = "1111111"; Action = $highTh },
        [ordered]@{ Enabled = $false; Name = ""; Start = "19:00"; End = "22:00"; Days = "1111111"; Action = "PAUSE" },
        [ordered]@{ Enabled = $false; Name = ""; Start = "12:00"; End = "14:00"; Days = "1000001"; Action = $defTh  },
        [ordered]@{ Enabled = $false; Name = ""; Start = "14:00"; End = "18:00"; Days = "1000001"; Action = $defTh  }
    )
}

function Normalize-TimerAction {
    param([string]$RawAction)
    if ([string]::IsNullOrWhiteSpace($RawAction)) { return [string]$global:FactoryDefaultThreads }
    $up = $RawAction.Trim().ToUpper()
    if ($up -in @("PAUSE", "HARD")) { return $up }
    $parsed = 0
    if ([int]::TryParse($up, [ref]$parsed) -and ($parsed -gt 0)) {
        return [string](Resolve-SafeThreadProfile $parsed)
    }
    return [string]$global:FactoryDefaultThreads
}

function Initialize-TimerConfig {
    $global:TimerBaseAction = Normalize-TimerAction $global:TimerBaseAction
    $defaults = Get-DefaultTimerSlots
    $result   = @()
    for ($i = 0; $i -lt 5; $i++) {
        $def = $defaults[$i]
        $src = if (($null -ne $global:LoadedTimerSlots) -and ($i -lt $global:LoadedTimerSlots.Count)) { $global:LoadedTimerSlots[$i] } else { $null }
        if ($null -ne $src) {
            $daysStr = if (([string]$src.Days) -match '^[01]{7}$') { [string]$src.Days } else { [string]$def.Days }
            $sStr    = if ((Convert-HHMMToMinutes ([string]$src.Start)) -ge 0) { Format-HHMMString ([string]$src.Start) } else { [string]$def.Start }
            $eStr    = if ((Convert-HHMMToMinutes ([string]$src.End)) -ge 0)   { Format-HHMMString ([string]$src.End) }   else { [string]$def.End }
            $nStr    = if ($null -ne $src.Name) { ([string]$src.Name).Trim() } else { "" }
            $result += [ordered]@{
                Enabled = [bool]$src.Enabled
                Name    = $nStr
                Start   = $sStr
                End     = $eStr
                Days    = $daysStr
                Action  = (Normalize-TimerAction ([string]$src.Action))
            }
        } else {
            $result += $def
        }
    }
    $global:TimerSlots = $result
}

function Format-TimerActionDisplay {
    param([string]$ActionCode)
    $up = ([string]$ActionCode).Trim().ToUpper()
    if ($up -eq "PAUSE") { return (Get-Text "TmrActPause") }
    if ($up -eq "HARD")  { return (Get-Text "TmrActHard") }
    return "$up Threads"
}

function Format-TimerDaysSummary {
    param([string]$DaysBits)
    if ($DaysBits -eq "1111111") { return (Get-Text "TmrAllDays") }
    $names = (Get-Text "TmrDaysNames") -split ','
    $picked = @()
    for ($d = 0; $d -lt 7; $d++) {
        if (($d -lt $DaysBits.Length) -and ($DaysBits[$d] -eq '1') -and ($d -lt $names.Count)) {
            $picked += $names[$d]
        }
    }
    if ($picked.Count -eq 0) { return "---" }
    return ($picked -join ", ")
}

function Test-HardProfileAvailable {
    if (-not [string]::IsNullOrWhiteSpace($global:SavedHardExtraArgs)) { return $true }
    if ($global:UseHardMode -and ($global:ExtraArgs -match '(?:^|\s)(?:-t|--threads)\b')) { return $true }
    return $false
}

function Test-TimerSlotsValidation {
    param([bool]$IsEnabled, [string]$BaseAction, [array]$Slots)
    if (-not $IsEnabled) { return @{ Valid = $true; Error = "" } }

    if (($BaseAction -eq "HARD") -and (-not (Test-HardProfileAvailable))) {
        return @{ Valid = $false; Error = (Get-Text "TmrErrNoHard") }
    }

    $intervalsBySlot = @{}
    for ($i = 0; $i -lt $Slots.Count; $i++) {
        $s = $Slots[$i]
        $slotNum = $i + 1
        if (-not [bool]$s.Enabled) { continue }

        $sMin = Convert-HHMMToMinutes ([string]$s.Start)
        $eMin = Convert-HHMMToMinutes ([string]$s.End)
        if (($sMin -lt 0) -or ($eMin -lt 0)) {
            return @{ Valid = $false; Error = ((Get-Text "TmrErrTime") -f $slotNum) }
        }
        $dur = Get-SlotDurationMinutes $sMin $eMin
        if ($dur -lt 60) {
            return @{ Valid = $false; Error = ((Get-Text "TmrErrMinDur") -f $slotNum) }
        }
        $daysStr = [string]$s.Days
        if ($daysStr -notmatch '1') {
            return @{ Valid = $false; Error = ((Get-Text "TmrErrNoDays") -f $slotNum) }
        }
        if (([string]$s.Action -eq "HARD") -and (-not (Test-HardProfileAvailable))) {
            return @{ Valid = $false; Error = (Get-Text "TmrErrNoHard") }
        }

        $slotIv = New-Object System.Collections.Generic.List[object]
        for ($d = 0; $d -lt 7; $d++) {
            if ($daysStr[$d] -eq '1') {
                $wStart = ($d * 1440) + $sMin
                $wEnd   = $wStart + $dur
                if ($wEnd -le 10080) {
                    $slotIv.Add([pscustomobject]@{ S = $wStart; E = $wEnd })
                } else {
                    $slotIv.Add([pscustomobject]@{ S = $wStart; E = 10080 })
                    $slotIv.Add([pscustomobject]@{ S = 0; E = ($wEnd - 10080) })
                }
            }
        }
        $intervalsBySlot[$slotNum] = $slotIv
    }

    $activeNums = @($intervalsBySlot.Keys | Sort-Object)
    for ($a = 0; $a -lt $activeNums.Count; $a++) {
        for ($b = $a + 1; $b -lt $activeNums.Count; $b++) {
            $nA = $activeNums[$a]; $nB = $activeNums[$b]
            foreach ($ivA in $intervalsBySlot[$nA]) {
                foreach ($ivB in $intervalsBySlot[$nB]) {
                    if (($ivA.S -lt $ivB.E) -and ($ivB.S -lt $ivA.E)) {
                        return @{ Valid = $false; Error = ((Get-Text "TmrErrOverlap") -f $nA, $nB) }
                    }
                }
            }
        }
    }
    return @{ Valid = $true; Error = "" }
}

function Build-TimerSummaryText {
    param([bool]$IsEnabled, [string]$BaseAction, [array]$Slots)
    $nl    = [Environment]::NewLine
    $lines = New-Object System.Collections.Generic.List[string]
    if (-not $IsEnabled) {
        $lines.Add((Get-Text "TmrPreviewOff"))
    }
    $lines.Add("$(Get-Text 'TmrBaseTag') ($(Get-Text 'TmrOtherHours')): $(Format-TimerActionDisplay $BaseAction)")
    $slotWord = Get-Text "TmrSlotWord"
    for ($i = 0; $i -lt $Slots.Count; $i++) {
        $s = $Slots[$i]
        if (-not [bool]$s.Enabled) { continue }
        $nTag = if (-not [string]::IsNullOrWhiteSpace([string]$s.Name)) { " [$(([string]$s.Name).Trim())]" } else { "" }
        $dSum = Format-TimerDaysSummary ([string]$s.Days)
        $aSum = Format-TimerActionDisplay ([string]$s.Action)
        $lines.Add("$slotWord $($i + 1)$nTag`: $dSum | $($s.Start) - $($s.End) -> $aSum")
    }
    return ($lines -join $nl)
}

function Get-ActiveTimerSlot {
    param([datetime]$Now = (Get-Date))
    $curDay  = [int]$Now.DayOfWeek
    $prevDay = ($curDay + 6) % 7
    $curMin  = ($Now.Hour * 60) + $Now.Minute
    $slotW   = Get-Text "TmrSlotWord"

    for ($i = 0; $i -lt $global:TimerSlots.Count; $i++) {
        $s = $global:TimerSlots[$i]
        if (-not [bool]$s.Enabled) { continue }
        $sMin = Convert-HHMMToMinutes ([string]$s.Start)
        $eMin = Convert-HHMMToMinutes ([string]$s.End)
        if (($sMin -lt 0) -or ($eMin -lt 0) -or ($sMin -eq $eMin)) { continue }
        $daysStr = [string]$s.Days
        if ($daysStr.Length -ne 7) { continue }

        $matched = $false
        if ($eMin -gt $sMin) {
            if (($daysStr[$curDay] -eq '1') -and ($curMin -ge $sMin) -and ($curMin -lt $eMin)) { $matched = $true }
        } else {
            if (($daysStr[$curDay] -eq '1') -and ($curMin -ge $sMin)) { $matched = $true }
            elseif (($daysStr[$prevDay] -eq '1') -and ($curMin -lt $eMin)) { $matched = $true }
        }
        if ($matched) {
            $nTag = if (-not [string]::IsNullOrWhiteSpace([string]$s.Name)) { " ($(([string]$s.Name).Trim()))" } else { "" }
            $act  = Normalize-TimerAction ([string]$s.Action)
            return @{
                Id         = "SLOT_$($i + 1)"
                Label      = "$slotW $($i + 1)$nTag"
                Action     = $act
                ActionDesc = (Format-TimerActionDisplay $act)
                EndTime    = [string]$s.End
            }
        }
    }

    $baseAct = Normalize-TimerAction $global:TimerBaseAction
    return @{
        Id         = "BASE"
        Label      = (Get-Text "TmrBaseTag")
        Action     = $baseAct
        ActionDesc = (Format-TimerActionDisplay $baseAct)
        EndTime    = ""
    }
}

Initialize-TimerConfig

function Save-MinerConfig {
    if ($global:ConfigTamperDetected) { return }
    try {
        $sealHex = Get-WalletSeal $global:Wallet $global:PoolUrl $global:UseLocalNode
        $jsonOut = @{
            LastThreads         = $global:CurrentThreads
            Wallet              = $global:Wallet
            PoolUrl             = $global:PoolUrl
            ExtraArgs           = $global:ExtraArgs
            UseLocalNode        = $global:UseLocalNode
            NodeRpcUrl          = $global:NodeRpcUrl
            NodeRpcAuth         = $global:NodeRpcAuth
            UseHardMode         = $global:UseHardMode
            SavedHardExtraArgs  = $global:SavedHardExtraArgs
            StartupDelay        = $global:ConfiguredDelay
            SoundFileName       = $global:SoundFileName
            StartupInitialized  = $global:StartupInitialized
            StartupEnabled      = $global:StartupEnabled
            PulseMode           = $global:PulseMode
            Language            = $global:Language
            Theme               = $global:Theme
            LastBlockHeight     = $global:CurrentBlockHeight
            LastSoloBlockHeight = $global:LastSoloBlockHeight
            LastSoloBlockTime   = $global:LastSoloBlockTime
            LastSoloBlockPool   = $global:LastSoloBlockPool
            LastSoloBlockReward = $global:LastSoloBlockReward
            WalletSeal          = $sealHex
            TimerEnabled        = $global:TimerEnabled
            TimerBaseAction     = $global:TimerBaseAction
            TimerSlots          = $global:TimerSlots
        } | ConvertTo-Json -Depth 5
        $jsonOut | Out-File -FilePath $global:ConfigFile -Encoding utf8
        $jsonOut | Out-File -FilePath $global:BackupConfigFile -Encoding utf8
    } catch {}
}

function Test-ConfigIntegrity {
    if (-not (Test-WalletConfigured)) { return }

    $backupWallet = ""
    $backupPool   = $global:DefaultPoolUrl
    $backupNode   = $false
    $backupSeal   = ""
    if (Test-Path -LiteralPath $global:BackupConfigFile) {
        try {
            $bCfg = Get-Content -LiteralPath $global:BackupConfigFile -Raw | ConvertFrom-Json
            if (-not [string]::IsNullOrWhiteSpace([string]$bCfg.Wallet))     { $backupWallet = [string]$bCfg.Wallet }
            if (-not [string]::IsNullOrWhiteSpace([string]$bCfg.PoolUrl))    { $backupPool   = [string]$bCfg.PoolUrl }
            if ($null -ne $bCfg.UseLocalNode)                                { $backupNode   = [bool]$bCfg.UseLocalNode }
            if (-not [string]::IsNullOrWhiteSpace([string]$bCfg.WalletSeal)) { $backupSeal   = ([string]$bCfg.WalletSeal).Trim().ToLower() }
        } catch {}
    }

    $backupHasWallet = (-not [string]::IsNullOrWhiteSpace($backupWallet))
    $backupSealValid = $backupHasWallet -and (Test-AnyValidWalletSeal $backupSeal $backupWallet $backupPool $backupNode)
    $sameAsBackup    = $backupHasWallet -and
                       ($global:Wallet.Trim() -eq $backupWallet.Trim()) -and
                       ($global:PoolUrl.Trim() -eq $backupPool.Trim()) -and
                       ($global:UseLocalNode -eq $backupNode)

    $expectedSeal = Get-WalletSeal $global:Wallet $global:PoolUrl $global:UseLocalNode
    $loadedSeal   = $global:LoadedWalletSeal.Trim().ToLower()

    if (-not [string]::IsNullOrWhiteSpace($loadedSeal)) {
        if (Test-AnyValidWalletSeal $loadedSeal $global:Wallet $global:PoolUrl $global:UseLocalNode) {
            $global:PreviousSafeWallet = $global:Wallet
            $global:PreviousSafePool   = $global:PoolUrl
            $global:PreviousSafeNode   = $global:UseLocalNode
            if ($loadedSeal -ne $expectedSeal) {
                Save-MinerConfig
            } else {
                try { Copy-Item -LiteralPath $global:ConfigFile -Destination $global:BackupConfigFile -Force -ErrorAction SilentlyContinue } catch {}
            }
        } elseif ($backupSealValid -and $sameAsBackup) {
            # Recuperacao de arquivo com valores identicos ao backup autenticado: ressela sem alarme falso
            $global:PreviousSafeWallet = $global:Wallet
            $global:PreviousSafePool   = $global:PoolUrl
            $global:PreviousSafeNode   = $global:UseLocalNode
            Save-MinerConfig
        } else {
            $global:ConfigTamperDetected = $true
            if ($backupSealValid -or ($backupHasWallet -and [string]::IsNullOrWhiteSpace($backupSeal))) {
                $global:PreviousSafeWallet = $backupWallet
                $global:PreviousSafePool   = $backupPool
                $global:PreviousSafeNode   = $backupNode
            }
        }
    } elseif ($backupSealValid) {
        if ($sameAsBackup) {
            # Arquivo restaurado/recriado sem selo, mas com a mesma carteira/pool do backup: ressela silenciosamente
            $global:PreviousSafeWallet = $global:Wallet
            $global:PreviousSafePool   = $global:PoolUrl
            $global:PreviousSafeNode   = $global:UseLocalNode
            Save-MinerConfig
        } else {
            $global:ConfigTamperDetected = $true
            $global:PreviousSafeWallet   = $backupWallet
            $global:PreviousSafePool     = $backupPool
            $global:PreviousSafeNode     = $backupNode
        }
    } else {
        # Migracao de versao anterior sem selo: gera o selo permanente automaticamente
        $global:PreviousSafeWallet = $global:Wallet
        $global:PreviousSafePool   = $global:PoolUrl
        $global:PreviousSafeNode   = $global:UseLocalNode
        Save-MinerConfig
    }
}

function Invoke-VerifyMinerProcessIntegrity {
    if ($global:IsPaused -or $global:ConfigTamperDetected) { return }
    if (-not (Test-WalletConfigured)) { return }
    if ($null -eq $global:CurrentProc) { return }
    try {
        if ($global:CurrentProc.HasExited) { return }
        $procId  = [int]$global:CurrentProc.Id
        $wmiProc = Get-CimInstance Win32_Process -Filter "ProcessId = $procId" -ErrorAction SilentlyContinue
        if ($null -ne $wmiProc -and (-not [string]::IsNullOrWhiteSpace($wmiProc.CommandLine))) {
            $cmdLine        = [string]$wmiProc.CommandLine
            $expectedTarget = if ($global:UseLocalNode) { $global:NodeRpcUrl.Trim() } else { $global:PoolUrl.Trim() }
            $expectedWallet = if ($global:UseLocalNode) { ($global:Wallet -replace '\..*?$', '').Trim() } else { $global:Wallet.Trim() }
            if (($cmdLine -notlike "*$expectedWallet*") -or ($cmdLine -notlike "*$expectedTarget*")) {
                $global:LogQueue.Enqueue("[SISTEMA] ALERTA DE INTEGRIDADE: Processo cpuminer divergente detectado. Reaplicando configuracao oficial.")
                Start-MinerTask $global:CurrentThreads
            }
        }
    } catch {}
}

# Executa a validacao de integridade uma unica vez com todas as funcoes ja carregadas
Test-ConfigIntegrity

function Get-Affinity {
    param([int]$Threads)
    foreach ($entry in $global:ThreadProfiles.GetEnumerator()) {
        if ([int]$entry.Key -eq $Threads) { return [string]$entry.Value }
    }
    foreach ($entry in $global:ThreadProfiles.GetEnumerator()) {
        if ([int]$entry.Key -eq $global:FactoryDefaultThreads) { return [string]$entry.Value }
    }
    foreach ($entry in $global:ThreadProfiles.GetEnumerator()) { return [string]$entry.Value }
    return "0x55"
}

function Remove-HardFlagsFromExtra {
    param([string]$ExtraText)
    if ([string]::IsNullOrWhiteSpace($ExtraText)) { return "" }
    $c = $ExtraText -replace '(?:^|\s)(?:-t|--threads)(?:[\s=]+\d+)?\b', ' '
    $c = $c -replace '(?:^|\s)--cpu-affinity(?:[\s=]+\S+)?\b', ' '
    return ($c -replace '\s+', ' ').Trim()
}

function Build-MinerCommandArgs {
    param(
        [bool]$IsNodeMode = $global:UseLocalNode,
        [string]$PoolStr  = $global:PoolUrl,
        [string]$NodeUrl  = $global:NodeRpcUrl,
        [string]$NodeAuth = $global:NodeRpcAuth,
        [bool]$IsHardMode = $global:UseHardMode,
        [string]$ExtraStr = $global:ExtraArgs,
        [int]$MenuThreads = $global:CurrentThreads
    )
    $cleanExtra = ($ExtraStr -replace '\s+', ' ').Trim()
    $effThreads = $MenuThreads
    $threadPart = ""

    if ($IsHardMode) {
        if ($cleanExtra -match '(?:^|\s)(?:-t|--threads)[\s=]+(\d+)\b') {
            $effThreads = [Math]::Max(1, [int]$Matches[1])
            $threadPart = ""
        } else {
            $effThreads = $global:MaxProfileThreads
            $maxAff     = Get-Affinity $effThreads
            if ($cleanExtra -match '(?:^|\s)--cpu-affinity\b') {
                $threadPart = "-t $effThreads"
            } else {
                $threadPart = "-t $effThreads --cpu-affinity $maxAff"
            }
        }
    } else {
        $cleanExtra = Remove-HardFlagsFromExtra $cleanExtra
        if (-not $global:ThreadProfiles.Contains($effThreads)) {
            $effThreads = $global:FactoryDefaultThreads
        }
        $aff = Get-Affinity $effThreads
        $threadPart = "-t $effThreads --cpu-affinity $aff"
    }

    if ($IsNodeMode) {
        $cleanWalletAddr = ($global:Wallet -replace '\..*?$', '').Trim()
        $lpFlag = if ($cleanExtra -match '(?:^|\s)--no-longpoll\b') { "" } else { "--no-longpoll" }
        $cmdArgs = "-a sha256d -O $($NodeAuth.Trim()) -o $($NodeUrl.Trim()) --coinbase-addr=$cleanWalletAddr $threadPart $lpFlag $cleanExtra"
    } else {
        $cmdArgs = "-a sha256d -o $($PoolStr.Trim()) -u $($global:Wallet) -p x $threadPart $cleanExtra"
    }

    return @{
        Args             = ($cmdArgs -replace '\s+', ' ').Trim()
        EffectiveThreads = $effThreads
    }
}

function Write-ErrorLog {
    param([string]$Message)
    try { Add-Content -Path $global:ErrorLog -Value "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] $Message" } catch {}
}

function Convert-TtfToDays {
    param([string]$ttf)
    if ($ttf -notmatch "\d") { return $null }
    $days = 0.0
    if ($ttf -match "(\d+)y") { $days += 365.0 * [int]$Matches[1] }
    if ($ttf -match "(\d+)d") { $days += [int]$Matches[1] }
    if ($ttf -match "(\d+)h") { $days += [int]$Matches[1] / 24.0 }
    if ($ttf -match "(\d+)m") { $days += [int]$Matches[1] / 1440.0 }
    if ($ttf -match "(\d+)s") { $days += [int]$Matches[1] / 86400.0 }
    return $days
}

function Get-RemainingHalvingBlocks {
    foreach ($l in @($global:RecentLines)) {
        if ($l -match "Block\s+(\d{6,7})\b" -and ([int]$Matches[1] -gt $global:CurrentBlockHeight)) { $global:CurrentBlockHeight = [int]$Matches[1] }
    }
    $anchorUtc = [datetime]::new(2024, 4, 20, 0, 9, 27, [System.DateTimeKind]::Utc)
    $estHeight = 840000 + [int][Math]::Floor(([datetime]::UtcNow - $anchorUtc).TotalMinutes / 10.0)
    return [Math]::Max(1, (1050000 - [Math]::Max($global:CurrentBlockHeight, $estHeight)))
}

# ============================================================
# JANELAS INDEPENDENTES COM ESCOPO PERSISTENTE ($script:...)
# ============================================================
function Show-SupportDialog {
    if ($null -ne $global:donForm -and (-not $global:donForm.IsDisposed)) {
        if ($global:donForm.WindowState -eq "Minimized") { $global:donForm.WindowState = "Normal" }
        $global:donForm.Activate(); return
    }
    $global:donForm = New-Object System.Windows.Forms.Form
    $global:donForm.Text = "$($global:ShortVersion) - $(Get-Text 'DonateWinTitle')"
    $global:donForm.Size = New-Object System.Drawing.Size(820, 435)
    $global:donForm.StartPosition = "CenterScreen"; $global:donForm.BackColor = Get-WindowBgColor
    $global:donForm.FormBorderStyle = "FixedSingle"; $global:donForm.MaximizeBox = $false
    $global:donForm.ShowIcon = $true; $global:donForm.ShowInTaskbar = $true; $global:donForm.Icon = $global:AppIcon

    $colorBitcoin = Get-AccentOrangeColor
    $fHdr  = New-Object System.Drawing.Font("Segoe UI", 13.5, [System.Drawing.FontStyle]::Bold)
    $fWarn = New-Object System.Drawing.Font("Segoe UI", 10.5, [System.Drawing.FontStyle]::Bold)
    $script:don_lblHeader  = New-UiLabel (Get-Text "DonateWinTitle") 24 12 756 26 $fHdr $colorBitcoin
    $script:don_lblWarnCam = New-UiLabel (Get-Text "DonateCamWarn") 24 364 756 22 $fWarn $colorBitcoin

    $qrCandidates = @(
        $global:DonateQrPath,
        (Join-Path $global:ResPath "QRcode-LNURL-BTC_On-EVM-1800x580_450dpi.png"),
        (Join-Path $global:ResPath "QRcode-LNURL-BTC_On-EVM-1800x580_450dpi.jpg"),
        (Join-Path $global:ResPath "QRcode_LNURL-BTC_On-EVM_4000x1300dpi.png")
    )
    $script:don_picQr = New-Object System.Windows.Forms.PictureBox
    $script:don_picQr.Location = New-Object System.Drawing.Point(25, 45); $script:don_picQr.Size = New-Object System.Drawing.Size(754, 243)
    $script:don_picQr.BackColor = [System.Drawing.Color]::White; $script:don_picQr.SizeMode = [System.Windows.Forms.PictureBoxSizeMode]::Zoom
    $script:don_qrImgObj = $null
    foreach ($cand in $qrCandidates) {
        if (Test-Path -LiteralPath $cand) {
            try { $script:don_qrImgObj = [System.Drawing.Image]::FromFile($cand); $script:don_picQr.Image = $script:don_qrImgObj } catch {}
            break
        }
    }

    $global:donForm.Add_Paint({
        param($s, $e)
        $pBronze = New-Object System.Drawing.Pen($global:ColorBronzeBorder, 1)
        $e.Graphics.DrawRectangle($pBronze, 24, 44, 755, 244)
        $pBronze.Dispose()
    })

    function New-DonateNetworkButton {
        param([int]$PosX, [string]$Line1, [string]$Line2, [string]$CopyValue, [bool]$IsBtcBtn = $false)
        $btn = New-Object System.Windows.Forms.Button
        $btn.Location = New-Object System.Drawing.Point($PosX, 300); $btn.Size = New-Object System.Drawing.Size(224, 54)
        Set-ObsidianButtonStyle $btn $false; $btn.Text = ""
        $btn.Tag = @{ Line1 = $Line1; OrigLine1 = $Line1; Line2 = $Line2; CopyValue = $CopyValue; IsBtc = $IsBtcBtn; IsCopied = $false }
        $btn.Add_Paint({
            param($sender, $e)
            $g = $e.Graphics; $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
            $meta = $sender.Tag
            $mainCol = if ($meta.IsCopied) { Get-GreenTextColor } else { Get-PrimaryTextColor }
            $subCol  = Get-GoldTextColor
            $orgCol  = Get-AccentOrangeColor

            $fLine1 = New-Object System.Drawing.Font("Segoe UI", 10.5, [System.Drawing.FontStyle]::Bold)
            $fBtc   = New-Object System.Drawing.Font("Segoe UI", 13.5, [System.Drawing.FontStyle]::Bold)
            $fLine2 = New-Object System.Drawing.Font("Consolas", 9.25, [System.Drawing.FontStyle]::Bold)
            $flags  = [System.Windows.Forms.TextFormatFlags]::HorizontalCenter -bor [System.Windows.Forms.TextFormatFlags]::VerticalCenter -bor [System.Windows.Forms.TextFormatFlags]::NoPadding

            if ($meta.IsBtc -and (-not $meta.IsCopied)) {
                $symTxt = "$($global:BtcSym) "; $restTxt = "Bitcoin On-Chain"
                $symSize  = [System.Windows.Forms.TextRenderer]::MeasureText($g, $symTxt, $fBtc, (New-Object System.Drawing.Size(200, 26)), [System.Windows.Forms.TextFormatFlags]::NoPadding)
                $restSize = [System.Windows.Forms.TextRenderer]::MeasureText($g, $restTxt, $fLine1, (New-Object System.Drawing.Size(200, 26)), [System.Windows.Forms.TextFormatFlags]::NoPadding)
                $startX   = [int](($sender.Width - ($symSize.Width + $restSize.Width)) / 2)
                $leftFlags = [System.Windows.Forms.TextFormatFlags]::Left -bor [System.Windows.Forms.TextFormatFlags]::VerticalCenter -bor [System.Windows.Forms.TextFormatFlags]::NoPadding
                [System.Windows.Forms.TextRenderer]::DrawText($g, $symTxt, $fBtc, (New-Object System.Drawing.Rectangle($startX, 1, ($symSize.Width + 4), 28)), $orgCol, $leftFlags)
                [System.Windows.Forms.TextRenderer]::DrawText($g, $restTxt, $fLine1, (New-Object System.Drawing.Rectangle(($startX + $symSize.Width), 3, ($restSize.Width + 6), 26)), $mainCol, $leftFlags)
            } else {
                [System.Windows.Forms.TextRenderer]::DrawText($g, [string]$meta.Line1, $fLine1, (New-Object System.Drawing.Rectangle(2, 3, ($sender.Width - 4), 26)), $mainCol, $flags)
            }
            [System.Windows.Forms.TextRenderer]::DrawText($g, [string]$meta.Line2, $fLine2, (New-Object System.Drawing.Rectangle(2, 28, ($sender.Width - 4), 22)), $subCol, $flags)
            $fLine1.Dispose(); $fBtc.Dispose(); $fLine2.Dispose()
        })
        return $btn
    }

    $script:don_btnLn  = New-DonateNetworkButton 25  "$($global:BoltSym) Lightning BTC" "isma@coinos.io" $global:DonateAddrLightning $false
    $script:don_btnBtc = New-DonateNetworkButton 290 "$($global:BtcSym) Bitcoin On-Chain" (Get-Text "DonateBtcSub") $global:DonateAddrBtcOnChain $true
    $script:don_btnEvm = New-DonateNetworkButton 555 "$($global:GlobeSym) Ethereum EVM" ("USD " + [string][char]0x2192 + " ARB/BASE/BNB/POL") $global:DonateAddrEvm $false

    foreach ($b in @($script:don_btnLn, $script:don_btnBtc, $script:don_btnEvm)) {
        $b.Add_Click({
            try {
                foreach ($other in @($script:don_btnLn, $script:don_btnBtc, $script:don_btnEvm)) {
                    if ($null -ne $other -and $null -ne $other.Tag) {
                        $other.Tag.IsCopied = $false; $other.Tag.Line1 = $other.Tag.OrigLine1; $other.Invalidate()
                    }
                }
                [System.Windows.Forms.Clipboard]::SetText([string]$this.Tag.CopyValue)
                $this.Tag.IsCopied = $true; $this.Tag.Line1 = Get-Text "AddrCopiedShort"; $this.Invalidate()
                Play-EffectSound $global:SfxDonateRing
                $global:LogQueue.Enqueue("[SISTEMA] Endereco de apoio copiado: $($this.Tag.CopyValue)")
            } catch {}
        })
    }

    $global:donForm.Tag = {
        $script:don_lblHeader.ForeColor  = Get-AccentOrangeColor
        $script:don_lblWarnCam.ForeColor = Get-AccentOrangeColor
        foreach ($b in @($script:don_btnLn, $script:don_btnBtc, $script:don_btnEvm)) { Set-ObsidianButtonStyle $b $false; $b.Invalidate() }
    }

    $global:donForm.Add_FormClosed({
        if ($null -ne $script:don_qrImgObj) { try { $script:don_qrImgObj.Dispose() } catch {}; $script:don_qrImgObj = $null }
        $global:donForm = $null
    })

    $global:donForm.Controls.AddRange(@($script:don_lblHeader, $script:don_picQr, $script:don_btnLn, $script:don_btnBtc, $script:don_btnEvm, $script:don_lblWarnCam))
    $global:donForm.Add_Shown({ Set-WindowDarkTheme $global:donForm })
    $global:donForm.Show()
}

function Show-Tutorial {
    if (-not (Test-Path $global:TutorialFile)) {
        try { if ($null -ne $menu -and $menu.Visible) { $menu.Close(); [System.Windows.Forms.Application]::DoEvents() } } catch {}
        [System.Windows.Forms.MessageBox]::Show("O arquivo '$($global:TutorialFileName)' ainda nao foi colocado na pasta 'resources'.", "$($global:ShortVersion) - Tutorial", 0, 64) | Out-Null
        return
    }
    if ($null -ne $global:tutForm -and (-not $global:tutForm.IsDisposed)) {
        if ($global:tutForm.WindowState -eq "Minimized") { $global:tutForm.WindowState = "Normal" }
        $global:tutForm.Activate(); return
    }
    $workArea = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
    $winW = [Math]::Min(1024, [Math]::Max(820, $workArea.Width - 40))
    $winH = [Math]::Min(768, [Math]::Max(600, $workArea.Height - 40))
    $winBg = Get-WindowBgColor

    $global:tutForm = New-Object System.Windows.Forms.Form
    $global:tutForm.Text = "$($global:ShortVersion) - $(Get-Text 'TutorialWinTitle')"
    $global:tutForm.Size = New-Object System.Drawing.Size($winW, $winH); $global:tutForm.MinimumSize = New-Object System.Drawing.Size(820, 600)
    $global:tutForm.StartPosition = "CenterScreen"; $global:tutForm.BackColor = $winBg
    $global:tutForm.ShowIcon = $true; $global:tutForm.ShowInTaskbar = $true; $global:tutForm.Icon = $global:AppIcon

    $script:tut_bottomPanel = New-Object System.Windows.Forms.Panel
    $script:tut_bottomPanel.Dock = "Bottom"; $script:tut_bottomPanel.Height = 56; $script:tut_bottomPanel.BackColor = $winBg

    $script:tut_web = New-Object System.Windows.Forms.WebBrowser
    $script:tut_web.Dock = "Fill"; $script:tut_web.IsWebBrowserContextMenuEnabled = $true; $script:tut_web.WebBrowserShortcutsEnabled = $true; $script:tut_web.ScriptErrorsSuppressed = $true
    $script:tut_web.Navigate($global:TutorialFile)

    $script:tut_web.Add_DocumentCompleted({
        param($sender, $e)
        Set-TutorialWebScrollbarTheme
        $tutLang = if ($global:Language -in @("PT", "EN", "ES")) { $global:Language } else { "EN" }
        try { if ($null -ne $sender.Document) { $sender.Document.InvokeScript("setTutorialLang", @([string]$tutLang)) | Out-Null } } catch {}
    })
    $script:tut_web.Add_Navigating({ param($sender, $e) if ($e.Url.Scheme -match "^https?$") { $e.Cancel = $true; Start-Process $e.Url.AbsoluteUri } })

    $global:tutForm.Controls.AddRange(@($script:tut_web, $script:tut_bottomPanel))

    $script:tut_btnShare = New-Object System.Windows.Forms.Button
    $script:tut_btnShare.Text = Get-Text "MenuShare"; $script:tut_btnShare.Size = New-Object System.Drawing.Size(210, 40); $script:tut_btnShare.Location = New-Object System.Drawing.Point(24, 8)
    $script:tut_btnShare.Anchor = [System.Windows.Forms.AnchorStyles]::Top -bor [System.Windows.Forms.AnchorStyles]::Left
    $script:tut_btnShare.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    $script:tut_btnShare.Tag = $false
    Set-ObsidianButtonStyle $script:tut_btnShare $true
    $script:tut_btnShare.Add_Click({
        Invoke-ShareMinerIsma
        $this.Tag = $true
        $this.Text = Get-Text "ShareCopiedShort"
        $this.ForeColor = Get-GreenTextColor
    })

    $script:tut_btnClose = New-Object System.Windows.Forms.Button
    $script:tut_btnClose.Text = Get-Text "BtnClose"; $script:tut_btnClose.Size = New-Object System.Drawing.Size(140, 40)
    $script:tut_btnClose.Location = New-Object System.Drawing.Point([Math]::Max(20, ($script:tut_bottomPanel.ClientSize.Width - 164)), 8)
    $script:tut_btnClose.Anchor = [System.Windows.Forms.AnchorStyles]::Top -bor [System.Windows.Forms.AnchorStyles]::Right
    $script:tut_btnClose.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    Set-ObsidianButtonStyle $script:tut_btnClose $false; $script:tut_btnClose.Add_Click({ $global:tutForm.Close() })

    $global:tutForm.Tag = {
        $script:tut_bottomPanel.BackColor = Get-WindowBgColor
        Set-ObsidianButtonStyle $script:tut_btnShare $true
        if ([bool]$script:tut_btnShare.Tag) { $script:tut_btnShare.ForeColor = Get-GreenTextColor }
        Set-ObsidianButtonStyle $script:tut_btnClose $false
        Set-TutorialWebScrollbarTheme
    }

    $global:tutForm.Add_FormClosed({ $global:tutForm = $null })
    $script:tut_bottomPanel.Controls.AddRange(@($script:tut_btnShare, $script:tut_btnClose))
    $global:tutForm.ActiveControl = $script:tut_btnClose
    $global:tutForm.Add_Shown({
        Set-WindowDarkTheme $global:tutForm
        $script:tut_btnClose.Left = [Math]::Max(20, ($script:tut_bottomPanel.ClientSize.Width - $script:tut_btnClose.Width - 24))
        $script:tut_btnClose.Focus() | Out-Null
    })
    $global:tutForm.Show()
}

function Show-WalletConfig {
    if ($null -ne $global:walletForm -and (-not $global:walletForm.IsDisposed)) {
        if ($global:walletForm.WindowState -eq "Minimized") { $global:walletForm.WindowState = "Normal" }
        $global:walletForm.Activate(); return
    }
    $script:wal_tamperRestored = $false
    $script:wal_yOff = if ($global:ConfigTamperDetected) { 44 } else { 0 }
    $winH            = if ($global:ConfigTamperDetected) { 446 } else { 402 }

    $global:walletForm = New-Object System.Windows.Forms.Form
    $global:walletForm.Text = "$($global:ShortVersion) - $(Get-Text 'WalletWinTitle')$(Get-LoadingSuffix)"
    $global:walletForm.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::None
    $global:walletForm.Size = New-Object System.Drawing.Size(630, $winH); $global:walletForm.StartPosition = "CenterScreen"
    $global:walletForm.BackColor = Get-WindowBgColor; $global:walletForm.FormBorderStyle = "FixedSingle"; $global:walletForm.MaximizeBox = $false
    $global:walletForm.ShowIcon = $true; $global:walletForm.ShowInTaskbar = $true; $global:walletForm.Icon = $global:AppIcon

    $fHdr   = New-Object System.Drawing.Font("Segoe UI", 13.5, [System.Drawing.FontStyle]::Bold)
    $fLbl   = New-Object System.Drawing.Font("Segoe UI", 10.5, [System.Drawing.FontStyle]::Regular)
    $fWrn1  = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    $fWrn2  = New-Object System.Drawing.Font("Segoe UI", 9.75, [System.Drawing.FontStyle]::Regular)
    $fAlert = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)

    $script:wal_lblTamper = $null
    if ($global:ConfigTamperDetected) {
        $script:wal_lblTamper = New-UiLabel (Get-Text "CfgTamperAlert") 22 8 570 38 $fAlert (Get-DangerTextColor)
    }

    $script:wal_lblHeader = New-UiLabel (Get-Text "WalletHeader") 22 (18 + $script:wal_yOff) 0 0 $fHdr (Get-AccentOrangeColor)
    $script:wal_lblWallet = New-UiLabel (Get-Text "WalletLblAddr") 22 (58 + $script:wal_yOff) 0 0 $fLbl (Get-PrimaryTextColor)
    $script:wal_lblWorker = New-UiLabel (Get-Text "WalletLblWorker") 22 (134 + $script:wal_yOff) 0 0 $fLbl (Get-PrimaryTextColor)
    $script:wal_lblWarn1  = New-UiLabel (Get-Text "WalletWarn1") 22 (216 + $script:wal_yOff) 0 0 $fWrn1 (Get-AccentOrangeColor)
    $script:wal_lblWarn2  = New-UiLabel (Get-Text "WalletWarn2") 22 (242 + $script:wal_yOff) 0 0 $fWrn2 (Get-SecondaryTextColor)

    $currentAddr = ($global:Wallet -replace '\..*?$', '').Trim()
    if ($currentAddr -eq "minha_carteira") { $currentAddr = "" }
    $currentWorker = if ($global:Wallet -match '\.(.+)$') { ($Matches[1]).Trim() } else { "WORKER" }

    $script:wal_txtWallet = New-Object System.Windows.Forms.TextBox
    $script:wal_txtWallet.Text = $currentAddr; $script:wal_txtWallet.BorderStyle = "None"
    $script:wal_txtWallet.Location = New-Object System.Drawing.Point(28, (93 + $script:wal_yOff)); $script:wal_txtWallet.Size = New-Object System.Drawing.Size(556, 20)
    $script:wal_txtWallet.BackColor = Get-VisorBgColor; $script:wal_txtWallet.ForeColor = Get-GoldTextColor
    $script:wal_txtWallet.Font = New-Object System.Drawing.Font("Consolas", 11)

    $script:wal_txtWorker = New-Object System.Windows.Forms.TextBox
    $script:wal_txtWorker.Text = $currentWorker; $script:wal_txtWorker.BorderStyle = "None"
    $script:wal_txtWorker.Location = New-Object System.Drawing.Point(28, (169 + $script:wal_yOff)); $script:wal_txtWorker.Size = New-Object System.Drawing.Size(180, 20)
    $script:wal_txtWorker.BackColor = Get-VisorBgColor; $script:wal_txtWorker.ForeColor = Get-CyanTextColor
    $script:wal_txtWorker.Font = New-Object System.Drawing.Font("Consolas", 11)

    $global:walletForm.Add_Paint({
        param($s, $e)
        $bFill = New-Object System.Drawing.SolidBrush((Get-VisorBgColor))
        $pBronze = New-Object System.Drawing.Pen($global:ColorBronzeBorder, 1)
        $e.Graphics.FillRectangle($bFill, 22, (86 + $script:wal_yOff), 570, 32);  $e.Graphics.DrawRectangle($pBronze, 22, (86 + $script:wal_yOff), 569, 31)
        $e.Graphics.FillRectangle($bFill, 22, (162 + $script:wal_yOff), 192, 32); $e.Graphics.DrawRectangle($pBronze, 22, (162 + $script:wal_yOff), 191, 31)
        $bFill.Dispose(); $pBronze.Dispose()
    })

    $btnY = 290 + $script:wal_yOff
    $script:wal_btnSave = New-Object System.Windows.Forms.Button
    $script:wal_btnSave.Text = Get-Text "BtnSave"; $script:wal_btnSave.Location = New-Object System.Drawing.Point(22, $btnY); $script:wal_btnSave.Size = New-Object System.Drawing.Size(150, 40)
    $script:wal_btnSave.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    Set-ObsidianButtonStyle $script:wal_btnSave $false
    $script:wal_btnSave.Add_Click({
        $newAddr = ($script:wal_txtWallet.Text -replace '\s+', '').Trim('.')
        $newWrk  = ($script:wal_txtWorker.Text -replace '\s+', '').Trim('.')
        if ([string]::IsNullOrWhiteSpace($newAddr) -or ($newAddr -eq "minha_carteira")) {
            [System.Windows.Forms.MessageBox]::Show((Get-Text "WalletEmptyMsg"), "$($global:ShortVersion)", 0, 48) | Out-Null; return
        }
        if ($newAddr -notmatch '^(1|3|bc1)[a-zA-HJ-NP-Z0-9]{25,62}$') {
            $nl = [Environment]::NewLine
            [System.Windows.Forms.MessageBox]::Show(((Get-Text "WalletInvalid1") + $nl + $nl + (Get-Text "WalletInvalid2")), "$($global:ShortVersion)", 0, 16) | Out-Null; return
        }
        if ([string]::IsNullOrWhiteSpace($newWrk)) { $newWrk = "WORKER" }
        $global:Wallet               = "$newAddr.$newWrk"
        $global:ConfigTamperDetected = $false
        $global:PreviousSafeWallet   = $global:Wallet
        $global:PreviousSafePool     = $global:PoolUrl
        $global:PreviousSafeNode     = $global:UseLocalNode
        Save-MinerConfig
        Update-ConsoleTitleWallet
        $global:LogQueue.Enqueue("[SISTEMA] Carteira atualizada: $($global:Wallet)")
        if ($global:TimerEnabled) {
            $global:LastTimerCheckMinute = (Get-Date).ToString("yyyyMMddHHmm")
            Invoke-ApplyTimerSchedule -Force $true
        } else {
            if ($global:IsPaused) { $global:itemPause.Text = Get-Text "MenuPause"; $global:IsPaused = $false; $global:PauseResumeAt = $null }
            if ($global:PulseMode -ne "") { $global:PulseNextSwitch = (Get-Date).AddMinutes($global:PulseActiveMins) }
            $global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + "$($global:CurrentThreads) Threads | $(Get-Text 'TrayCalculating')"
            Start-MinerTask $global:CurrentThreads
        }
        $global:walletForm.Close()
    })

    $script:wal_btnCreate = New-Object System.Windows.Forms.Button
    $script:wal_btnCreate.Text = Get-Text "BtnCreateWallet"; $script:wal_btnCreate.Location = New-Object System.Drawing.Point(232, $btnY); $script:wal_btnCreate.Size = New-Object System.Drawing.Size(150, 40)
    $script:wal_btnCreate.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    Set-ObsidianButtonStyle $script:wal_btnCreate $true; $script:wal_btnCreate.Add_Click({ Start-Process $global:UrlBlueWallet })

    $closeText     = if ($global:ConfigTamperDetected) { Get-Text "BtnCancelRestore" } else { Get-Text "BtnClose" }
    $closeW        = if ($global:ConfigTamperDetected) { 174 } else { 150 }
    $closeX        = if ($global:ConfigTamperDetected) { 418 } else { 442 }
    $closeFontSize = if ($global:ConfigTamperDetected) { 9.5 } else { 10 }

    $script:wal_btnClose = New-Object System.Windows.Forms.Button
    $script:wal_btnClose.Text = $closeText; $script:wal_btnClose.Location = New-Object System.Drawing.Point($closeX, $btnY); $script:wal_btnClose.Size = New-Object System.Drawing.Size($closeW, 40)
    $script:wal_btnClose.Font = New-Object System.Drawing.Font("Segoe UI", $closeFontSize, $(if ($global:ConfigTamperDetected) { [System.Drawing.FontStyle]::Bold } else { [System.Drawing.FontStyle]::Regular }))
    Set-ObsidianButtonStyle $script:wal_btnClose $false
    if ($global:ConfigTamperDetected) { $script:wal_btnClose.ForeColor = Get-DangerTextColor }
    $script:wal_btnClose.Add_Click({
        if ($global:ConfigTamperDetected) {
            if (-not [string]::IsNullOrWhiteSpace($global:PreviousSafeWallet)) {
                $global:Wallet = $global:PreviousSafeWallet
                if (-not [string]::IsNullOrWhiteSpace($global:PreviousSafePool)) { $global:PoolUrl = $global:PreviousSafePool }
                $global:UseLocalNode = $global:PreviousSafeNode
            }
            $global:ConfigTamperDetected = $false
            $script:wal_tamperRestored   = $true
            Save-MinerConfig
            Update-ConsoleTitleWallet

            $restoredAddr = ($global:Wallet -replace '\..*?$', '').Trim()
            $restoredWrk  = if ($global:Wallet -match '\.(.+)$') { ($Matches[1]).Trim() } else { "WORKER" }
            $script:wal_txtWallet.Text = $restoredAddr
            $script:wal_txtWorker.Text = $restoredWrk
            $script:wal_txtWallet.SelectionLength = 0
            $script:wal_txtWorker.SelectionLength = 0

            if ($null -ne $script:wal_lblTamper) {
                $script:wal_lblTamper.ForeColor = Get-GreenTextColor
                $script:wal_lblTamper.Text = "$(Get-Text 'CfgRestoredPref')$restoredAddr$(Get-Text 'CfgRestoredSuf')"
            }

            $script:wal_btnClose.Text     = Get-Text "BtnClose"
            $script:wal_btnClose.Location = New-Object System.Drawing.Point(442, (290 + $script:wal_yOff))
            $script:wal_btnClose.Size     = New-Object System.Drawing.Size(150, 40)
            $script:wal_btnClose.Font     = New-Object System.Drawing.Font("Segoe UI", 10)
            Set-ObsidianButtonStyle $script:wal_btnClose $false
            $script:wal_btnClose.Focus() | Out-Null

            $global:LogQueue.Enqueue("[SISTEMA] Alteracao externa cancelada; endereco restaurado: $restoredAddr")
            if (Test-WalletConfigured) {
                if ($global:TimerEnabled) {
                    $global:LastTimerCheckMinute = (Get-Date).ToString("yyyyMMddHHmm")
                    Invoke-ApplyTimerSchedule -Force $true
                } else {
                    if ($global:IsPaused) { $global:itemPause.Text = Get-Text "MenuPause"; $global:IsPaused = $false; $global:PauseResumeAt = $null }
                    if ($global:PulseMode -ne "") { $global:PulseNextSwitch = (Get-Date).AddMinutes($global:PulseActiveMins) }
                    $global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + "$($global:CurrentThreads) Threads | $(Get-Text 'TrayCalculating')"
                    Start-MinerTask $global:CurrentThreads
                }
            }
            return
        }
        $global:walletForm.Close()
    })

    $global:walletForm.Tag = {
        if ($null -ne $script:wal_lblTamper) {
            $script:wal_lblTamper.ForeColor = if ($script:wal_tamperRestored) { Get-GreenTextColor } else { Get-DangerTextColor }
        }
        $script:wal_lblHeader.ForeColor = Get-AccentOrangeColor; $script:wal_lblWarn1.ForeColor = Get-AccentOrangeColor
        $script:wal_lblWallet.ForeColor = Get-PrimaryTextColor;  $script:wal_lblWorker.ForeColor = Get-PrimaryTextColor
        $script:wal_lblWarn2.ForeColor  = Get-SecondaryTextColor
        $script:wal_txtWallet.BackColor = Get-VisorBgColor; $script:wal_txtWallet.ForeColor = Get-GoldTextColor
        $script:wal_txtWorker.BackColor = Get-VisorBgColor; $script:wal_txtWorker.ForeColor = Get-CyanTextColor
        Set-ObsidianButtonStyle $script:wal_btnSave $false; Set-ObsidianButtonStyle $script:wal_btnCreate $true; Set-ObsidianButtonStyle $script:wal_btnClose $false
        if ($global:ConfigTamperDetected) { $script:wal_btnClose.ForeColor = Get-DangerTextColor }
    }

    $global:walletForm.Add_FormClosed({ $global:walletForm = $null })
    if ($null -ne $script:wal_lblTamper) { $global:walletForm.Controls.Add($script:wal_lblTamper) }
    $global:walletForm.Controls.AddRange(@($script:wal_lblHeader, $script:wal_lblWallet, $script:wal_txtWallet, $script:wal_lblWorker, $script:wal_txtWorker, $script:wal_lblWarn1, $script:wal_lblWarn2, $script:wal_btnSave, $script:wal_btnCreate, $script:wal_btnClose))
    $global:walletForm.ActiveControl = $script:wal_btnSave
    $global:walletForm.Add_Shown({
        Set-WindowDarkTheme $global:walletForm
        $script:wal_txtWallet.SelectionLength = 0
        $script:wal_txtWorker.SelectionLength = 0
        $script:wal_btnSave.Focus() | Out-Null
    })
    $global:walletForm.Show()
}

function Show-TimerUncheckedConfirmDialog {
    param([System.Windows.Forms.Form]$OwnerForm)
    $dlg = New-Object System.Windows.Forms.Form
    $dlg.Text            = "$($global:ShortVersion) - $(Get-Text 'TmrOffWarnTitle')"
    $dlg.AutoScaleMode   = [System.Windows.Forms.AutoScaleMode]::None
    $dlg.Size            = New-Object System.Drawing.Size(540, 255)
    $dlg.StartPosition   = if ($null -ne $OwnerForm) { "CenterParent" } else { "CenterScreen" }
    $dlg.BackColor       = Get-WindowBgColor
    $dlg.FormBorderStyle = "FixedDialog"
    $dlg.MaximizeBox     = $false
    $dlg.MinimizeBox     = $false
    $dlg.ShowInTaskbar   = $false
    $dlg.ShowIcon        = $true
    $dlg.Icon            = $global:AppIcon

    $script:tmrDlgChoice = "BACK"

    $fTitle = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
    $fBody  = New-Object System.Drawing.Font("Segoe UI", 9.75, [System.Drawing.FontStyle]::Regular)
    $fBtn   = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)

    $lblTitle = New-UiLabel (Get-Text "TmrOffWarnTitle") 20 14 484 26 $fTitle (Get-AccentOrangeColor)
    $lblTitle.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft

    $lblMsg = New-UiLabel (Get-Text "TmrOffWarnMsg") 20 48 484 108 $fBody (Get-PrimaryTextColor)
    $lblMsg.TextAlign = [System.Drawing.ContentAlignment]::TopLeft

    $btnApply = New-Object System.Windows.Forms.Button
    $btnApply.Text     = Get-Text "TmrBtnCheckApply"
    $btnApply.Location = New-Object System.Drawing.Point(20, 168)
    $btnApply.Size     = New-Object System.Drawing.Size(166, 38)
    $btnApply.Font     = $fBtn
    Set-ObsidianButtonStyle $btnApply $true
    $btnApply.Add_Click({
        $script:tmrDlgChoice = "APPLY"
        $dlg.DialogResult    = [System.Windows.Forms.DialogResult]::OK
        $dlg.Close()
    })

    $btnSaveOnly = New-Object System.Windows.Forms.Button
    $btnSaveOnly.Text     = Get-Text "TmrBtnSaveOnly"
    $btnSaveOnly.Location = New-Object System.Drawing.Point(198, 168)
    $btnSaveOnly.Size     = New-Object System.Drawing.Size(156, 38)
    $btnSaveOnly.Font     = New-Object System.Drawing.Font("Segoe UI", 9.5)
    Set-ObsidianButtonStyle $btnSaveOnly $false
    $btnSaveOnly.Add_Click({
        $script:tmrDlgChoice = "SAVE_ONLY"
        $dlg.DialogResult    = [System.Windows.Forms.DialogResult]::Yes
        $dlg.Close()
    })

    $btnBack = New-Object System.Windows.Forms.Button
    $btnBack.Text     = Get-Text "TmrBtnBack"
    $btnBack.Location = New-Object System.Drawing.Point(366, 168)
    $btnBack.Size     = New-Object System.Drawing.Size(138, 38)
    $btnBack.Font     = New-Object System.Drawing.Font("Segoe UI", 9.5)
    Set-ObsidianButtonStyle $btnBack $false
    $btnBack.Add_Click({
        $script:tmrDlgChoice = "BACK"
        $dlg.DialogResult    = [System.Windows.Forms.DialogResult]::Cancel
        $dlg.Close()
    })

    $dlg.AcceptButton = $btnApply
    $dlg.CancelButton = $btnBack
    $dlg.Controls.AddRange(@($lblTitle, $lblMsg, $btnApply, $btnSaveOnly, $btnBack))
    $dlg.Add_Shown({
        Set-WindowDarkTheme $dlg
        $btnApply.Focus() | Out-Null
    })

    if ($null -ne $OwnerForm) {
        [void]$dlg.ShowDialog($OwnerForm)
    } else {
        [void]$dlg.ShowDialog()
    }
    $res = $script:tmrDlgChoice
    $dlg.Dispose()
    return $res
}

function Show-TimerConfig {
    if ($null -ne $global:timerForm -and (-not $global:timerForm.IsDisposed)) {
        if ($global:timerForm.WindowState -eq "Minimized") { $global:timerForm.WindowState = "Normal" }
        $global:timerForm.Activate(); return
    }

    $global:timerForm = New-Object System.Windows.Forms.Form
    $global:timerForm.Text = "$($global:ShortVersion) - $(Get-Text 'TmrWinTitle')"
    $global:timerForm.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::None
    $global:timerForm.Size = New-Object System.Drawing.Size(816, 655); $global:timerForm.StartPosition = "CenterScreen"
    $global:timerForm.BackColor = Get-WindowBgColor; $global:timerForm.FormBorderStyle = "FixedSingle"; $global:timerForm.MaximizeBox = $false
    $global:timerForm.ShowIcon = $true; $global:timerForm.ShowInTaskbar = $true; $global:timerForm.Icon = $global:AppIcon

    $script:tmr_canvas = New-Object System.Windows.Forms.Panel
    $script:tmr_canvas.Dock = "Fill"
    $script:tmr_canvas.BackColor = Get-WindowBgColor

    $script:tmr_actionCodes  = New-Object System.Collections.Generic.List[string]
    $script:tmr_actionLabels = New-Object System.Collections.Generic.List[string]
    $script:tmr_actionCodes.Add("PAUSE"); $script:tmr_actionLabels.Add((Get-Text "TmrActPause"))
    foreach ($k in ($global:ThreadProfiles.Keys | ForEach-Object { [int]$_ } | Sort-Object)) {
        $script:tmr_actionCodes.Add([string]$k)
        $script:tmr_actionLabels.Add("$k Threads")
    }
    $script:tmr_actionCodes.Add("HARD"); $script:tmr_actionLabels.Add((Get-Text "TmrActHard"))

    $script:tmr_getActionIndex = {
        param([string]$Code)
        $norm = Normalize-TimerAction $Code
        for ($idx = 0; $idx -lt $script:tmr_actionCodes.Count; $idx++) {
            if ($script:tmr_actionCodes[$idx] -eq $norm) { return $idx }
        }
        return 1
    }

    $isLight = ($global:Theme -eq "Light")
    $cardBg  = Get-CardBgColor
    $fHdr    = New-Object System.Drawing.Font("Segoe UI", 13, [System.Drawing.FontStyle]::Bold)
    $fChkTop = New-Object System.Drawing.Font("Segoe UI", 10.5, [System.Drawing.FontStyle]::Bold)
    $fLbl    = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    $fCol    = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
    $fHint   = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Regular)
    $fInput  = New-Object System.Drawing.Font("Consolas", 10)
    $fCombo  = New-Object System.Drawing.Font("Segoe UI", 9.5)

    # 1. Topo e Chave Mestra
    $script:tmr_lblHeader = New-UiLabel (Get-Text "TmrHeader") 20 12 760 26 $fHdr (Get-AccentOrangeColor)

    $script:tmr_chkEnable = New-Object System.Windows.Forms.CheckBox
    $script:tmr_chkEnable.Text = Get-Text "TmrChkEnable"
    $script:tmr_chkEnable.Location = New-Object System.Drawing.Point(22, 44); $script:tmr_chkEnable.AutoSize = $true
    $script:tmr_chkEnable.BackColor = Get-WindowBgColor; $script:tmr_chkEnable.ForeColor = Get-GoldTextColor
    $script:tmr_chkEnable.Font = $fChkTop; $script:tmr_chkEnable.Checked = $global:TimerEnabled

    # 2. Quadro Faixa Base (Y=74, H=50)
    $script:tmr_lblBase = New-UiLabel (Get-Text "TmrBaseLbl") 32 89 0 0 $fLbl (Get-AccentOrangeColor) $cardBg

    $script:tmr_cmbBase = New-Object ObsidianComboBox
    $script:tmr_cmbBase.Location = New-Object System.Drawing.Point(586, 86); $script:tmr_cmbBase.Size = New-Object System.Drawing.Size(180, 26)
    $script:tmr_cmbBase.IsLightMode = $isLight
    $script:tmr_cmbBase.Font = $fCombo
    $script:tmr_cmbBase.BackColor = Get-VisorBgColor; $script:tmr_cmbBase.ForeColor = Get-GoldTextColor
    foreach ($lblA in $script:tmr_actionLabels) { $script:tmr_cmbBase.Items.Add($lblA) | Out-Null }
    $script:tmr_cmbBase.SelectedIndex = (& $script:tmr_getActionIndex $global:TimerBaseAction)

    # 3. Quadro das 5 Faixas Agendadas (Y=136, H=256)
    $script:tmr_lblHint   = New-UiLabel (Get-Text "TmrHint") 32 143 0 0 $fHint (Get-SecondaryTextColor) $cardBg
    $script:tmr_colOn     = New-UiLabel (Get-Text "TmrColOn") 28 168 30 20 $fCol (Get-AccentOrangeColor) $cardBg
    $script:tmr_colName   = New-UiLabel (Get-Text "TmrColName") 94 168 0 0 $fCol (Get-PrimaryTextColor) $cardBg
    $script:tmr_colFrom   = New-UiLabel (Get-Text "TmrColFrom") 262 168 56 20 $fCol (Get-PrimaryTextColor) $cardBg
    $script:tmr_colTo     = New-UiLabel (Get-Text "TmrColTo") 326 168 56 20 $fCol (Get-PrimaryTextColor) $cardBg
    $script:tmr_colAction = New-UiLabel (Get-Text "TmrColAction") 586 168 180 20 $fCol (Get-PrimaryTextColor) $cardBg

    $dayLetters = (Get-Text "TmrDaysLetters") -split ','
    $script:tmr_dayHeaders = @()
    for ($d = 0; $d -lt 7; $d++) {
        $dl = if ($d -lt $dayLetters.Count) { $dayLetters[$d] } else { "?" }
        $lblD = New-UiLabel $dl (394 + ($d * 25)) 168 22 20 $fCol (Get-GoldTextColor) $cardBg
        $script:tmr_dayHeaders += $lblD
    }

    $slotPref = Get-Text "TmrSlotPrefix"
    $script:tmr_rows = @()
    for ($i = 0; $i -lt 5; $i++) {
        $slotData = $global:TimerSlots[$i]
        $rowY     = 206 + ($i * 36)

        $chkOn = New-Object System.Windows.Forms.CheckBox
        $chkOn.Location = New-Object System.Drawing.Point(34, ($rowY + 4)); $chkOn.Size = New-Object System.Drawing.Size(18, 18)
        $chkOn.BackColor = $cardBg; $chkOn.Checked = [bool]$slotData.Enabled

        $lblIdx = New-UiLabel "$slotPref$($i + 1):" 54 ($rowY + 4) 36 18 $fCol (Get-AccentOrangeColor) $cardBg
        $lblIdx.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft

        $txtName = New-Object System.Windows.Forms.TextBox
        $txtName.Text = [string]$slotData.Name; $txtName.MaxLength = 24; $txtName.BorderStyle = "None"
        $txtName.Location = New-Object System.Drawing.Point(98, ($rowY + 4)); $txtName.Size = New-Object System.Drawing.Size(152, 18)
        $txtName.BackColor = Get-VisorBgColor; $txtName.ForeColor = Get-PrimaryTextColor; $txtName.Font = $fInput

        $txtStart = New-Object System.Windows.Forms.MaskedTextBox
        $txtStart.Mask = "00:00"; $txtStart.PromptChar = '_'; $txtStart.AsciiOnly = $true
        $txtStart.ResetOnSpace = $false; $txtStart.BeepOnError = $false
        $txtStart.InsertKeyMode = [System.Windows.Forms.InsertKeyMode]::Overwrite
        $txtStart.TextMaskFormat = [System.Windows.Forms.MaskFormat]::IncludePromptAndLiterals
        $txtStart.Text = [string]$slotData.Start; $txtStart.BorderStyle = "None"
        $txtStart.TextAlign = [System.Windows.Forms.HorizontalAlignment]::Center
        $txtStart.Location = New-Object System.Drawing.Point(266, ($rowY + 4)); $txtStart.Size = New-Object System.Drawing.Size(48, 18)
        $txtStart.BackColor = Get-VisorBgColor; $txtStart.ForeColor = Get-CyanTextColor; $txtStart.Font = $fInput

        $txtEnd = New-Object System.Windows.Forms.MaskedTextBox
        $txtEnd.Mask = "00:00"; $txtEnd.PromptChar = '_'; $txtEnd.AsciiOnly = $true
        $txtEnd.ResetOnSpace = $false; $txtEnd.BeepOnError = $false
        $txtEnd.InsertKeyMode = [System.Windows.Forms.InsertKeyMode]::Overwrite
        $txtEnd.TextMaskFormat = [System.Windows.Forms.MaskFormat]::IncludePromptAndLiterals
        $txtEnd.Text = [string]$slotData.End; $txtEnd.BorderStyle = "None"
        $txtEnd.TextAlign = [System.Windows.Forms.HorizontalAlignment]::Center
        $txtEnd.Location = New-Object System.Drawing.Point(330, ($rowY + 4)); $txtEnd.Size = New-Object System.Drawing.Size(48, 18)
        $txtEnd.BackColor = Get-VisorBgColor; $txtEnd.ForeColor = Get-CyanTextColor; $txtEnd.Font = $fInput

        $dayChks = @()
        $dBits   = [string]$slotData.Days
        for ($d = 0; $d -lt 7; $d++) {
            $cDay = New-Object System.Windows.Forms.CheckBox
            $cDay.Location = New-Object System.Drawing.Point((398 + ($d * 25)), ($rowY + 4))
            $cDay.Size = New-Object System.Drawing.Size(18, 18)
            $cDay.BackColor = $cardBg
            $cDay.Checked = (($d -lt $dBits.Length) -and ($dBits[$d] -eq '1'))
            $dayChks += $cDay
        }

        $cmbAct = New-Object ObsidianComboBox
        $cmbAct.Location = New-Object System.Drawing.Point(586, $rowY); $cmbAct.Size = New-Object System.Drawing.Size(180, 26)
        $cmbAct.IsLightMode = $isLight
        $cmbAct.Font = $fCombo; $cmbAct.BackColor = Get-VisorBgColor; $cmbAct.ForeColor = Get-GoldTextColor
        foreach ($lblA in $script:tmr_actionLabels) { $cmbAct.Items.Add($lblA) | Out-Null }
        $cmbAct.SelectedIndex = (& $script:tmr_getActionIndex ([string]$slotData.Action))

        $script:tmr_rows += [pscustomobject]@{
            ChkOn    = $chkOn
            LblIdx   = $lblIdx
            TxtName  = $txtName
            TxtStart = $txtStart
            TxtEnd   = $txtEnd
            DayChks  = $dayChks
            CmbAct   = $cmbAct
        }
    }

    # 4. Visor Somente Visualizacao (Resumo do Agendamento com Scrollbar Obsidian)
    $script:tmr_lblPreview = New-UiLabel (Get-Text "TmrPreviewLbl") 20 404 0 0 $fLbl (Get-SecondaryTextColor)

    $script:tmr_prevHost = New-Object System.Windows.Forms.Panel
    $script:tmr_prevHost.Location = New-Object System.Drawing.Point(21, 429)
    $script:tmr_prevHost.Size = New-Object System.Drawing.Size(758, 102)
    $script:tmr_prevHost.BackColor = Get-VisorBgColor

    $script:tmr_prevClip = New-Object System.Windows.Forms.Panel
    $script:tmr_prevClip.Dock = "Fill"
    $script:tmr_prevClip.BackColor = Get-VisorBgColor

    $script:tmr_prevScroll = New-Object ObsidianVScrollBar
    $script:tmr_prevScroll.Dock = "Right"
    $script:tmr_prevScroll.IsLightMode = $isLight

    $script:tmr_txtPreview = New-Object System.Windows.Forms.RichTextBox
    $script:tmr_txtPreview.ReadOnly = $true; $script:tmr_txtPreview.TabStop = $false
    $script:tmr_txtPreview.BorderStyle = "None"
    $script:tmr_txtPreview.ScrollBars = [System.Windows.Forms.RichTextBoxScrollBars]::ForcedVertical
    $script:tmr_txtPreview.BackColor = Get-VisorBgColor; $script:tmr_txtPreview.ForeColor = Get-SecondaryTextColor
    $script:tmr_txtPreview.Font = New-Object System.Drawing.Font("Consolas", 9.25)

    $script:tmr_prevScroll.TargetBox = $script:tmr_txtPreview
    $script:tmr_txtPreview.Add_VScroll({ $script:tmr_prevScroll.Invalidate() })
    $script:tmr_txtPreview.Add_TextChanged({ $script:tmr_prevScroll.Invalidate() })
    $script:tmr_prevClip.Add_Resize({
        $sbW = [System.Windows.Forms.SystemInformation]::VerticalScrollBarWidth
        $script:tmr_txtPreview.SetBounds(5, 4, ($script:tmr_prevClip.ClientSize.Width + $sbW - 5), ($script:tmr_prevClip.ClientSize.Height - 8))
        $script:tmr_prevScroll.Invalidate()
    })
    $script:tmr_prevClip.Controls.Add($script:tmr_txtPreview)
    $script:tmr_prevHost.Controls.AddRange(@($script:tmr_prevClip, $script:tmr_prevScroll))
    $sbPrevInitW = [System.Windows.Forms.SystemInformation]::VerticalScrollBarWidth
    $script:tmr_txtPreview.SetBounds(5, 4, ($script:tmr_prevClip.ClientSize.Width + $sbPrevInitW - 5), ($script:tmr_prevClip.ClientSize.Height - 8))

    $script:tmr_readUiSlots = {
        $outSlots = @()
        foreach ($r in $script:tmr_rows) {
            $bits = ""
            for ($d = 0; $d -lt 7; $d++) { $bits += if ($r.DayChks[$d].Checked) { "1" } else { "0" } }
            $actIdx = [Math]::Max(0, $r.CmbAct.SelectedIndex)
            $outSlots += [ordered]@{
                Enabled = [bool]$r.ChkOn.Checked
                Name    = ($r.TxtName.Text).Trim()
                Start   = ($r.TxtStart.Text).Trim()
                End     = ($r.TxtEnd.Text).Trim()
                Days    = $bits
                Action  = $script:tmr_actionCodes[$actIdx]
            }
        }
        return $outSlots
    }

    $script:tmr_updatePreview = {
        $baseIdx  = [Math]::Max(0, $script:tmr_cmbBase.SelectedIndex)
        $baseAct  = $script:tmr_actionCodes[$baseIdx]
        $curSlots = & $script:tmr_readUiSlots
        $script:tmr_txtPreview.Text = Build-TimerSummaryText $script:tmr_chkEnable.Checked $baseAct $curSlots
        $script:tmr_prevScroll.Invalidate()
    }

    $script:tmr_chkEnable.Add_CheckedChanged($script:tmr_updatePreview)
    $script:tmr_cmbBase.Add_SelectedIndexChanged($script:tmr_updatePreview)
    foreach ($r in $script:tmr_rows) {
        $r.ChkOn.Add_CheckedChanged($script:tmr_updatePreview)
        $r.TxtName.Add_TextChanged($script:tmr_updatePreview)
        $r.TxtStart.Add_TextChanged($script:tmr_updatePreview)
        $r.TxtEnd.Add_TextChanged($script:tmr_updatePreview)
        $r.CmbAct.Add_SelectedIndexChanged($script:tmr_updatePreview)
        foreach ($dc in $r.DayChks) { $dc.Add_CheckedChanged($script:tmr_updatePreview) }
    }
    & $script:tmr_updatePreview

    $script:tmr_canvas.Add_Paint({
        param($s, $e)
        $bCard   = New-Object System.Drawing.SolidBrush((Get-CardBgColor))
        $bVisor  = New-Object System.Drawing.SolidBrush((Get-VisorBgColor))
        $pBronze = New-Object System.Drawing.Pen($global:ColorBronzeBorder, 1)

        # Quadro Faixa Base (Y=74, H=50) e Quadro Faixas (Y=136, H=256)
        $e.Graphics.FillRectangle($bCard, 20, 74, 760, 50);   $e.Graphics.DrawRectangle($pBronze, 20, 74, 759, 49)
        $e.Graphics.FillRectangle($bCard, 20, 136, 760, 256); $e.Graphics.DrawRectangle($pBronze, 20, 136, 759, 255)
        $e.Graphics.DrawLine($pBronze, 30, 195, 770, 195)

        # Molduras dos campos de cada faixa (5 linhas)
        for ($i = 0; $i -lt 5; $i++) {
            $ry = 206 + ($i * 36)
            $e.Graphics.FillRectangle($bVisor, 94, $ry, 160, 26);  $e.Graphics.DrawRectangle($pBronze, 94, $ry, 159, 25)
            $e.Graphics.FillRectangle($bVisor, 262, $ry, 56, 26);  $e.Graphics.DrawRectangle($pBronze, 262, $ry, 55, 25)
            $e.Graphics.FillRectangle($bVisor, 326, $ry, 56, 26);  $e.Graphics.DrawRectangle($pBronze, 326, $ry, 55, 25)
        }

        # Moldura do Visor Somente Visualizacao
        $e.Graphics.FillRectangle($bVisor, 20, 428, 760, 104); $e.Graphics.DrawRectangle($pBronze, 20, 428, 759, 103)
        $bCard.Dispose(); $bVisor.Dispose(); $pBronze.Dispose()
    })

    # 5. Botoes Inferiores
    $script:tmr_btnSave = New-Object System.Windows.Forms.Button
    $script:tmr_btnSave.Text = Get-Text "BtnSaveApply"; $script:tmr_btnSave.Location = New-Object System.Drawing.Point(20, 548); $script:tmr_btnSave.Size = New-Object System.Drawing.Size(230, 40)
    $script:tmr_btnSave.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    Set-ObsidianButtonStyle $script:tmr_btnSave $false
    $script:tmr_btnSave.Add_Click({
        $newEnabled = [bool]$script:tmr_chkEnable.Checked
        if (-not $newEnabled) {
            $choice = Show-TimerUncheckedConfirmDialog $global:timerForm
            if ($choice -eq "APPLY") {
                $newEnabled = $true
                $script:tmr_chkEnable.Checked = $true
            } elseif ($choice -ne "SAVE_ONLY") {
                return
            }
        }

        $baseIdx    = [Math]::Max(0, $script:tmr_cmbBase.SelectedIndex)
        $newBaseAct = $script:tmr_actionCodes[$baseIdx]
        $uiSlots    = & $script:tmr_readUiSlots

        $val = Test-TimerSlotsValidation $newEnabled $newBaseAct $uiSlots
        if (-not $val.Valid) {
            [System.Windows.Forms.MessageBox]::Show($val.Error, "$($global:ShortVersion) - $(Get-Text 'TmrWinTitle')", 0, 48) | Out-Null
            return
        }

        for ($i = 0; $i -lt 5; $i++) {
            if ((Convert-HHMMToMinutes ([string]$uiSlots[$i].Start)) -ge 0) {
                $uiSlots[$i].Start = Format-HHMMString ([string]$uiSlots[$i].Start)
                $script:tmr_rows[$i].TxtStart.Text = $uiSlots[$i].Start
            }
            if ((Convert-HHMMToMinutes ([string]$uiSlots[$i].End)) -ge 0) {
                $uiSlots[$i].End = Format-HHMMString ([string]$uiSlots[$i].End)
                $script:tmr_rows[$i].TxtEnd.Text = $uiSlots[$i].End
            }
        }

        $wasSchedPaused         = $global:TimerPausedBySchedule
        $global:TimerEnabled    = $newEnabled
        $global:TimerBaseAction = $newBaseAct
        $global:TimerSlots      = $uiSlots
        Save-MinerConfig

        if ($global:TimerEnabled) {
            $global:LastTimerCheckMinute = (Get-Date).ToString("yyyyMMddHHmm")
            Invoke-ApplyTimerSchedule -Force $true
        } else {
            $global:TimerPausedBySchedule = $false
            $global:TimerPendingApply     = $false
            $global:LastTimerSlotId       = ""
            $global:LogQueue.Enqueue("[SISTEMA] [TIMER] Funcao Timer DESATIVADA (agenda guardada no arquivo de configuracao).")
            if ($wasSchedPaused -and (-not $global:ManualPauseActive) -and $global:IsPaused) {
                Invoke-ResumeMining $false
            }
        }
        $global:timerForm.Close()
    })

    $script:tmr_btnRestore = New-Object System.Windows.Forms.Button
    $script:tmr_btnRestore.Text = Get-Text "BtnRestoreDef"; $script:tmr_btnRestore.Location = New-Object System.Drawing.Point(285, 548); $script:tmr_btnRestore.Size = New-Object System.Drawing.Size(230, 40)
    $script:tmr_btnRestore.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    Set-ObsidianButtonStyle $script:tmr_btnRestore $true
    $script:tmr_btnRestore.Add_Click({
        $ans = [System.Windows.Forms.MessageBox]::Show((Get-Text "TmrRestoreMsg"), "$($global:ShortVersion) - $(Get-Text 'TmrWinTitle')", [System.Windows.Forms.MessageBoxButtons]::OKCancel, [System.Windows.Forms.MessageBoxIcon]::Question)
        if ($ans -eq [System.Windows.Forms.DialogResult]::OK) {
            $wasSchedPaused               = $global:TimerPausedBySchedule
            $global:TimerEnabled          = $false
            $global:TimerBaseAction       = [string]$global:FactoryDefaultThreads
            $global:TimerSlots            = Get-DefaultTimerSlots
            $global:TimerPausedBySchedule = $false
            $global:TimerPendingApply     = $false
            $global:LastTimerSlotId       = ""
            Save-MinerConfig

            $script:tmr_chkEnable.Checked     = $false
            $script:tmr_cmbBase.SelectedIndex = (& $script:tmr_getActionIndex $global:TimerBaseAction)
            for ($i = 0; $i -lt 5; $i++) {
                $sd = $global:TimerSlots[$i]
                $r  = $script:tmr_rows[$i]
                $r.ChkOn.Checked  = [bool]$sd.Enabled
                $r.TxtName.Text   = [string]$sd.Name
                $r.TxtStart.Text  = [string]$sd.Start
                $r.TxtEnd.Text    = [string]$sd.End
                for ($d = 0; $d -lt 7; $d++) { $r.DayChks[$d].Checked = ($sd.Days[$d] -eq '1') }
                $r.CmbAct.SelectedIndex = (& $script:tmr_getActionIndex ([string]$sd.Action))
            }
            & $script:tmr_updatePreview
            $global:LogQueue.Enqueue("[SISTEMA] [TIMER] Funcao Timer restaurada para o padrao de fabrica.")
            if ($wasSchedPaused -and (-not $global:ManualPauseActive) -and $global:IsPaused) {
                Invoke-ResumeMining $false
            }
        }
    })

    $script:tmr_btnClose = New-Object System.Windows.Forms.Button
    $script:tmr_btnClose.Text = Get-Text "BtnClose"; $script:tmr_btnClose.Location = New-Object System.Drawing.Point(550, 548); $script:tmr_btnClose.Size = New-Object System.Drawing.Size(230, 40)
    $script:tmr_btnClose.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    Set-ObsidianButtonStyle $script:tmr_btnClose $false; $script:tmr_btnClose.Add_Click({ $global:timerForm.Close() })

    $global:timerForm.Tag = {
        $isL = ($global:Theme -eq "Light"); $cBg = Get-CardBgColor; $vBg = Get-VisorBgColor
        $script:tmr_canvas.BackColor       = Get-WindowBgColor
        $script:tmr_lblHeader.ForeColor    = Get-AccentOrangeColor
        $script:tmr_chkEnable.BackColor    = Get-WindowBgColor; $script:tmr_chkEnable.ForeColor = Get-GoldTextColor
        $script:tmr_lblBase.BackColor      = $cBg; $script:tmr_lblBase.ForeColor = Get-AccentOrangeColor
        $script:tmr_cmbBase.IsLightMode    = $isL; $script:tmr_cmbBase.BackColor = $vBg; $script:tmr_cmbBase.ForeColor = Get-GoldTextColor; $script:tmr_cmbBase.Invalidate()
        $script:tmr_lblHint.BackColor      = $cBg; $script:tmr_lblHint.ForeColor = Get-SecondaryTextColor
        $script:tmr_colOn.BackColor        = $cBg; $script:tmr_colOn.ForeColor   = Get-AccentOrangeColor
        $script:tmr_colName.BackColor      = $cBg; $script:tmr_colName.ForeColor = Get-PrimaryTextColor
        $script:tmr_colFrom.BackColor      = $cBg; $script:tmr_colFrom.ForeColor = Get-PrimaryTextColor
        $script:tmr_colTo.BackColor        = $cBg; $script:tmr_colTo.ForeColor   = Get-PrimaryTextColor
        $script:tmr_colAction.BackColor    = $cBg; $script:tmr_colAction.ForeColor = Get-PrimaryTextColor
        foreach ($dh in $script:tmr_dayHeaders) { $dh.BackColor = $cBg; $dh.ForeColor = Get-GoldTextColor }
        foreach ($r in $script:tmr_rows) {
            $r.ChkOn.BackColor    = $cBg
            $r.LblIdx.BackColor   = $cBg; $r.LblIdx.ForeColor   = Get-AccentOrangeColor
            $r.TxtName.BackColor  = $vBg; $r.TxtName.ForeColor  = Get-PrimaryTextColor
            $r.TxtStart.BackColor = $vBg; $r.TxtStart.ForeColor = Get-CyanTextColor
            $r.TxtEnd.BackColor   = $vBg; $r.TxtEnd.ForeColor   = Get-CyanTextColor
            $r.CmbAct.IsLightMode = $isL; $r.CmbAct.BackColor   = $vBg; $r.CmbAct.ForeColor = Get-GoldTextColor; $r.CmbAct.Invalidate()
            foreach ($dc in $r.DayChks) { $dc.BackColor = $cBg }
        }
        $script:tmr_lblPreview.ForeColor   = Get-SecondaryTextColor
        $script:tmr_prevHost.BackColor     = $vBg
        $script:tmr_prevClip.BackColor     = $vBg
        $script:tmr_txtPreview.BackColor   = $vBg; $script:tmr_txtPreview.ForeColor = Get-SecondaryTextColor
        $script:tmr_prevScroll.IsLightMode = $isL; $script:tmr_prevScroll.Invalidate()
        Set-ObsidianButtonStyle $script:tmr_btnSave $false
        Set-ObsidianButtonStyle $script:tmr_btnRestore $true
        Set-ObsidianButtonStyle $script:tmr_btnClose $false
        $script:tmr_canvas.Invalidate()
    }

    $global:timerForm.Add_FormClosed({ $global:timerForm = $null })
    $script:tmr_canvas.Controls.AddRange(@(
        $script:tmr_lblHeader, $script:tmr_chkEnable, $script:tmr_lblBase, $script:tmr_cmbBase,
        $script:tmr_lblHint, $script:tmr_colOn, $script:tmr_colName, $script:tmr_colFrom, $script:tmr_colTo, $script:tmr_colAction,
        $script:tmr_lblPreview, $script:tmr_prevHost,
        $script:tmr_btnSave, $script:tmr_btnRestore, $script:tmr_btnClose
    ))
    foreach ($dh in $script:tmr_dayHeaders) { $script:tmr_canvas.Controls.Add($dh) }
    foreach ($r in $script:tmr_rows) {
        $script:tmr_canvas.Controls.AddRange(@($r.ChkOn, $r.LblIdx, $r.TxtName, $r.TxtStart, $r.TxtEnd, $r.CmbAct))
        foreach ($dc in $r.DayChks) { $script:tmr_canvas.Controls.Add($dc) }
    }
    $global:timerForm.Controls.Add($script:tmr_canvas)
    $global:timerForm.ActiveControl = $script:tmr_btnClose
    $global:timerForm.Add_Shown({
        Set-WindowDarkTheme $global:timerForm
        $sbW = [System.Windows.Forms.SystemInformation]::VerticalScrollBarWidth
        $script:tmr_txtPreview.SetBounds(5, 4, ($script:tmr_prevClip.ClientSize.Width + $sbW - 5), ($script:tmr_prevClip.ClientSize.Height - 8))
        $script:tmr_prevScroll.Invalidate()
        $script:tmr_txtPreview.SelectionLength = 0
        $script:tmr_btnClose.Focus() | Out-Null
    })
    $global:timerForm.Show()
}

function Get-CoreTempExePath {
    if (Test-Path -LiteralPath $global:CpuTempExe) { return $global:CpuTempExe }
    if (Test-Path -LiteralPath $global:CpuTempDir) {
        $localFound = Get-ChildItem -LiteralPath $global:CpuTempDir -File -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^Core\s*Temp\.exe$' } | Select-Object -First 1
        if ($null -ne $localFound) { return $localFound.FullName }
    }
    $sysCandidates = @(
        (Join-Path $env:ProgramFiles "Core Temp\Core Temp.exe"),
        (Join-Path ${env:ProgramFiles(x86)} "Core Temp\Core Temp.exe")
    )
    foreach ($c in $sysCandidates) {
        if ((-not [string]::IsNullOrWhiteSpace($c)) -and (Test-Path -LiteralPath $c)) { return $c }
    }
    return ""
}

function Test-CoreTempRunning {
    try {
        return (@(Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.ProcessName -match '^Core\s*Temp$' }).Count -gt 0)
    } catch {
        return $false
    }
}

function Start-CoreTempExecutable {
    param([string]$ExePath)
    if ([string]::IsNullOrWhiteSpace($ExePath) -or (-not (Test-Path -LiteralPath $ExePath))) { return $false }
    try {
        try { Unblock-File -LiteralPath $ExePath -ErrorAction SilentlyContinue } catch {}
        $workDir = Split-Path -Parent $ExePath
        Start-Process -FilePath $ExePath -WorkingDirectory $workDir -ErrorAction Stop
        $global:LogQueue.Enqueue("[SISTEMA] Monitor de temperatura (Core Temp) iniciado.")
        return $true
    } catch {
        $global:LogQueue.Enqueue("[SISTEMA] $(Get-Text 'TempUacCanceled')")
        return $false
    }
}

function Install-CoreTempFromPath {
    param([string]$SourcePath, [bool]$Silent = $false)
    if ([string]::IsNullOrWhiteSpace($SourcePath) -or (-not (Test-Path -LiteralPath $SourcePath))) { return $false }

    $ext    = ([System.IO.Path]::GetExtension($SourcePath)).ToLower()
    $tmpDir = Join-Path $env:TEMP ("MinerIsma_CT_" + [guid]::NewGuid().ToString("N"))

    try {
        try { Unblock-File -LiteralPath $SourcePath -ErrorAction SilentlyContinue } catch {}
        if (-not (Test-Path -LiteralPath $global:CpuTempDir)) {
            New-Item -ItemType Directory -Path $global:CpuTempDir -Force | Out-Null
        }

        if ($ext -eq ".exe") {
            $exeName = [System.IO.Path]::GetFileName($SourcePath)
            if ($exeName -notmatch '^Core\s*Temp\.exe$') {
                if (-not $Silent) { [System.Windows.Forms.MessageBox]::Show((Get-Text "TempNotFoundZip"), "$($global:ShortVersion)", 0, 48) | Out-Null }
                return $false
            }
            $destExe = Join-Path $global:CpuTempDir "Core Temp.exe"
            if ($SourcePath -ine $destExe) {
                Copy-Item -LiteralPath $SourcePath -Destination $destExe -Force -ErrorAction Stop
            }
        } else {
            $extractedOk = $false
            try {
                Expand-Archive -LiteralPath $SourcePath -DestinationPath $tmpDir -Force -ErrorAction Stop
                $extractedOk = $true
            } catch {
                $tarExe = Join-Path $env:SystemRoot "System32\tar.exe"
                if (Test-Path -LiteralPath $tarExe) {
                    try {
                        New-Item -ItemType Directory -Path $tmpDir -Force | Out-Null
                        $pTar = Start-Process -FilePath $tarExe -ArgumentList "-xf `"$SourcePath`" -C `"$tmpDir`"" -WindowStyle Hidden -Wait -PassThru
                        if ($pTar.ExitCode -eq 0) { $extractedOk = $true }
                    } catch {}
                }
            }
            if (-not $extractedOk) { throw "Falha na extracao do arquivo ZIP." }

            $exeFound = Get-ChildItem -LiteralPath $tmpDir -Recurse -File -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^Core\s*Temp\.exe$' } | Select-Object -First 1
            if ($null -eq $exeFound) {
                if (-not $Silent) { [System.Windows.Forms.MessageBox]::Show((Get-Text "TempNotFoundZip"), "$($global:ShortVersion)", 0, 48) | Out-Null }
                return $false
            }

            $srcDir = $exeFound.DirectoryName
            foreach ($f in (Get-ChildItem -LiteralPath $srcDir -File -ErrorAction SilentlyContinue)) {
                $destPath = Join-Path $global:CpuTempDir $f.Name
                if (($f.Name -ieq "CoreTemp.ini") -and (Test-Path -LiteralPath $destPath)) { continue }
                Copy-Item -LiteralPath $f.FullName -Destination $destPath -Force -ErrorAction SilentlyContinue
            }
        }

        try { Get-ChildItem -LiteralPath $global:CpuTempDir -Recurse -File -ErrorAction SilentlyContinue | Unblock-File -ErrorAction SilentlyContinue } catch {}
        $global:LogQueue.Enqueue("[SISTEMA] $(Get-Text 'TempImportOk')")

        $finalExe = Get-CoreTempExePath
        if (-not [string]::IsNullOrWhiteSpace($finalExe)) {
            Start-CoreTempExecutable $finalExe | Out-Null
        }
        return $true
    } catch {
        if (-not $Silent) { [System.Windows.Forms.MessageBox]::Show((Get-Text "TempImportErr"), "$($global:ShortVersion)", 0, 16) | Out-Null }
        Write-ErrorLog "Falha ao importar CoreTemp ($SourcePath): $($_.Exception.Message)"
        return $false
    } finally {
        if (Test-Path -LiteralPath $tmpDir) {
            Remove-Item -LiteralPath $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}

function Import-CoreTempZip {
    $ofd = New-Object System.Windows.Forms.OpenFileDialog
    $ofd.Title  = Get-Text "TempBtnImport"
    $ofd.Filter = "Core Temp (*.zip;*.exe)|*.zip;*.exe"
    $dlDir = Join-Path $env:USERPROFILE "Downloads"
    $ofd.InitialDirectory = if (Test-Path -LiteralPath $dlDir) { $dlDir } else { $env:USERPROFILE }
    if ($ofd.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK) { return $false }
    return (Install-CoreTempFromPath -SourcePath $ofd.FileName -Silent $false)
}

function Show-CpuTempHelper {
    if ($null -ne $global:tempForm -and (-not $global:tempForm.IsDisposed)) {
        if ($global:tempForm.WindowState -eq "Minimized") { $global:tempForm.WindowState = "Normal" }
        $global:tempForm.Activate(); return
    }

    $global:tempForm = New-Object System.Windows.Forms.Form
    $global:tempForm.Text = "$($global:ShortVersion) - $(Get-Text 'TempWinTitle')"
    $global:tempForm.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::None
    $global:tempForm.Size = New-Object System.Drawing.Size(680, 452); $global:tempForm.StartPosition = "CenterScreen"
    $global:tempForm.BackColor = Get-WindowBgColor; $global:tempForm.FormBorderStyle = "FixedSingle"; $global:tempForm.MaximizeBox = $false
    $global:tempForm.ShowIcon = $true; $global:tempForm.ShowInTaskbar = $true; $global:tempForm.Icon = $global:AppIcon

    $script:tmp_canvas = New-Object System.Windows.Forms.Panel
    $script:tmp_canvas.Dock = "Fill"
    $script:tmp_canvas.BackColor = Get-WindowBgColor

    $cardBg = Get-CardBgColor
    $fHdr   = New-Object System.Drawing.Font("Segoe UI", 13, [System.Drawing.FontStyle]::Bold)
    $fDesc  = New-Object System.Drawing.Font("Segoe UI", 9.75, [System.Drawing.FontStyle]::Regular)
    $fStep  = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Regular)
    $fLink  = New-Object System.Drawing.Font("Segoe UI", 8.75, [System.Drawing.FontStyle]::Underline)
    $fTip   = New-Object System.Drawing.Font("Segoe UI", 9.25, [System.Drawing.FontStyle]::Regular)

    $script:tmp_fontStepReg  = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Regular)
    $script:tmp_fontStepBold = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)

    $script:tmp_lblHeader = New-UiLabel (Get-Text "TempHeader") 20 12 624 28 $fHdr (Get-AccentOrangeColor)

    $script:tmp_lblDesc = New-UiLabel (Get-Text "TempDesc1") 20 48 0 0 $fDesc (Get-PrimaryTextColor)
    $script:tmp_lblDesc.MaximumSize = New-Object System.Drawing.Size(624, 0)

    # Passo 1
    $script:tmp_lblStep1 = New-UiLabel (Get-Text "TempStep1") 32 121 0 0 $fStep (Get-PrimaryTextColor) $cardBg
    $script:tmp_lblStep1.MaximumSize = New-Object System.Drawing.Size(388, 0)

    $script:tmp_btnDownload = New-Object System.Windows.Forms.Button
    $script:tmp_btnDownload.Text = Get-Text "TempBtnDownload"; $script:tmp_btnDownload.Location = New-Object System.Drawing.Point(432, 120); $script:tmp_btnDownload.Size = New-Object System.Drawing.Size(200, 38)
    $script:tmp_btnDownload.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
    Set-ObsidianButtonStyle $script:tmp_btnDownload $true
    $script:tmp_btnDownload.Add_Click({
        try { Start-Process $global:UrlCoreTempZip } catch { try { Start-Process $global:UrlCoreTempSite } catch {} }
    })

    # Passo 2
    $script:tmp_txtStep2 = New-Object System.Windows.Forms.RichTextBox
    $script:tmp_txtStep2.Multiline = $true; $script:tmp_txtStep2.ReadOnly = $true; $script:tmp_txtStep2.TabStop = $false
    $script:tmp_txtStep2.BorderStyle = "None"; $script:tmp_txtStep2.ScrollBars = "None"
    $script:tmp_txtStep2.Cursor = [System.Windows.Forms.Cursors]::Arrow
    $script:tmp_txtStep2.Location = New-Object System.Drawing.Point(32, 182)
    $script:tmp_txtStep2.Size = New-Object System.Drawing.Size(388, 92)
    $script:tmp_txtStep2.Font = $script:tmp_fontStepReg

    $script:tmp_renderStep2 = {
        $cBg  = Get-CardBgColor
        $pCol = Get-PrimaryTextColor
        $gCol = Get-GoldTextColor
        $fullTxt = Get-Text "TempStep2"
        $script:tmp_txtStep2.BackColor = $cBg
        $script:tmp_txtStep2.ForeColor = $pCol
        $script:tmp_txtStep2.Clear()
        $hlToken = "'temperature'"
        $hlIdx   = $fullTxt.IndexOf($hlToken)
        if ($hlIdx -ge 0) {
            $before = $fullTxt.Substring(0, $hlIdx)
            $after  = $fullTxt.Substring($hlIdx + $hlToken.Length)
            $script:tmp_txtStep2.SelectionFont  = $script:tmp_fontStepReg
            $script:tmp_txtStep2.SelectionColor = $pCol
            $script:tmp_txtStep2.AppendText($before)
            $script:tmp_txtStep2.SelectionFont  = $script:tmp_fontStepBold
            $script:tmp_txtStep2.SelectionColor = $gCol
            $script:tmp_txtStep2.AppendText($hlToken)
            $script:tmp_txtStep2.SelectionFont  = $script:tmp_fontStepReg
            $script:tmp_txtStep2.SelectionColor = $pCol
            $script:tmp_txtStep2.AppendText($after)
        } else {
            $script:tmp_txtStep2.SelectionFont  = $script:tmp_fontStepReg
            $script:tmp_txtStep2.SelectionColor = $pCol
            $script:tmp_txtStep2.AppendText($fullTxt)
        }
        $script:tmp_txtStep2.SelectionLength = 0
        $script:tmp_txtStep2.SelectionStart  = 0
    }
    & $script:tmp_renderStep2

    $script:tmp_btnImport = New-Object System.Windows.Forms.Button
    $script:tmp_btnImport.Text = Get-Text "TempBtnImport"; $script:tmp_btnImport.Location = New-Object System.Drawing.Point(432, 202); $script:tmp_btnImport.Size = New-Object System.Drawing.Size(200, 38)
    $script:tmp_btnImport.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
    Set-ObsidianButtonStyle $script:tmp_btnImport $false
    $script:tmp_btnImport.Add_Click({
        if (Import-CoreTempZip) {
            $global:tempForm.Close()
        }
    })

    # Dica e Rodape
    $script:tmp_lblTip = New-UiLabel (Get-Text "TempTrayTip") 20 292 0 0 $fTip (Get-SecondaryTextColor)
    $script:tmp_lblTip.MaximumSize = New-Object System.Drawing.Size(624, 0)

    $script:tmp_lblSite = New-UiLabel (Get-Text "TempSiteLink") 20 354 0 0 $fLink (Get-SecondaryTextColor)
    $script:tmp_lblSite.Cursor = [System.Windows.Forms.Cursors]::Hand
    $script:tmp_lblSite.Add_Click({ Start-Process $global:UrlCoreTempSite })

    $script:tmp_btnClose = New-Object System.Windows.Forms.Button
    $script:tmp_btnClose.Text = Get-Text "BtnClose"; $script:tmp_btnClose.Location = New-Object System.Drawing.Point(480, 342); $script:tmp_btnClose.Size = New-Object System.Drawing.Size(164, 38)
    $script:tmp_btnClose.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    Set-ObsidianButtonStyle $script:tmp_btnClose $false
    $script:tmp_btnClose.Add_Click({ $global:tempForm.Close() })

    $script:tmp_canvas.Add_Paint({
        param($s, $e)
        $bCard   = New-Object System.Drawing.SolidBrush((Get-CardBgColor))
        $pBronze = New-Object System.Drawing.Pen($global:ColorBronzeBorder, 1)
        $e.Graphics.FillRectangle($bCard, 20, 108, 624, 174); $e.Graphics.DrawRectangle($pBronze, 20, 108, 623, 173)
        $e.Graphics.DrawLine($pBronze, 32, 170, 632, 170)
        $bCard.Dispose(); $pBronze.Dispose()
    })

    $global:tempForm.Tag = {
        $cBg = Get-CardBgColor
        $script:tmp_canvas.BackColor      = Get-WindowBgColor
        $script:tmp_lblHeader.ForeColor   = Get-AccentOrangeColor
        $script:tmp_lblDesc.ForeColor     = Get-PrimaryTextColor
        $script:tmp_lblStep1.BackColor    = $cBg; $script:tmp_lblStep1.ForeColor = Get-PrimaryTextColor
        & $script:tmp_renderStep2
        $script:tmp_lblTip.ForeColor      = Get-SecondaryTextColor
        $script:tmp_lblSite.ForeColor     = Get-SecondaryTextColor
        Set-ObsidianButtonStyle $script:tmp_btnDownload $true
        Set-ObsidianButtonStyle $script:tmp_btnImport $false
        Set-ObsidianButtonStyle $script:tmp_btnClose $false
        $script:tmp_canvas.Invalidate()
    }

    $global:tempForm.Add_FormClosed({ $global:tempForm = $null })
    $script:tmp_canvas.Controls.AddRange(@(
        $script:tmp_lblHeader, $script:tmp_lblDesc,
        $script:tmp_lblStep1, $script:tmp_btnDownload,
        $script:tmp_txtStep2, $script:tmp_btnImport,
        $script:tmp_lblTip, $script:tmp_lblSite, $script:tmp_btnClose
    ))
    $global:tempForm.Controls.Add($script:tmp_canvas)
    $global:tempForm.ActiveControl = $script:tmp_btnDownload
    $global:tempForm.Add_Shown({
        Set-WindowDarkTheme $global:tempForm
        $script:tmp_btnDownload.Focus() | Out-Null
    })
    $global:tempForm.Show()
}

function Start-CpuTempMonitor {
    try { $menu.Close(); [System.Windows.Forms.Application]::DoEvents() } catch {}
    if (Test-CoreTempRunning) {
        $nl = [Environment]::NewLine
        $global:LogQueue.Enqueue("[SISTEMA] $(Get-Text 'TempAlreadyRun')")
        [System.Windows.Forms.MessageBox]::Show(((Get-Text "TempAlreadyRun") + $nl + $nl + (Get-Text "TempTrayTip")), "$($global:ShortVersion) - $(Get-Text 'MenuCpuTemp')", 0, 64) | Out-Null
        return
    }
    $exePath = Get-CoreTempExePath
    if (-not [string]::IsNullOrWhiteSpace($exePath)) {
        Start-CoreTempExecutable $exePath | Out-Null
        return
    }
    if (Test-Path -LiteralPath $global:CpuTempDir) {
        $localZip = Get-ChildItem -LiteralPath $global:CpuTempDir -Filter "CoreTemp*.zip" -File -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($null -ne $localZip) {
            if (Install-CoreTempFromPath -SourcePath $localZip.FullName -Silent $true) { return }
        }
    }
    Show-CpuTempHelper
}

function Show-AdvancedConfig {
    if ($null -ne $global:advForm -and (-not $global:advForm.IsDisposed)) {
        if ($global:advForm.WindowState -eq "Minimized") { $global:advForm.WindowState = "Normal" }
        $global:advForm.Activate(); return
    }

    $global:advForm = New-Object System.Windows.Forms.Form
    $global:advForm.Text = "$($global:ShortVersion) - $(Get-Text 'AdvWinTitle')"
    $global:advForm.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::None
    $global:advForm.Size = New-Object System.Drawing.Size(840, 790); $global:advForm.StartPosition = "CenterScreen"
    $global:advForm.BackColor = Get-WindowBgColor; $global:advForm.FormBorderStyle = "FixedSingle"; $global:advForm.MaximizeBox = $false
    $global:advForm.ShowIcon = $true; $global:advForm.ShowInTaskbar = $true; $global:advForm.Icon = $global:AppIcon

    $script:adv_canvas = New-Object System.Windows.Forms.Panel
    $script:adv_canvas.Dock = "Fill"
    $script:adv_canvas.BackColor = Get-WindowBgColor

    $fDanger  = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
    $fWrn1    = New-Object System.Drawing.Font("Segoe UI", 10.25, [System.Drawing.FontStyle]::Bold)
    $fWrn2    = New-Object System.Drawing.Font("Segoe UI", 9.75, [System.Drawing.FontStyle]::Regular)
    $fLbl     = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    $fCardHdr = New-Object System.Drawing.Font("Segoe UI", 10.5, [System.Drawing.FontStyle]::Bold)
    $fTip     = New-Object System.Drawing.Font("Segoe UI", 9.25, [System.Drawing.FontStyle]::Regular)
    $fSub     = New-Object System.Drawing.Font("Segoe UI", 9.25, [System.Drawing.FontStyle]::Regular)
    $fPing    = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)

    # 1. Topo Centralizado: Zona de Perigo e Avisos (X=20..804 | W=784)
    $script:adv_lblDanger = New-UiLabel (Get-Text "AdvDangerHdr") 20 8 784 28 $fDanger (Get-DangerTextColor)
    $script:adv_lblWarn1  = New-UiLabel (Get-Text "AdvWarn1") 20 36 784 22 $fWrn1 (Get-AccentOrangeColor)
    $script:adv_lblWarn2  = New-UiLabel (Get-Text "AdvWarn2") 20 58 784 20 $fWrn2 (Get-PrimaryTextColor)
    $script:adv_lblWarn3  = New-UiLabel (Get-Text "AdvWarn3") 20 78 784 20 $fWrn2 (Get-PrimaryTextColor)

    # 2. Bloco 1: Endereco da Pool Solo + Botao Testar Latencia + Faixa de Resultado Espacada
    $script:adv_lblPool = New-UiLabel (Get-Text "AdvLblPool") 20 106 784 20 $fLbl (Get-PrimaryTextColor)
    $script:adv_lblPool.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft

    $script:adv_txtPool = New-Object System.Windows.Forms.TextBox
    $script:adv_txtPool.Text = $global:PoolUrl; $script:adv_txtPool.BorderStyle = "None"
    $script:adv_txtPool.Location = New-Object System.Drawing.Point(26, 137); $script:adv_txtPool.Size = New-Object System.Drawing.Size(586, 19)
    $script:adv_txtPool.Font = New-Object System.Drawing.Font("Consolas", 10.5)

    $script:adv_btnPing = New-Object System.Windows.Forms.Button
    $script:adv_btnPing.Text = Get-Text "AdvBtnPing"; $script:adv_btnPing.Location = New-Object System.Drawing.Point(628, 132); $script:adv_btnPing.Size = New-Object System.Drawing.Size(176, 28)
    $script:adv_btnPing.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
    Set-ObsidianButtonStyle $script:adv_btnPing $true

    $script:adv_lblPingRes = New-UiLabel (Get-Text "AdvPingHint") 20 166 784 20 $fPing (Get-SecondaryTextColor)
    $script:adv_lblPingRes.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft
    $script:adv_PingTier   = 0

    $script:adv_btnPing.Add_Click({
        $targetStr = if ($script:adv_chkNode.Checked) { $script:adv_txtNodeUrl.Text } else { $script:adv_txtPool.Text }
        $script:adv_lblPingRes.ForeColor = Get-GoldTextColor
        $script:adv_lblPingRes.Text = "$(Get-Text 'AdvPingTesting') $($targetStr.Trim()) ..."
        $global:advForm.Refresh()
        [System.Windows.Forms.Application]::DoEvents()

        $res = Measure-PoolLatency $targetStr
        if ($res.Success) {
            $ms = $res.Ms
            if ($ms -le 80) {
                $script:adv_PingTier = 1
                $script:adv_lblPingRes.ForeColor = Get-GreenTextColor
                $script:adv_lblPingRes.Text = "Ping [$($res.Host)]: Media = $($ms)ms - $(Get-Text 'AdvPingTier1')"
            } elseif ($ms -le 180) {
                $script:adv_PingTier = 2
                $script:adv_lblPingRes.ForeColor = Get-CyanTextColor
                $script:adv_lblPingRes.Text = "Ping [$($res.Host)]: Media = $($ms)ms - $(Get-Text 'AdvPingTier2')"
            } elseif ($ms -le 260) {
                $script:adv_PingTier = 3
                $script:adv_lblPingRes.ForeColor = Get-GoldTextColor
                $script:adv_lblPingRes.Text = "Ping [$($res.Host)]: Media = $($ms)ms - $(Get-Text 'AdvPingTier3')"
            } else {
                $script:adv_PingTier = 4
                $script:adv_lblPingRes.ForeColor = Get-DangerTextColor
                $script:adv_lblPingRes.Text = "Ping [$($res.Host)]: Media = $($ms)ms - $(Get-Text 'AdvPingTier4')"
            }
        } else {
            $script:adv_PingTier = 4
            $script:adv_lblPingRes.ForeColor = Get-DangerTextColor
            $script:adv_lblPingRes.Text = "$(Get-Text 'AdvPingFail') [$($res.Host)]"
        }
        $global:LogQueue.Enqueue("[SISTEMA] [LATENCIA] $($script:adv_lblPingRes.Text)")
    })

    # 3. Bloco 2: Quadro Usuario Nobre -> Node Proprio (X=20..804 | W=784 | Y=196, H=146)
    $cardBg = Get-CardBgColor
    $script:adv_lblNobleHdr = New-UiLabel (Get-Text "AdvNobleHdr") 32 202 760 22 $fCardHdr (Get-AccentOrangeColor) $cardBg
    $script:adv_lblNobleHdr.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft

    $script:adv_chkNode = New-Object System.Windows.Forms.CheckBox
    $script:adv_chkNode.Text = Get-Text "AdvNobleChk"
    $script:adv_chkNode.Location = New-Object System.Drawing.Point(34, 228); $script:adv_chkNode.AutoSize = $true
    $script:adv_chkNode.BackColor = $cardBg; $script:adv_chkNode.ForeColor = Get-PrimaryTextColor
    $script:adv_chkNode.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    $script:adv_chkNode.Checked = $global:UseLocalNode

    $script:adv_lblNobleTip = New-UiLabel (Get-Text "AdvNobleTip") 34 254 756 20 $fTip (Get-GoldTextColor) $cardBg
    $script:adv_lblNobleTip.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft

    $script:adv_lblNodeUrl  = New-UiLabel (Get-Text "AdvLblNodeUrl") 34 281 418 18 $fSub (Get-SecondaryTextColor) $cardBg
    $script:adv_lblNodeUrl.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft
    $script:adv_txtNodeUrl  = New-Object System.Windows.Forms.TextBox
    $script:adv_txtNodeUrl.Text = $global:NodeRpcUrl; $script:adv_txtNodeUrl.BorderStyle = "None"
    $script:adv_txtNodeUrl.Location = New-Object System.Drawing.Point(39, 307); $script:adv_txtNodeUrl.Size = New-Object System.Drawing.Size(408, 18)
    $script:adv_txtNodeUrl.Font = New-Object System.Drawing.Font("Consolas", 10)

    $script:adv_lblNodeAuth = New-UiLabel (Get-Text "AdvLblNodeAuth") 468 281 322 18 $fSub (Get-SecondaryTextColor) $cardBg
    $script:adv_lblNodeAuth.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft
    $script:adv_txtNodeAuth = New-Object System.Windows.Forms.TextBox
    $script:adv_txtNodeAuth.Text = $global:NodeRpcAuth; $script:adv_txtNodeAuth.BorderStyle = "None"
    $script:adv_txtNodeAuth.Location = New-Object System.Drawing.Point(473, 307); $script:adv_txtNodeAuth.Size = New-Object System.Drawing.Size(312, 18)
    $script:adv_txtNodeAuth.Font = New-Object System.Drawing.Font("Consolas", 10)

    # 4. Bloco 3: Parametros Extras + Checkbox Incluir --cpu-priority=1 + Quadro Usuario Hard
    $script:adv_lblExtra = New-UiLabel (Get-Text "AdvLblExtra") 20 352 566 20 $fLbl (Get-PrimaryTextColor)
    $script:adv_lblExtra.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft

    $initExtraText = if ($global:UseHardMode) { $global:ExtraArgs } else { Remove-HardFlagsFromExtra $global:ExtraArgs }

    $script:adv_chkPriority = New-Object System.Windows.Forms.CheckBox
    $script:adv_chkPriority.Text = Get-Text "AdvChkPriority"
    $script:adv_chkPriority.Location = New-Object System.Drawing.Point(596, 352); $script:adv_chkPriority.AutoSize = $true
    $script:adv_chkPriority.BackColor = Get-WindowBgColor; $script:adv_chkPriority.ForeColor = Get-AccentOrangeColor
    $script:adv_chkPriority.Font = New-Object System.Drawing.Font("Segoe UI", 9.25, [System.Drawing.FontStyle]::Bold)
    $script:adv_chkPriority.Checked = ($initExtraText -match '(?:^|\s)--cpu-priority(?:=\d+|\s+\d+)\b')

    $script:adv_txtExtra = New-Object System.Windows.Forms.TextBox
    $script:adv_txtExtra.Text = $initExtraText; $script:adv_txtExtra.BorderStyle = "None"
    $script:adv_txtExtra.Location = New-Object System.Drawing.Point(26, 383); $script:adv_txtExtra.Size = New-Object System.Drawing.Size(772, 19)
    $script:adv_txtExtra.Font = New-Object System.Drawing.Font("Consolas", 10.5)

    # Quadro Usuario Hard (X=20..804 | W=784 | Y=418, H=110)
    $script:adv_lblHardHdr = New-UiLabel (Get-Text "AdvHardHdr") 32 424 760 22 $fCardHdr (Get-AccentOrangeColor) $cardBg
    $script:adv_lblHardHdr.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft

    $script:adv_chkHard = New-Object System.Windows.Forms.CheckBox
    $script:adv_chkHard.Text = Get-Text "AdvHardChk"
    $script:adv_chkHard.Location = New-Object System.Drawing.Point(34, 456); $script:adv_chkHard.AutoSize = $true
    $script:adv_chkHard.BackColor = $cardBg; $script:adv_chkHard.ForeColor = Get-DangerTextColor
    $script:adv_chkHard.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    $script:adv_chkHard.Checked = $global:UseHardMode

    $script:adv_btnCalcAff = New-Object System.Windows.Forms.Button
    $script:adv_btnCalcAff.Text = Get-Text "AdvBtnCalcAff"; $script:adv_btnCalcAff.Location = New-Object System.Drawing.Point(392, 452); $script:adv_btnCalcAff.Size = New-Object System.Drawing.Size(192, 30)
    $script:adv_btnCalcAff.Font = New-Object System.Drawing.Font("Segoe UI", 9.25, [System.Drawing.FontStyle]::Bold)
    $script:adv_btnCalcAff.Enabled = $global:UseHardMode
    Set-ObsidianButtonStyle $script:adv_btnCalcAff $true
    $script:adv_btnCalcAff.Add_Click({ Start-Process $global:UrlAffinityCalc })

    $script:adv_btnRecoverHard = New-Object System.Windows.Forms.Button
    $script:adv_btnRecoverHard.Text = Get-Text "AdvBtnRecoverHard"; $script:adv_btnRecoverHard.Location = New-Object System.Drawing.Point(596, 452); $script:adv_btnRecoverHard.Size = New-Object System.Drawing.Size(194, 30)
    $script:adv_btnRecoverHard.Font = New-Object System.Drawing.Font("Segoe UI", 9.25, [System.Drawing.FontStyle]::Bold)
    $script:adv_btnRecoverHard.Enabled = (-not [string]::IsNullOrWhiteSpace($global:SavedHardExtraArgs))
    Set-ObsidianButtonStyle $script:adv_btnRecoverHard $false

    $script:adv_lblHardSub = New-UiLabel $(if ($global:UseHardMode) { Get-Text "AdvHardSubActive" } else { Get-Text "AdvHardSubDefault" }) 34 492 756 20 $fSub $(if ($global:UseHardMode) { Get-GoldTextColor } else { Get-SecondaryTextColor }) $cardBg
    $script:adv_lblHardSub.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft

    # 5. Bloco 4: Visor Somente Visualizacao (Comando Completo) + Botoes Inferiores
    $script:adv_lblPreview = New-UiLabel (Get-Text "AdvLblPreview") 20 538 784 20 $fLbl (Get-SecondaryTextColor)
    $script:adv_lblPreview.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft

    $script:adv_txtPreview = New-Object System.Windows.Forms.TextBox
    $script:adv_txtPreview.Multiline = $true; $script:adv_txtPreview.ReadOnly = $true; $script:adv_txtPreview.TabStop = $false; $script:adv_txtPreview.BorderStyle = "None"
    $script:adv_txtPreview.Location = New-Object System.Drawing.Point(26, 569); $script:adv_txtPreview.Size = New-Object System.Drawing.Size(772, 90)
    $script:adv_txtPreview.Font = New-Object System.Drawing.Font("Consolas", 9.75)

    $script:adv_SuppressHardPrompt   = $false
    $script:adv_SuppressPrioritySync = $false

    $script:adv_syncFieldStates = {
        $isNode = $script:adv_chkNode.Checked
        $isHard = $script:adv_chkHard.Checked
        $vBg    = Get-VisorBgColor
        $vDis   = Get-VisorDisabledBg

        $script:adv_txtPool.Enabled      = (-not $isNode)
        $script:adv_txtPool.BackColor    = if ($isNode) { $vDis } else { $vBg }
        $script:adv_txtPool.ForeColor    = if ($isNode) { [System.Drawing.Color]::Gray } else { Get-GoldTextColor }

        $script:adv_txtNodeUrl.Enabled   = $isNode
        $script:adv_txtNodeUrl.BackColor = if ($isNode) { $vBg } else { $vDis }
        $script:adv_txtNodeUrl.ForeColor = if ($isNode) { Get-GoldTextColor } else { [System.Drawing.Color]::Gray }

        $script:adv_txtNodeAuth.Enabled   = $isNode
        $script:adv_txtNodeAuth.BackColor = if ($isNode) { $vBg } else { $vDis }
        $script:adv_txtNodeAuth.ForeColor = if ($isNode) { Get-CyanTextColor } else { [System.Drawing.Color]::Gray }

        $script:adv_btnCalcAff.Enabled   = $isHard
        Set-ObsidianButtonStyle $script:adv_btnCalcAff $true

        $script:adv_btnRecoverHard.Enabled = (-not [string]::IsNullOrWhiteSpace($global:SavedHardExtraArgs))
        Set-ObsidianButtonStyle $script:adv_btnRecoverHard $false

        $script:adv_lblHardSub.Text      = if ($isHard) { Get-Text "AdvHardSubActive" } else { Get-Text "AdvHardSubDefault" }
        $script:adv_lblHardSub.ForeColor = if ($isHard) { Get-GoldTextColor } else { Get-SecondaryTextColor }
        $script:adv_canvas.Invalidate()
    }

    $script:adv_updatePreview = {
        $previewBaseThreads = if ($global:ThreadProfiles.Contains($global:CurrentThreads)) { $global:CurrentThreads } else { $global:FactoryDefaultThreads }
        $built = Build-MinerCommandArgs -IsNodeMode $script:adv_chkNode.Checked -PoolStr $script:adv_txtPool.Text -NodeUrl $script:adv_txtNodeUrl.Text -NodeAuth $script:adv_txtNodeAuth.Text -IsHardMode $script:adv_chkHard.Checked -ExtraStr $script:adv_txtExtra.Text -MenuThreads $previewBaseThreads
        $script:adv_txtPreview.Text = "$($global:DetectedMinerExe) $($built.Args)"
    }

    $script:adv_chkPriority.Add_CheckedChanged({
        if ($script:adv_SuppressPrioritySync) { return }
        $script:adv_SuppressPrioritySync = $true
        $cur = ($script:adv_txtExtra.Text).Trim()
        if ($script:adv_chkPriority.Checked) {
            if ($cur -notmatch '(?:^|\s)--cpu-priority(?:=\d+|\s+\d+)\b') {
                $script:adv_txtExtra.Text = "$cur --cpu-priority=1".Trim()
            }
        } else {
            $cleaned = ($cur -replace '(?:^|\s)--cpu-priority(?:=\d+|\s+\d+)?\b', ' ' -replace '\s+', ' ').Trim()
            $script:adv_txtExtra.Text = $cleaned
        }
        $script:adv_SuppressPrioritySync = $false
        & $script:adv_updatePreview
    })

    $script:adv_chkNode.Add_CheckedChanged({
        & $script:adv_syncFieldStates
        & $script:adv_updatePreview
    })

    $script:adv_chkHard.Add_CheckedChanged({
        if ($script:adv_SuppressHardPrompt) { return }
        if ($script:adv_chkHard.Checked) {
            $ans = [System.Windows.Forms.MessageBox]::Show((Get-Text "AdvHardWarnMsg"), "$($global:ShortVersion) - $(Get-Text 'AdvHardChk')", [System.Windows.Forms.MessageBoxButtons]::OKCancel, [System.Windows.Forms.MessageBoxIcon]::Warning)
            if ($ans -ne [System.Windows.Forms.DialogResult]::OK) {
                $script:adv_SuppressHardPrompt = $true
                $script:adv_chkHard.Checked = $false
                $script:adv_SuppressHardPrompt = $false
            } elseif ($script:adv_txtExtra.Text -notmatch '(?:^|\s)(?:-t|--threads)\b') {
                $maxT = $global:MaxProfileThreads
                $maxA = Get-Affinity $maxT
                $baseExtra = Remove-HardFlagsFromExtra $script:adv_txtExtra.Text
                $script:adv_txtExtra.Text = "-t $maxT --cpu-affinity $maxA $baseExtra".Trim()
            }
        } else {
            $stripped = Remove-HardFlagsFromExtra $script:adv_txtExtra.Text
            if ([string]::IsNullOrWhiteSpace($stripped) -and $script:adv_chkPriority.Checked) {
                $stripped = $global:DefaultExtraArgs
            }
            $script:adv_txtExtra.Text = $stripped
        }
        & $script:adv_syncFieldStates
        & $script:adv_updatePreview
    })

    $script:adv_btnRecoverHard.Add_Click({
        if (-not [string]::IsNullOrWhiteSpace($global:SavedHardExtraArgs)) {
            $script:adv_SuppressHardPrompt = $true
            $script:adv_chkHard.Checked = $true
            $script:adv_SuppressHardPrompt = $false
            $script:adv_txtExtra.Text = $global:SavedHardExtraArgs
            & $script:adv_syncFieldStates
            & $script:adv_updatePreview
        }
    })

    $script:adv_txtPool.Add_TextChanged($script:adv_updatePreview)
    $script:adv_txtNodeUrl.Add_TextChanged($script:adv_updatePreview)
    $script:adv_txtNodeAuth.Add_TextChanged($script:adv_updatePreview)
    $script:adv_txtExtra.Add_TextChanged({
        if (-not $script:adv_SuppressPrioritySync) {
            $script:adv_SuppressPrioritySync = $true
            $script:adv_chkPriority.Checked = ($script:adv_txtExtra.Text -match '(?:^|\s)--cpu-priority(?:=\d+|\s+\d+)\b')
            $script:adv_SuppressPrioritySync = $false
        }
        & $script:adv_updatePreview
    })

    & $script:adv_syncFieldStates
    & $script:adv_updatePreview

    $script:adv_canvas.Add_Paint({
        param($s, $e)
        $bCard   = New-Object System.Drawing.SolidBrush((Get-CardBgColor))
        $bVisor  = New-Object System.Drawing.SolidBrush((Get-VisorBgColor))
        $bDis    = New-Object System.Drawing.SolidBrush((Get-VisorDisabledBg))
        $pBronze = New-Object System.Drawing.Pen($global:ColorBronzeBorder, 1)

        # Quadro Nobre (Y=196, H=146) e Quadro Hard (Y=418, H=110) com margens 20px esq/dir
        $e.Graphics.FillRectangle($bCard, 20, 196, 784, 146); $e.Graphics.DrawRectangle($pBronze, 20, 196, 783, 145)
        $e.Graphics.FillRectangle($bCard, 20, 418, 784, 110); $e.Graphics.DrawRectangle($pBronze, 20, 418, 783, 109)

        $isN = $script:adv_chkNode.Checked
        $bPoolBox = if ($isN) { $bDis } else { $bVisor }
        $bNodeBox = if ($isN) { $bVisor } else { $bDis }

        # Molduras dos campos de texto
        $e.Graphics.FillRectangle($bPoolBox, 20, 132, 598, 28); $e.Graphics.DrawRectangle($pBronze, 20, 132, 597, 27)
        $e.Graphics.FillRectangle($bNodeBox, 34, 303, 418, 26); $e.Graphics.DrawRectangle($pBronze, 34, 303, 417, 25)
        $e.Graphics.FillRectangle($bNodeBox, 468, 303, 322, 26); $e.Graphics.DrawRectangle($pBronze, 468, 303, 321, 25)
        $e.Graphics.FillRectangle($bVisor, 20, 378, 784, 28);   $e.Graphics.DrawRectangle($pBronze, 20, 378, 783, 27)
        $e.Graphics.FillRectangle($bVisor, 20, 564, 784, 100);   $e.Graphics.DrawRectangle($pBronze, 20, 564, 783, 99)

        $bCard.Dispose(); $bVisor.Dispose(); $bDis.Dispose(); $pBronze.Dispose()
    })

    $script:adv_btnSave = New-Object System.Windows.Forms.Button
    $script:adv_btnSave.Text = Get-Text "BtnSaveApply"; $script:adv_btnSave.Location = New-Object System.Drawing.Point(20, 692); $script:adv_btnSave.Size = New-Object System.Drawing.Size(240, 38)
    $script:adv_btnSave.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    Set-ObsidianButtonStyle $script:adv_btnSave $false
    $script:adv_btnSave.Add_Click({
        $isNode   = $script:adv_chkNode.Checked
        $isHard   = $script:adv_chkHard.Checked
        $newPool  = ($script:adv_txtPool.Text).Trim()
        $newNUrl  = ($script:adv_txtNodeUrl.Text).Trim()
        $newNAuth = ($script:adv_txtNodeAuth.Text).Trim()
        $newExtra = ($script:adv_txtExtra.Text).Trim()

        if ($isHard) {
            if ($newExtra -match '(^|\s)(-u|--user|-o|--url|-O|--userpass|-a|--algo)(\s|=|$)') {
                [System.Windows.Forms.MessageBox]::Show((Get-Text "AdvForbiddenHard"), "$($global:ShortVersion)", 0, 48) | Out-Null; return
            }
            $tMatches = [regex]::Matches($newExtra, '(?:^|\s)(?:-t|--threads)\b')
            $aMatches = [regex]::Matches($newExtra, '(?:^|\s)--cpu-affinity\b')
            if (($tMatches.Count -gt 1) -or ($aMatches.Count -gt 1)) {
                [System.Windows.Forms.MessageBox]::Show((Get-Text "AdvDuplicateArgs"), "$($global:ShortVersion)", 0, 48) | Out-Null; return
            }
        } else {
            $newExtra = Remove-HardFlagsFromExtra $newExtra
            $script:adv_txtExtra.Text = $newExtra
            if ($newExtra -match '(^|\s)(-t|--threads|--cpu-affinity|-u|--user|-o|--url|-O|--userpass|-a|--algo)(\s|=|$)') {
                [System.Windows.Forms.MessageBox]::Show((Get-Text "AdvForbiddenArgs"), "$($global:ShortVersion)", 0, 48) | Out-Null; return
            }
        }

        if ($isNode) {
            if ($newNUrl -notmatch '^https?://.+') {
                [System.Windows.Forms.MessageBox]::Show((Get-Text "AdvInvalidNodeUrl"), "$($global:ShortVersion)", 0, 16) | Out-Null; return
            }
            if ($newNAuth -notmatch '^[^:\s]+:.+') {
                [System.Windows.Forms.MessageBox]::Show((Get-Text "AdvInvalidNodeAuth"), "$($global:ShortVersion)", 0, 16) | Out-Null; return
            }
        } else {
            if (($newExtra -notmatch '(?i)--benchmark') -and ($newPool -notmatch '^(stratum\+(tcp|ssl)://).+')) {
                [System.Windows.Forms.MessageBox]::Show((Get-Text "AdvInvalidPool"), "$($global:ShortVersion)", 0, 16) | Out-Null; return
            }
        }

        $ans = [System.Windows.Forms.MessageBox]::Show((Get-Text "AdvConfirmMsg"), "$($global:ShortVersion)", [System.Windows.Forms.MessageBoxButtons]::OKCancel, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($ans -eq [System.Windows.Forms.DialogResult]::OK) {
            $wasHard = $global:UseHardMode
            $global:UseLocalNode = $isNode
            $global:UseHardMode  = $isHard
            $global:PoolUrl      = $newPool
            if (-not [string]::IsNullOrWhiteSpace($newNUrl))  { $global:NodeRpcUrl  = $newNUrl }
            if (-not [string]::IsNullOrWhiteSpace($newNAuth)) { $global:NodeRpcAuth = $newNAuth }
            $global:ExtraArgs    = $newExtra

            if ($isHard) {
                $global:SavedHardExtraArgs = $newExtra
            } elseif ($wasHard -or (-not $global:ThreadProfiles.Contains($global:CurrentThreads))) {
                $global:CurrentThreads = $global:FactoryDefaultThreads
            }

            Save-MinerConfig
            $modeDesc = if ($isNode) { "Node=$($global:NodeRpcUrl)" } else { "Pool=$newPool" }
            $global:LogQueue.Enqueue("[SISTEMA] Modo Avancado aplicado ($modeDesc | Hard=$isHard | ExtraArgs=$newExtra)")
            if ($global:IsPaused) { $global:itemPause.Text = Get-Text "MenuPause"; $global:IsPaused = $false; $global:PauseResumeAt = $null }
            Start-MinerTask $global:CurrentThreads
            & $script:adv_syncFieldStates
            & $script:adv_updatePreview
        }
    })

    $script:adv_btnRestore = New-Object System.Windows.Forms.Button
    $script:adv_btnRestore.Text = Get-Text "BtnRestoreDef"; $script:adv_btnRestore.Location = New-Object System.Drawing.Point(292, 692); $script:adv_btnRestore.Size = New-Object System.Drawing.Size(240, 38)
    $script:adv_btnRestore.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    Set-ObsidianButtonStyle $script:adv_btnRestore $true
    $script:adv_btnRestore.Add_Click({
        $ans = [System.Windows.Forms.MessageBox]::Show((Get-Text "AdvRestoreMsg"), "$($global:ShortVersion)", [System.Windows.Forms.MessageBoxButtons]::OKCancel, [System.Windows.Forms.MessageBoxIcon]::Question)
        if ($ans -eq [System.Windows.Forms.DialogResult]::OK) {
            if (-not [string]::IsNullOrWhiteSpace($script:adv_txtNodeUrl.Text))  { $global:NodeRpcUrl  = ($script:adv_txtNodeUrl.Text).Trim() }
            if (-not [string]::IsNullOrWhiteSpace($script:adv_txtNodeAuth.Text)) { $global:NodeRpcAuth = ($script:adv_txtNodeAuth.Text).Trim() }

            $script:adv_SuppressHardPrompt = $true
            $script:adv_chkNode.Checked    = $false
            $script:adv_chkHard.Checked    = $false
            $script:adv_SuppressHardPrompt = $false
            $script:adv_txtPool.Text       = $global:DefaultPoolUrl
            $script:adv_txtExtra.Text      = $global:DefaultExtraArgs

            $global:UseLocalNode   = $false
            $global:UseHardMode    = $false
            $global:PoolUrl        = $global:DefaultPoolUrl
            $global:ExtraArgs      = $global:DefaultExtraArgs
            $global:CurrentThreads = $global:FactoryDefaultThreads
            $global:DefaultThreads = $global:FactoryDefaultThreads
            Save-MinerConfig
            $global:LogQueue.Enqueue("[SISTEMA] Modo Avancado restaurado para o padrao de fabrica ($($global:FactoryDefaultThreads) Threads).")
            if ($global:IsPaused) { $global:itemPause.Text = Get-Text "MenuPause"; $global:IsPaused = $false; $global:PauseResumeAt = $null }
            Start-MinerTask $global:FactoryDefaultThreads
            & $script:adv_syncFieldStates
            & $script:adv_updatePreview
        }
    })

    $script:adv_btnClose = New-Object System.Windows.Forms.Button
    $script:adv_btnClose.Text = Get-Text "BtnCloseWin"; $script:adv_btnClose.Location = New-Object System.Drawing.Point(564, 692); $script:adv_btnClose.Size = New-Object System.Drawing.Size(240, 38)
    $script:adv_btnClose.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    Set-ObsidianButtonStyle $script:adv_btnClose $false; $script:adv_btnClose.Add_Click({ $global:advForm.Close() })

    $global:advForm.Tag = {
        $cBg = Get-CardBgColor
        $script:adv_canvas.BackColor      = Get-WindowBgColor
        $script:adv_lblDanger.ForeColor   = Get-DangerTextColor
        $script:adv_lblWarn1.ForeColor    = Get-AccentOrangeColor
        $script:adv_lblWarn2.ForeColor    = Get-PrimaryTextColor
        $script:adv_lblWarn3.ForeColor    = Get-PrimaryTextColor
        $script:adv_lblPool.ForeColor     = Get-PrimaryTextColor
        $script:adv_lblExtra.ForeColor    = Get-PrimaryTextColor
        $script:adv_chkPriority.BackColor = Get-WindowBgColor
        $script:adv_chkPriority.ForeColor = Get-AccentOrangeColor
        $script:adv_lblPreview.ForeColor  = Get-SecondaryTextColor

        foreach ($ctrl in @($script:adv_lblNobleHdr, $script:adv_chkNode, $script:adv_lblNobleTip, $script:adv_lblNodeUrl, $script:adv_lblNodeAuth, $script:adv_lblHardHdr, $script:adv_chkHard, $script:adv_lblHardSub)) {
            $ctrl.BackColor = $cBg
        }
        $script:adv_lblNobleHdr.ForeColor = Get-AccentOrangeColor
        $script:adv_chkNode.ForeColor     = Get-PrimaryTextColor
        $script:adv_lblNobleTip.ForeColor = Get-GoldTextColor
        $script:adv_lblNodeUrl.ForeColor  = Get-SecondaryTextColor
        $script:adv_lblNodeAuth.ForeColor = Get-SecondaryTextColor
        $script:adv_lblHardHdr.ForeColor  = Get-AccentOrangeColor
        $script:adv_chkHard.ForeColor     = Get-DangerTextColor

        $script:adv_lblPingRes.ForeColor = switch ($script:adv_PingTier) {
            1 { Get-GreenTextColor }
            2 { Get-CyanTextColor }
            3 { Get-GoldTextColor }
            4 { Get-DangerTextColor }
            default { Get-SecondaryTextColor }
        }

        $script:adv_txtExtra.BackColor   = Get-VisorBgColor; $script:adv_txtExtra.ForeColor   = Get-CyanTextColor
        $script:adv_txtPreview.BackColor = Get-VisorBgColor; $script:adv_txtPreview.ForeColor = Get-SecondaryTextColor
        & $script:adv_syncFieldStates
        Set-ObsidianButtonStyle $script:adv_btnPing $true
        Set-ObsidianButtonStyle $script:adv_btnSave $false
        Set-ObsidianButtonStyle $script:adv_btnRestore $true
        Set-ObsidianButtonStyle $script:adv_btnClose $false
        $script:adv_canvas.Invalidate()
    }

    $global:advForm.Add_FormClosed({ $global:advForm = $null })
    $script:adv_canvas.Controls.AddRange(@(
        $script:adv_lblDanger, $script:adv_lblWarn1, $script:adv_lblWarn2, $script:adv_lblWarn3,
        $script:adv_lblPool, $script:adv_txtPool, $script:adv_btnPing, $script:adv_lblPingRes,
        $script:adv_lblNobleHdr, $script:adv_chkNode, $script:adv_lblNobleTip, $script:adv_lblNodeUrl, $script:adv_txtNodeUrl, $script:adv_lblNodeAuth, $script:adv_txtNodeAuth,
        $script:adv_lblExtra, $script:adv_chkPriority, $script:adv_txtExtra,
        $script:adv_lblHardHdr, $script:adv_chkHard, $script:adv_lblHardSub, $script:adv_btnCalcAff, $script:adv_btnRecoverHard,
        $script:adv_lblPreview, $script:adv_txtPreview,
        $script:adv_btnSave, $script:adv_btnRestore, $script:adv_btnClose
    ))
    $global:advForm.Controls.Add($script:adv_canvas)
    $global:advForm.ActiveControl = $script:adv_btnClose
    $global:advForm.Add_Shown({
        Set-WindowDarkTheme $global:advForm
        $script:adv_chkPriority.Left = [Math]::Max(588, (804 - $script:adv_chkPriority.Width))
        $script:adv_txtPool.SelectionLength = 0
        $script:adv_txtNodeUrl.SelectionLength = 0
        $script:adv_txtNodeAuth.SelectionLength = 0
        $script:adv_txtExtra.SelectionLength = 0
        $script:adv_txtPreview.SelectionLength = 0
        $script:adv_btnClose.Focus() | Out-Null
    })
    $global:advForm.Show()
}

function Show-TtfStats {
    if ($null -ne $global:statForm -and (-not $global:statForm.IsDisposed)) {
        if ($global:statForm.WindowState -eq "Minimized") { $global:statForm.WindowState = "Normal" }
        $global:statForm.Activate(); return
    }

    $lines = if (Test-Path $global:TtfLogFile) { @(Get-Content $global:TtfLogFile) } else { @() }
    $bestLine = ""; $bestDays = 999999.0; $sumDays = 0.0; $count = 0

    foreach ($l in $lines) {
        if ($l -match "TTF Bloco:\s*([^ |]+)") {
            $d = Convert-TtfToDays ($Matches[1].Trim())
            if ($null -ne $d) { $sumDays += $d; $count++; if ($d -lt $bestDays) { $bestDays = $d; $bestLine = $l } }
        }
    }

    $script:stat_hasData = ($count -gt 0); $avgStr = Get-Text "TtfWaitAvg"
    $script:stat_bDate = ""; $script:stat_bThr = ""; $script:stat_bHash = ""; $script:stat_bTtf = ""; $script:stat_isParsed = $false
    $script:stat_bestLine = $bestLine
    if ($script:stat_hasData) {
        $avg = $sumDays / $count; $avgYears = [Math]::Floor($avg / 365); $remDays = $avg % 365
        $avgDaysF = [Math]::Floor($remDays); $avgHours = [Math]::Floor(($remDays - $avgDaysF) * 24)
        $avgStr = $(if ($avgYears -gt 0) { "$($avgYears)y " } else { "" }) + "$($avgDaysF)d $($avgHours)h"
        if ($bestLine -match "\x5B(.*?)\x5D Threads: (\d+) \| Hashrate: (.*?) \| TTF Bloco: (.*?) \|") {
            $script:stat_bDate = $Matches[1]; $script:stat_bThr = $Matches[2]; $script:stat_bHash = $Matches[3]; $script:stat_bTtf = $Matches[4]; $script:stat_isParsed = $true
        }
    }

    $global:statForm = New-Object System.Windows.Forms.Form
    $global:statForm.Text = "$($global:ShortVersion) - $(Get-Text 'TtfWinTitle')"
    $global:statForm.Size = New-Object System.Drawing.Size(700, 468); $global:statForm.StartPosition = "CenterScreen"
    $global:statForm.BackColor = Get-WindowBgColor; $global:statForm.FormBorderStyle = "FixedSingle"; $global:statForm.MaximizeBox = $false
    $global:statForm.ShowIcon = $true; $global:statForm.ShowInTaskbar = $true; $global:statForm.Icon = $global:AppIcon

    $cardBgCol    = Get-CardBgColor
    $colorBitcoin = Get-AccentOrangeColor
    $colorGold    = Get-GoldTextColor
    $colorUsd     = Get-GreenTextColor
    $colorSubInfo = Get-SecondaryTextColor
    $script:stat_numCulture = if ($global:Language -eq "EN") { [System.Globalization.CultureInfo]::InvariantCulture } else { [System.Globalization.CultureInfo]::GetCultureInfo("pt-BR") }

    $fCardHdr  = New-Object System.Drawing.Font("Segoe UI", 11.5, [System.Drawing.FontStyle]::Bold)
    $fBigGold  = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
    $fAvgGold  = New-Object System.Drawing.Font("Segoe UI", 15.5, [System.Drawing.FontStyle]::Bold)
    $fBold11   = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
    $fSub95    = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Regular)
    $fLink95   = New-Object System.Drawing.Font("Segoe UI", 9.5, ([System.Drawing.FontStyle]::Bold -bor [System.Drawing.FontStyle]::Underline))

    $prizeUsdText = if ($global:LastBtcUsdValue -gt 0) {
        "$(Get-Text 'TtfPrizeUsdPref')$((3.125 * $global:LastBtcUsdValue).ToString('N2', [System.Globalization.CultureInfo]::InvariantCulture))"
    } else { Get-Text "TtfPrizeUsdWait" }
    $remBlocksStr = (Get-RemainingHalvingBlocks).ToString("N0", $script:stat_numCulture)

    $script:stat_lblPrizeHdr = New-UiLabel "$($global:BtcSym) $(Get-Text 'TtfPrizeHeader')" 21 18 310 24 $fCardHdr $colorBitcoin $cardBgCol
    $script:stat_lblPrizeBtc = New-UiLabel (Get-Text "TtfPrizeBtc") 21 43 310 28 $fBigGold $colorGold $cardBgCol
    $script:stat_lblPrizeUsd = New-UiLabel $prizeUsdText 21 73 310 22 $fBold11 $colorUsd $cardBgCol
    $script:stat_lblDrawInfo = New-UiLabel (Get-Text "TtfDrawInfo") 21 97 310 20 $fSub95 $colorSubInfo $cardBgCol
    $script:stat_lblHalving  = New-UiLabel "$(Get-Text 'TtfHalving1')$remBlocksStr$(Get-Text 'TtfHalving2')" 21 118 310 22 $fLink95 $colorSubInfo $cardBgCol
    $script:stat_lblHalving.Cursor = [System.Windows.Forms.Cursors]::Hand; $script:stat_lblHalving.Add_Click({ Open-HalvingLink })

    $script:stat_lblAvgHdr   = New-UiLabel "$($global:BoltSym) $(Get-Text 'TtfAvgHeader')" 353 18 310 24 $fCardHdr $colorBitcoin $cardBgCol
    $script:stat_lblAvgSub   = New-UiLabel (Get-Text "TtfAvgSub") 353 42 310 20 $fSub95 $colorSubInfo $cardBgCol
    $script:stat_lblAvgVal   = New-UiLabel $avgStr 353 64 310 32 $fAvgGold $colorGold $cardBgCol
    $script:stat_lblCount    = New-UiLabel "$(Get-Text 'TtfCountLbl') $count" 353 111 310 24 $fBold11 $colorBitcoin $cardBgCol

    $script:stat_lblSoloTitle = New-UiLabel "$($global:BlockSym) $(Get-Text 'TtfSoloHeader')" 21 170 310 24 $fCardHdr $colorBitcoin $cardBgCol
    $script:stat_lblSoloSub   = New-UiLabel (Get-Text "TtfSoloSub") 21 195 310 20 $fSub95 $colorSubInfo $cardBgCol
    $script:stat_lblBestTitle = New-UiLabel "$($global:StarSym) $(Get-Text 'TtfBestLbl')" 353 170 310 24 $fCardHdr $colorBitcoin $cardBgCol
    $script:stat_lblBestSub   = New-UiLabel (Get-Text "TtfBestSub") 353 195 310 20 $fSub95 $colorSubInfo $cardBgCol

    $script:stat_fontRegular = New-Object System.Drawing.Font("Consolas", 10.5, [System.Drawing.FontStyle]::Regular)
    $script:stat_fontBold    = New-Object System.Drawing.Font("Consolas", 11, [System.Drawing.FontStyle]::Bold)
    $script:stat_fontNoData  = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Regular)

    $script:stat_txtSolo = New-Object System.Windows.Forms.RichTextBox
    $script:stat_txtSolo.Multiline = $true; $script:stat_txtSolo.BorderStyle = "None"; $script:stat_txtSolo.Location = New-Object System.Drawing.Point(32, 228)
    $script:stat_txtSolo.Size = New-Object System.Drawing.Size(288, 94); $script:stat_txtSolo.ReadOnly = $true; $script:stat_txtSolo.TabStop = $false; $script:stat_txtSolo.ScrollBars = "None"
    $script:stat_txtSolo.Cursor = [System.Windows.Forms.Cursors]::Hand; $script:stat_txtSolo.Font = $script:stat_fontRegular

    $script:stat_txtBest = New-Object System.Windows.Forms.RichTextBox
    $script:stat_txtBest.Multiline = $true; $script:stat_txtBest.BorderStyle = "None"; $script:stat_txtBest.Location = New-Object System.Drawing.Point(364, 228)
    $script:stat_txtBest.Size = New-Object System.Drawing.Size(288, 94); $script:stat_txtBest.ReadOnly = $true; $script:stat_txtBest.TabStop = $false; $script:stat_txtBest.ScrollBars = "None"
    $script:stat_txtBest.Font = $script:stat_fontRegular

    $script:stat_populateVisors = {
        $nl   = [Environment]::NewLine
        $vBg  = Get-VisorBgColor; $gCol = Get-GoldTextColor; $uCol = Get-GreenTextColor
        $script:stat_txtSolo.BackColor = $vBg; $script:stat_txtSolo.ForeColor = $gCol; $script:stat_txtSolo.Clear()
        if ($global:LastSoloBlockHeight -gt 0) {
            $soloHeightFmt = $global:LastSoloBlockHeight.ToString("N0", $script:stat_numCulture)
            $script:stat_txtSolo.SelectionFont = $script:stat_fontRegular; $script:stat_txtSolo.SelectionColor = $gCol
            $script:stat_txtSolo.AppendText("$(Get-Text 'TtfDate') $($global:LastSoloBlockTime)" + $nl + "$(Get-Text 'TtfSoloBlockLbl') ")
            $script:stat_txtSolo.SelectionFont = $script:stat_fontBold; $script:stat_txtSolo.SelectionColor = $gCol
            $script:stat_txtSolo.AppendText("#$soloHeightFmt ($($global:LastSoloBlockPool))")
            $script:stat_txtSolo.SelectionFont = $script:stat_fontBold; $script:stat_txtSolo.SelectionColor = $uCol
            $script:stat_txtSolo.AppendText($nl + "$(Get-Text 'TtfSoloPrizeLbl') $($global:LastSoloBlockReward)")
        } else {
            $script:stat_txtSolo.SelectionFont = $script:stat_fontNoData; $script:stat_txtSolo.SelectionColor = $gCol; $script:stat_txtSolo.AppendText($nl + (Get-Text "TtfSoloWait"))
        }
        $script:stat_txtSolo.SelectAll(); $script:stat_txtSolo.SelectionAlignment = [System.Windows.Forms.HorizontalAlignment]::Center
        $script:stat_txtSolo.SelectionLength = 0; $script:stat_txtSolo.SelectionStart = 0

        $script:stat_txtBest.BackColor = $vBg; $script:stat_txtBest.ForeColor = $gCol; $script:stat_txtBest.Clear()
        if (-not $script:stat_hasData) {
            $script:stat_txtBest.SelectionFont = $script:stat_fontNoData; $script:stat_txtBest.SelectionColor = $gCol
            $script:stat_txtBest.AppendText($nl + (Get-Text "TtfNoDataBox1") + $nl + (Get-Text "TtfNoDataBox2"))
        } elseif ($script:stat_isParsed) {
            $script:stat_txtBest.SelectionFont = $script:stat_fontRegular; $script:stat_txtBest.SelectionColor = $gCol
            $script:stat_txtBest.AppendText("$(Get-Text 'TtfDate') $($script:stat_bDate)" + $nl + "$(Get-Text 'TtfLuck') ")
            $script:stat_txtBest.SelectionFont = $script:stat_fontBold; $script:stat_txtBest.SelectionColor = $gCol; $script:stat_txtBest.AppendText($script:stat_bTtf)
            $script:stat_txtBest.SelectionFont = $script:stat_fontRegular; $script:stat_txtBest.SelectionColor = $gCol; $script:stat_txtBest.AppendText($nl + "$(Get-Text 'TtfPower') $($script:stat_bHash) ($($script:stat_bThr) Th)")
        } else { $script:stat_txtBest.Text = $script:stat_bestLine }
        $script:stat_txtBest.SelectAll(); $script:stat_txtBest.SelectionAlignment = [System.Windows.Forms.HorizontalAlignment]::Center
        $script:stat_txtBest.SelectionLength = 0; $script:stat_txtBest.SelectionStart = 0
    }
    & $script:stat_populateVisors

    $script:stat_txtSolo.Add_Click({
        if ($global:LastSoloBlockHeight -gt 0) { Start-Process ("https://mempool.space/pt/block/" + $global:LastSoloBlockHeight) }
        else { Start-Process "https://mempool.space/pt/mining/pool/solock" }
    })

    $global:statForm.Add_Paint({
        param($s, $e)
        $bCard   = New-Object System.Drawing.SolidBrush((Get-CardBgColor))
        $bVisor  = New-Object System.Drawing.SolidBrush((Get-VisorBgColor))
        $pBronze = New-Object System.Drawing.Pen($global:ColorBronzeBorder, 1)

        $e.Graphics.FillRectangle($bCard, 20, 14, 312, 136);  $e.Graphics.DrawRectangle($pBronze, 20, 14, 311, 135)
        $e.Graphics.FillRectangle($bCard, 352, 14, 312, 136); $e.Graphics.DrawRectangle($pBronze, 352, 14, 311, 135)
        $e.Graphics.DrawLine($pBronze, 374, 104, 642, 104)

        $e.Graphics.FillRectangle($bCard, 20, 164, 312, 178);  $e.Graphics.DrawRectangle($pBronze, 20, 164, 311, 177)
        $e.Graphics.FillRectangle($bCard, 352, 164, 312, 178); $e.Graphics.DrawRectangle($pBronze, 352, 164, 311, 177)

        $e.Graphics.FillRectangle($bVisor, 30, 222, 292, 106);  $e.Graphics.DrawRectangle($pBronze, 30, 222, 291, 105)
        $e.Graphics.FillRectangle($bVisor, 362, 222, 292, 106); $e.Graphics.DrawRectangle($pBronze, 362, 222, 291, 105)
        $bCard.Dispose(); $bVisor.Dispose(); $pBronze.Dispose()
    })

    $script:stat_btnSave = New-Object System.Windows.Forms.Button
    $script:stat_btnSave.Text = Get-Text "BtnSaveImg"; $script:stat_btnSave.Location = New-Object System.Drawing.Point(20, 362); $script:stat_btnSave.Size = New-Object System.Drawing.Size(165, 40)
    $script:stat_btnSave.Font = New-Object System.Drawing.Font("Segoe UI", 10); Set-ObsidianButtonStyle $script:stat_btnSave $false

    $script:stat_btnReset = New-Object System.Windows.Forms.Button
    $script:stat_btnReset.Text = Get-Text "BtnResetTtf"; $script:stat_btnReset.Location = New-Object System.Drawing.Point(260, 362); $script:stat_btnReset.Size = New-Object System.Drawing.Size(165, 40)
    $script:stat_btnReset.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold); Set-ObsidianButtonStyle $script:stat_btnReset $true
    $script:stat_btnReset.Add_Click({
        $ans = [System.Windows.Forms.MessageBox]::Show((Get-Text "TtfResetConfirm"), "$($global:ShortVersion)", [System.Windows.Forms.MessageBoxButtons]::OKCancel, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($ans -eq [System.Windows.Forms.DialogResult]::OK) {
            Remove-Item -LiteralPath $global:TtfLogFile, $global:BackupTtfLogFile, $global:LegacyTtfLogFile -Force -ErrorAction SilentlyContinue
            $global:LastTtfLogged = ""; $global:LogQueue.Enqueue("[SISTEMA] Historico de estatisticas TTF zerado pelo usuario."); $global:statForm.Close()
        }
    })

    $script:stat_btnClose = New-Object System.Windows.Forms.Button
    $script:stat_btnClose.Text = Get-Text "BtnClose"; $script:stat_btnClose.Location = New-Object System.Drawing.Point(499, 362); $script:stat_btnClose.Size = New-Object System.Drawing.Size(165, 40)
    $script:stat_btnClose.Font = New-Object System.Drawing.Font("Segoe UI", 10); Set-ObsidianButtonStyle $script:stat_btnClose $false
    $script:stat_btnClose.Add_Click({ $global:statForm.Close() })

    $script:stat_btnSave.Add_Click({
        $bmp = Copy-WindowScreenImage $global:statForm $script:stat_btnClose
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = "PNG Image|*.png"; $sfd.FileName = "MinerIsma_Stats_$(Get-Date -Format 'yyyyMMdd_HHmmss').png"
        if (($sfd.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) -and ($null -ne $bmp)) { $bmp.Save($sfd.FileName, [System.Drawing.Imaging.ImageFormat]::Png) }
        if ($null -ne $bmp) { $bmp.Dispose() }
    })

    $global:statForm.Tag = {
        $cBg = Get-CardBgColor; $oCol = Get-AccentOrangeColor; $gCol = Get-GoldTextColor; $uCol = Get-GreenTextColor; $sCol = Get-SecondaryTextColor
        foreach ($lbl in @($script:stat_lblPrizeHdr, $script:stat_lblPrizeBtc, $script:stat_lblPrizeUsd, $script:stat_lblDrawInfo, $script:stat_lblHalving, $script:stat_lblAvgHdr, $script:stat_lblAvgSub, $script:stat_lblAvgVal, $script:stat_lblCount, $script:stat_lblSoloTitle, $script:stat_lblSoloSub, $script:stat_lblBestTitle, $script:stat_lblBestSub)) { $lbl.BackColor = $cBg }
        foreach ($lbl in @($script:stat_lblPrizeHdr, $script:stat_lblAvgHdr, $script:stat_lblCount, $script:stat_lblSoloTitle, $script:stat_lblBestTitle)) { $lbl.ForeColor = $oCol }
        foreach ($lbl in @($script:stat_lblPrizeBtc, $script:stat_lblAvgVal)) { $lbl.ForeColor = $gCol }
        $script:stat_lblPrizeUsd.ForeColor = $uCol
        foreach ($lbl in @($script:stat_lblDrawInfo, $script:stat_lblHalving, $script:stat_lblAvgSub, $script:stat_lblSoloSub, $script:stat_lblBestSub)) { $lbl.ForeColor = $sCol }
        & $script:stat_populateVisors
        Set-ObsidianButtonStyle $script:stat_btnSave $false; Set-ObsidianButtonStyle $script:stat_btnReset $true; Set-ObsidianButtonStyle $script:stat_btnClose $false
    }

    $global:statForm.Add_FormClosed({ $global:statForm = $null })
    $global:statForm.Controls.AddRange(@($script:stat_lblPrizeHdr, $script:stat_lblPrizeBtc, $script:stat_lblPrizeUsd, $script:stat_lblDrawInfo, $script:stat_lblHalving, $script:stat_lblAvgHdr, $script:stat_lblAvgSub, $script:stat_lblAvgVal, $script:stat_lblCount, $script:stat_lblSoloTitle, $script:stat_lblSoloSub, $script:stat_txtSolo, $script:stat_lblBestTitle, $script:stat_lblBestSub, $script:stat_txtBest, $script:stat_btnSave, $script:stat_btnReset, $script:stat_btnClose))
    $global:statForm.ActiveControl = $script:stat_btnClose
    $global:statForm.Add_Shown({
        Set-WindowDarkTheme $global:statForm
        $script:stat_btnClose.Focus() | Out-Null
        if ($global:LastSoloBlockHeight -le 0) { Check-LastSoloBlock }
    })
    $global:statForm.Show()
}

function Invoke-BlockAlert {
    param([string]$bLine)
    $time = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    $blockHeight = $null
    foreach ($l in @($global:RecentLines)) { if ($l -match "Block\s+(\d+)") { $blockHeight = $Matches[1] } }

    $nl = [Environment]::NewLine
    $logText  = "[$time] ===== BLOCO ENCONTRADO =====" + $nl
    if ($blockHeight) { $logText += "Bloco (altura): $blockHeight" + $nl }
    $logText += "Threads em uso: $($global:CurrentThreads)" + $nl + "Linha do evento: $bLine" + $nl + "--- Contexto ---" + $nl + (@($global:RecentLines) -join $nl) + $nl
    $logText | Out-File -FilePath $global:LogFile -Append -Encoding utf8

    if ($global:SoundFileName -ne "MUTE") {
        $global:SoundFile = Join-Path $global:ResPath $global:SoundFileName
        if (Test-Path -LiteralPath $global:SoundFile) {
            try {
                if ($null -ne $global:SoundPlayer) { $global:SoundPlayer.Stop(); $global:SoundPlayer.Close() }
                $global:SoundPlayer = New-Object System.Windows.Media.MediaPlayer
                $global:SoundPlayer.Open([Uri]$global:SoundFile); $global:SoundPlayer.Play()
            } catch {}
        }
    }

    if (-not $global:Visible) { Toggle-LogWindow }

    if ($null -ne $global:alertForm -and (-not $global:alertForm.IsDisposed)) {
        try { $global:alertForm.Close() } catch {}
    }

    $global:alertForm = New-Object System.Windows.Forms.Form
    $global:alertForm.Text = "$($global:ShortVersion) - $(Get-Text 'AlertWinTitle')"
    $global:alertForm.Size = New-Object System.Drawing.Size(680, 405); $global:alertForm.StartPosition = "CenterScreen"
    $global:alertForm.BackColor = Get-WindowBgColor; $global:alertForm.FormBorderStyle = "FixedSingle"; $global:alertForm.MaximizeBox = $false
    $global:alertForm.ShowIcon = $true; $global:alertForm.ShowInTaskbar = $true; $global:alertForm.Icon = $global:AppIcon

    $cleanWallet = $global:Wallet -replace '\..*?$', ''; $q = [char]34
    $infoText = $(if ($blockHeight) { "$(Get-Text 'AlertBlockHeight') $blockHeight$nl" } else { "" }) +
                "$(Get-Text 'AlertCheckWallet') $q$cleanWallet$q$nl$(Get-Text 'AlertRewardInfo')$nl$(Get-Text 'AlertLogInfo') $($q)BLOCK_FOUND_LOG.txt$($q) $(Get-Text 'AlertInFolder')"

    $script:alrt_lblTitle = New-UiLabel (Get-Text "AlertHeader") 20 14 624 34 (New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)) (Get-AccentOrangeColor)
    $script:alrt_lblInfo  = New-UiLabel $infoText 20 56 0 0 (New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Regular)) (Get-PrimaryTextColor)
    $script:alrt_lblInfo.MaximumSize = New-Object System.Drawing.Size(624, 0)

    $script:alrt_txtDetails = New-Object System.Windows.Forms.TextBox
    $script:alrt_txtDetails.Text = $bLine; $script:alrt_txtDetails.Multiline = $true; $script:alrt_txtDetails.BorderStyle = "None"
    $script:alrt_txtDetails.Location = New-Object System.Drawing.Point(25, 195); $script:alrt_txtDetails.Size = New-Object System.Drawing.Size(614, 68)
    $script:alrt_txtDetails.ReadOnly = $true; $script:alrt_txtDetails.TabStop = $false
    $script:alrt_txtDetails.BackColor = Get-VisorBgColor; $script:alrt_txtDetails.ForeColor = Get-GreenTextColor
    $script:alrt_txtDetails.Font = New-Object System.Drawing.Font("Consolas", 11)

    $global:alertForm.Add_Paint({
        param($s, $e)
        $bFill = New-Object System.Drawing.SolidBrush((Get-VisorBgColor))
        $pBronze = New-Object System.Drawing.Pen($global:ColorBronzeBorder, 1)
        $e.Graphics.FillRectangle($bFill, 20, 190, 624, 78); $e.Graphics.DrawRectangle($pBronze, 20, 190, 623, 77)
        $bFill.Dispose(); $pBronze.Dispose()
    })

    $script:alrt_btnSave = New-Object System.Windows.Forms.Button
    $script:alrt_btnSave.Text = Get-Text "BtnSaveImg"; $script:alrt_btnSave.Location = New-Object System.Drawing.Point(20, 292); $script:alrt_btnSave.Size = New-Object System.Drawing.Size(150, 40)
    $script:alrt_btnSave.Font = New-Object System.Drawing.Font("Segoe UI", 10); Set-ObsidianButtonStyle $script:alrt_btnSave $false

    $script:alrt_btnClose = New-Object System.Windows.Forms.Button
    $script:alrt_btnClose.Text = Get-Text "BtnCelebrate"; $script:alrt_btnClose.Location = New-Object System.Drawing.Point(494, 292); $script:alrt_btnClose.Size = New-Object System.Drawing.Size(150, 40)
    $script:alrt_btnClose.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold); Set-ObsidianButtonStyle $script:alrt_btnClose $false
    $script:alrt_btnClose.Add_Click({
        if ($null -ne $global:SoundPlayer) { try { $global:SoundPlayer.Stop() } catch {} }
        Play-EffectSound $global:SfxCelebrateMario
        $global:alertForm.Close()
    })

    $script:alrt_btnSave.Add_Click({
        $bmp = Copy-WindowScreenImage $global:alertForm $script:alrt_btnClose
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = "PNG Image|*.png"; $sfd.FileName = "MinerIsma_Bloco_$(Get-Date -Format 'yyyyMMdd_HHmmss').png"
        if (($sfd.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) -and ($null -ne $bmp)) { $bmp.Save($sfd.FileName, [System.Drawing.Imaging.ImageFormat]::Png) }
        if ($null -ne $bmp) { $bmp.Dispose() }
    })

    $global:alertForm.Tag = {
        $script:alrt_lblTitle.ForeColor   = Get-AccentOrangeColor
        $script:alrt_lblInfo.ForeColor    = Get-PrimaryTextColor
        $script:alrt_txtDetails.BackColor = Get-VisorBgColor; $script:alrt_txtDetails.ForeColor = Get-GreenTextColor
        Set-ObsidianButtonStyle $script:alrt_btnSave $false; Set-ObsidianButtonStyle $script:alrt_btnClose $false
    }

    $global:alertForm.Add_FormClosing({ if ($null -ne $global:SoundPlayer) { try { $global:SoundPlayer.Stop() } catch {} } })
    $global:alertForm.Add_FormClosed({ $global:alertForm = $null })
    $global:alertForm.Controls.AddRange(@($script:alrt_lblTitle, $script:alrt_lblInfo, $script:alrt_txtDetails, $script:alrt_btnSave, $script:alrt_btnClose))
    $global:alertForm.ActiveControl = $script:alrt_btnClose
    $global:alertForm.Add_Shown({
        Set-WindowDarkTheme $global:alertForm
        $script:alrt_txtDetails.SelectionLength = 0
        $script:alrt_btnClose.Focus() | Out-Null
    })
    $global:alertForm.Show()
}

# =================================================================
# API DO BITCOIN (MULTI-FONTE) + DOLAR/EURO COMERCIAL EM TEMPO REAL
# =================================================================
function Update-FiatMenuLabel {
    if ($null -eq $global:usdBrlPriceItem) { return }
    $valStr = if ($global:Language -eq "PT") { $global:LastUsdBrlFormatted } else { $global:LastUsdEurFormatted }
    if (-not [string]::IsNullOrWhiteSpace($valStr)) {
        $global:usdBrlPriceItem.Text = "$(Get-Text 'UsdNowPrefix') $valStr"
    } else {
        $global:usdBrlPriceItem.Text = Get-Text "UsdUpdating"
    }
}

$global:LastUsdBrlValue = 0.0
$global:LastUsdEurValue = 0.0

function Set-FiatFormattedValues {
    param([double]$BrlRate, [double]$EurRate)
    if ($BrlRate -gt 0) {
        $global:LastUsdBrlValue     = $BrlRate
        $global:LastUsdBrlFormatted = $BrlRate.ToString("N2", [System.Globalization.CultureInfo]::GetCultureInfo("pt-BR"))
    }
    if ($EurRate -gt 0) {
        $global:LastUsdEurValue     = $EurRate
        $numCult = if ($global:Language -eq "EN") { [System.Globalization.CultureInfo]::InvariantCulture } else { [System.Globalization.CultureInfo]::GetCultureInfo("pt-BR") }
        $global:LastUsdEurFormatted = $EurRate.ToString("N2", $numCult)
    }
    Update-FiatMenuLabel
}

function Update-BtcPrice {
    param([bool]$Force = $false)
    if (-not (Test-InternetConnected)) { return }
    if ($global:BgPriceBusy) {
        if ($Force -and ($null -ne $global:BgPriceStartedAt) -and (((Get-Date) - $global:BgPriceStartedAt).TotalSeconds -gt 5)) {
            $global:BgPriceBusy = $false
        } else {
            return
        }
    }

    $global:BgPriceBusy = $true
    $global:BgPriceStartedAt = Get-Date
    $btcUrl  = [string]$global:BtcPriceUrl
    $fiatUrl = [string]$global:FiatPriceUrl

    try {
        $runspace = [runspacefactory]::CreateRunspace()
        $runspace.Open()
        $ps = [powershell]::Create()
        $ps.Runspace = $runspace
        [void]$ps.AddScript({
            param([string]$BtcApiUrl, [string]$FiatApiUrl)
            try { [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12 -bor 3072 -bor 12288 } catch {
                try { [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12 } catch {}
            }

            $fetchJson = {
                param([string]$TargetUrl)
                if ([string]::IsNullOrWhiteSpace($TargetUrl)) { return "" }
                $res = $null; $stream = $null; $reader = $null
                try {
                    $req = [System.Net.HttpWebRequest]::Create($TargetUrl)
                    $req.Method = "GET"
                    $req.Timeout = 5000
                    $req.ReadWriteTimeout = 5000
                    $req.KeepAlive = $false
                    $req.UserAgent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) MinerIsma/2.3.1"
                    $req.Headers.Add("Cache-Control", "no-cache, no-store, max-age=0")
                    $req.Headers.Add("Pragma", "no-cache")
                    $res = $req.GetResponse()
                    $stream = $res.GetResponseStream()
                    $reader = New-Object System.IO.StreamReader($stream, [System.Text.Encoding]::UTF8)
                    return $reader.ReadToEnd()
                } catch {
                    return ""
                } finally {
                    if ($null -ne $reader) { try { $reader.Close() } catch {} }
                    if ($null -ne $stream) { try { $stream.Close() } catch {} }
                    if ($null -ne $res)    { try { $res.Close() } catch {} }
                }
            }

            $btcUsd = 0.0; $cgBrl = 0.0; $cgEur = 0.0
            $brlVal = 0.0; $eurVal = 0.0
            $inv = [System.Globalization.CultureInfo]::InvariantCulture

            # 1. Bitcoin USD (CoinGecko sem query-string anti-cache + Coinbase + Mempool.space)
            $rawCg = & $fetchJson $BtcApiUrl
            if (-not [string]::IsNullOrWhiteSpace($rawCg) -and $rawCg.Trim().StartsWith("{")) {
                try {
                    $jCg = $rawCg | ConvertFrom-Json
                    if ($null -ne $jCg.bitcoin -and $null -ne $jCg.bitcoin.usd) {
                        $btcUsd = [double]$jCg.bitcoin.usd
                        if (($btcUsd -gt 0) -and ($null -ne $jCg.bitcoin.brl)) { $cgBrl = ([double]$jCg.bitcoin.brl) / $btcUsd }
                        if (($btcUsd -gt 0) -and ($null -ne $jCg.bitcoin.eur)) { $cgEur = ([double]$jCg.bitcoin.eur) / $btcUsd }
                    }
                } catch {}
            }
            if ($btcUsd -le 0) {
                $rawCb = & $fetchJson "https://api.coinbase.com/v2/prices/BTC-USD/spot"
                if (-not [string]::IsNullOrWhiteSpace($rawCb) -and $rawCb.Trim().StartsWith("{")) {
                    try {
                        $jCb = $rawCb | ConvertFrom-Json
                        if ($null -ne $jCb.data -and (-not [string]::IsNullOrWhiteSpace([string]$jCb.data.amount))) {
                            $btcUsd = [double]::Parse([string]$jCb.data.amount, $inv)
                        }
                    } catch {}
                }
            }
            if ($btcUsd -le 0) {
                $rawMp = & $fetchJson "https://mempool.space/api/v1/prices"
                if (-not [string]::IsNullOrWhiteSpace($rawMp) -and $rawMp.Trim().StartsWith("{")) {
                    try {
                        $jMp = $rawMp | ConvertFrom-Json
                        if ($null -ne $jMp.USD) { $btcUsd = [double]$jMp.USD }
                    } catch {}
                }
            }

            # 2. Dolar e Euro Comercial em tempo real (AwesomeAPI -> CoinGecko -> Open ER-API / Frankfurter)
            $rawAw = & $fetchJson $FiatApiUrl
            if (-not [string]::IsNullOrWhiteSpace($rawAw) -and $rawAw.Trim().StartsWith("{")) {
                try {
                    $jAw = $rawAw | ConvertFrom-Json
                    if (($null -ne $jAw.USDBRL) -and (-not [string]::IsNullOrWhiteSpace([string]$jAw.USDBRL.bid))) {
                        $brlVal = [double]::Parse([string]$jAw.USDBRL.bid, $inv)
                    }
                    if (($null -ne $jAw.USDEUR) -and (-not [string]::IsNullOrWhiteSpace([string]$jAw.USDEUR.bid))) {
                        $eurVal = [double]::Parse([string]$jAw.USDEUR.bid, $inv)
                    }
                } catch {}
            }
            if (($brlVal -le 0) -and ($cgBrl -gt 0)) { $brlVal = $cgBrl }
            if (($eurVal -le 0) -and ($cgEur -gt 0)) { $eurVal = $cgEur }

            if (($brlVal -le 0) -or ($eurVal -le 0)) {
                foreach ($fu in @(
                    "https://open.er-api.com/v6/latest/USD",
                    "https://api.frankfurter.app/latest?from=USD&to=BRL,EUR"
                )) {
                    if (($brlVal -gt 0) -and ($eurVal -gt 0)) { break }
                    $rawEx = & $fetchJson $fu
                    if (-not [string]::IsNullOrWhiteSpace($rawEx) -and $rawEx.Trim().StartsWith("{")) {
                        try {
                            $jEx = $rawEx | ConvertFrom-Json
                            if ($null -ne $jEx.rates) {
                                if (($brlVal -le 0) -and ($null -ne $jEx.rates.BRL)) { $brlVal = [double]$jEx.rates.BRL }
                                if (($eurVal -le 0) -and ($null -ne $jEx.rates.EUR)) { $eurVal = [double]$jEx.rates.EUR }
                            }
                        } catch {}
                    }
                }
            }

            return [pscustomobject]@{
                Price   = $btcUsd
                BrlRate = $brlVal
                EurRate = $eurVal
            }
        }).AddArgument($btcUrl).AddArgument($fiatUrl)

        $handle = $ps.BeginInvoke()
        if ($null -eq $global:PriceAsyncState) {
            $global:PriceAsyncState = [pscustomobject]@{ PS = $null; Handle = $null; RS = $null }
        }
        $global:PriceAsyncState.PS     = $ps
        $global:PriceAsyncState.Handle = $handle
        $global:PriceAsyncState.RS     = $runspace
    } catch {
        $global:BgPriceBusy = $false
    }
}

function Complete-BtcPriceAsyncIfNeeded {
    try {
        if ($null -eq $global:PriceAsyncState -or $null -eq $global:PriceAsyncState.Handle) { return }
        if (-not $global:PriceAsyncState.Handle.IsCompleted) { return }
        $ps     = $global:PriceAsyncState.PS
        $handle = $global:PriceAsyncState.Handle
        $rs     = $global:PriceAsyncState.RS
        $global:PriceAsyncState.PS     = $null
        $global:PriceAsyncState.Handle = $null
        $global:PriceAsyncState.RS     = $null
        $output = $null
        try { $output = $ps.EndInvoke($handle) } catch {}
        try { $ps.Dispose() } catch {}
        try { if ($null -ne $rs) { $rs.Close(); $rs.Dispose() } } catch {}

        $resObj = if ($null -ne $output -and $output.Count -gt 0) { $output[0] } else { $null }
        if (($null -ne $resObj) -and (([double]$resObj.Price -gt 0) -or ([double]$resObj.BrlRate -gt 0) -or ([double]$resObj.EurRate -gt 0))) {
            [void]$global:NetResultQueue.Enqueue([pscustomobject]@{
                Kind    = "Price"
                Price   = [double]$resObj.Price
                BrlRate = [double]$resObj.BrlRate
                EurRate = [double]$resObj.EurRate
            })
        } else {
            [void]$global:NetResultQueue.Enqueue([pscustomobject]@{ Kind = "PriceFail" })
        }
    } catch {
        $global:BgPriceBusy = $false
    }
}

function New-TrayIcon {
    $bmp = New-Object System.Drawing.Bitmap(32, 32)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias; $g.Clear([System.Drawing.Color]::Transparent)
    $brushOrange = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 247, 147, 26))
    $g.FillEllipse($brushOrange, 1, 1, 30, 30)
    $penWhite = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 3)
    $penWhite.StartCap = [System.Drawing.Drawing2D.LineCap]::Round; $penWhite.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $g.DrawLine($penWhite, 8, 24, 22, 10); $g.DrawLine($penWhite, 16, 6, 26, 16)
    $brushOrange.Dispose(); $penWhite.Dispose(); $g.Dispose()
    return [System.Drawing.Icon]::FromHandle($bmp.GetHicon())
}

$global:HIconBig = [IntPtr]::Zero; $global:HIconSmall = [IntPtr]::Zero

function Get-MinerIsmaIcon {
    $candidates = @($global:CustomIconPath, (Join-Path $global:RootPath $global:CustomIconFileName), (Join-Path $global:BasePath $global:CustomIconFileName))
    foreach ($p in $candidates) {
        if (($null -ne $p) -and (Test-Path -LiteralPath $p)) {
            try {
                $hBig = [ProcCtl]::LoadImage([IntPtr]::Zero, $p, 1, 256, 256, 0x0010)
                if ($hBig -eq [IntPtr]::Zero) { $hBig = [ProcCtl]::LoadImage([IntPtr]::Zero, $p, 1, 0, 0, 0x0010 -bor 0x0040) }
                $hSml = [ProcCtl]::LoadImage([IntPtr]::Zero, $p, 1, 32, 32, 0x0010)
                if ($hBig -ne [IntPtr]::Zero) { $global:HIconBig = $hBig }
                if ($hSml -ne [IntPtr]::Zero) { $global:HIconSmall = $hSml }
                if ($hBig -ne [IntPtr]::Zero) { return [System.Drawing.Icon]::FromHandle($hBig) }
            } catch {}
            try {
                $icoObj = New-Object System.Drawing.Icon($p)
                $global:HIconBig = $icoObj.Handle; $global:HIconSmall = $icoObj.Handle; return $icoObj
            } catch {}
            try {
                $bmpObj = New-Object System.Drawing.Bitmap($p); $hBmp = $bmpObj.GetHicon()
                $global:HIconBig = $hBmp; $global:HIconSmall = $hBmp; return [System.Drawing.Icon]::FromHandle($hBmp)
            } catch {}
        }
    }
    $fallbackIco = New-TrayIcon
    $global:HIconBig = $fallbackIco.Handle; $global:HIconSmall = $fallbackIco.Handle; return $fallbackIco
}

$global:AppIcon = Get-MinerIsmaIcon
try {
    $conHwnd = [ProcCtl]::GetConsoleWindow()
    if ($conHwnd -ne [IntPtr]::Zero -and $null -ne $global:AppIcon) {
        [ProcCtl]::SendMessage($conHwnd, 0x0080, [IntPtr]0, $global:HIconSmall) | Out-Null
        [ProcCtl]::SendMessage($conHwnd, 0x0080, [IntPtr]1, $global:HIconBig) | Out-Null
    }
} catch {}

$global:notifyIcon = New-Object System.Windows.Forms.NotifyIcon
$global:notifyIcon.Icon = $global:AppIcon
$global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + (Get-Text "TrayWaitStart")
$global:notifyIcon.Visible = $true

# --- Indicador de carregamento inicial (Funcao Loading) ---
$global:AppLoading         = $true
$global:LoadingDurationSec = 20
$global:LoadingEndAt       = $null
$global:LoadingFrame       = 0
$global:LoadingSpinChars   = @(
    [string][char]0x27F3,  # ⟳ (horaria)
    [string][char]0x21BB   # ↻ (horaria)
)
[ObsidianMenuColors]::IsLoading   = $true
[ObsidianMenuColors]::LoadingChar = $global:LoadingSpinChars[0]

function Get-LoadingSuffix {
    if (-not $global:AppLoading) { return "" }
    $ch = $global:LoadingSpinChars[$global:LoadingFrame % $global:LoadingSpinChars.Count]
    return "  $ch"
}

function Update-LoadingUi {
    if (-not $global:AppLoading) { return }
    if ($null -eq $global:LoadingEndAt) {
        $global:LoadingEndAt = (Get-Date).AddSeconds($global:LoadingDurationSec)
    }
    if ((Get-Date) -ge $global:LoadingEndAt) {
        Stop-AppLoading
        return
    }
    $global:LoadingFrame++
    $ch     = $global:LoadingSpinChars[$global:LoadingFrame % $global:LoadingSpinChars.Count]
    $suffix = "  $ch"

    try {
        [ObsidianMenuColors]::IsLoading   = $true
        [ObsidianMenuColors]::LoadingChar = $ch
        if (($null -ne $menu) -and $menu.Visible) {
            $menu.Invalidate()
        }
    } catch {}

    try {
        if ($null -ne $global:logForm -and -not $global:logForm.IsDisposed) {
            $wMask = Format-MaskedWallet $global:Wallet
            $global:logForm.Text = "$($global:ShortVersion) - Console | Carteira: $wMask$suffix"
        }
    } catch {}

    try {
        if ($null -ne $global:walletForm -and -not $global:walletForm.IsDisposed) {
            $global:walletForm.Text = "$($global:ShortVersion) - $(Get-Text 'WalletWinTitle')$suffix"
        }
    } catch {}
}

function Stop-AppLoading {
    if (-not $global:AppLoading) { return }
    $global:AppLoading   = $false
    $global:LoadingEndAt = $null
    try {
        [ObsidianMenuColors]::IsLoading = $false
        if (($null -ne $menu) -and $menu.Visible) {
            $menu.Invalidate()
        }
    } catch {}
    try {
        if ($null -ne $global:logForm -and -not $global:logForm.IsDisposed) {
            $wMask = Format-MaskedWallet $global:Wallet
            $global:logForm.Text = "$($global:ShortVersion) - Console | Carteira: $wMask"
        }
    } catch {}
    try {
        if ($null -ne $global:walletForm -and -not $global:walletForm.IsDisposed) {
            $global:walletForm.Text = "$($global:ShortVersion) - $(Get-Text 'WalletWinTitle')"
        }
    } catch {}
}

$global:logForm = New-Object NonStealingForm
$global:logForm.Text = "$($global:ShortVersion) - Console | Carteira: $(Format-MaskedWallet $global:Wallet)$(Get-LoadingSuffix)"; $global:logForm.Size = New-Object System.Drawing.Size(900, 520)
$global:logForm.StartPosition = "CenterScreen"; $global:logForm.ShowIcon = $true; $global:logForm.ShowInTaskbar = $true
$global:logForm.BackColor = Get-WindowBgColor; $global:logForm.Icon = $global:AppIcon

$global:logHostPanel = New-Object System.Windows.Forms.Panel
$global:logHostPanel.Dock = "Fill"; $global:logHostPanel.BackColor = [System.Drawing.Color]::FromArgb(9, 13, 18)

$global:logScrollBar = New-Object ObsidianVScrollBar
$global:logScrollBar.Dock = "Right"; $global:logScrollBar.IsLightMode = ($global:Theme -eq "Light")

$global:logBox = New-Object System.Windows.Forms.RichTextBox
$global:logBox.ReadOnly = $true; $global:logBox.ScrollBars = [System.Windows.Forms.RichTextBoxScrollBars]::ForcedVertical
$global:logBox.BackColor = [System.Drawing.Color]::FromArgb(9, 13, 18); $global:logBox.ForeColor = [System.Drawing.Color]::DarkGray
$global:logBox.Font = New-Object System.Drawing.Font("Consolas", 10); $global:logBox.BorderStyle = "None"

$global:logScrollBar.TargetBox = $global:logBox
$global:logBox.Add_VScroll({ $global:logScrollBar.Invalidate() })
$global:logBox.Add_TextChanged({ $global:logScrollBar.Invalidate() })
$global:logHostPanel.Add_Resize({
    $sbW = [System.Windows.Forms.SystemInformation]::VerticalScrollBarWidth
    $global:logBox.SetBounds(0, 0, ($global:logHostPanel.ClientSize.Width + $sbW), $global:logHostPanel.ClientSize.Height)
    $global:logScrollBar.Invalidate()
})

$global:logHostPanel.Controls.Add($global:logBox)
$global:logForm.Controls.AddRange(@($global:logHostPanel, $global:logScrollBar))
$sbInitW = [System.Windows.Forms.SystemInformation]::VerticalScrollBarWidth
$global:logBox.SetBounds(0, 0, ($global:logHostPanel.ClientSize.Width + $sbInitW), $global:logHostPanel.ClientSize.Height)
Set-WindowDarkTheme $global:logForm

$global:logForm.Add_FormClosing({
    param($s, $e)
    if ($e.CloseReason -eq [System.Windows.Forms.CloseReason]::UserClosing) {
        $e.Cancel = $true; $global:logForm.Hide(); $global:Visible = $false
    }
})

function Toggle-LogWindow {
    param([bool]$KeepMenuFocus = $false)
    if ($global:Visible) {
        $global:Visible = $false
        $global:logForm.Hide()
    } else {
        $global:Visible = $true
        $global:logForm.SuppressActivation = $KeepMenuFocus
        $global:logForm.Show()
        if ($global:logForm.WindowState -eq "Minimized") {
            if ($KeepMenuFocus) { [ProcCtl]::ShowWindow($global:logForm.Handle, 4) | Out-Null }
            else { $global:logForm.WindowState = "Normal" }
        }
        Set-WindowDarkTheme $global:logForm
        [ProcCtl]::SetWindowPos($global:logForm.Handle, [IntPtr](-1), 0, 0, 0, 0, 0x0013) | Out-Null
        [ProcCtl]::SetWindowPos($global:logForm.Handle, [IntPtr](-2), 0, 0, 0, 0, 0x0013) | Out-Null
        $global:logBox.SelectionStart = $global:logBox.TextLength; $global:logBox.ScrollToCaret()
        $global:logScrollBar.Invalidate()
        $global:logForm.SuppressActivation = $false
        if (-not $KeepMenuFocus) { $global:logForm.Activate() }
    }
    if ($KeepMenuFocus -and ($null -ne $menu) -and $menu.Visible) {
        try {
            [ProcCtl]::SetForegroundWindow($menu.Handle) | Out-Null
            $menu.Focus() | Out-Null
        } catch {}
    }
}

# ============================================================
# FUNCOES DE PAUSA, RESTAURACAO DE RAM E MOTOR DO MINERADOR
# ============================================================
function Clear-MinerWorkingSet {
    try {
        if ($null -ne $global:CurrentProc -and (-not $global:CurrentProc.HasExited)) {
            [ProcCtl]::EmptyWorkingSet($global:CurrentProc.Handle) | Out-Null
        }
    } catch {}
}

function Suspend-MinerProcess {
    if (-not $global:CurrentProc -or $global:CurrentProc.HasExited) { return }
    $global:CurrentProc.Refresh()
    foreach ($t in $global:CurrentProc.Threads) {
        $h = [ProcCtl]::OpenThread(0x0002, $false, [uint32]$t.Id)
        if ($h -ne [IntPtr]::Zero) { [ProcCtl]::SuspendThread($h) | Out-Null; [ProcCtl]::CloseHandle($h) | Out-Null }
    }
    Clear-MinerWorkingSet
}

function Resume-MinerProcess {
    if (-not $global:CurrentProc -or $global:CurrentProc.HasExited) { return }
    $global:CurrentProc.Refresh()
    foreach ($t in $global:CurrentProc.Threads) {
        $h = [ProcCtl]::OpenThread(0x0002, $false, [uint32]$t.Id)
        if ($h -ne [IntPtr]::Zero) { [ProcCtl]::ResumeThread($h) | Out-Null; [ProcCtl]::CloseHandle($h) | Out-Null }
    }
    Clear-MinerWorkingSet
}

function Disable-PulseMode {
    param([bool]$Silent = $false)
    if ($global:PulseMode -ne "") {
        $oldMode = $global:PulseMode
        $global:PulseMode = ""; $global:PulseActiveMins = 0; $global:PulsePauseMins = 0; $global:PulseNextSwitch = $null
        Save-MinerConfig
        if ($null -ne $global:itemPulse1) { $global:itemPulse1.Checked = $false }
        if ($null -ne $global:itemPulse2) { $global:itemPulse2.Checked = $false }
        if (-not $Silent) { $global:LogQueue.Enqueue("[SISTEMA] Modo Pulsar ($oldMode): DESATIVADO.") }
    }
}

function Set-PulseMode {
    param([string]$ModeName, [int]$ActiveMins, [int]$PauseMins)
    if ($global:PulseMode -eq $ModeName) {
        Disable-PulseMode $false
        if ($global:IsPaused -and (-not $global:TimerPausedBySchedule) -and (-not $global:ManualPauseActive)) { Invoke-ResumeMining $false }
        return
    }
    $global:PulseMode = $ModeName; $global:PulseActiveMins = $ActiveMins; $global:PulsePauseMins = $PauseMins
    Save-MinerConfig
    if ($null -ne $global:itemPulse1) { $global:itemPulse1.Checked = ($global:PulseMode -eq "2hx5") }
    if ($null -ne $global:itemPulse2) { $global:itemPulse2.Checked = ($global:PulseMode -eq "4hx5") }
    if ($global:IsPaused -and ($global:TimerPausedBySchedule -or $global:ManualPauseActive)) {
        $global:PulseNextSwitch = $null
        $global:LogQueue.Enqueue("[SISTEMA] Modo Pulsar ($ModeName) ATIVADO (aguardando retomada da mineracao para iniciar ciclo).")
        return
    }
    if ($global:IsPaused) {
        if ($null -eq $global:CurrentProc -or $global:CurrentProc.HasExited) {
            $global:IsPaused = $false; $global:PauseResumeAt = $null
            $global:itemPause.Text = Get-Text "MenuPause"
            Start-MinerTask $global:CurrentThreads
        } else {
            Resume-MinerProcess; $global:IsPaused = $false; $global:PauseResumeAt = $null
            $global:itemPause.Text = Get-Text "MenuPause"
            $global:TtfLogAllowedAt = (Get-Date).AddSeconds($global:TtfWarmupSeconds)
        }
    }
    $global:PulseNextSwitch = (Get-Date).AddMinutes($ActiveMins)
    $nextPauseStr = $global:PulseNextSwitch.ToString("HH:mm")
    $global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + "$($global:CurrentThreads) Threads | Pulsar $ModeName"
    $global:LogQueue.Enqueue("[SISTEMA] Modo Pulsar ($ModeName) ATIVADO: $($ActiveMins)m ativo x $($PauseMins)m pausa (proxima pausa as $nextPauseStr).")
}

function Set-MinerPause {
    param([int]$Minutes = 0)
    $global:ManualPauseActive = $true
    if ($global:PulseMode -ne "") { $global:PulseNextSwitch = $null }
    if (-not $global:IsPaused) { Suspend-MinerProcess; $global:IsPaused = $true }
    $global:itemPause.Text = Get-Text "MenuResume"
    if ($Minutes -gt 0) {
        $global:PauseResumeAt = (Get-Date).AddMinutes($Minutes)
        $resumeStr = $global:PauseResumeAt.ToString("HH:mm")
        $global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + "$($global:CurrentThreads) Threads | $(Get-Text 'TrayPausedUntil') $resumeStr)"
        $global:LogQueue.Enqueue("[SISTEMA] Mineracao PAUSADA por $Minutes min (retoma as $resumeStr).")
    } else {
        $global:PauseResumeAt = $null
        $global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + "$($global:CurrentThreads) Threads | $(Get-Text 'TrayPaused')"
        $global:LogQueue.Enqueue("[SISTEMA] Mineracao PAUSADA manualmente. Threads suspensas.")
    }
}

function Invoke-ResumeMining {
    param([bool]$Auto = $false)
    if (-not $global:IsPaused) { return }
    $global:ManualPauseActive = $false

    if ($global:TimerEnabled -and (Test-WalletConfigured) -and (-not $global:ConfigTamperDetected)) {
        $slotNow = Get-ActiveTimerSlot (Get-Date)
        if ($slotNow.Action -eq "PAUSE") {
            $global:IsPaused              = $true
            $global:PauseResumeAt         = $null
            $global:TimerPausedBySchedule = $true
            $global:TimerPendingApply     = $false
            $global:LastTimerSlotId       = $slotNow.Id
            $global:itemPause.Text        = Get-Text "MenuResume"
            $endTag = if (-not [string]::IsNullOrWhiteSpace($slotNow.EndTime)) { " ($($slotNow.EndTime))" } else { "" }
            $global:notifyIcon.Text       = "$($global:ShortVersion)" + [Environment]::NewLine + "$(Get-Text 'TmrTrayPaused')$endTag"
            $global:LogQueue.Enqueue("[SISTEMA] [TIMER] $(Get-Text 'TmrTrayPaused') ($($slotNow.Label)$endTag).")
            if (-not $Auto) {
                try { $global:notifyIcon.ShowBalloonTip(3000, "$($global:ShortVersion)", (Get-Text "TmrTrayPaused"), [System.Windows.Forms.ToolTipIcon]::Info) } catch {}
            }
            return
        }
        $global:TimerPausedBySchedule = $false
        if ($global:TimerPendingApply -or ($slotNow.Id -ne $global:LastTimerSlotId)) {
            $global:TimerPendingApply = $false
            $global:IsPaused          = $false
            $global:PauseResumeAt     = $null
            $global:itemPause.Text    = Get-Text "MenuPause"
            Invoke-ApplyTimerSchedule -Force $true
            return
        }
    }

    $global:TimerPausedBySchedule = $false
    $global:IsPaused = $false; $global:PauseResumeAt = $null
    $global:TtfLogAllowedAt = (Get-Date).AddSeconds($global:TtfWarmupSeconds)
    $global:itemPause.Text = Get-Text "MenuPause"
    $global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + "$($global:CurrentThreads) Threads | $(Get-Text 'TrayResuming')"

    if ($null -eq $global:CurrentProc -or $global:CurrentProc.HasExited) {
        Start-MinerTask $global:CurrentThreads
    } else {
        Resume-MinerProcess
    }

    if ($global:PulseMode -ne "") {
        $global:PulseNextSwitch = (Get-Date).AddMinutes($global:PulseActiveMins)
        $nextPauseStr = $global:PulseNextSwitch.ToString("HH:mm")
        $global:LogQueue.Enqueue("[SISTEMA] Modo Pulsar ($($global:PulseMode)): Mineracao RETOMADA com RAM restaurada por $($global:PulseActiveMins) min (proxima pausa as $nextPauseStr).")
    } elseif ($Auto) {
        $global:LogQueue.Enqueue("[SISTEMA] Tempo de pausa concluido. Mineracao RETOMADA automaticamente.")
    } else {
        $global:LogQueue.Enqueue("[SISTEMA] Mineracao RETOMADA.")
    }
}

function Start-MinerTask {
    param([int]$Threads)
    if (-not (Test-WalletConfigured)) {
        $global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + (Get-Text "TrayWaitWallet")
        if (-not ($global:WalletWarningShown)) {
            $global:WalletWarningShown = $true
            $global:LogQueue.Enqueue("[SISTEMA] AVISO: Carteira nao detectada. Configure seu endereco Bitcoin.")
            Show-WalletConfig
        }
        return
    }

    if ($global:ConfigTamperDetected) {
        $global:LogQueue.Enqueue("[SISTEMA] AVISO: Alteracao externa detectada no arquivo de configuracao.")
        Show-WalletConfig
        return
    }

    if (($global:CurrentProc) -and (-not ($global:CurrentProc.HasExited))) {
        $global:StopRequested = $true; $global:CurrentProc.Kill(); Start-Sleep -Milliseconds 500
    }
    Get-Process -Name "cpuminer*" -ErrorAction SilentlyContinue | Stop-Process -Force

    if (-not (Test-Path $global:MinerExe)) {
        $global:LogQueue.Enqueue("[SISTEMA] ERRO: miner nao encontrado: $($global:MinerExe)")
        Write-ErrorLog "Minerador nao encontrado em $($global:BasePath)"
        return
    }

    $built   = Build-MinerCommandArgs -MenuThreads $Threads
    $ArgList = $built.Args
    $global:CurrentThreads = $built.EffectiveThreads

    if ($null -ne $global:advForm -and (-not $global:advForm.IsDisposed)) {
        try { & $script:adv_updatePreview } catch {}
    }

    try {
        $StartInfo = New-Object System.Diagnostics.ProcessStartInfo
        $StartInfo.FileName = $global:MinerExe; $StartInfo.Arguments = $ArgList; $StartInfo.WorkingDirectory = $global:BasePath
        $StartInfo.UseShellExecute = $false; $StartInfo.RedirectStandardOutput = $true; $StartInfo.RedirectStandardError = $true; $StartInfo.CreateNoWindow = $true

        $global:CurrentProc = New-Object System.Diagnostics.Process
        $global:CurrentProc.StartInfo = $StartInfo

        Get-EventSubscriber | Where-Object SourceIdentifier -match "MinerOut|MinerErr" | Unregister-Event -ErrorAction SilentlyContinue
        Get-Event | Where-Object SourceIdentifier -match "MinerOut|MinerErr" | Remove-Event -ErrorAction SilentlyContinue

        Register-ObjectEvent -InputObject $global:CurrentProc -EventName OutputDataReceived -SourceIdentifier "MinerOut" | Out-Null
        Register-ObjectEvent -InputObject $global:CurrentProc -EventName ErrorDataReceived -SourceIdentifier "MinerErr" | Out-Null

        $global:CurrentProc.Start() | Out-Null
        $global:CurrentProc.BeginOutputReadLine(); $global:CurrentProc.BeginErrorReadLine()

        $global:StopRequested = $false; $global:CrashNotified = $false
        $global:TtfLogAllowedAt = (Get-Date).AddSeconds($global:TtfWarmupSeconds)
        $modeTag = if ($global:UseLocalNode) { "Node Proprio" } else { "Pool Solo" }
        $hardTag = if ($global:UseHardMode)  { " | Perfil Hard" } else { "" }
        $global:LogQueue.Enqueue("[SISTEMA] Comando: $($global:DetectedMinerExe) $ArgList")
        $global:LogQueue.Enqueue("[SISTEMA] $($global:AppVersion) iniciado ($modeTag$hardTag) com $($global:CurrentThreads) Threads")
        if ($global:PulseMode -ne "") {
            $global:PulseNextSwitch = (Get-Date).AddMinutes($global:PulseActiveMins)
            $global:LogQueue.Enqueue("[SISTEMA] Modo Pulsar ($($global:PulseMode)) ativo na memoria (proxima pausa as $($global:PulseNextSwitch.ToString('HH:mm'))).")
        }
        $global:LogQueue.Enqueue("[SISTEMA] Para opcoes, clique com o botao Direito no icone do Tray")
    } catch {
        $global:LogQueue.Enqueue("[SISTEMA] ERRO ao iniciar o miner: $($_.Exception.Message)")
        Write-ErrorLog "Falha ao iniciar miner: $($_.Exception.Message)"
    }
}

function Invoke-ApplyTimerSchedule {
    param([bool]$Force = $false)
    if (-not $global:TimerEnabled) { return }
    if ($global:ConfigTamperDetected -or (-not (Test-WalletConfigured))) { return }

    $slot = Get-ActiveTimerSlot (Get-Date)
    if ((-not $Force) -and ($slot.Id -eq $global:LastTimerSlotId)) { return }
    $global:LastTimerSlotId = $slot.Id

    # Respeita prioridade da Pausa Manual / Temporizada sem desligar o Timer
    if ($global:ManualPauseActive) {
        if ($slot.Action -eq "PAUSE") {
            $global:TimerPausedBySchedule = $true
            $global:TimerPendingApply     = $false
        } else {
            $global:TimerPausedBySchedule = $false
            $global:TimerPendingApply     = $true
        }
        $global:LogQueue.Enqueue("[SISTEMA] [TIMER] Transicao registrada em segundo plano ($($slot.Label) -> $($slot.ActionDesc)), aguardando fim da Pausa Manual.")
        return
    }

    # Respeita pausa termica de 5 min do Modo Pulsar quando em curso
    if ($global:IsPaused -and (-not $global:TimerPausedBySchedule)) {
        if ($slot.Action -eq "PAUSE") {
            $global:PauseResumeAt         = $null
            $global:PulseNextSwitch       = $null
            $global:TimerPausedBySchedule = $true
            $global:TimerPendingApply     = $false
            $endTag = if (-not [string]::IsNullOrWhiteSpace($slot.EndTime)) { " ($($slot.EndTime))" } else { "" }
            $global:notifyIcon.Text       = "$($global:ShortVersion)" + [Environment]::NewLine + "$(Get-Text 'TmrTrayPaused')$endTag"
            $global:LogQueue.Enqueue("[SISTEMA] [TIMER] $($slot.Label): $(Get-Text 'TmrTrayPaused')$endTag.")
        } else {
            $global:TimerPendingApply = $true
            $global:LogQueue.Enqueue("[SISTEMA] [TIMER] Transicao registrada em segundo plano ($($slot.Label) -> $($slot.ActionDesc)), sera aplicada ao retomar do Modo Pulsar.")
        }
        return
    }

    if ($slot.Action -eq "PAUSE") {
        if ($global:PulseMode -ne "") { $global:PulseNextSwitch = $null }
        if (($null -ne $global:CurrentProc) -and (-not $global:CurrentProc.HasExited)) {
            if ($global:UseLocalNode) {
                $global:StopRequested = $true
                try { $global:CurrentProc.Kill() } catch {}
            } else {
                Suspend-MinerProcess
            }
        }
        $global:IsPaused              = $true
        $global:PauseResumeAt         = $null
        $global:TimerPausedBySchedule = $true
        $global:TimerPendingApply     = $false
        $global:itemPause.Text        = Get-Text "MenuResume"
        $endTag = if (-not [string]::IsNullOrWhiteSpace($slot.EndTime)) { " ($($slot.EndTime))" } else { "" }
        $global:notifyIcon.Text       = "$($global:ShortVersion)" + [Environment]::NewLine + "$(Get-Text 'TmrTrayPaused')$endTag"
        $global:LogQueue.Enqueue("[SISTEMA] [TIMER] $($slot.Label): $(Get-Text 'TmrTrayPaused')$endTag.")
        return
    }

    if ($slot.Action -eq "HARD") {
        $global:TimerPausedBySchedule = $false
        $global:TimerPendingApply     = $false
        if (-not (Test-HardProfileAvailable)) {
            $fallbackTh = $global:MaxProfileThreads
            $global:LogQueue.Enqueue("[SISTEMA] [TIMER] $($slot.Label): Perfil Hard indisponivel; aplicando $fallbackTh Threads.")
            $slot.Action = [string]$fallbackTh
        } else {
            if ([string]::IsNullOrWhiteSpace($global:SavedHardExtraArgs)) { $global:SavedHardExtraArgs = $global:ExtraArgs }
            $needRestart = (-not $global:UseHardMode) -or ($global:ExtraArgs -ne $global:SavedHardExtraArgs) -or ($null -eq $global:CurrentProc) -or ($global:CurrentProc.HasExited) -or $global:IsPaused
            $global:UseHardMode = $true
            $global:ExtraArgs   = $global:SavedHardExtraArgs
            if ($global:IsPaused) { $global:IsPaused = $false; $global:PauseResumeAt = $null; $global:itemPause.Text = Get-Text "MenuPause" }
            if ($global:PulseMode -ne "") { $global:PulseNextSwitch = (Get-Date).AddMinutes($global:PulseActiveMins) }
            if ($null -ne $global:advForm -and (-not $global:advForm.IsDisposed)) {
                try {
                    $script:adv_SuppressHardPrompt = $true
                    $script:adv_chkHard.Checked    = $true
                    $script:adv_SuppressHardPrompt = $false
                    $script:adv_txtExtra.Text      = $global:ExtraArgs
                    & $script:adv_syncFieldStates
                    & $script:adv_updatePreview
                } catch {}
            }
            $global:LogQueue.Enqueue("[SISTEMA] [TIMER] $($slot.Label): $(Get-Text 'TmrActHard').")
            if ($needRestart) {
                $global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + "$(Get-Text 'TmrActHard') | $(Get-Text 'TrayCalculating')"
                Start-MinerTask $global:CurrentThreads
            }
            return
        }
    }

    $targetTh = Resolve-SafeThreadProfile ([int]$slot.Action)
    $global:TimerPausedBySchedule = $false
    $global:TimerPendingApply     = $false
    $wasHard     = $global:UseHardMode
    $needRestart = $wasHard -or ($global:CurrentThreads -ne $targetTh) -or ($null -eq $global:CurrentProc) -or ($global:CurrentProc.HasExited) -or $global:IsPaused

    if ($wasHard) {
        if ([string]::IsNullOrWhiteSpace($global:SavedHardExtraArgs)) { $global:SavedHardExtraArgs = $global:ExtraArgs }
        $global:UseHardMode = $false
        $cleaned = Remove-HardFlagsFromExtra $global:ExtraArgs
        if ([string]::IsNullOrWhiteSpace($cleaned)) { $cleaned = $global:DefaultExtraArgs }
        $global:ExtraArgs = $cleaned
        if ($null -ne $global:advForm -and (-not $global:advForm.IsDisposed)) {
            try {
                $script:adv_SuppressHardPrompt = $true
                $script:adv_chkHard.Checked    = $false
                $script:adv_SuppressHardPrompt = $false
                $script:adv_txtExtra.Text      = $global:ExtraArgs
                & $script:adv_syncFieldStates
                & $script:adv_updatePreview
            } catch {}
        }
    }

    $global:CurrentThreads = $targetTh
    if ($global:IsPaused) { $global:IsPaused = $false; $global:PauseResumeAt = $null; $global:itemPause.Text = Get-Text "MenuPause" }
    if ($global:PulseMode -ne "") { $global:PulseNextSwitch = (Get-Date).AddMinutes($global:PulseActiveMins) }
    $global:LogQueue.Enqueue("[SISTEMA] [TIMER] $($slot.Label): $targetTh Threads.")
    if ($needRestart) {
        $global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + "$targetTh Threads | $(Get-Text 'TrayCalculating')"
        Start-MinerTask $targetTh
    }
}

# ============================================================
# MENUS DO TRAY E SUBMENUS COM CRIADOR AUTOMATICO (V2.3.1)
# ============================================================
$menu = New-Object System.Windows.Forms.ContextMenuStrip
$script:KeepMenuOpenOnLangChange = $false
$menu.Add_Closing({
    param($sender, $e)
    if ($script:KeepMenuOpenOnLangChange -and ($e.CloseReason -eq [System.Windows.Forms.ToolStripDropDownCloseReason]::ItemClicked)) {
        $e.Cancel = $true
    }
    $script:KeepMenuOpenOnLangChange = $false
})

$global:I18nMenuMap = New-Object System.Collections.Generic.List[object]

function Register-I18nItem {
    param($Item, [string]$Key, [string]$Prefix = "")
    $global:I18nMenuMap.Add([pscustomobject]@{ Item = $Item; Key = $Key; Prefix = $Prefix })
}

function Add-MenuHeader {
    param([System.Windows.Forms.ToolStripMenuItem]$ParentMenu, [string]$LangKey)
    $lbl = New-Object System.Windows.Forms.ToolStripLabel((Get-Text $LangKey))
    $lbl.Name = "SubHeaderLabel"
    $lbl.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
    Register-I18nItem $lbl $LangKey
    $ParentMenu.DropDownItems.Add($lbl) | Out-Null
    $ParentMenu.DropDownItems.Add("-") | Out-Null
    return $lbl
}

function Add-MenuLink {
    param($ParentMenu, [string]$KeyOrText, $Target, [bool]$IsTranslated = $true, [string]$Prefix = "")
    $txt = if ($IsTranslated) { "$Prefix$(Get-Text $KeyOrText)" } else { "$Prefix$KeyOrText" }
    $item = New-Object System.Windows.Forms.ToolStripMenuItem($txt)
    if ($IsTranslated) { Register-I18nItem $item $KeyOrText $Prefix }
    if ($Target -is [scriptblock]) {
        $item.Add_Click($Target)
    } elseif (-not [string]::IsNullOrWhiteSpace([string]$Target)) {
        $item.Tag = [string]$Target
        $item.Add_Click({ Start-Process ([string]$this.Tag) })
    }
    if ($ParentMenu -is [System.Windows.Forms.ContextMenuStrip]) {
        $ParentMenu.Items.Add($item) | Out-Null
    } else {
        $ParentMenu.DropDownItems.Add($item) | Out-Null
    }
    return $item
}

$global:notifyIcon.Add_MouseClick({ param($s, $e) if ($e.Button -eq [System.Windows.Forms.MouseButtons]::Left) { Toggle-LogWindow } })

# 1. Cabecalho Laranja: Icone Update + MinerIsma v2.3.1 + Tema e Idioma [BR]
$headerItem = New-Object System.Windows.Forms.ToolStripMenuItem("$($global:ShortVersion)                    ")
$headerItem.Name = "HeaderItem"; $headerItem.Padding = New-Object System.Windows.Forms.Padding(0, 4, 0, 4)
$headerItem.ForeColor = [System.Drawing.Color]::FromArgb(255, 247, 147, 26)
$headerItem.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)

$langMenuItems = @{}
foreach ($entry in ([ordered]@{ "PT" = "Portugues"; "EN" = "English"; "ES" = "Espanol" }).GetEnumerator()) {
    $lItem = New-Object System.Windows.Forms.ToolStripMenuItem([string]$entry.Value)
    $lItem.Tag = [string]$entry.Key
    $lItem.Add_MouseDown({ $script:KeepMenuOpenOnLangChange = $true })
    $lItem.Add_Click({
        Set-AppLanguage ([string]$this.Tag)
    })
    $headerItem.DropDownItems.Add($lItem) | Out-Null
    $langMenuItems[[string]$entry.Key] = $lItem
}
if (($null -ne $global:ExtraLangNames) -and ($global:ExtraLangNames.Count -gt 0)) {
    $headerItem.DropDownItems.Add("-") | Out-Null
    foreach ($extEntry in $global:ExtraLangNames.GetEnumerator()) {
        $extItem = New-Object System.Windows.Forms.ToolStripMenuItem([string]$extEntry.Value)
        $extItem.Tag = [string]$extEntry.Key
        $extItem.Add_MouseDown({ $script:KeepMenuOpenOnLangChange = $true })
        $extItem.Add_Click({
            Set-AppLanguage ([string]$this.Tag)
        })
        $headerItem.DropDownItems.Add($extItem) | Out-Null
        $langMenuItems[[string]$extEntry.Key] = $extItem
    }
}

$headerItem.Add_MouseDown({
    param($sender, $e)
    if ($e.Button -eq [System.Windows.Forms.MouseButtons]::Left) {
        if ($global:UpdateAvailable -and ($e.X -ge 0) -and ($e.X -le 26)) {
            try { $menu.Close(); [System.Windows.Forms.Application]::DoEvents() } catch {}
            Open-UpdateDownloadLink
        } elseif (($e.X -ge ($sender.Width - 74)) -and ($e.X -lt ($sender.Width - 44))) {
            Set-AppTheme $(if ($global:Theme -eq "Light") { "Dark" } else { "Light" })
        } elseif (($e.X -ge ($sender.Width - 44)) -and ($e.X -lt ($sender.Width - 18))) {
            $nextLang = switch ($global:Language) { "PT" { "EN" } "EN" { "ES" } default { "PT" } }
            Set-AppLanguage $nextLang
        } elseif ($e.X -ge ($sender.Width - 18)) {
            $sender.ShowDropDown()
        }
    }
})
$menu.Items.Add($headerItem) | Out-Null
$menu.Items.Add("-") | Out-Null

# 2. Bitcoin Agora (CoinGecko) clicavel abrindo CoinGecko e atualizando cotacao
$global:btcPriceItem = New-Object System.Windows.Forms.ToolStripMenuItem((Get-BtcLineText "BtcUpdating"))
$global:btcPriceItem.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$global:btcPriceItem.Add_Click({ try { $menu.Close(); [System.Windows.Forms.Application]::DoEvents() } catch {}; Update-BtcPrice -Force $true; Start-Process $global:UrlCoinGecko })
$menu.Items.Add($global:btcPriceItem) | Out-Null
$menu.Items.Add("-") | Out-Null

# 3A. Submenu Bitcoin Links
$btcLinksInitPref = if ((Get-Text "BtcLinks") -match "^itcoin") { $global:BtcSym } else { "" }
$global:itemLinksMenu = Add-MenuLink $menu "BtcLinks" $null $true $btcLinksInitPref
Add-MenuHeader $global:itemLinksMenu "UsefulLinksHdr" | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkMempool"   "https://mempool.space/pt/" | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkTimeline"  "https://chaintimeline.com/" | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkBlueWallet" $global:UrlBlueWallet | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkHardWallet" "https://prohash.com.br" | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkP2pBtc"    "https://www.alfredp2p.io" | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkContaBtc"  "https://usepicnic.com/br" | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkAtomicBtc" "https://sideshift.ai/a/MAZjxivlP" | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkLearn"     "https://bitcoinpuzzles.io/pt/aulas" | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkBtcCore"   "https://bitcoin.org/pt_BR" | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkMissao1Btc" "https://missao-1-btc.onrender.com/" | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkRetireBtc" "https://aaronlil.github.io/btc-retirement-planner/" | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkCalcCripto" $global:UrlCalcConverter | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkBtcMaps"   "https://btcmap.org/" | Out-Null
Add-MenuLink $global:itemLinksMenu "Whitepaper Satoshi" "https://bitcoin.org/files/bitcoin-paper/bitcoin_pt_br.pdf" $false | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkLayer2Lgt" { Open-LightningIntroLink } | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkWalletLgt" "https://www.walletofsatoshi.com" | Out-Null
Add-MenuLink $global:itemLinksMenu "LinkGpuMiner"  "https://www.kryptex.com/?ref=2103d720" | Out-Null

# 3B. Submenu Bitcoin Games
$global:itemGamesMenu = Add-MenuLink $menu "itcoin Games" $null $false $global:BtcSym
Add-MenuHeader $global:itemGamesMenu "UsefulLinksHdr" | Out-Null
Add-MenuLink $global:itemGamesMenu "21 Million"        { Open-GameWindow "https://kwertykwerty2.itch.io/21-million-demo" } $false | Out-Null
Add-MenuLink $global:itemGamesMenu "Puzzle 1000 BTC $" "https://bitcoinpuzzles.io/pt/puzzles/1000btc" $false | Out-Null
Add-MenuLink $global:itemGamesMenu "GameDesafios"      "https://bitcoinpuzzles.io/pt" | Out-Null
Add-MenuLink $global:itemGamesMenu "Puzzle 71 $"       "https://krackpot.io/" $false | Out-Null
Add-MenuLink $global:itemGamesMenu "Mestre Cacatal"    "https://www.youtube.com/channel/UCjVt3SWdIQL7Ty5ITXgEqnA" $false | Out-Null
Add-MenuLink $global:itemGamesMenu "GameBoard"         "https://bitcoincreative.org/biblioteca/to-the-moon-jogo-de-tabuleiro/" | Out-Null
Add-MenuLink $global:itemGamesMenu "Sunny Land"        { Open-GameWindow "https://alzahira.itch.io/en-busca-del-bitcoin-en-sunnyland" } $false | Out-Null

# 3C. Submenu Canais Cripto
$global:itemChannelsMenu = Add-MenuLink $menu "MenuChannels" $null
Add-MenuHeader $global:itemChannelsMenu "InspiringLinksHdr" | Out-Null
$channelsInspiradores = [ordered]@{
    "Bitnada"            = "https://www.youtube.com/channel/UCT50TWqh-Z5eo6DKJSabOMA"
    "Joao Hazim"         = "https://www.youtube.com/channel/UCkuQgEkF6nq26tcFKgCtgpg"
    "Denny Torres"       = "https://www.youtube.com/channel/UCxfUF7Kkr9JMFe8HzYeRNjA"
    "Juliano Caju"       = "https://www.youtube.com/channel/UC6m6J4QX0T3COcimWlsoxDw"
    "Hiago Driver"       = "https://www.youtube.com/channel/UChFLspccAZu8jvdQThbk_Mg"
    "Augusto Backes"     = "https://www.youtube.com/channel/UCNGqYuEd86K7dY70jE6dhKg"
    "Investidor 4.20"    = "https://www.youtube.com/channel/UC8oofAsuieQv3imZGvaUDOQ"
    "Prometheus HODL"    = "https://www.youtube.com/channel/UCgYcxn8JISuaSUGiKt708fg"
    "Renato Trezoitao"   = "https://www.youtube.com/channel/UCC-r6vnXtcwBYq0VxZYhoXg"
    "Ronaldeira Cripto"  = "https://www.youtube.com/channel/UCWLLvlKt9d0xxqq-j5M92xg"
    "BernardoPascowitch" = "https://www.youtube.com/channel/UCoNkJtAvRbc0t_KR8PSNs8w"
}
foreach ($entry in $channelsInspiradores.GetEnumerator()) {
    Add-MenuLink $global:itemChannelsMenu ([string]$entry.Key) ([string]$entry.Value) $false | Out-Null
}
$global:itemChannelsMenu.DropDownItems.Add("-") | Out-Null
Add-MenuHeader $global:itemChannelsMenu "TradersHdr" | Out-Null
$channelsTraders = [ordered]@{
    "Silveira Trader" = "https://www.youtube.com/channel/UCrSMB3hTnrxa8pM-ls0E_Pw"
    "DK CriptoTrader" = "https://www.youtube.com/channel/UC79S0IaSKp5quncCzwp_UBg"
    "Tori Trades"     = "https://www.youtube.com/channel/UC0ep2A36j7gTFdqW2Yvngbg"
    "Vela Trader"     = "https://www.youtube.com/channel/UC4nrWTj-YsYTLXvw7V5R-5g"
}
foreach ($entry in $channelsTraders.GetEnumerator()) {
    Add-MenuLink $global:itemChannelsMenu ([string]$entry.Key) ([string]$entry.Value) $false | Out-Null
}

# 3D. Submenu Portais Cripto
$global:itemPortalsMenu = Add-MenuLink $menu "MenuPortals" $null
Add-MenuHeader $global:itemPortalsMenu "UsefulLinksHdr" | Out-Null
$global:usdBrlPriceItem = New-Object System.Windows.Forms.ToolStripMenuItem((Get-Text "UsdUpdating"))
$global:usdBrlPriceItem.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$global:usdBrlPriceItem.Add_Click({ try { $menu.Close(); [System.Windows.Forms.Application]::DoEvents() } catch {}; Update-BtcPrice -Force $true; Start-Process $global:UrlCalcConverter })
$global:itemPortalsMenu.DropDownItems.Add($global:usdBrlPriceItem) | Out-Null
$global:itemPortalsMenu.DropDownItems.Add("-") | Out-Null

Add-MenuLink $global:itemPortalsMenu "LinkMonitor"       "https://mercado.bitnada.com.br" | Out-Null
Add-MenuLink $global:itemPortalsMenu "LinkNews"          "https://bitnoticias.com.br" | Out-Null
Add-MenuLink $global:itemPortalsMenu "LinkCoinGecko"     $global:UrlCoinGecko | Out-Null
Add-MenuLink $global:itemPortalsMenu "LinkGlobalAcc"     "https://usepicnic.com/br" | Out-Null
Add-MenuLink $global:itemPortalsMenu "LinkMultiWallet"   "https://rabby.io" | Out-Null
Add-MenuLink $global:itemPortalsMenu "LinkAtomicSwap"    "https://pancakeswap.finance/swap" | Out-Null
Add-MenuLink $global:itemPortalsMenu "LinkRealizacao"    "https://nakpix.xyz" | Out-Null
Add-MenuLink $global:itemPortalsMenu "Area Bitcoin"      "https://www.areabitcoin.com.br" $false | Out-Null
Add-MenuLink $global:itemPortalsMenu "LinkMinerEvolua"   "https://www.julianocaju.com.br" | Out-Null
Add-MenuLink $global:itemPortalsMenu "Upgrade: PCdoFafa" "https://www.youtube.com/channel/UCI1FHmMbh27WuxHjGXyn2ww" $false | Out-Null
Add-MenuLink $global:itemPortalsMenu "LinkBubbles"       "https://cryptobubbles.net/pt" | Out-Null
$menu.Items.Add("-") | Out-Null

# 4. Subtitulo "Power | CPU ..." e Controle Dinamico de Threads
$global:lblPowerHeader = New-Object System.Windows.Forms.ToolStripLabel($global:PowerHeaderTitle)
$global:lblPowerHeader.Padding = New-Object System.Windows.Forms.Padding(22, 2, 0, 2)
$global:lblPowerHeader.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Regular)
$menu.Items.Add($global:lblPowerHeader) | Out-Null

function Set-ThreadConfig {
    param([int]$t)
    $global:ManualPauseActive = $false; $global:TimerPausedBySchedule = $false; $global:TimerPendingApply = $false
    if ($global:IsPaused) { $global:itemPause.Text = Get-Text "MenuPause"; $global:IsPaused = $false; $global:PauseResumeAt = $null }
    if ($global:PulseMode -ne "") { $global:PulseNextSwitch = (Get-Date).AddMinutes($global:PulseActiveMins) }
    if ($global:UseHardMode) {
        $global:UseHardMode = $false
        $cleaned = Remove-HardFlagsFromExtra $global:ExtraArgs
        if ([string]::IsNullOrWhiteSpace($cleaned)) { $cleaned = $global:DefaultExtraArgs }
        $global:ExtraArgs = $cleaned
        $global:LogQueue.Enqueue("[SISTEMA] Perfil do menu selecionado: Modo Hard desativado (salvo para recuperacao em Modo Avancado).")
    }
    $global:CurrentThreads = $t; Save-MinerConfig
    if ($null -ne $global:advForm -and (-not $global:advForm.IsDisposed)) {
        try {
            $script:adv_SuppressHardPrompt = $true
            $script:adv_chkHard.Checked    = $false
            $script:adv_SuppressHardPrompt = $false
            $script:adv_txtExtra.Text      = $global:ExtraArgs
            & $script:adv_syncFieldStates
        } catch {}
    }
    $global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + "$t Threads | $(Get-Text 'TrayCalculating')"
    Start-MinerTask $t
}

$threadItems = @{}
foreach ($entry in $global:ThreadProfiles.GetEnumerator()) {
    $n = [int]$entry.Key
    $item = New-Object System.Windows.Forms.ToolStripMenuItem([string]$global:ThreadLabels[$n])
    $item.Name = "ThreadItem"; $item.Tag = $n
    $item.Add_Click({ Set-ThreadConfig ([int]$this.Tag) })
    $menu.Items.Add($item) | Out-Null
    $threadItems[$n] = $item
}

function Test-AdvancedModeActive {
    if ($global:UseHardMode -or $global:UseLocalNode) { return $true }
    if ($global:PoolUrl -ne $global:DefaultPoolUrl) { return $true }
    if (($global:ExtraArgs -replace '\s+', ' ').Trim() -ne $global:DefaultExtraArgs) { return $true }
    return $false
}

$global:itemCustomAdv = New-Object System.Windows.Forms.ToolStripMenuItem("$(Get-Text 'MenuCustomAdv'): $($global:CurrentThreads)Th")
$global:itemCustomAdv.Add_Click({ if (Test-AdvancedModeActive) { Show-AdvancedConfig } })
$menu.Items.Add($global:itemCustomAdv) | Out-Null
$menu.Items.Add("-") | Out-Null

# 5. Painel do Minerador, Iniciar com Windows, Testar Alerta, Tutorial e Compartilhar
function Test-DesktopShortcutExists { return (Test-Path -LiteralPath $global:DesktopShortcutPath) }

function Set-DesktopShortcut {
    param([bool]$Silent = $false)
    if (-not (Test-Path -LiteralPath $global:LauncherPath)) { return }
    try {
        $WshShell = New-Object -ComObject WScript.Shell
        $Shortcut = $WshShell.CreateShortcut($global:DesktopShortcutPath)
        $Shortcut.TargetPath = [string]$global:LauncherPath; $Shortcut.WorkingDirectory = [string]$global:RootPath
        if (Test-Path -LiteralPath $global:CustomIconPath) { $Shortcut.IconLocation = "$($global:CustomIconPath),0" }
        $Shortcut.Save()
        if ($null -ne $global:itemDesktopIcon) { $global:itemDesktopIcon.Checked = $true }
        if (-not $Silent) { $global:LogQueue.Enqueue("[SISTEMA] Atalho 'MinerIsma' criado/atualizado na Area de Trabalho.") }
    } catch {
        if (-not $Silent) { $global:LogQueue.Enqueue("[SISTEMA] ERRO ao criar atalho na Area de Trabalho: $($_.Exception.Message)") }
    }
}

function Remove-DesktopShortcut {
    try {
        if (Test-Path -LiteralPath $global:DesktopShortcutPath) { Remove-Item -LiteralPath $global:DesktopShortcutPath -Force -ErrorAction SilentlyContinue }
        if ($null -ne $global:itemDesktopIcon) { $global:itemDesktopIcon.Checked = $false }
        $global:LogQueue.Enqueue("[SISTEMA] Atalho 'MinerIsma' removido da Area de Trabalho.")
    } catch {}
}

if (Test-DesktopShortcutExists) { Set-DesktopShortcut $true }

# 5A. Submenu "Painel do Minerador"
$global:itemMinerPanel = Add-MenuLink $menu "MenuMinerPanel" $null

$global:lnkUpdates = New-Object System.Windows.Forms.ToolStripMenuItem((Get-Text "LinkUpdates"))
$global:lnkUpdates.Name = "UpdateSubItem"
$global:lnkUpdates.Padding = New-Object System.Windows.Forms.Padding(0, 2, -12, 2)
$global:lnkUpdates.Add_Click({ Open-UpdateDownloadLink })
$global:itemMinerPanel.DropDownItems.Add($global:lnkUpdates) | Out-Null

$global:itemWallet   = Add-MenuLink $global:itemMinerPanel "MenuWallet"   { Show-WalletConfig }
$global:itemTimer    = Add-MenuLink $global:itemMinerPanel "MenuTimer"    { Show-TimerConfig }
$global:itemTtfStats = Add-MenuLink $global:itemMinerPanel "MenuTtfStats" { Show-TtfStats }
$global:lnkPool      = Add-MenuLink $global:itemMinerPanel "LinkPool"     { Open-ActivePoolDashboard }
$global:itemDesktopIcon = Add-MenuLink $global:itemMinerPanel "MenuDesktopIcon" {
    if (Test-DesktopShortcutExists) { Remove-DesktopShortcut } else { Set-DesktopShortcut $false }
}
$global:itemDesktopIcon.Checked = (Test-DesktopShortcutExists)
$global:itemTimer.Checked       = $global:TimerEnabled
$global:itemThreadsPc = Add-MenuLink $global:itemMinerPanel "MenuThreadsPc" {
    try {
        $tmDir  = Join-Path $env:LOCALAPPDATA "Microsoft\Windows\TaskManager"
        $tmJson = Join-Path $tmDir "settings.json"
        if (Test-Path -LiteralPath $tmJson) {
            $rawTm = [System.IO.File]::ReadAllText($tmJson)
            if ($rawTm -match '"DefaultStartPage"\s*:\s*\d+') { $rawTm = $rawTm -replace '"DefaultStartPage"\s*:\s*\d+', '"DefaultStartPage":1' }
            else { $rawTm = $rawTm -replace '\}\s*$', ',"DefaultStartPage":1}' }
            if ($rawTm -match '"CpuMode"\s*:\s*\d+') { $rawTm = $rawTm -replace '"CpuMode"\s*:\s*\d+', '"CpuMode":1' }
            else { $rawTm = $rawTm -replace '\}\s*$', ',"CpuMode":1}' }
            if ($rawTm -match '"CurrentView"\s*:\s*\d+') { $rawTm = $rawTm -replace '"CurrentView"\s*:\s*\d+', '"CurrentView":0' }
            [System.IO.File]::WriteAllText($tmJson, $rawTm, (New-Object System.Text.UTF8Encoding($false)))
        } elseif ([Environment]::OSVersion.Version.Build -ge 22621) {
            if (-not (Test-Path -LiteralPath $tmDir)) { New-Item -ItemType Directory -Path $tmDir -Force | Out-Null }
            [System.IO.File]::WriteAllText($tmJson, '{"DefaultStartPage":1,"CpuMode":1,"CurrentView":0}', (New-Object System.Text.UTF8Encoding($false)))
        }
        Start-Process "taskmgr.exe"
    } catch {
        try { Start-Process "taskmgr.exe" } catch {}
    }
}
$global:itemCpuTemp = Add-MenuLink $global:itemMinerPanel "MenuCpuTemp" { Start-CpuTempMonitor }
$global:itemCpuTemp.Checked = (Test-CoreTempRunning)
$global:itemAdvanced = Add-MenuLink $global:itemMinerPanel "MenuAdvanced" { Show-AdvancedConfig }
$global:itemSupport  = Add-MenuLink $global:itemMinerPanel "MenuSupport"  { Show-SupportDialog }

# 5B. Submenu "Iniciar com Windows"
$global:itemStartup = Add-MenuLink $menu "MenuStartup" $null
$global:lblDelayHeader = Add-MenuHeader $global:itemStartup "DelayHeader"

function Test-StartupRegistered {
    if (Test-Path -LiteralPath $global:ShortcutPath) { return $true }
    try {
        $regObj = Get-ItemProperty -Path $global:RunRegKey -Name $global:RunRegName -ErrorAction SilentlyContinue
        if (($null -ne $regObj) -and (-not [string]::IsNullOrWhiteSpace($regObj.$($global:RunRegName)))) { return $true }
    } catch {}
    return $false
}

$delayMenuItems = @{}
function Update-StartupMenuChecks {
    $isReg = (Test-StartupRegistered)
    $global:itemStartup.Checked = $isReg
    foreach ($dKey in $delayMenuItems.Keys) { $delayMenuItems[$dKey].Checked = ($isReg -and ($global:ConfiguredDelay -eq $dKey)) }
}

function Enable-WindowsStartup {
    param([int]$DelaySec, [bool]$Silent = $false)
    $global:ConfiguredDelay = $DelaySec; $global:StartupInitialized = $true; $global:StartupEnabled = $true
    Save-MinerConfig
    if (-not (Test-Path -LiteralPath $global:LauncherPath)) {
        if (-not $Silent) { [System.Windows.Forms.MessageBox]::Show("O arquivo '$global:LauncherFileName' nao foi encontrado na pasta raiz.", "Erro", 0, 16) | Out-Null }
        Update-StartupMenuChecks; return
    }
    $registeredOk = $false
    try {
        if (-not (Test-Path -LiteralPath $global:StartupFolder)) { New-Item -ItemType Directory -Path $global:StartupFolder -Force -ErrorAction SilentlyContinue | Out-Null }
        if (Test-Path -LiteralPath $global:ShortcutPath) { Remove-Item -LiteralPath $global:ShortcutPath -Force -ErrorAction SilentlyContinue }
        $WshShell = New-Object -ComObject WScript.Shell
        $Shortcut = $WshShell.CreateShortcut($global:ShortcutPath)
        $Shortcut.TargetPath = [string]$global:LauncherPath; $Shortcut.WorkingDirectory = [string]$global:RootPath
        if (Test-Path -LiteralPath $global:CustomIconPath) { $Shortcut.IconLocation = "$($global:CustomIconPath),0" }
        $Shortcut.Save(); $registeredOk = $true
        Remove-ItemProperty -Path $global:RunRegKey -Name $global:RunRegName -ErrorAction SilentlyContinue
    } catch {
        try {
            $q = [char]34
            Set-ItemProperty -Path $global:RunRegKey -Name $global:RunRegName -Value "$q$($global:LauncherPath)$q" -Force -ErrorAction Stop
            $registeredOk = $true
        } catch {
            if (-not $Silent) { $global:LogQueue.Enqueue("[SISTEMA] ERRO ao ativar Iniciar com Windows: $($_.Exception.Message)") }
        }
    }
    Update-StartupMenuChecks
    if (($registeredOk) -and (-not $Silent)) { $global:LogQueue.Enqueue("[SISTEMA] Iniciar com Windows: ATIVADO (Delay: $($DelaySec)s).") }
}

function Disable-WindowsStartup {
    Remove-Item -LiteralPath $global:ShortcutPath -Force -ErrorAction SilentlyContinue
    Remove-ItemProperty -Path $global:RunRegKey -Name $global:RunRegName -ErrorAction SilentlyContinue
    $global:ConfiguredDelay = $global:DefaultStartupDelay; $global:StartupInitialized = $true; $global:StartupEnabled = $false
    Save-MinerConfig; Update-StartupMenuChecks
    $global:LogQueue.Enqueue("[SISTEMA] Iniciar com Windows: DESATIVADO (Delay Padrao: 5s).")
}

foreach ($entry in ([ordered]@{ 5 = (Get-Text "DelayDefault"); 15 = "15seg."; 30 = "30seg."; 60 = "60seg." }).GetEnumerator()) {
    $dKey = [int]$entry.Key
    $dItem = New-Object System.Windows.Forms.ToolStripMenuItem([string]$entry.Value)
    $dItem.Tag = $dKey
    if ($dKey -eq 5) { Register-I18nItem $dItem "DelayDefault" }
    $dItem.Add_Click({
        $chosenDelay = [int]$this.Tag
        if ((Test-StartupRegistered) -and ($global:ConfiguredDelay -eq $chosenDelay)) { Disable-WindowsStartup }
        else { Enable-WindowsStartup $chosenDelay $false }
    })
    $global:itemStartup.DropDownItems.Add($dItem) | Out-Null
    $delayMenuItems[$dKey] = $dItem
}
$global:itemStartup.Add_Click({ if (Test-StartupRegistered) { Disable-WindowsStartup } else { Enable-WindowsStartup $global:ConfiguredDelay $false } })

if ((-not $global:StartupInitialized) -or ($global:StartupEnabled)) {
    $global:StartupInitialized = $true
    if (Test-Path -LiteralPath $global:LauncherPath) { Enable-WindowsStartup $global:ConfiguredDelay $true } else { Save-MinerConfig }
}
$global:StartupDelaySeconds = if (Test-StartupRegistered) { $global:ConfiguredDelay } else { $global:DefaultStartupDelay }
Update-StartupMenuChecks

# 5C. Submenu "Testar Alerta de Bloco" (Com opcao Mutar global)
function Invoke-TestBlockAlert {
    param([string]$SelectedSound)
    if (-not [string]::IsNullOrWhiteSpace($SelectedSound)) {
        $global:SoundFileName = $SelectedSound
        if ($SelectedSound -eq "MUTE") {
            if ($null -ne $global:SoundPlayer) { try { $global:SoundPlayer.Stop() } catch {} }
            if ($null -ne $global:SfxPlayer)   { try { $global:SfxPlayer.Stop() } catch {} }
        } else {
            $global:SoundFile = Join-Path $global:ResPath $global:SoundFileName
        }
        [ObsidianMenuColors]::IsAudioMuted = ($global:SoundFileName -eq "MUTE")
        Save-MinerConfig
    }
    $fakeLine = "TESTE MANUAL - Accepted 999 S0 R0 B1, 12.345 sec (yay!!!)"
    $global:LogQueue.Enqueue("[SISTEMA] Simulando descoberta com audio: $($global:SoundFileName)")
    $global:LogQueue.Enqueue($fakeLine)
    Invoke-BlockAlert $fakeLine
}

[ObsidianMenuColors]::IsAudioMuted = ($global:SoundFileName -eq "MUTE")
$global:itemTestAlert  = Add-MenuLink $menu "MenuTestAlert" $null
$global:itemTestAlert.Name = "TestAlertItem"
$global:itemSoundKMS   = Add-MenuLink $global:itemTestAlert "KMS"      { Invoke-TestBlockAlert $global:SoundFileKMS } $false
$global:itemSoundSenna = Add-MenuLink $global:itemTestAlert "Senna"    { Invoke-TestBlockAlert $global:SoundFileSenna } $false
$global:itemSoundMforN = Add-MenuLink $global:itemTestAlert "MforN"    { Invoke-TestBlockAlert $global:SoundFileMforN } $false
$global:itemSoundCoins = Add-MenuLink $global:itemTestAlert "Coins"    { Invoke-TestBlockAlert $global:SoundFileCoins } $false
$global:itemSoundMute  = Add-MenuLink $global:itemTestAlert "MenuMute" { Invoke-TestBlockAlert "MUTE" } $true

# 5D. Submenu "Tutorial e Feedback" e "Compartilhar MinerIsma -> Copiar Link"
$global:itemTutFeedback   = Add-MenuLink $menu "MenuTutFeedback" $null
$global:itemTutorial      = Add-MenuLink $global:itemTutFeedback "MenuTutorial" { Show-Tutorial }
$global:lnkWeb            = Add-MenuLink $global:itemTutFeedback "LinkWeb" {
    if (-not [string]::IsNullOrWhiteSpace($global:UrlTutorial)) { Start-Process $global:UrlTutorial }
    else { [System.Windows.Forms.MessageBox]::Show((Get-Text "MsgWebSoon"), "$($global:ShortVersion) - Web", 0, 64) | Out-Null }
}
$global:itemFeedback      = Add-MenuLink $global:itemTutFeedback "MenuFeedback" $global:UrlFeedbackForm
$global:itemSupportTut    = Add-MenuLink $global:itemTutFeedback "MenuSupport"  { Show-SupportDialog }

$global:itemShare         = Add-MenuLink $menu "MenuShare"    { Invoke-ShareMinerIsma }
$global:itemCopyShareLink = Add-MenuLink $global:itemShare "MenuCopyLink" { Invoke-ShareMinerIsma }
$menu.Items.Add("-") | Out-Null

# 6. Mostrar/Ocultar e Pausar (com Submenu Manual, Tempos e Modo Pulsar)
$global:itemShowHide = Add-MenuLink $menu "MenuShowHide" {
    Toggle-LogWindow $true
}
$global:itemShowHide.Add_MouseDown({
    $script:KeepMenuOpenOnLangChange = $true
})
$global:itemShowHide.Add_MouseLeave({
    $script:KeepMenuOpenOnLangChange = $false
})
$global:itemPause    = New-Object System.Windows.Forms.ToolStripMenuItem((Get-Text "MenuPause"))
$pauseMenuItems = @{}
foreach ($entry in ([ordered]@{ 0 = "PauseManual"; 15 = "15min."; 30 = "30min."; 60 = "Pause1h"; 120 = "Pause2h" }).GetEnumerator()) {
    $pKey = [int]$entry.Key; $pVal = [string]$entry.Value
    $isTr = ($pKey -in @(0, 60, 120))
    $pItem = New-Object System.Windows.Forms.ToolStripMenuItem($(if ($isTr) { Get-Text $pVal } else { $pVal }))
    $pItem.Tag = $pKey
    if ($isTr) { Register-I18nItem $pItem $pVal }
    $pItem.Add_Click({
        $mins = [int]$this.Tag
        if ($global:IsPaused -and ($mins -eq 0)) { Invoke-ResumeMining $false } else { Set-MinerPause $mins }
    })
    $global:itemPause.DropDownItems.Add($pItem) | Out-Null
    $pauseMenuItems[$pKey] = $pItem
}
$global:itemPause.DropDownItems.Add("-") | Out-Null
$global:itemPulse1 = Add-MenuLink $global:itemPause "Pulse2h" { Set-PulseMode "2hx5" 120 5 }
$global:itemPulse2 = Add-MenuLink $global:itemPause "Pulse4h" { Set-PulseMode "4hx5" 240 5 }
$global:itemPause.Add_Click({ if ($global:IsPaused) { Invoke-ResumeMining $false } else { Set-MinerPause 0 } })
$menu.Items.Add($global:itemPause) | Out-Null
$menu.Items.Add("-") | Out-Null

# 7. Fechar Mineracao
$global:itemExit = Add-MenuLink $menu "MenuExit" {
    $timer.Stop(); $startTimer.Stop(); $btcTimer.Stop(); $loadingTimer.Stop(); $updateCheckTimer.Stop(); $soloBlockTimer.Stop(); $global:shareBalloonTimer.Stop()
    if (($global:CurrentProc) -and (-not ($global:CurrentProc.HasExited))) {
        $global:StopRequested = $true
        if ($global:IsPaused) { Resume-MinerProcess }
        $global:CurrentProc.Kill()
    }
    Get-Process -Name "cpuminer*" -ErrorAction SilentlyContinue | Stop-Process -Force
    $global:notifyIcon.Visible = $false; $global:notifyIcon.Dispose(); $global:logForm.Dispose()
    [System.Windows.Forms.Application]::Exit()
}

Set-MenuObsidianTheme $menu

# Comutacao dinamica de idioma mantendo o Menu Principal aberto
function Set-AppLanguage {
    param([string]$LangCode)
    if (($LangCode -notin @("PT", "EN", "ES")) -and (-not $global:ExtraLangPacks.ContainsKey($LangCode))) { return }
    $global:Language = $LangCode
    [ObsidianMenuColors]::CurrentLangBadge = if ($global:Language -eq "PT") { "BR" } else { $global:Language.Substring(0, [Math]::Min(2, $global:Language.Length)) }
    Save-MinerConfig

    foreach ($m in $global:I18nMenuMap) {
        if ($null -ne $m.Item) {
            $tVal = Get-Text $m.Key
            $pref = if (($m.Key -eq "BtcLinks") -and ($tVal -notmatch "^itcoin")) { "" } else { $m.Prefix }
            $m.Item.Text = "$pref$tVal"
        }
    }

    $global:btcPriceItem.Text = if (-not [string]::IsNullOrWhiteSpace($global:LastBtcUsdFormatted)) {
        Get-BtcLineText "BtcNowPrefix" $global:LastBtcUsdFormatted
    } else { Get-BtcLineText "BtcUpdating" }

    Update-FiatMenuLabel

    $global:lnkUpdates.Text = if ($global:UpdateAvailable -and (-not [string]::IsNullOrWhiteSpace($global:LatestRemoteVersion))) {
        "$(Get-Text 'LinkUpdates') (v$($global:LatestRemoteVersion))"
    } else { Get-Text "LinkUpdates" }

    $global:itemPause.Text     = if ($global:IsPaused) { Get-Text "MenuResume" } else { Get-Text "MenuPause" }
    $global:itemCustomAdv.Text = "$(Get-Text 'MenuCustomAdv'): $($global:CurrentThreads)Th"

    if ($null -ne $global:tutForm -and (-not $global:tutForm.IsDisposed) -and $null -ne $script:tut_web -and $null -ne $script:tut_web.Document) {
        $tutLang = if ($global:Language -in @("PT", "EN", "ES")) { $global:Language } else { "EN" }
        try { $script:tut_web.Document.InvokeScript("setTutorialLang", @([string]$tutLang)) | Out-Null } catch {}
    }

    foreach ($lKey in $langMenuItems.Keys) { $langMenuItems[$lKey].Checked = ($lKey -eq $global:Language) }
    $menu.PerformLayout()
    $menu.Invalidate()
    $global:LogQueue.Enqueue("[SISTEMA] $(Get-Text 'MenuLanguage'): $LangCode")
}

$menu.Add_Opening({
    $script:KeepMenuOpenOnLangChange        = $false
    if (($null -eq $global:LastPriceUpdatedAt) -or (((Get-Date) - $global:LastPriceUpdatedAt).TotalSeconds -ge 25)) {
        Update-BtcPrice
    }
    [ObsidianMenuColors]::CurrentLangBadge  = if ($global:Language -eq "PT") { "BR" } else { $global:Language }
    [ObsidianMenuColors]::IsUpdateAvailable = $global:UpdateAvailable
    $global:itemCopyShareLink.Text          = Get-Text "MenuCopyLink"
    foreach ($n in $threadItems.Keys) {
        $threadItems[$n].Checked = ((-not $global:UseHardMode) -and ($n -eq $global:CurrentThreads))
    }
    $advActive = (Test-AdvancedModeActive)
    $global:itemCustomAdv.Text    = "$(Get-Text 'MenuCustomAdv'): $($global:CurrentThreads)Th"
    $global:itemCustomAdv.Enabled = $advActive
    $global:itemCustomAdv.Checked = $advActive
    Update-StartupMenuChecks
    $global:itemDesktopIcon.Checked = (Test-DesktopShortcutExists)
    $global:itemTimer.Checked       = $global:TimerEnabled
    $global:itemCpuTemp.Checked     = (Test-CoreTempRunning)
    [ObsidianMenuColors]::IsAudioMuted = ($global:SoundFileName -eq "MUTE")
    $global:itemSoundKMS.Checked    = ($global:SoundFileName -eq $global:SoundFileKMS)
    $global:itemSoundSenna.Checked  = ($global:SoundFileName -eq $global:SoundFileSenna)
    $global:itemSoundMforN.Checked  = ($global:SoundFileName -eq $global:SoundFileMforN)
    $global:itemSoundCoins.Checked  = ($global:SoundFileName -eq $global:SoundFileCoins)
    $global:itemSoundMute.Checked   = ($global:SoundFileName -eq "MUTE")
    $global:itemPulse1.Checked      = ($global:PulseMode -eq "2hx5")
    $global:itemPulse2.Checked      = ($global:PulseMode -eq "4hx5")
    foreach ($lKey in $langMenuItems.Keys) { $langMenuItems[$lKey].Checked = ($lKey -eq $global:Language) }
})

$global:notifyIcon.ContextMenuStrip = $menu

# ============================================================
# TIMERS DE INICIO, PRECO, CHECAGEM DE VERSAO, BLOCO SOLO E LEITURA
# ============================================================
Initialize-CpuDetection

$startTimer = New-Object System.Windows.Forms.Timer
$startTimer.Interval = if (Test-WalletConfigured) { [Math]::Max(1, $global:StartupDelaySeconds) * 1000 } else { 800 }
$startTimer.Add_Tick({
    $startTimer.Stop()
    if ($global:TimerEnabled -and (Test-WalletConfigured) -and (-not $global:ConfigTamperDetected)) {
        $global:LastTimerCheckMinute = (Get-Date).ToString("yyyyMMddHHmm")
        Invoke-ApplyTimerSchedule -Force $true
    } else {
        Start-MinerTask $global:DefaultThreads
    }
    $global:NextProcessVerifyAt = (Get-Date).AddHours(6)
    if ([string]::IsNullOrWhiteSpace($global:PulseMode)) {
        Invoke-VerifyMinerProcessIntegrity
    }
    if ((-not $global:IsPaused) -and (Test-WalletConfigured) -and (-not $global:ConfigTamperDetected)) {
        $global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + "$($global:CurrentThreads) Threads | $(Get-Text 'TrayCalculating')"
    }
})
$startTimer.Start()

$btcTimer = New-Object System.Windows.Forms.Timer
$btcTimer.Interval = 2000
$btcTimer.Add_Tick({
    $btcTimer.Interval = 60000
    Update-BtcPrice
})
$btcTimer.Start()

$loadingTimer = New-Object System.Windows.Forms.Timer
$loadingTimer.Interval = 250
$loadingTimer.Add_Tick({
    if (-not $global:AppLoading) {
        $loadingTimer.Stop()
        return
    }
    Update-LoadingUi
})
$loadingTimer.Start()

$updateCheckTimer = New-Object System.Windows.Forms.Timer
$updateCheckTimer.Interval = 6000
$updateCheckTimer.Add_Tick({ $updateCheckTimer.Interval = 21600000; Check-MinerUpdate })
$updateCheckTimer.Start()

$soloBlockTimer = New-Object System.Windows.Forms.Timer
$soloBlockTimer.Interval = 12000
$soloBlockTimer.Add_Tick({ $soloBlockTimer.Interval = 21600000; Check-LastSoloBlock })
$soloBlockTimer.Start()

$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 300
$timer.Add_Tick({
    try {
        Process-NetResultQueue
        Complete-BtcPriceAsyncIfNeeded
        Complete-MinerUpdateAsyncIfNeeded
        if ($global:IsPaused) {
            if (($null -ne $global:PauseResumeAt) -and ((Get-Date) -ge ($global:PauseResumeAt))) { Invoke-ResumeMining $true }
        } elseif (($global:PulseMode -ne "") -and ($null -ne $global:PulseNextSwitch) -and ((Get-Date) -ge ($global:PulseNextSwitch))) {
            if (($null -ne $global:CurrentProc) -and (-not $global:CurrentProc.HasExited)) {
                if ($global:UseLocalNode) {
                    $global:StopRequested = $true
                    try { $global:CurrentProc.Kill() } catch {}
                } else {
                    Suspend-MinerProcess
                }
                $global:IsPaused = $true; $global:itemPause.Text = Get-Text "MenuResume"
                $global:PulseNextSwitch = (Get-Date).AddMinutes($global:PulsePauseMins)
                $global:PauseResumeAt = $global:PulseNextSwitch
                $resumeStr = $global:PulseNextSwitch.ToString("HH:mm")
                $global:notifyIcon.Text = "$($global:ShortVersion)" + [Environment]::NewLine + "Pulsar $($global:PulseMode) | $(Get-Text 'TrayPulsePause') $resumeStr)"
                $global:LogQueue.Enqueue("[SISTEMA] Modo Pulsar ($($global:PulseMode)): Pausa termica e restauracao de RAM de $($global:PulsePauseMins) min iniciada (retoma as $resumeStr).")
            }
        }

        $events = Get-Event -SourceIdentifier "MinerOut" -ErrorAction SilentlyContinue
        $events += Get-Event -SourceIdentifier "MinerErr" -ErrorAction SilentlyContinue
        foreach ($e in $events) {
            $line = $e.SourceEventArgs.Data
            Remove-Event -EventIdentifier $e.EventIdentifier -ErrorAction SilentlyContinue
            if ([string]::IsNullOrWhiteSpace($line)) { continue }
            $line = [regex]::Replace($line, "\x1B\x5B[0-9;?]*[a-zA-Z]", "")
            $global:LogQueue.Enqueue($line)
            if ($line -match "(?i)yay" -or $line -match "S\d+\s+R\d+\s+B[1-9]" -or ($line -match "(?i)block" -and $line -match "(?i)found")) {
                $global:BlockFoundLine = $line
            }
        }

        $line = ""; $added = $false
        while ($global:LogQueue.TryDequeue([ref]$line)) {
            $global:RecentLines.Enqueue($line)
            while ($global:RecentLines.Count -gt 15) { $global:RecentLines.Dequeue() | Out-Null }

            if ($line -match "Block\s+(\d{6,7})\b" -and ([int]$Matches[1] -gt $global:CurrentBlockHeight)) {
                $global:CurrentBlockHeight = [int]$Matches[1]; Save-MinerConfig
            }

            if ($line -match "TTF @\s*([\d.,]+\s*\S+/s):\s*Block\s*([^,\r\n]+)(?:,\s*Share\s*(.+?))?\s*$") {
                $hr = $Matches[1]; $ttfBlock = $Matches[2].Trim()
                $ttfShare = if ($null -ne $Matches[3] -and (-not [string]::IsNullOrWhiteSpace($Matches[3]))) { $Matches[3].Trim() } else { "Node" }
                if ((-not $global:IsPaused) -and (Test-WalletConfigured)) {
                    $pBadge = if ($global:PulseMode -ne "") { " ($($global:PulseMode))" } else { "" }
                    $global:notifyIcon.Text = "$($global:ShortVersion)$pBadge" + [Environment]::NewLine + "$($global:CurrentThreads) Threads | $hr"
                }
                if ((Get-Date) -ge $global:TtfLogAllowedAt) {
                    $dias = Convert-TtfToDays $ttfBlock
                    if ($null -ne $dias) {
                        $limiteDias = if ($global:CurrentThreads -ge 8) { 300 } elseif ($null -ne $global:TtfThresholds[$global:CurrentThreads]) { $global:TtfThresholds[$global:CurrentThreads] } else { 365 }
                        if (($dias -lt $limiteDias) -and ($ttfBlock -ne $global:LastTtfLogged)) {
                            $global:LastTtfLogged = $ttfBlock
                            $stamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
                            "[$stamp] Threads: $($global:CurrentThreads) | Hashrate: $hr | TTF Bloco: $ttfBlock | TTF Share: $ttfShare | Linha: $line" | Out-File -FilePath $global:TtfLogFile -Append -Encoding utf8
                            try { Copy-Item -LiteralPath $global:TtfLogFile -Destination $global:BackupTtfLogFile -Force -ErrorAction SilentlyContinue } catch {}
                        }
                    }
                }
            }

            $global:logBox.SelectionStart = $global:logBox.TextLength; $global:logBox.SelectionLength = 0
            $global:logBox.SelectionColor = if ($line -match "(?i)accepted") { [System.Drawing.Color]::LimeGreen }
                elseif ($line -match "(?i)rejected")                                           { [System.Drawing.Color]::Red }
                elseif ($line -match "(?i)yay|S\d+\s+R\d+\s+B[1-9]")                           { [System.Drawing.Color]::Gold }
                elseif ($line -match "(?i)\bNew block\b|Stratum.*new block|^\s*Block\s+\d{6,7}\b") { [System.Drawing.Color]::FromArgb(0, 175, 70) }
                elseif ($line -match "\x5BSISTEMA\x5D")                                        { [System.Drawing.Color]::Cyan }
                else                                                                           { [System.Drawing.Color]::DarkGray }
            $global:logBox.AppendText($line + [Environment]::NewLine)
            $added = $true
        }

        if ($global:logBox.TextLength -gt 300000) {
            $headerEnd = if ($global:logBox.Lines.Count -gt 5) { [Math]::Max(0, $global:logBox.GetFirstCharIndexFromLine(5)) } else { 0 }
            $global:logBox.ReadOnly = $false
            $global:logBox.Select($headerEnd, 100000); $global:logBox.SelectedText = ""
            $global:logBox.ReadOnly = $true; $global:logBox.SelectionStart = $global:logBox.TextLength
        }
        if (($added) -and ($global:Visible)) {
            $global:logBox.SelectionStart = $global:logBox.TextLength; $global:logBox.ScrollToCaret(); $global:logScrollBar.Invalidate()
        }

        if (($global:CurrentProc) -and ($global:CurrentProc.HasExited) -and (-not ($global:StopRequested)) -and (-not ($global:CrashNotified))) {
            $global:CrashNotified = $true; $code = $global:CurrentProc.ExitCode
            $global:LogQueue.Enqueue("[SISTEMA] ATENCAO: o miner encerrou sozinho (codigo $code). Reiniciando em 15s...")
            $global:notifyIcon.ShowBalloonTip(8000, "$($global:ShortVersion)", "O miner encerrou (codigo $code). Veja a janela/log para detalhes. Reiniciando em 15s.", [System.Windows.Forms.ToolTipIcon]::Warning)
            $global:RestartAt = (Get-Date).AddSeconds(15)
        }
        if (($global:RestartAt) -and ((Get-Date) -ge ($global:RestartAt))) {
            $global:RestartAt = $null; Start-MinerTask $global:CurrentThreads
        }
        if ((Get-Date) -ge $global:NextProcessVerifyAt) {
            $global:NextProcessVerifyAt = (Get-Date).AddHours(6)
            if ([string]::IsNullOrWhiteSpace($global:PulseMode)) {
                Invoke-VerifyMinerProcessIntegrity
            }
        }
        if ($global:TimerEnabled) {
            $curMinKey = (Get-Date).ToString("yyyyMMddHHmm")
            if ($curMinKey -ne $global:LastTimerCheckMinute) {
                $global:LastTimerCheckMinute = $curMinKey
                Invoke-ApplyTimerSchedule -Force $false
            }
        }
        if ($global:BlockFoundLine) {
            $bLine = $global:BlockFoundLine; $global:BlockFoundLine = $null; Invoke-BlockAlert $bLine
        }
    } catch {}
})
$timer.Start()

if (Test-WalletConfigured) {
    $global:notifyIcon.ShowBalloonTip(5000, "$($global:ShortVersion)", "$(Get-Text 'BalloonStart1') $($global:StartupDelaySeconds) $(Get-Text 'BalloonStart2')", [System.Windows.Forms.ToolTipIcon]::Info)
}

[System.Windows.Forms.Application]::Run()