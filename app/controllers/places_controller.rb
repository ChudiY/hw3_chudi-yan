class PlacesController < ApplicationController

  # GET /places
  def index
    @list_of_places = Place.all
  end

  # GET /places/:id —— 显示某一个地点的详情 + 它的 entries
  def show
    @the_place = Place.find_by({ "id" => params["id"] })
    @list_of_entries = Entry.where({ "place_id" => params["id"] })
  end

  # GET /places/new
  def new
    render :template => "places/new"
  end

  # POST /places
  def create
    @a_new_place = Place.new
    @a_new_place["name"] = params["name"]
    @a_new_place.save

    redirect_to "/places"
  end

end