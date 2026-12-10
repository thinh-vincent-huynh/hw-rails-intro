module MoviesHelper
  # Part 2 adds helper methods here, to keep the logic behind the sortable
  # column headers out of app/views/movies/index.html.erb.

  # is the movie list currently sorted by this column?
  def sorted_by?(column)
    @sort_by.to_s == column.to_s
  end

  # value for the header cell's 'aria-sort' attribute
  def sort_aria(column)
    sorted_by?(column) ? 'ascending' : 'none'
  end

  # bootstrap classes that highlight the header of the sorted column
  def sort_classes(column)
    'hilite bg-info text-dark' if sorted_by?(column)
  end

  # the little arrow next to the sorted column's name
  def sort_indicator(column)
    tag.span(' ▲', 'aria-hidden': true) if sorted_by?(column)
  end

end
