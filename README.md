# RottenPotatoes

## Identificacao

Nome: Luidgi Varela Carneiro

Matricula: 231011669

Repositorio: https://github.com/LuidgiVarela/rottenpotatoes-rails-unb

## Descricao

Aplicacao Ruby on Rails com CRUD completo de filmes, seguindo MVC, ActiveRecord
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
- Ordenar a listagem por `Title` com `?sort=title`.
- Ordenar a listagem por `Release Date` com `?sort=release_date`.
- Destacar visualmente a coluna usada na ordenacao.

## Testes

```bash
bin/rails test
```
