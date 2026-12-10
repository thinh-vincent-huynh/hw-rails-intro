class MoviesController < ApplicationController
  before_action :set_movie, only: %i[ show edit update destroy ]

  # GET /movies or /movies.json
  def index
    @all_ratings = Movie.all_ratings
    # filter needed?
    if params[:ratings].present?
      checked = params[:ratings].keys.map(&:upcase)
      session[:ratings] = @all_ratings & checked
    # reset filters
    elsif params[:commit] == "Refresh"
      session.delete(:ratings)
    end
    @ratings_to_show = session[:ratings].presence || @all_ratings
    @ratings_for_links = @ratings_to_show.to_h { |rating| [rating, '1'] }
    # filter movies
    if @ratings_to_show == @all_ratings
      @movies = Movie.all
    else
      @movies = Movie.with_ratings(@ratings_to_show)
    end

    @sort_by = params[:sort_by].presence || session[:sort_by]
    # sort movies
    if @sort_by == "title"
      @movies = @movies.order(:title)
    elsif @sort_by == 'release_date'
      @movies = @movies.order(:release_date)
    else
      @sort_by = nil
    end
    session[:sort_by] = @sort_by

  end

  # GET /movies/1 or /movies/1.json
  def show
  end

  # GET /movies/new
  def new
    @movie = Movie.new
  end

  # GET /movies/1/edit
  def edit
  end

  # POST /movies or /movies.json
  def create
    @movie = Movie.new(movie_params)

    respond_to do |format|
      if @movie.save
        format.html { redirect_to @movie, notice: "Movie was successfully created." }
        format.json { render :show, status: :created, location: @movie }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @movie.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /movies/1 or /movies/1.json
  def update
    respond_to do |format|
      if @movie.update(movie_params)
        format.html { redirect_to @movie, notice: "Movie was successfully updated." }
        format.json { render :show, status: :ok, location: @movie }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @movie.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /movies/1 or /movies/1.json
  def destroy
    @movie.destroy!

    respond_to do |format|
      format.html { redirect_to movies_path, status: :see_other, notice: "Movie was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_movie
      @movie = Movie.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def movie_params
      params.require(:movie).permit(:title, :rating, :description, :release_date)
    end
end
