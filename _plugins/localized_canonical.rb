# Set canonicals before Liquid constructs its page drops so they include the
# language-specific base URL used for this build pass.
class LocalizedCanonical < Jekyll::Generator
  priority :lowest

  def generate(site)
    (site.pages + site.posts.docs).each do |document|
      next unless document.data["layout"]
      next if document.data["canonical_url"] && !document.data["generated_localized_canonical"]

      path = document.url.sub(%r{/index\.html$}, "/")
      document.data["canonical_url"] = "#{site.config['url']}#{site.config['baseurl']}#{path}"
      document.data["generated_localized_canonical"] = true
    end
  end
end
