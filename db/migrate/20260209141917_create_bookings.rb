class CreateBookings < ActiveRecord::Migration[8.1]
  def change
    create_table :bookings do |t|
      t.references :flight, null: false, foreign_key: true
      t.decimal :total_amount
      t.string :status
      t.string :paddle_transaction_id

      t.timestamps
    end
  end
end
