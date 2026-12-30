# SDIO Custom: instalador de drivers para Windows em português (não oficial)

Versão modificada e **não oficial** do Snappy Driver Installer Origin (SDIO) r898, um programa portátil para Windows que encontra, baixa e instala drivers. Esta versão traz tradução para o português do Brasil, tema escuro e correções.

**[⬇ Baixar a versão mais recente](https://github.com/Marks013/SDIO_Snappy_Driver_Installer/releases/latest)** (Windows de 64 bits)

![Tela principal do SDIO Custom em português, com o tema SDI Escuro](docs/img/tela-principal.png)

<details>
<summary>Ver a janela de atualizações</summary>

![Janela Atualizar, com a lista de pacotes de drivers](docs/img/atualizacoes.png)

</details>

O SDIO é de **Glenn Delahoy** e deriva do Snappy Driver Installer, de **BadPointer**. Este projeto não é mantido nem apoiado pelos autores originais. Problemas desta versão devem ser relatados aqui, não a eles.

*Unofficial modified build of Snappy Driver Installer Origin r898, with bug fixes, a full Brazilian Portuguese translation and a dark theme. Not affiliated with or endorsed by the original authors.*

## Baixar e usar

1. Na página da [versão mais recente](https://github.com/Marks013/SDIO_Snappy_Driver_Installer/releases/latest), baixe o arquivo `SDI_Custom_r….zip`.
2. Clique com o botão direito no arquivo e use **Extrair tudo**.
3. Abra `SDI_x64R.exe`. Ele pede permissão de administrador, necessária para instalar drivers.
4. Use o botão **Atualizações** para baixar os índices e os pacotes de drivers.

Requer Windows de 64 bits. O executável não tem assinatura digital, então o Windows SmartScreen pode mostrar um aviso.

Os drivers não vêm no pacote. Eles são baixados pela rede torrent do SDIO original.

### Conferir o arquivo baixado

No PowerShell, na pasta do download, execute o comando abaixo e compare o resultado com o SHA-256 que aparece na página da release:

```powershell
Get-FileHash .\SDI_Custom_r*.zip -Algorithm SHA256
```

## Perguntas frequentes

**É o SDIO oficial?** Não. É uma modificação independente, com o código aberto neste repositório.

**Posso usar depois sem internet?** Para guardar os pacotes baixados, desative a opção de excluir os pacotes após a instalação, que vem ligada.

**Encontrei um problema.** Abra uma [issue](https://github.com/Marks013/SDIO_Snappy_Driver_Installer/issues).

## O que mudou

- Correções no download, na instalação e na seleção de pacotes
- Tradução completa para o português do Brasil
- Tema escuro "SDI Escuro"
- Opção para apagar os pacotes baixados depois de instalar (ligada por padrão)
- Compilação com Visual Studio 2022 e libtorrent 2.0

A lista completa está em [MUDANCAS.md](MUDANCAS.md).

**Estado dos testes:** os downloads foram testados de verdade, e a instalação pela internet foi confirmada com um driver de monitor. Os demais testes de instalação foram em modo de simulação. Crie um ponto de restauração antes de instalar drivers.

## Compilar

Requer Visual Studio 2022 (ou Build Tools) com "Desenvolvimento para desktop com C++".

As dependências não estão no repositório. Coloque-as nestas pastas:

| Pasta | Conteúdo |
|---|---|
| `deps\ext\boost` | Boost 1.91 (cabeçalhos) |
| `deps\ext\libtorrent\include` | libtorrent 2.0.16 (cabeçalhos) |
| `deps\ext\libwebp\src` | libwebp (cabeçalhos) |
| `deps\lib\Release_x64` | `torrent-rasterbar.lib` e `libwebp.lib`, estáticas, x64, `/MT` |

Depois execute `build.cmd`. O resultado é `SDI_x64R.exe`.

## Contribuir

Contribuições são bem-vindas. Abra uma *issue* para relatar um problema ou sugerir algo, ou envie um *pull request*. Veja [CONTRIBUTING.md](CONTRIBUTING.md).

## Licença

[GNU GPL v3](LICENSE), a mesma do projeto original. O programa é fornecido **sem garantia**.

Componentes de terceiros: 7-Zip (LGPL), libtorrent (BSD), libwebp (BSD) e Boost (Boost Software License). O `WdfCoInstaller01009.dll`, incluído no zip, é da Microsoft, segue os termos do Windows Driver Kit e não é coberto pela GPL.
