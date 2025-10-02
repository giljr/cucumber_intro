class DaysController < ApplicationController
  def index
    @today = params[:day] || Date.today.strftime("%A")
    @message = FridayChecker.check(@today)
  end
end
