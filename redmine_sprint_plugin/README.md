# redmine_sprint_plugin
Plugin de Sprint para Redmine 6.1 (esqueleto)

## O que faz
- Criar e gerenciar Sprints por projeto
- Adicionar/remover issues em uma sprint
- Quadro estilo Trello (To Do / Doing / Done)

## Instalação (básica)
1. Copie esta pasta para `REDMINE_ROOT/plugins/`
2. No root do Redmine:
   ```
   bundle install --without development test
   RAILS_ENV=production bundle exec rake redmine:plugins:migrate NAME=redmine_sprint_plugin
   ```
3. Reinicie o servidor Redmine (Passenger / Puma / etc.)

## Observações
- Ajuste nomes de status das issues conforme seus status no Redmine (ex.: 'New', 'In Progress', 'Closed')
- Este é um esqueleto — recomendo adicionar autenticação extra, testes e drag-and-drop para o quadro.
