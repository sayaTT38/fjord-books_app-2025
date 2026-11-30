class ReportMention < ApplicationRecord
  belongs_to :mentioning, foreign_key: :mentioning_report_id, class_name: 'Report'
  belongs_to :mentioned, foreign_key: :mentioned_report_id, class_name: 'Report'
end
