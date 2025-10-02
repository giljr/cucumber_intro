class CreateFridayCheckers < ActiveRecord::Migration[8.0]
  def change
    create_table :friday_checkers do |t|
      t.timestamps
    end
  end
end
