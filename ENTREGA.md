# Entrega BDD - RottenPotatoes

## Cenarios implementados

- Sad path da busca TMDb: tentativa de buscar um filme inexistente e exibicao da mensagem de erro.
- Cenario imperativo: adicionar `Zorro` e `Apocalypse Now` pela interface e ordenar pela coluna `Movie Title`.
- Cenario declarativo: criar filmes diretamente no banco de teste e validar a ordem alfabetica na listagem.
- O PDF tambem solicita um video de ate 5 minutos demonstrando a execucao e explicando os step definitions.

## Como rodar

```bash
bundle install
rails db:migrate
rails db:test:prepare
cucumber
```

Tambem e possivel usar `bin/rails` no lugar de `rails`, se preferir os binstubs do projeto.

## Validacao realizada

- `bundle install`: executado com sucesso.
- `rails db:migrate`: executado com sucesso.
- `rails db:test:prepare`: executado com sucesso.
- `cucumber`: 3 cenarios, 24 steps, todos passando.
- `rails test`: 10 testes, 21 assertions, todos passando.

## Adaptacoes

- A busca TMDb foi simulada, conforme permitido no enunciado, implementando apenas o sad path.
- A interface usa os textos esperados pelos cenarios BDD: `Add new movie`, `Movie Title`, `Title`, `Rating` e `Save Changes`.
- O cadastro de filme redireciona para a home/listagem para refletir o fluxo pedido pela atividade.
