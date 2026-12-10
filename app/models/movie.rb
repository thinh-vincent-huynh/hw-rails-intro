class Movie < ApplicationRecord
    def self.all_ratings
        ['G', 'PG', 'PG-13', 'R']
    end

    def self.with_ratings(ratings_list)
        # if ratings_list is an array such as ['G', 'PG', 'R']
        if ratings_list.present?

            # retrieve all movies with those ratings
            Movie.where('UPPER(rating) IN (?)', ratings_list.map(&:upcase))

        else
            # if ratings_list is nil, retrieve ALL movies
            Movie.all

        end
    end
end
