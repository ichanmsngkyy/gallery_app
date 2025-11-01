class StaticPagesController < ApplicationController
  def show
    if params[:collection_id].present?
      client = Pexels::Client.new(ENV["PEXELS_API_KEY"])
      @photos = client.collections[params[:collection_id]].media

      # Debug output
      Rails.logger.debug "Photos fetched: #{@photos.inspect}"
      puts "Number of photos: #{@photos&.length}"
    end
  rescue => e
    flash.now[:error] = "Error fetching photos: #{e.message}"
    @photos = []
  end
end
