# frozen_string_literal: true

class ReportMention < ApplicationRecord
  belongs_to :mentioning, foreign_key: :mentioning_report_id, class_name: 'Report', inverse_of: :sent_report_mentions
  belongs_to :mentioned, foreign_key: :mentioned_report_id, class_name: 'Report', inverse_of: :received_report_mentions

  validates :mentioned_report_id, uniqueness: { scope: :mentioning_report_id }
end
