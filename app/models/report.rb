# frozen_string_literal: true

class Report < ApplicationRecord
  belongs_to :user
  has_many :comments, as: :commentable, dependent: :destroy

  has_many :report_mentionings, foreign_key: :mentioning_report_id
  has_many :mentioning_reports, through: :report_mentionings, source: :mentioned

  has_many :report_mentioneds, foreign_key: :mentioned_report_id
  has_many :mentioned_reports, through: :report_mentioneds, source: :mentioning

  validates :title, presence: true
  validates :content, presence: true

  def editable?(target_user)
    user == target_user
  end

  def created_on
    created_at.to_date
  end

  def extract_mentioned_report_ids
    uris = URI.extract(content)
    ids = []
    uris.each do |uri|
      uri = URI.parse(uri)
      if uri.host == 'localhost' &&
        uri.port == 3000 &&
        uri.path.match?(%r{\A/reports/\d+\z})
        ids.push(uri.path.split('/')[2].to_i)
      end
    end
    return ids
  end
end
