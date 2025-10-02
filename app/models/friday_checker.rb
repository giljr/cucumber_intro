class FridayChecker # < ApplicationRecord
    def self.check(day)
        day == 'Friday' ? 'TGIF' : 'Nope'
    end
end
