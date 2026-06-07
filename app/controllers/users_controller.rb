class UsersController < ApplicationController
  def new
  end

  def create
    @user = User.new
    @user.username = params["username"]
    @user.email = params["email"]
    @user.password = params["password"]

    if @user.save
      session["user_id"] = @user["id"]
      redirect_to "/"
    else
      flash["notice"] = "Could not create account: #{@user.errors.full_messages.join(", ")}"
      redirect_to "/users/new"
    end
  end
end
