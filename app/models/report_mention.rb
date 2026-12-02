# frozen_string_literal: true

class ReportMention < ApplicationRecord
  belongs_to :mentioning, foreign_key: :mentioning_report_id, class_name: 'Report', inverse_of: :report_mentionings
  belongs_to :mentioned, foreign_key: :mentioned_report_id, class_name: 'Report', inverse_of: :report_mentioneds
end
