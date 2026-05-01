require "test_helper"

class MoviesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @movie = Movie.create!(
      title: "Existing Movie",
      rating: "PG",
      release_date: Date.new(2026, 4, 29),
      description: "Already in the database"
    )
  end

  test "should get index" do
    get movies_url
    assert_response :success
  end

  test "should expose sorting links" do
    get movies_url

    assert_select "a#title_header[href='#{movies_path(sort: "title")}']", text: "Movie Title"
    assert_select "a#release_date_header[href='#{movies_path(sort: "release_date")}']", text: "Release Date"
  end

  test "should sort movies by title" do
    get movies_url(sort: "title")

    assert_response :success
    assert_select "th.highlight a#title_header"
  end

  test "should sort movies by release date" do
    get movies_url(sort: "release_date")

    assert_response :success
    assert_select "th.highlight a#release_date_header"
  end

  test "should get new" do
    get new_movie_url
    assert_response :success
  end

  test "should create movie" do
    assert_difference("Movie.count") do
      post movies_url, params: {
        movie: {
          description: "New movie",
          rating: "R",
          release_date: Date.new(2026, 4, 30),
          title: "Created Movie"
        }
      }
    end

    assert_redirected_to root_url
  end

  test "should show movie" do
    get movie_url(@movie)
    assert_response :success
  end

  test "should get edit" do
    get edit_movie_url(@movie)
    assert_response :success
  end

  test "should update movie" do
    patch movie_url(@movie), params: {
      movie: {
        description: @movie.description,
        rating: @movie.rating,
        release_date: @movie.release_date,
        title: @movie.title
      }
    }
    assert_redirected_to movie_url(@movie)
  end

  test "should destroy movie" do
    assert_difference("Movie.count", -1) do
      delete movie_url(@movie)
    end

    assert_redirected_to movies_url
  end
end
