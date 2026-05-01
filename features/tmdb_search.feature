Feature: User can add movie by searching for it in The Movie Database (TMDb)
  Scenario: Try to add a movie that does not exist
    Given I am on the RottenPotatoes home page
    Then I should see "Search TMDb for a movie"
    When I fill in "Search Terms" with "Movie That Does Not Exist"
    And I press "Search TMDb"
    Then I should be on the RottenPotatoes home page
    And I should see "'Movie That Does Not Exist' was not found in TMDb."
