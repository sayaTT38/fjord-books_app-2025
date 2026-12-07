# frozen_string_literal: true

class Report < ApplicationRecord
  belongs_to :user
  has_many :comments, as: :commentable, dependent: :destroy

  has_many :sent_report_mentions, class_name: 'ReportMention', foreign_key: :mentioning_report_id, dependent: :destroy, inverse_of: :mentioning
  has_many :mentioning_reports, through: :sent_report_mentions, source: :mentioned

  has_many :received_report_mentions, class_name: 'ReportMention', foreign_key: :mentioned_report_id, dependent: :destroy, inverse_of: :mentioned
  has_many :mentioned_reports, through: :received_report_mentions, source: :mentioning

  validates :title, presence: true
  validates :content, presence: true

  after_save :update_mentions

  def editable?(target_user)
    user == target_user
  end

  def created_on
    created_at.to_date
  end

  private

  def extract_mentioned_report_ids
    uris = URI.extract(content)
    ids = []
    uris.each do |uri|
      uri = URI.parse(uri)
      next unless uri.host == 'localhost' &&
                  uri.port == 3000 &&
                  uri.path.match?(%r{\A/reports/\d+\z})

      ids.push(uri.path.split('/')[2].to_i)
    end
    ids
  end

  def update_mentions
    report_ids = extract_mentioned_report_ids
    self.mentioning_reports = Report.where(id: report_ids)
  end
end
