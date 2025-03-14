class CreateMatches < ActiveRecord::Migration[7.2]
  def change
    create_table :matches do |t|
      t.datetime :date
      t.string :location
      t.references :league, foreign_key: true
      t.references :home_team, foreign_key: { to_table: :teams }
      t.references :away_team, foreign_key: { to_table: :teams }
      t.references :referee, foreign_key: true, null: true
      t.string :status, default: "scheduled"

      t.timestamps
    end
  end
end
