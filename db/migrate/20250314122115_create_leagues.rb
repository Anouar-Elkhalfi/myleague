class CreateLeagues < ActiveRecord::Migration[7.2]
  def change
    create_table :leagues do |t|
      t.string :name
      t.text :description

      t.timestamps
    end
  end
end
