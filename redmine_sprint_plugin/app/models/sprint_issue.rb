class SprintIssue < ApplicationRecord
  belongs_to :sprint
  belongs_to :issue
end
