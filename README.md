# Redmine Sprint Plugin

A lightweight Sprint and Kanban board plugin for **Redmine 6.1**.

## Features
- Create Sprints inside each project  
- Add or remove issues from a Sprint  
- Kanban/Trello-style board with columns: **To Do**, **Doing**, **Done**  
- Dashboard showing sprint progress  
- Fully integrated into Redmine’s UI and permissions  
- Compatible with Ruby 3 and Rails 7 (used in Redmine 6.1)

## Installation
```bash
cd /opt/redmine/plugins
unzip redmine_sprint_plugin.zip
bundle install
rake redmine:plugins:migrate RAILS_ENV=production
systemctl restart redmine
```

## Uninstall
```bash
rake redmine:plugins:migrate NAME=redmine_sprint_plugin VERSION=0 RAILS_ENV=production
rm -rf redmine_sprint_plugin
```

## Requirements
- Redmine 6.1  
- Ruby 3.x  
- Rails 7.x  

## License
MIT License
