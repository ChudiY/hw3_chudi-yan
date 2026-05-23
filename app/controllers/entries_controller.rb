class EntriesController < ApplicationController

  # GET /entries/new?place_id=1
  def new
    render :template => "entries/new"
  end

  # POST /entries
  def create
    @a_new_entry = Entry.new
    @a_new_entry["title"] = params["title"]
    @a_new_entry["description"] = params["description"]
    @a_new_entry["occurred_on"] = params["occurred_on"]
    @a_new_entry["place_id"] = params["place_id"]
    @a_new_entry.save

    redirect_to "/places/#{@a_new_entry["place_id"]}"
  end

end