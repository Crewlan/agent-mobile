# mobile-feature

Agente Copilot para features iOS/Android. Detecta a plataforma do repo e usa as skills correspondentes.

## Instalação

```bash
git clone https://github.com/Crewlan/agent-mobile.git
cd agent-mobile
./install.sh
```

Reinicie o Copilot. Atualizar: `git pull && ./install.sh`.

## Conteúdo

- `agents/mobile-feature.agent.md`
- `skills/` iOS: swiftui-patterns, swift-concurrency-6-2, swift-protocol-di-testing, swift-actor-persistence
- `skills/` Android: android-clean-architecture, kotlin-patterns, kotlin-coroutines-flows, kotlin-testing

Instala em `~/.copilot/agents` e `~/.copilot/skills`.

## Créditos

Skills originadas de everything-claude-code (ECC), licença MIT. Ver `skills/LICENSE-ECC`.
