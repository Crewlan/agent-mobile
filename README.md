# mobile-feature

<p align="center">
  <img src="assets/fabin.png" alt="Fabin sorrindo e fazendo um sinal de positivo" width="240">
</p>

**Fabin** é o apelido do `mobile-feature`, agente do Copilot para desenvolvimento iOS e Android. Ele identifica a plataforma do projeto e usa as skills correspondentes.

Tudo isso enquanto você pode ir para a praia relaxar enquanto ele trabalha no seu lugar!

## Fluxo

O agente lê o projeto a cada nova sessão. Antes de implementar cada tarefa, pergunta se deve usar o prompt atual ou aguardar a tarefa do Jira. Mesmo com um prompt completo, espera sua confirmação. Se você escolher Jira, anexe ou cole a tarefa. As instruções são em inglês, mas o agente conversa no seu idioma.

Após a confirmação, o agente usa `mobile-impact-analysis` para identificar os fluxos afetados e selecionar testes de regressão antes de editar. As demais skills são carregadas conforme a plataforma e a tarefa.

Na mesma sessão, o agente revisa o contexto após 24 horas ou 20 alterações próprias, o que ocorrer primeiro. Cada arquivo alterado por operação conta uma vez. O controle usa o contexto da sessão, sem agendamento em segundo plano. Se a sessão estiver ociosa, a revisão ocorre na próxima interação.

## Instalação

Pré-requisito: Git instalado.

### macOS / Linux (Terminal)

```bash
git clone https://github.com/Crewlan/agent-mobile.git
cd agent-mobile
chmod +x install.sh
./install.sh
```

### Windows (CMD)

```bat
git clone https://github.com/Crewlan/agent-mobile.git
cd agent-mobile
install.bat
```

Reinicie o Copilot após instalar.

## Atualizar

macOS / Linux:

```bash
cd agent-mobile
git pull
./install.sh
```

Windows (CMD):

```bat
cd agent-mobile
git pull
install.bat
```

## Destino da instalação

- macOS / Linux: `~/.copilot/agents` e `~/.copilot/skills`
- Windows: `%USERPROFILE%\.copilot\agents` e `%USERPROFILE%\.copilot\skills`
- Para outro destino, defina a variável `COPILOT_HOME` antes de executar.

## Conteúdo

- `agents/mobile-feature.agent.md`
- `skills/` iOS e Android: mobile-impact-analysis, mobile-memory-management, mobile-api-compatibility, mobile-performance
- `skills/` iOS: uikit-patterns, swiftui-patterns, swift-concurrency-6-2, swift-protocol-di-testing, swift-actor-persistence
- `skills/` Android: android-clean-architecture, kotlin-patterns, kotlin-coroutines-flows, kotlin-testing
- `skills/` memória do projeto (ambas): context-and-decisions, architecture-decision-records

## Créditos

As skills `mobile-*` e `uikit-patterns` foram criadas para este agente. As demais vieram de everything-claude-code (ECC), licença MIT. Ver `skills/LICENSE-ECC`.
