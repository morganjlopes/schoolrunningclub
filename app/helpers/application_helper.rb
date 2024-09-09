module ApplicationHelper
  include Pagy::Frontend

  def youth_tshirt_size_options
    ['Youth Small', 'Youth Medium', 'Youth Large']
  end

  def adult_tshirt_size_options
    ['Adult Small', 'Adult Medium', 'Adult Large', 'Adult XL', 'Adult 2XL', 'Adult 3XL']
  end

  def all_tshirt_size_options
    youth_tshirt_size_options + adult_tshirt_size_options
  end
end
