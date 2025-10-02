# Cucumber Intro – Is it Friday Yet?

👉 In this example, Cucumber ensures the expected behavior from the user’s point of view (BDD), while RSpec tests the unit of code.

This project is a simple [Cucumber](https://cucumber.io/) tutorial integrated with Ruby on Rails.  
It demonstrates **Behavior Driven Development (BDD)** using Gherkin feature files and step definitions.

---

## 📌 Features

- Write scenarios in plain English (`.feature` files).
- Step definitions map natural language to Ruby code.
- Example model (`FridayChecker`) to answer: _"Is it Friday yet?"_
- Full Rails integration with `cucumber-rails`.

---

## 📂 Project Structure

```
cucumber_app/
├── app/models/friday_checker.rb
├── features/
│ ├── is_it_friday_yet.feature
│ ├── step_definitions/
│ │ └── is_it_friday_yet_steps.rb
│ └── support/
│ └── env.rb

```

---

## 🚀 Getting Started

### 0. Create App & Install Cucumber

```
 rails new friday_app
 cd friday_app
```

```
bundle exec cucumber
```

```
 sudo apt update
 which google-chrome
 sudo apt install -y chromium-browser
```

```
 cucumber --init
 cucumber
```

```
rails generate cucumber:install
```

### 1. Install dependencies

Add to your `Gemfile` under the `:test` group:

```ruby

group :test do
  gem "capybara"
  gem "selenium-webdriver"
  gem 'cucumber-rails', require: false
  gem 'database_cleaner-active_record'
  gem 'cucumber-rails', require: false
  gem 'database_cleaner-active_record'
end
```

Then run:

```
bundle install
```

### 2. Feature (arquivo features/soma.feature)

```gherkin
Feature: Is it Friday yet?
  Everybody wants to know when it's Friday

  Scenario: Sunday isn't Friday
    Given today is Sunday
    When I ask whether it's Friday yet
    Then I should be told "Nope"
```

### 3. Step definitions (arquivo features/step_definitions/soma_steps.rb)

```
module FridayStepHelper
  def is_it_friday(day)
    'Nope'
  end
end

World(FridayStepHelper)

Given("today is Sunday") do
  @today = 'Sunday'
end

When("I ask whether it's Friday yet") do
  @actual_answer = is_it_friday(@today)
end

Then("I should be told {string}") do |expected_answer|
  expect(@actual_answer).to eq(expected_answer)
end

```

### 4. Test it:

```
cucumber
```

### 5. Now you can implement your Rails App to implement this requirement.

First:

```
rails generate controller Days index
```

### 6. Add the model

`app/models/friday_checker.rb`:

```
class FridayChecker < ApplicationRecord
  def self.check(day)
    day == 'Friday' ? 'Yes' : 'Nope'
  end
end
```

### 7. Add step definitions

features/step_definitions/is_it_friday_yet_steps.rb:

```
Given("today is {string}") do |day|
  @today = day
end

When("I ask whether it's Friday yet") do
  @actual_answer = FridayChecker.check(@today)
end

Then("I should be told {string}") do |expected_answer|
  expect(@actual_answer).to eq(expected_answer)
end
```

### 8. Run Cucumber Again

```
bundle exec cucumber
```

You should see green ✅ output when tests pass.

### 📖 References

[Cucumber Rails](https://github.com/cucumber/cucumber-rails)

[Cucumber Docs](https://cucumber.io/docs/guides/overview/)

## License

[MIT](https://choosealicense.com/licenses/mit/)
