# mobile-feature

Agente Copilot para features iOS/Android. Detecta a plataforma do repo e usa as skills correspondentes.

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
- `skills/` iOS: swiftui-patterns, swift-concurrency-6-2, swift-protocol-di-testing, swift-actor-persistence
- `skills/` Android: android-clean-architecture, kotlin-patterns, kotlin-coroutines-flows, kotlin-testing
- `skills/` memória do projeto (ambas): context-and-decisions, architecture-decision-records

## Créditos

Skills originadas de everything-claude-code (ECC), licença MIT. Ver `skills/LICENSE-ECC`.
