class MoviesController < ApplicationController
  before_action :set_movie, only: %i[ show edit update destroy ]

  # GET /movies or /movies.json
  def index
    @sort = params[:sort]

    @movies =
      case @sort
      when "title"
        Movie.order(:title)
      when "release_date"
        Movie.order(:release_date)
      else
        Movie.all
      end

    render :index
  end

  # POST /movies/search_tmdb
  def search_tmdb
    search_terms = params[:search_terms].to_s.strip

    redirect_to root_path, alert: "'#{search_terms}' was not found in TMDb."
  end

  # GET /movies/1 or /movies/1.json
  def show
    render :show
  end

  # GET /movies/new
  def new
    @movie = Movie.new

    render :new
  end

  # GET /movies/1/edit
  def edit
    render :edit
  end

  # POST /movies or /movies.json
  def create
    @movie = Movie.new(movie_params)

    respond_to do |format|
      if @movie.save
        format.html { redirect_to root_path, notice: "Movie was successfully created." }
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
        format.html { redirect_to @movie, notice: "Filme atualizado com sucesso.", status: :see_other }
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
      format.html { redirect_to movies_path, notice: "Filme removido com sucesso.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup between RESTful actions.
    def set_movie
      @movie = Movie.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def movie_params
      params.expect(movie: [ :title, :rating, :release_date, :description ])
    end
end
