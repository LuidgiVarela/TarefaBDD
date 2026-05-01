# Navigation helpers used by the BDD scenarios for the RottenPotatoes pages.
def path_for(page_name)
  case page_name
  when "the RottenPotatoes home page"
    root_path
  when "the Create New Movie page"
    new_movie_path
  else
    raise "Unknown page: #{page_name}"
  end
end

Given("I am on the RottenPotatoes home page") do
  visit root_path
end

Then("I should be on the RottenPotatoes home page") do
  expect(page).to have_current_path(root_path, ignore_query: true)
end

Then("I should be on the Create New Movie page") do
  expect(page).to have_current_path(new_movie_path, ignore_query: true)
end

Then("I should see {string}") do |text|
  expect(page).to have_content(text)
end

When("I fill in {string} with {string}") do |field, value|
  fill_in field, with: value
end

When("I press {string}") do |button|
  click_button button
end

When("I follow {string}") do |link|
  click_link link
end

When("I select {string} from {string}") do |value, field|
  select value, from: field
end

Then("I should see {string} before {string}") do |first_text, second_text|
  table_text = find("table.movie-table").text
  first_position = table_text.index(first_text)
  second_position = table_text.index(second_text)

  expect(first_position).not_to be_nil
  expect(second_position).not_to be_nil
  expect(first_position).to be < second_position
end

# Declarative setup step: create the movies directly in the test database.
Given("the following movies exist:") do |table|
  table.hashes.each do |movie_attributes|
    Movie.create!(movie_attributes)
  end
end

When("I sort the movie list by title") do
  visit root_path
  click_link "Movie Title"
end

Then("I should see the movies in this order:") do |table|
  table_text = find("table.movie-table").text
  previous_position = -1

  table.hashes.each do |row|
    position = table_text.index(row.fetch("title"))

    expect(position).not_to be_nil
    expect(position).to be > previous_position

    previous_position = position
  end
end
