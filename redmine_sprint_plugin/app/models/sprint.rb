class Sprint < ApplicationRecord
  belongs_to :project
  has_many :sprint_issues, dependent: :destroy
  has_many :issues, through: :sprint_issues

  validates :name, presence: true
end
