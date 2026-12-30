<p align="center"><img src="desktop/icon.png" width="84" alt="Símbolo do ODISSEU"></p>

# ODISSEU

Assistente pessoal em português do Brasil com aplicativo para Windows e uma versão web independente. No Windows, o ODISSEU combina conversas com memória local, comandos de voz e um widget que permanece disponível enquanto a janela principal está minimizada.

![Janela do ODISSEU no Windows com o perfil de demonstração](docs/odisseu.png)

## Recursos do Windows

- **Conversa e memória** — Qwen 3.5 9B via Ollama, histórico protegido pelo Windows, leitura de documentos e pesquisa na internet.
- **Voz** — ditado local com Whisper Large v3 Turbo e narração com Piper. O envio automático aguarda três segundos de silêncio.
- **Checklist** — o comando “Odisseu, checklist” abre o diagnóstico do sistema e acompanha a verificação do Microsoft Defender. O painel e o widget compartilham o indicador de atividade.
- **Criação** — imagens, editor de posts e banners, e geração de vídeos com narração.

## Estrutura do projeto

| Caminho | Conteúdo |
| --- | --- |
| [desktop](desktop/) | Aplicativo Electron, interface, widget, recursos e testes |
| [desktop/ajustes.json](desktop/ajustes.json) | Modelo local, parâmetros da voz e intervalos de atualização |
| [web](web/) | Código da versão para celular, com processamento e armazenamento próprios |
| [manutencao](manutencao/) | Conferência, atualização e restauração de uma instalação existente |

## Executar os testes

Com Git, Node.js e npm disponíveis, abra um terminal na raiz do repositório. A versão de desenvolvimento foi testada com Node.js 26.15.1 no Windows.

```powershell
cd desktop
npm ci
npm test
```

Em um PC com o ODISSEU já instalado, o atalho `1-Testar.cmd` na raiz também pode usar as dependências dessa instalação. Os testes de voz e antivírus utilizam cenários controlados.

## Manutenção

A sequência de atalhos para Windows é `1-Testar.cmd`, `2-Conferir.cmd` e `3-Aplicar.cmd`. Feche o aplicativo antes de aplicar mudanças. Para voltar à instalação anterior, use `4-Desfazer.cmd`.

Este repositório contém os fontes e os recursos da interface. A execução completa no Windows depende do Electron, do Ollama, dos modelos de IA e dos componentes nativos de áudio, imagem e vídeo instalados separadamente. Os atalhos de atualização pressupõem uma instalação compatível. A versão web tem um ciclo de publicação independente.

Consulte o [manual de manutenção](LEIA-ME.md), o [guia técnico](manutencao/GUIA.md) e o [manual de uso](desktop/LEIA-ME.md).

## Privacidade

O aplicativo mantém conversas e preferências fora da pasta de código. O ditado do Windows usa o Whisper local. Recursos online, como pesquisa e previsão do tempo, fazem requisições externas. Antes de compartilhar uma personalização, revise os valores padrão do perfil, a cidade do clima e o endereço da versão web.

## Versão pública

Este código usa um perfil fictício e Brasília como cidade de demonstração. Para ligar o botão de acesso pelo celular ao seu próprio site, publique a pasta web e defina a variável de ambiente `ODISSEU_WEB_URL` com o endereço HTTPS antes de abrir o aplicativo. O QR Code pessoal fica fora deste repositório. Os testes usam dados fictícios e as rotinas de manutenção destinam-se a instalações compatíveis.
