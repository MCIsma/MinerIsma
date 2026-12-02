```
================================================================================
          REGISTRO DE PROPRIEDADE INTELECTUAL E PROVA DE EXISTENCIA
                         PROJETO: MINERISMA (V2.+)
================================================================================
Autor / Titular Copyright (c) 2026 : MCIsma / 2026 emcis77@proton.me
Carteira Autoral copyright holders : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015 
(MetaMask / EVM)
Redes Utilizadas: Polygon (PoS) / Ethereum Mainnet (EVM Compativel)
Algoritmo Hash  : SHA-256 (PowerShell Get-FileHash)

Nota Tecnica: Cada registro abaixo certifica a integridade e a anterioridade
do pacote completo referente a versao imediatamente anterior consolidada.
### ⚖️ License
This project is licensed under the [GPLv3](LICENSE).
See the LICENSE file in the resources folder for more details.
================================================================================
```
--------------------------------------------------------------------------------
### [REGISTRO #12 - BASE CONSOLIDADA V2.3.0 - Beta]
- Data do Registro   : 01/12/2026   Dec-01-2026 02:41:47 PM UTC-03
- Arquivo Empacotado : MinerIsma_v2.3.0.exe
- Hash SHA-256       : (0x)EB4078AD16B74E1BA3FD8BCB3ECE5492C91E7F1EA0104FDBF3E749E4487F293B
- Rede / Blockchain  : Ethereum Mainnet
- Hash Transacao (Tx): 0x7d849c4e9ccbe31cc69dd7873de3427c531b769630bcb35d7ceeada9c8a267fe
- Link Verificador   : https://etherscan.io/tx/0x7d849c4e9ccbe31cc69dd7873de3427c531b769630bcb35d7ceeada9c8a267fe
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Esta versão contempla os seguintes aprimoramentos e implementações desde a última versão consolidada:

