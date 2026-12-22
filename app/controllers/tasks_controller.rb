class TasksController < ApplicationController
  def index
    @tasks=Task.all
  end
  def show
    @id=params[:id]
    @task=Task.find(@id)
    #i did this weird but i dont careit works
  end

  def new
    @task = Task.new
  end

  def create
    Task.create(title: params[:task][:title], description: params[:task][:description])

    redirect_to tasks_path
  end
end
