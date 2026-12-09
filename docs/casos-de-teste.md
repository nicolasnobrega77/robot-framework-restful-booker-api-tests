# Casos de teste automatizados

## Escopo

Suíte de smoke e regressão da API pública RESTful Booker implementada com Robot Framework e RequestsLibrary. A arquitetura separa casos, keywords, variáveis, massa e relatórios.

| ID | Caso de teste | Tags | Prioridade | Arquivo |
| --- | --- | --- | --- | --- |
| CT-001 | Validar disponibilidade pelo `GET /ping` | `smoke`, `api` | Crítica | `01_smoke_auth.robot` |
| CT-002 | Validar listagem de identificadores pelo `GET /booking` | `smoke`, `contract`, `api` | Alta | `01_smoke_auth.robot` |
| CT-003 | Validar geração de token com credenciais válidas | `smoke`, `auth`, `api` | Crítica | `01_smoke_auth.robot` |
| CT-004 | Validar rejeição lógica de credenciais inválidas | `negative`, `auth`, `api` | Crítica | `01_smoke_auth.robot` |
| CT-005 | Validar integridade no ciclo completo da reserva | `regression`, `crud`, `api` | Crítica | `02_booking_lifecycle.robot` |
| CT-006 | Validar rejeição de alteração sem autenticação | `negative`, `security`, `api` | Crítica | `02_booking_lifecycle.robot` |
| CT-007 | Validar resposta para reserva inexistente | `negative`, `api` | Alta | `02_booking_lifecycle.robot` |

## Resultados esperados

### CT-001 — Health check

O `GET /ping` retorna HTTP `201`, e a duração individual fica abaixo do teto didático de cinco segundos.

### CT-002 — Listagem

O `GET /booking` retorna HTTP `200`, uma lista JSON e, quando existirem registros, um `bookingid` em cada item inspecionado.

### CT-003 — Autenticação válida

O `POST /auth` com as credenciais públicas do playground retorna token textual não vazio.

### CT-004 — Autenticação inválida

O `POST /auth` não retorna token e informa `Bad credentials`.

### CT-005 — Ciclo completo

A reserva é criada com ID próprio, consultada sem perda de dados, alterada parcialmente com token, excluída e deixa de ser localizada. O teardown tenta remover a massa se ocorrer falha intermediária.

### CT-006 — Autorização

Uma tentativa de `PATCH` sem token retorna HTTP `403`.

### CT-007 — Recurso inexistente

A consulta de um identificador inexistente retorna HTTP `404`.

## Riscos residuais

- indisponibilidade e reinicialização periódica da API compartilhada;
- comportamento intencionalmente defeituoso do playground;
- resultados HTML contêm detalhes técnicos e devem ser revisados antes de publicação;
- credenciais reais nunca devem ser armazenadas em arquivos de variáveis.

