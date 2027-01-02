class RemoveSharedUpdatedOnFromArticles < ActiveRecord::Migration[7.2]
  def change
    # Left over from sharedlists, which was replaced by sharing suppliers between foodsofts.
    remove_column :articles, :shared_updated_on, :datetime, precision: nil
  end
end
