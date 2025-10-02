require_relative '../../app/models/friday_checker'

# module FridayStepHelper
#   def is_it_friday(day)
#     'Nope'
#   end
# end
# World FridayStepHelper
# It’s kind of like saying: include FridayStepHelper

Given("today is Sunday") do
  @today = 'Sunday'
end

When("I ask whether it's Friday yet") do
  @actual_answer = FridayChecker.check(@today)
  # @actual_answer = is_it_friday(@today)
end

Then("I should be told {string}") do |expected_answer|
  expect(@actual_answer).to eq(expected_answer)
end

# expected_answer = "Nope" (from the feature file)
# @actual_answer = "Nope" (from your helper)
# expect(@actual_answer).to eq(expected_answer)