# Robot Framework API Tests — RESTful Booker

[![Robot API](https://github.com/nicolasnobrega77/robot-framework-restful-booker-api-tests/actions/workflows/robot-api.yml/badge.svg)](https://github.com/nicolasnobrega77/robot-framework-restful-booker-api-tests/actions/workflows/robot-api.yml)

## Objetivo

Demonstrar uma arquitetura de automação de API com Robot Framework, Python e RequestsLibrary, cobrindo autenticação, contrato, CRUD, autorização, limpeza e CI.

## Cobertura

- health check e listagem de reservas;
- autenticação válida e inválida;
- criação, consulta, alteração parcial e exclusão;
- integridade dos dados durante o ciclo da reserva;
- rejeição de alteração sem autenticação;
- recurso inexistente;
- setup, teardown, tags e keywords reutilizáveis.

Os cenários documentados estão em [`docs/casos-de-teste.md`](docs/casos-de-teste.md).

## Preparar ambiente

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Executar

```bash
robot --outputdir results tests
robot --include smoke --outputdir results/smoke tests
robot --include negative --outputdir results/negative tests
```

## Arquitetura

- `tests/`: intenção e orquestração;
- `resources/`: keywords reutilizáveis de API;
- `variables/`: ambiente e credenciais públicas do playground;
- `.github/workflows/`: exemplo de integração contínua.

## Decisões técnicas para revisão

- Por que keywords de negócio devem ser legíveis sem esconder assertions essenciais.
- Como tags suportam gates diferentes no pipeline.
- Por que setup/teardown e massa própria melhoram isolamento.
- Como evitar logs com token ou dados sensíveis: RequestsLibrary registra headers por padrão; em projeto real, não publique artefatos sem sanitização.
- Como transformar a suíte em data-driven usando `Test Template` e CSV.

## Exercícios

1. Criar um teste `PUT` de atualização completa.
2. Transformar os negativos em `Test Template` com dados inválidos.
3. Adicionar uma biblioteca Python pequena para validar schema JSON.
4. Separar smoke e regressão em jobs paralelos.
5. Criar uma política de quarentena para flaky tests sem usar retry indiscriminado.

## API utilizada

[RESTful Booker](https://restful-booker.herokuapp.com/) é uma API pública destinada ao aprendizado de testes. O serviço é compartilhado, contém defeitos intencionais e reinicia seus dados periodicamente.

## Autor

[Nicolas Silva da Nobrega](https://github.com/nicolasnobrega77)