- Segurança reforçada: Blindagem local da configuração via selo criptográfico SHA-256 (WalletSeal) com validação contra alterações externas não autorizadas, abertura automática da janela da carteira com alerta visual e ação "Restaurar Endereco" (preservando 100% a portabilidade sem vínculo com conta Windows);
- Exibição mascarada da carteira ativa (bc1q . . . ....) na barra de título do Console para conferencia rápida e proteção de privacidade em capturas de tela;
- Verificação de integridade do processo cpuminer na inicialização e a cada 6 horas (ativa apenas quando o Modo Pulsar não está em uso).
- Nova Função Timer de alta precisão (Painel do Minerador -> Funcao Timer): permite configurar Faixa Base + até 5 faixas agendadas (Fx1 a Fx5) com nomes opcionais, horário 24h (incluindo virada de meia-noite), seleção de dias da semana e controle de potência (Pausar Mineração, perfis seguros de Threads da CPU ou Perfil Hard);
- Validações inteligentes na Função Timer: proteção anti thermal-cycling (duração mínima de 1 hora por faixa), detecção automática de conflitos entre horários/dias, visor resumo somente leitura e adaptação automática de threads ao usar o MinerIsma via PenDrive em CPUs diferentes;
- Hierarquia limpa sem conflitos entre Timer, Pausa Manual/Temporizada, Modo Pulsar e Modo Avançado (a agenda pode ser desativada e mantida guardada no arquivo de configuração).
- Suporte Inteligente de Temperatura da CPU no Tray (Painel do Minerador -> Temperatura CPU): detecção automática do Core Temp em execução ou instalado, assistente em 2 cliques para baixar o arquivo oficial portátil 64-bit e importar o .zip (ou .exe) direto para a pasta 'temperature' preservando o CoreTemp.ini pre-configurado e os pacotes de idiomas do mesmo; Incluído nova pasta 'temperature' na estrutura de arquivos, para contemplar configurações específicas para o Suporte Inteligente de Temperatura da CPU.
- Atualização contínua do câmbio Dólar/Euro a cada 60 segundos usando a taxa comercial em tempo real via CoinGecko (com fallback automático em cascata via Frankfurter, Open ER-API e AwesomeAPI) e atualização sob demanda ao clicar no item;
- Atualização do pacote externo de idiomas (MinerIsma_Langs.json v1.2) cobrindo 100% dos novos recursos de segurança, Função Timer e Suporte a Temperatura da CPU em Frances, Alemão, Árabe, mais idiomas recém agregados, Russo e Chinês Simplificado; Por tanto o MinerIsma agora tem Suporte Multilíngue expandido, contando com três idiomas nativos completos — Português (BR), Inglês (EN) e Espanhol (ES) — e cinco idiomas adicionais dedicados à interface: Francês (FR), Alemão (DE), Árabe (AR), Russo (RU) e Chinês Simplificado (CN), com detecção inteligente do idioma do Windows.
- Expansão da auto-detecção inteligente de CPUs (Initialize-CpuDetection): adicionado suporte nativo completo a linha Intel Xeon (kits X79 E5 v1/v2 em AVX, kits X99 E5 v3/v4, E3, Workstations e Scalable em AVX2/AVX-512), além de cobertura ampliada para Intel Core series 100/200, Intel Serie N (N95 a N355), AMD FX/A-Series, AMD Athlon Zen e proteção dedicada para notebooks AMD Ryzen 7020/7030.
- Ajuste de dimensões, centralização e quebra automática de texto nas janelas para evitar cortes em telas menores, e melhor experiência e usabilidade, calibragens e correções diversas.
- Implementada a Função Loading, que exibe um indicador visual de carregamento durante a inicialização do MinerIsma, mantendo todas as funções do sistema plenamente disponíveis desde o primeiro instante.
- Incluído o cabeçalho com o Registro #11 em Blockchain para "MinerIsma_v2.2.0.exe" última versão consolidada anterior.
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
### [REGISTRO #11 - BASE CONSOLIDADA V2.2.0 - Beta]
- Data do Registro   : 16/11/2026    19:41 UTC-03 LOCAL
- Arquivo Empacotado : MinerIsma_v2.2.0.exe
- Hash SHA-256       : (0x)35AD052448BEA5CFA23609F84C156ED79A79ADAAD8BCA20CB2B5C387DC323E8E
- Rede / Blockchain  : Ethereum Mainnet
- Hash Transacao (Tx): 0x9382bd53eb59f3728d51a067a3a2b96c9733c0660bc0f74e941355b6cfd2f6bd
- Link Verificador   : https://etherscan.io/tx/0x9382bd53eb59f3728d51a067a3a2b96c9733c0660bc0f74e941355b6cfd2f6bd
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Versão Consolidada para nova qualificação de Software Beta, com fase de distribuição liberada; Esta versão contempla os seguintes aprimoramentos e implementações desde a última versão consolidada: Significativa evolução no Modo Avançado, agora com duas ferramentas que atende todo tipo de usuário minerador, o Usuário Nobre, reverenciando quem roda seu Node Próprio, liberando configurações dedicadas a essa modalidade, e o Usuário Hard, com possibilidades customizadas de livre configurações, além de botão para recuperação de perfil com memória dedicada; Prático Teste de Latência (ping) com botão dedicado diretamente no Modo Avançado, referências e resultados de fácil compreensão; Ajustes diversos para plena compatibilidade do conjunto do programa com o novo Modo Avançado; Alternância Cíclica de Idioma direto no topo do Menu principal do ícone no tray; Modo Pulsar aprimorado para liberação/restauração de RAM especialmente quando em mineração para Node Próprio; Reestilização de janelas do Modo Avançado e Console; Implementada nova função Mutar, para todos os sons e animações do programa, além do Alerta de Descoberta de Bloco; Novo botão Suas Threads no Pc, capaz de exibir a aba de Processadores Lógicos com gráficos do Windows; Novo visor de Modo Avançado com botão Custom nos perfis de Potência junto ao Menu principal; Reestilização do Menu Principal com novo subMenu para Tutorial e Feedback com subotões, e link para Formulários Google; Implementação de Suporte Multilíngue expandido, contando com três idiomas nativos completos — Português (BR), Inglês (EN) e Espanhol (ES) — e três idiomas adicionais dedicados à interface: Francês (FR), Alemão (DE) e Árabe (AR), além de detecção inteligente do idioma do Windows na primeira inicialização e carregamento de pacote externo (`MinerIsma_Langs.json`) com submenu dinâmico; Calibragens, correções diversas, e ajustes para melhor experiência e usabilidade; Incluído o cabeçalho com o Registro #10 em Blockchain para "MinerIsma_v2.1.2.exe" última versão consolidada anterior.
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
### [REGISTRO #10 - BASE CONSOLIDADA V2.1.2 - Alpha]
- Data do Registro   : 11/11/2026
- Arquivo Empacotado : MinerIsma_v2.1.2.exe
- Hash SHA-256 .exe  : (0x)E5FE414E13E83C5CAC49A4AF3455715E99E637461EDC99AB7EDC78939A433637
- Rede / Blockchain  : Polygon Mainnet
- Hash Transacao (Tx): 0x0e3f70814115e5bbbb66409f61944c560e99b498befcbd9d1a37c9b8c4b7e00e
- Link Verificador   : https://polygonscan.com/tx/0x0e3f70814115e5bbbb66409f61944c560e99b498befcbd9d1a37c9b8c4b7e00e
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Correção de Bug com leve congelamento ao iniciar, além de implementação de Verificação Instantânea de Rede Offline + Escalonamento de funções; Implantado sistema de checagem de carteira ultra rápido para acionamento de Janela de Carteira Instantânea no 1º Uso; Reestilização de janelas para adaptação a telas de 15 polegadas ou menor; Calibragens, ajustes e correções diversas; Adaptações de novos formatos de Registros e Arquivos .md e .txt para empacotamento de inclusão em GitHub; Incluído o cabeçalho com o Registro #09 em Blockchain para "BTC_MinerIsma_v2.1.1.exe" (MinerIsma_v2.1.1.exe).
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
### [REGISTRO #09 - BASE CONSOLIDADA V2.1.1 - Alpha]
- Data do Registro   : 07/11/2026
- Arquivo Empacotado : BTC_MinerIsma_v2.1.1.exe
- Hash SHA-256       : (0x)6BBA5A122318F581CEB820C72C26AD03D2295B2226B98B29F1DC26C5A29C70CC
- Rede / Blockchain  : Polygon Mainnet
- Hash Transacao (Tx): 0xda0aed37e52cde8a3fbb6d59f6f091d931384a7923068f5e7f5ec7e701fa161c
- Link Verificador   :
https://polygonscan.com/tx/0xda0aed37e52cde8a3fbb6d59f6f091d931384a7923068f5e7f5ec7e701fa161c
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Aplicação de Registro com Hash Hex em Blockchain para arquivo .exe SFX, e não mais para .rar; Implementação de botão "Criar ícone Desktop" como opção ao usuário; Implementação do Rastreador de Bloco Solo, para informe sobre mineradores solo quebrando blocos na rede; Nova janela de "Apoie o Projeto"; Adotado uso completo do número da versão em todos os campos; Reformulação do Menu principal e SubMenus; Reestilização de janelas; Nova mecânica de Traduções aplicada, com Tabela de Idiomas Unificada; Implementação de Novos Links e correção de links anteriores para iDs permanentes; Implementação de Função Helper para limpeza, otimização e redução do código; Remoção de itens da área de Ajuste Rápido para redução de linhas do código; Correções no Modo Escuro/Claro; Criação de Modo Avançado dentro do menu de Painel do Minerador; Cotação de USD/BRL, e comutação para USD/EURO conforme troca de idioma; Calibragens, ajustes e correções diversas. Incluído o cabeçalho com o Registro #08 em Blockchain para "BTC_MinerIsma_v2.0.4.rar" licença MIT antiga, substituída pela nova GPLv3.  
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
### [REGISTRO #08 - BASE CONSOLIDADA V2.0.4 - Alpha]
- Data do Registro   : 29/10/2026
- Arquivo Empacotado : BTC_MinerIsma_v2.0.4.rar
- Hash .rar SHA-256  : (0x)D59C650C194ABD5B705A87BC3CA52AB2B0DBF898FDBDB8645893A8348FFC43E9
- Hash .exe SHA-256  : (0x)562FE5421EFF21B6D3FAC1D961AB70CE99D880ABBD4138DF4746A6302F158A4D	Registro GitHub
- Rede / Blockchain  : Polygon Mainnet
- Hash Transacao (Tx): 0xbb6f434687e9b242248304dfc50acb855df03f616c0370c582d8eb4e2e36a89b
- Link Verificador   : https://polygonscan.com/tx/0xbb6f434687e9b242248304dfc50acb855df03f616c0370c582d8eb4e2e36a89b
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Implementado o Sistema de Notificação de Atualização com ícone ↻, através de leitura link público de texto puro, na inicialização e a cada 6h; Inserido hiperlink para "Halving" na janela Estatísticas TTF, com sistema de fallback para até +2 links alternativos; Incluído link para "Whitepaper Satoshi", e separado "Links Úteis" para o setor de links no Menu; Implementado o Ícone do MinerIsma para quando se abre janelas do programa, surgindo seu ícone na Bandeja do Windows, ao invés do ícone do PowerShell; Inserção de mais documentação (COPYING) do cpuminer-opt para adequação de Boas Práticas; Implementada função de fallback com troca automática do link de download de atualização, para o caso do primeiro link quebrar; Inserção do código aberto da versão anterior em nova conta e novo projeto junto ao GitHub para sequencia inicial do projeto MinerIsma na web; Incluído o cabeçalho com o Registro #07 em Blockchain para "BTC_MinerIsma_v2.0.2.rar"; Calibragens, ajustes e correções diversas.
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
### [REGISTRO #07 - BASE CONSOLIDADA V2.0.2 - Alpha]
- Data do Registro   : 27/10/2026
- Arquivo Empacotado : BTC_MinerIsma_v2.0.2.rar
- Hash SHA-256       : DCB09E2FA5F611B0EC35D8E69A4CA704A37EA40FC09261EC8CE7CCA3B842F626
- Rede / Blockchain  : Polygon Mainnet
- Hash Transacao (Tx): 0xb317f63abadfd1abd2192a46ee38f37a2eef57dc0554af8721139e85a104a54b
- Link Verificador   : https://polygonscan.com/tx/0xb317f63abadfd1abd2192a46ee38f37a2eef57dc0554af8721139e85a104a54b
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Implementação de mais dois sons em arquivos .mp3 para o Alerta de Bloco sonoro, além de interrupção do alerta sonoro ao fechar janela; Aprimoramento do Sistema de Auto-Detecção (Initialize-CpuDetection) para Processadores Modernos; Ajuste de Possibilidade de Potencia para todos os Perfis de CPUs, e reformulação visual no Menu do Ícone no tray; Reestilização da Janela de Estatísticas TTF com apresentação de possibilidade de prêmio em Bitcoin, com quantidade e informações do Halving, além de reformulação de mecânica de acionamento mesmo enquanto aguarda dados; Inserção de Botões para Compartilhamento do MinerIsma, em Janela de Tutorial e Menu do ícone no tray; Mudança ou reestilização do botão de idioma no menu do ícone no tray; Arquivo Lançador inicialmente .bat e transformado em .exe, foi Renomeado de "EXEcutar_MinerIsma.exe" para "START_MinerIsma.exe" para melhor compreensão para usuários. Incluído o cabeçalho com o Registro #06 em Blockchain para "BTC_MinerIsma_v1.9.7.rar". Calibragens, ajustes e correções diversas. Anexado arquivo "MinerIsma_v2.0.2.exe" junto no arquivo principal "BTC_MinerIsma_v2.0.2.rar".
 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
