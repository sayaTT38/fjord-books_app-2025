class RenameBodyToContentInReports < ActiveRecord::Migration[8.0]
  def change
    rename_column :reports, :body, :content
  end
end
