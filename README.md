# RottenPotatoes - BDD

## Identificacao

Nome: Luidgi Varela Carneiro

Matricula: 231011669

Repositorio: https://github.com/LuidgiVarela/TarefaBDD

Video de apresentacao: https://www.youtube.com/watch?v=5XpHL8_hFIA

## Descricao

Aplicacao Ruby on Rails desenvolvida para a atividade de BDD da disciplina de
Engenharia de Software. O projeto implementa uma versao simples do
RottenPotatoes, com cadastro de filmes, listagem, ordenacao e um fluxo simulado
de busca no TMDb.

O foco da entrega e demonstrar o uso de BDD com Cucumber, conectando cenarios
escritos em linguagem natural com testes automatizados executados sobre a
aplicacao Rails.

## Requisitos

- Ruby 3.2.0
- Rails 8.1.3
- SQLite
- Bundler

## Como instalar

Na pasta do projeto, instale as dependencias:

```bash
bundle install
```

Prepare o banco de desenvolvimento:

```bash
bin/rails db:migrate
```

Prepare o banco de teste:

```bash
bin/rails db:test:prepare
```

## Como rodar a aplicacao

Suba o servidor Rails:

```bash
bin/rails server
```

Acesse no navegador:

```text
http://localhost:3000/movies
```

## Funcionalidades

- Criar, listar, visualizar, editar e remover filmes.
- Ordenar a listagem por titulo.
- Ordenar a listagem por data de lancamento.
- Destacar visualmente a coluna usada na ordenacao.
- Exibir busca TMDb na pagina inicial.
- Simular o sad path da busca TMDb, exibindo mensagem quando o filme nao e encontrado.

## Testes Rails

Para rodar os testes automatizados tradicionais do Rails:

```bash
bin/rails test
```

Esses testes validam comportamento de model e controller.

## Testes BDD com Cucumber

Para rodar os cenarios BDD:

```bash
bundle exec cucumber
```

Os cenarios estao em:

```text
features/
```

Os step definitions estao em:

```text
features/step_definitions/movie_steps.rb
```

## Cenarios BDD implementados

- Sad path da busca TMDb: o usuario busca um filme inexistente e a aplicacao exibe mensagem de erro.
- Cenario imperativo: o usuario adiciona `Zorro` e `Apocalypse Now` pela interface e ordena a lista por `Movie Title`.
- Cenario declarativo: os filmes sao criados diretamente no banco de teste e a listagem e validada em ordem alfabetica.

## Comandos principais para validacao

```bash
bundle install
bin/rails db:migrate
bin/rails db:test:prepare
bin/rails test
bundle exec cucumber
```

## Observacoes da entrega

- A busca TMDb foi simulada, implementando o caminho de erro pedido no cenario BDD.
- A interface usa os textos esperados pelos cenarios, como `Add new movie`, `Movie Title`, `Title`, `Rating` e `Save Changes`.
- Apos criar um filme, a aplicacao redireciona para a listagem principal para refletir o fluxo testado pelo Cucumber.
