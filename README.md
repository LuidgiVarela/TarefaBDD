# RottenPotatoes

## Identificação

Nome: Luidgi Varela Carneiro

Matrícula: 231011669

Repositório: https://github.com/LuidgiVarela/rottenpotatoes-rails-unb

## Descrição

Aplicação Ruby on Rails com CRUD completo de filmes, seguindo MVC, ActiveRecord
e rotas RESTful.

## Requisitos

- Ruby 3.2.0
- Rails 8.1.3
- SQLite

## Como rodar

```bash
bundle install
bin/rails db:migrate
bin/rails server
```

Acesse:

```text
http://localhost:3000/movies
```

## Funcionalidades

- Criar, listar, visualizar, editar e remover filmes.
- Ordenar a listagem por título com `?sort=title`.
- Ordenar a listagem por data de lançamento com `?sort=release_date`.
- Destacar visualmente a coluna usada na ordenação.

## Testes

```bash
bin/rails test
```
