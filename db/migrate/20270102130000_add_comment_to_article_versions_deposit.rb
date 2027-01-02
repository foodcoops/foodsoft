class AddCommentToArticleVersionsDeposit < ActiveRecord::Migration[7.2]
  def change
    change_column_comment :article_versions, :deposit, from: nil, to: 'stored in `article_versions.supplier_order_unit`'
  end
end
