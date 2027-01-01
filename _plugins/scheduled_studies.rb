# frozen_string_literal: true

# Jekyll leaves out a post with a future date completely. For a collection it
# only leaves out the page, and still hands the study to the list page and the
# sitemap, which would then link to nothing. This makes studies work like posts.
Jekyll::Hooks.register :site, :post_read do |site|
  site.collections["case_studies"]&.docs&.select! { |study| site.publisher.publish?(study) }
end