### [REGISTRO #06 - BASE CONSOLIDADA V1.9.7 - Alpha]
- Data do Registro   : 25/10/2026
- Arquivo Empacotado : BTC_MinerIsma_v1.9.7.rar
- Hash SHA-256       : 903463835AF1E04C1C215CD88052DFB4A423D599B17FBCD9B7A238E985C1DDE7
- Rede / Blockchain  : Polygon Mainnet
- Hash Transacao (Tx): 0x832537a1b1dc4f5632bb12c64f291862b666ec14208ba19faf1b3b1f1413641b
- Link Verificador   : https://polygonscan.com/tx/0x832537a1b1dc4f5632bb12c64f291862b666ec14208ba19faf1b3b1f1413641b
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Implementação do Método SFX para Compactação e Atualização Inteligente, sendo elegido "BTC_MinerIsma" como pasta principal ao descompactar, e "MinerIsma_vX.X...exe" como arquivo compactado de distribuição; Implementação de Modo Escuro/Claro; Mecanismo de Backup Automático e Fallback Inteligente no Sistema para Configurações do Usuário; Novo Botão "Zerar TTF"; Reestruturação e ajustes diversos no Tutorial gerando a v2.9 deste arquivo .html; Incluído o cabeçalho com o Registro #05 em Blockchain. Calibragens, ajustes e correções diversas. Anexado arquivo "MinerIsma_v1.9.7.exe" junto no arquivo principal "BTC_MinerIsma_v1.9.7.rar"; Auditoria completa no "motor" do MinerIsma, o cpuminer-opt v26.1 com Laudo de 100% limpo, legítimo e Seguro por iA Gemini de nível mais elevado da Google; Anexado arquivo "AUDITORIA cpuminer-MinerIsma.txt" ao conjunto do arquivo principal "BTC_MinerIsma_v1.9.7.rar".
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
### [REGISTRO #05 - BASE CONSOLIDADA V1.9.0 - Alpha]
- Data do Registro   : 23/10/2026
- Arquivo Empacotado : BTC_MinerIsma_v1.9.0.rar
- Hash SHA-256       : B0544ADBDFEF71E03A757E0B28D25FACB02E41EA2DDE2BB5C99C0E38CD9C077F
- Rede / Blockchain  : Polygon Mainnet
- Hash Transacao (Tx): 0xc31388ae3d95fd4d24f22c583f402cf6da368861dcbf64aebc10562fc946a559
- Link Verificador   : https://polygonscan.com/tx/0xc31388ae3d95fd4d24f22c583f402cf6da368861dcbf64aebc10562fc946a559
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Implementação de Modo Pulsar persistente; Correções de Títulos, de Barras de Rolagens, Contornos e Cores; Atualização e inserção de novos Links; Revisão e Limpeza Geral de Código; Reestruturação e ajustes diversos no Tutorial; Incluído o cabeçalho com o Registro #04 em Blockchain. Calibragens, ajustes e correções diversas.
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
### [REGISTRO #04 - BASE CONSOLIDADA V1.8.7 - Alpha]
- Data do Registro   : 22/10/2026
- Arquivo Empacotado : BTC_MinerIsma_v1.8.7.rar
- Hash SHA-256       : AA4E23E1C6E5B4CB1B8BA0B0C13D0D338871B1F3EC258B0FEEDBD3CA11B22400
- Rede / Blockchain  : Polygon Mainnet
- Hash Transacao (Tx): 0x5a87df8885bb3ab7959234129464540645e5060dc9891aef1199f58a2a52b74d
- Link Verificador   : https://polygonscan.com/tx/0x5a87df8885bb3ab7959234129464540645e5060dc9891aef1199f58a2a52b74d
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Implementado Memória na função Pulsar; Ajustes de Medidas de janelas e Fontes, Redefinição de Cores e Formatos de interface; Implementado função Idiomas em todo programa, com opção para Espanhol e Inglês além de Português; ajuste de Painel de fácil edição interna; Atualização e inserção de novos Links; Implementação de acesso a jogos educacionais; Reestilização do menu do ícone no Tray; Incluído o cabeçalho com o Registro #03 em Blockchain. Calibragens, ajustes e correções diversas.
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
### [REGISTRO #03 - BASE CONSOLIDADA V1.8.2 - Alpha]
- Data do Registro   : 21/10/2026
- Arquivo Empacotado : BTC_MinerIsma_v1.8.2.rar
- Hash SHA-256       : EB08CA8C2A93FAFBE0A079840C3D293B342D3F7AE36C47CC9B175C842B2A01B5
- Rede / Blockchain  : Polygon Mainnet
- Hash Transacao (Tx): 0xa9d6a718c1781c0be4af4b5e94da63609413e6d4be576ac7f39a00eacf8aa5ce
- Link Verificador   : https://polygonscan.com/tx/0xa9d6a718c1781c0be4af4b5e94da63609413e6d4be576ac7f39a00eacf8aa5ce
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Inclusão de arquivo .html contendo Tutorial de uso e informações diversas, linkado e acessível no próprio programa. Incluído o cabeçalho com o Registro #02 em Blockchain. Ajustes e correções diversas.
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
### [REGISTRO #02 - BASE CONSOLIDADA V1.7.5 - Alpha]
- Data do Registro   : 19/10/2026
- Arquivo Empacotado : BTC_MinerIsma_v1.7.5.rar
- Hash SHA-256       : 4F0624F905CFD5C370CE52A5ABFB738C808D4548DB68E2AD938F9E45B7D46932
- Rede / Blockchain  : Polygon Mainnet
- Hash Transacao (Tx): 0x45c2dfcd5db626e8672be9c4c08d3a3275462dbe648c14afd39f43fc2bd16b16
- Link Verificador   : https://polygonscan.com/tx/0x45c2dfcd5db626e8672be9c4c08d3a3275462dbe648c14afd39f43fc2bd16b16
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Nova estrutura de arquivos e Mapeamento das Pastas, Nomenclatura de qualificacao Alpha, Novo Perfil para CPUs de 10 Threads ou menos, Modo Pulsar de eficiencia termica, Registro de Propriedade Intelectual em Blockchain, Inclusao de arquivo .txt com historico de registro "REGISTRO_PROPRIEDADE_INTELECTUAL.txt", Ajustes de Compatibilidades, Padrao de Nomenclatura de Versao (v1.7.5) herdada, integrada a versao principal 1 do pacote completo.
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
### [REGISTRO #01 - BASE CONSOLIDADA V7.4.3 / V1.7.4]
- Data do Registro   : Outubro/2026 (Carimbo de tempo no Bloco da Blockchain)
- Arquivo Empacotado : BTC_MinerIsma_v7.4.rar
- Hash SHA-256       : 853EA222AA35EFE139427CC445B3A0C6136555377474CD65A61191EFCE8BF0DA
- Rede / Blockchain  : Polygon Mainnet
- Hash Transacao (Tx): 0xbdc858278802b205f7ed5b1723d00c0b4f2ccd85c07c87edb4e173d27bc2f8ff
- Link Verificador   : https://polygonscan.com/tx/0xbdc858278802b205f7ed5b1723d00c0b4f2ccd85c07c87edb4e173d27bc2f8ff
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Menus em cascata (Links, Delay, Pausa, Audios KMS/Senna),
                       Janela de Configuracao de Carteira com validacao Regex,
                       Estatisticas TTF com exportacao PNG e Alerta de Bloco.
