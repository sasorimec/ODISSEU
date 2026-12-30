# Manutenção do ODISSEU

Use **Documentos → Codex → ODISSEU** como pasta principal. O aplicativo do Windows fica em `desktop`. Edite os arquivos nessa pasta e mantenha os nomes das pastas. A instalação recebe uma cópia verificada.

## Como fazer uma alteração

1. Para mudar a voz ou os intervalos de atualização, abra [desktop/ajustes.json](desktop/ajustes.json) no Bloco de Notas ou no VS Code. Salve em UTF-8. No JSON, use aspas duplas e ponto nos números decimais.
2. Abra **1-Testar.cmd**. Se algum teste falhar, veja o arquivo indicado no terminal. A instalação permanece intacta.
3. Abra **2-Conferir.cmd**. A lista mostra quais arquivos serão incluídos, atualizados ou arquivados. Uma edição em ajustes.json deve alterar só esse arquivo.
4. Termine as tarefas em andamento e feche a janela principal do ODISSEU. Aguarde alguns segundos e abra **3-Aplicar.cmd**. Ele repete os testes, guarda uma cópia de segurança, aplica as diferenças e verifica o conteúdo gravado. Depois, abra o ODISSEU normalmente.

Para voltar uma atualização, feche o ODISSEU e use **4-Desfazer.cmd**. A restauração troca os arquivos instalados. Suas edições em `desktop` continuam disponíveis para correção. Antes de aplicar novamente, confira o que mudou. Cada uso de Desfazer volta mais uma versão, enquanto houver histórico.

Para ajustar somente o volume do checklist, use **Configurações → Diagnóstico do sistema → Efeitos sonoros** dentro do aplicativo. Esse ajuste tem efeito imediato.

## Ajustes que você pode editar

| Campo em ajustes.json | Valor atual | Efeito |
| --- | --- | --- |
| `ia.modelo` | `qwen3.5:9b` | Identificador no Ollama local. A troca exige o modelo já instalado. |
| `ia.rotulo` | Qwen 3.5 9B | Nome exibido nas configurações e no checklist. Atualize junto com o identificador. |
| `voz.escalaDuracao` | 1.04 | Duração da fala do Piper. Um número maior deixa a fala mais lenta. Aceita de 0.5 a 2. |
| `voz.variacao` | 0.45 | Variação da voz entre 0 e 1. |
| `voz.variacaoRitmo` | 0.30 | Variação do ritmo entre 0 e 1. |
| `intervalosMs.desempenho` | 1600 | Atualização de CPU, RAM e disco, de 500 a 60000 ms. |
| `intervalosMs.servicos` | 18000 | Consulta dos serviços, de 5000 a 3600000 ms. |
| `intervalosMs.clima` | 900000 | Atualização do clima, de 60000 a 86400000 ms. |

Uma alteração simples para testar o fluxo é trocar `1600` por `3000` em `intervalosMs.desempenho`. O painel passará a atualizar os indicadores a cada três segundos. A validação rejeita campos desconhecidos, valores fora dos limites e JSON malformado.

## Onde fica cada função

Todos os caminhos desta tabela são relativos à pasta `desktop`.

| Quero alterar | Arquivos principais |
| --- | --- |
| Texto, posição dos controles e cores | [index.html](desktop/index.html) e [frontend/style.css](desktop/frontend/style.css) |
| Partículas e animações | [frontend/organic-engine](desktop/frontend/organic-engine) |
| Mensagens, histórico visível e botão de envio | [frontend/chat.js](desktop/frontend/chat.js) e [frontend/controles.js](desktop/frontend/controles.js) |
| IA, buscas e instruções de personalidade | [brain.cjs](desktop/brain.cjs) |
| Identidade e lembranças anteriores | [assistente/profile.js](desktop/assistente/profile.js) e [assistente/recall.js](desktop/assistente/recall.js) |
| Microfone, transcrição e pausa | [voz/ditado.js](desktop/voz/ditado.js), [voz/silence.js](desktop/voz/silence.js) e [voz/dictation-main.cjs](desktop/voz/dictation-main.cjs) |
| Fala, sincronização e volume de saída | [voz/narracao.cjs](desktop/voz/narracao.cjs), [voz/reproducao.js](desktop/voz/reproducao.js) e [voz/speech-wave.cjs](desktop/voz/speech-wave.cjs) |
| Widget e palavra de ativação | [widget.html](desktop/widget.html), [widget/widget.js](desktop/widget/widget.js), [widget/wake.js](desktop/widget/wake.js) e [widget/widget.css](desktop/widget/widget.css) |
| Itens e painel do checklist | [diagnostico/diagnostic.cjs](desktop/diagnostico/diagnostic.cjs) e [diagnostico/diagnostic.js](desktop/diagnostico/diagnostic.js) |
| Antivírus, som grave e barra azul | [diagnostico/defender.cjs](desktop/diagnostico/defender.cjs), [diagnostico/check-audio.js](desktop/diagnostico/check-audio.js) e [diagnostico/scan-rail.css](desktop/diagnostico/scan-rail.css) |
| Gravação original e sons do checklist | [assets/audio/sfx](desktop/assets/audio/sfx) e [guia de diagnóstico](desktop/documentation/DIAGNOSTICO.md) |
| Imagens, banners e vídeos | [midia](desktop/midia), em especial `art.cjs`, `layout.js`, `editor.js` e `video.cjs` |
| Inicialização, clima e desempenho | [sistema/login.cjs](desktop/sistema/login.cjs) e [sistema/monitor.cjs](desktop/sistema/monitor.cjs) |
| Janelas, comandos e persistência das conversas | [main.cjs](desktop/main.cjs) e [preload.cjs](desktop/preload.cjs) |

## Cuidados com a instalação

- O código em `desktop` é a fonte do Windows. A pasta `web` preserva o código da versão para celular. Os quatro comandos atuam somente na versão do Windows. Publicar o site é uma operação separada.
- Os modelos de IA, o Electron, as bibliotecas nativas, os dados pessoais e a instalação do Ollama ficam fora deste pacote de código. A atualização preserva o perfil, as conversas, as preferências e os arquivos de mídia. O backup do código não cobre suas conversas.
- Os arquivos instalados ficam em `%LOCALAPPDATA%\Programs\ODISSEU\resources\app`. Se encontrar uma edição manual nessa pasta, o atualizador para e informa o arquivo. Compare a diferença com a fonte antes de continuar.
- As cópias de segurança ficam em `%LOCALAPPDATA%\ODISSEU-Manutencao`. Preserve o arquivo `estado.json` e as pastas com data e hora. A primeira restauração pode voltar à estrutura anterior à reorganização.
- Para tarefas de desenvolvimento e solução de problemas, veja o [guia técnico](manutencao/GUIA.md). Para conhecer as funções, veja o [manual do aplicativo](desktop/LEIA-ME.md).

