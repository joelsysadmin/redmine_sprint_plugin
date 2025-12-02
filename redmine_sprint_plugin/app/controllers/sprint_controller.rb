class SprintController < ApplicationController
  before_action :find_project
  before_action :authorize

  def index
    @sprints = @project.sprints
  end

  def show
    @sprint = Sprint.find(params[:id])
    @issues = @sprint.issues
  end

  def board
    @sprint = Sprint.find(params[:id])
    new_status = IssueStatus.find_by(name: 'New') || IssueStatus.first
    in_progress_status = IssueStatus.find_by(name: 'In Progress') || new_status
    closed_status = IssueStatus.find_by(name: 'Closed') || new_status

    @todo = @sprint.issues.where(status_id: new_status.id)
    @doing = @sprint.issues.where(status_id: in_progress_status.id)
    @done = @sprint.issues.where(status_id: closed_status.id)
  end

  def new
    @sprint = Sprint.new
  end

  def create
    @sprint = Sprint.new(sprint_params)
    @sprint.project = @project
    if @sprint.save
      redirect_to project_sprints_path(@project)
    else
      render :new
    end
  end

  def add_issue
    @sprint = Sprint.find(params[:id])
    issue = Issue.find(params[:issue_id])
    @sprint.issues << issue unless @sprint.issues.include?(issue)
    redirect_to project_sprint_path(@project, @sprint)
  end

  def remove_issue
    @sprint = Sprint.find(params[:id])
    issue = Issue.find(params[:issue_id])
    @sprint.issues.delete(issue)
    redirect_to project_sprint_path(@project, @sprint)
  end

  private

  def find_project
    @project = Project.find(params[:project_id])
  end

  def sprint_params
    params.require(:sprint).permit(:name, :start_date, :end_date)
  end
end
