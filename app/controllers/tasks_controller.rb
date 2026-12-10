class TasksController < ApplicationController
  def index
    @tasks=Task.all
  end
  def show
    @id=params[:id]
    @task=Task.find(@id)
    #i did this weird but i dont careit works
  end


end