--------------------------------------------------------------------------------
```
================================================================================
Próximo Registro:

--------------------------------------------------------------------------------
### [REGISTRO #13 - BASE CONSOLIDADA V2.3.1 - Beta]
- Data do Registro   : 02/12/2026
- Arquivo Empacotado : MinerIsma_v2.3.1.exe
- Hash SHA-256       : <INSERIR_HASH_SHA256_DO_ARQUIVO_EXE>
- Rede / Blockchain  : Ethereum Mainnet
- Hash Transacao (Tx): <INSERIR_TXID_DA_TRANSACAO>
- Link Verificador   : https://etherscan.io/tx/<TXID>)
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : Esta versão integra correções pontuais e agrega implementações da última versão consolidada:

- Restauração das Cotações em Tempo Real (BTC, Dólar e Euro): Corrigida a falha crítica na v2.3.0 que impedia a atualização das cotações no menu principal, além de atualização imediata ao clicar sobre a cotação.
- Selo Criptográfico `WalletSeal` de Segurança e Confiabilidade Permanente Entre Versões: O selo SHA-256 agora utiliza uma chave estrutural permanente com migração automática e silenciosa de configurações criadas nas versões `v2.2.2`, `v2.3.0` e `v2.3.1`, eliminando falsos alertas de segurança.
- Fluxo de Bloqueio e Restauração de Carteira: Refinada a tela *Sua Carteira Bitcoin* durante alertas de alteração externa não autorizada, mantendo o botão **Restaurar Endereço** em destaque e retomando a mineração (inclusive respeitando a agenda do Timer, se ativa) imediatamente após a restauração.
- Confirmação Inteligente na Função Timer: Ao clicar em *Salvar e Aplicar* com a caixa *"Ativar Função Timer..."* desmarcada, o MinerIsma agora exibe uma janela para confirmação de ações.
- Incluído o cabeçalho com o Registro #12 em Blockchain para "MinerIsma_v2.3.0.exe" última versão consolidada anterior diretamente no código.
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
### [REGISTRO #14 - PROXIMO MARCO RELEVANTE (MODELO)]
- Data do Registro   : <DD/MM/AAAA>
- Arquivo Empacotado : MinerIsma_v2.x.x.exe
- Hash SHA-256       : <INSERIR_HASH_SHA256_DO_ARQUIVO_EXE>
- Rede / Blockchain  : Polygon Mainnet (ou Ethereum Mainnet)
- Hash Transacao (Tx): <INSERIR_TXID_DA_TRANSACAO>
- Link Verificador   : https://polygonscan.com/tx/<TXID> (ou etherscan.io/tx/<TXID>)
- Carteira Assinante : 0xF72C0Ee272eEf5c52018dA877ED2EF61c9434015
- Marcos da Versao   : <RESUMO_DAS_IMPLEMENTACOES>
--------------------------------------------------------------------------------

================================================================================
```










