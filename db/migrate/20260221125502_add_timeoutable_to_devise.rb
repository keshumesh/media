class AddTimeoutableToDevise < ActiveRecord::Migration[7.2]
  def change
    change_table :users do |t|
      ## Timeoutable
      t.datetime :timeout_at
    end
  end
end
