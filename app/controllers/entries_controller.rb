class EntriesController < ApplicationController

  before_action :require_login, only: [:new, :create]

  def new
  end

  def create
    @entry = Entry.new
    @entry["title"] = params["title"]
    @entry["description"] = params["description"]
    @entry["occurred_on"] = params["occurred_on"]
    @entry["place_id"] = params["place_id"]
    @entry["user_id"] = current_user["id"]

    uploaded = params["image"]
    if uploaded.present?
      filename = "#{Time.now.to_i}_#{uploaded.original_filename}"
      File.open(Rails.root.join("public", "uploads", filename), "wb") do |file|
        file.write(uploaded.read)
      end
      @entry["image"] = filename
    end

    @entry.save
    redirect_to "/places/#{@entry["place_id"]}"
  end

end
