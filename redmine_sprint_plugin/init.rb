require 'redmine'

Redmine::Plugin.register :redmine_sprint_plugin do
  name 'Redmine Sprint Plugin'
  author 'Seu Nome'
  description 'Plugin para gerenciamento de sprints com quadro estilo Trello.'
  version '0.1.0'
  url 'https://example.com'

  project_module :sprint_plugin do
    permission :view_sprints, { sprint: [:index, :show, :board] }
    permission :manage_sprints, { sprint: [:new, :create, :edit, :update, :destroy, :add_issue, :remove_issue] }, require: :member
  end

  menu :project_menu, :sprints, { controller: 'sprint', action: 'index' }, caption: 'Sprints', after: :activity, param: :project_id
end
