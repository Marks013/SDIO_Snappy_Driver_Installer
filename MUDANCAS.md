# Mudanças em relação ao SDIO r898

Base: Snappy Driver Installer Origin, revisão 898.
Modificações feitas em dezembro de 2026.

- Port para MSVC v143 (C++17) e libtorrent 2.0; ponteiros de tema corrigidos para 64 bits.
- Parser de temas aceita arquivos CRLF; flags de 64 bits (FLAG_UPDATESOK etc.) corrigidas.
- mkdir_r (= vs ==), overflow em strcpy, vazamento em AppPathW e conversão de texto sem truncar caracteres.
- Tradução pt-BR completa (tools\SDIO\langs\brazilian.txt) e nomes amigáveis de categorias de driver.
- Tema "SDI Escuro" (tools\SDIO\themes\sdi_escuro.txt + win11dark) e ajustes de layout/espaçamento.
- Compila com 0 avisos no Visual Studio 2022.
- O build.cmd compila a biblioteca de extração 7z a partir de external\SevenZ\build\CPP (Common0.h reconstruído, pois falta na árvore oficial).
- Aviso de reinício só aparece se algum driver instalou com sucesso e pediu reinício.
- Novo: opção 'Excluir os pacotes baixados após a instalação bem-sucedida' (ativada por padrão; desativar grava -keepdownloads em sdio.cfg).
- Download torrent ajustado (mais conexões, fila de disco maior, hash paralelo, todos os trackers/tiers) e choker corrigido.
- Download corrigido: o torrent pausava sozinho no meio (ficava por instantes 'sem nada a baixar' ao marcar os arquivos e um alerta antigo pausava o download já retomado); com isso a instalação seguia sem o pacote e falhava. Prioridades agora são aplicadas de uma vez.
- Exclusão após instalar agora apaga o pacote que realmente foi usado (pasta drivers) e registra a versão em drivers\_installed_packs.txt, para o pacote não voltar como 'atualização disponível' na janela Atualizações.
- Índice torrent salvo é mantido se o download do índice falhar (antes era apagado e a janela Atualizações ficava vazia e sem resposta); 'Iniciar' tenta baixar o índice de novo.
- Cliques com leve tremida do mouse (>2 px) eram tratados como arrastar a janela e ignorados; agora usa a tolerância do Windows.
- Porta do torrent: se o Windows (Hyper-V/WSL) reservar a porta configurada, o app usa outra. Antes ficava sem seeds e sem peers.
- Baixar de novo um pacote já baixado e apagado na mesma sessão funciona (os arquivos são verificados outra vez).
- Pacotes com nomes parecidos (DP_Camera e DP_Camera_SDIO01) não são mais confundidos: um apagava o outro.
- Parar durante o download da instalação para o download na hora. Um driver instalado com sucesso não é mais instalado duas vezes.
- "Só a rede" marca todos os pacotes de rede e os índices. A janela Atualizações usa bem menos CPU.
- O índice salvo só é trocado por um torrent válido.
- Decodificadores RAR do 7-Zip removidos do código (licença com restrição própria; o app usa só 7z).
- Clicar na barra 'Instalando' agora pede confirmação antes de interromper (antes parava na hora).
- O log registra quantos itens entraram na instalação e quem a interrompeu.
- O contador de MB baixados subia e descia: somava blocos ainda não conferidos, descartados quando chegavam corrompidos. Agora mostra só o que já foi conferido.
- O mesmo driver marcado para vários dispositivos é instalado uma só vez (antes repetia a instalação inteira para cada um).
- Pacote de driver incompleto é identificado e não volta a ser marcado por 'Selecionar tudo' (lista em drivers\_broken_drivers.txt).
- Pacote que não foi baixado mostra essa mensagem, em vez de 'erro 0'.
- Aberto a partir de outra pasta, o programa agora acha as configurações ao lado dele (antes abria em inglês, sem tema, e criava pastas onde fosse chamado).
- O primeiro índice online da lista era sempre ignorado, e os drivers dele não eram oferecidos.
- A janela de licença, na primeira abertura, segue o idioma escolhido (o texto da licença continua em inglês).
- O botão de recusar a licença volta a aparecer na primeira abertura.
- Pacote ausente é informado em poucos segundos (antes esperava 100 s; em pasta de rede a espera longa continua).
- 'Selecionar tudo' não marca o Alternative A2DP (Luculent), que é pago com período de teste. Continua podendo ser marcado à mão.

- Driver BattMon: o pacote vem sem um arquivo que o catálogo dele lista. A pasta tools\SDIO\extras traz o WdfCoInstaller01009.dll da Microsoft, copiado para junto do .inf antes de instalar.
- 'Selecionar tudo' não marca o BattMon (Luculent); ele continua podendo ser marcado à mão.
- Links do site do autor original retirados das telas, dos arquivos de idioma e da documentação. Créditos e licença mantidos.
- Versão r900, de 29/12/2026.
- O zip traz os arquivos direto na raiz, sem uma pasta `SDI_Custom` dentro.

**Download, sem correção no programa:** parte das peças chega corrompida de outros usuários da rede torrent (também acontece sem o servidor web). O programa confere, baixa de novo e bloqueia quem enviou, e isso às vezes atrasa o final.
