# frozen_string_literal: true

require "json"
require "time"

# Generates schema.org BlogPosting structured data (JSON-LD) for articles, so
# search engines and AI tools can read headline, authorship and dates.
module ArticleSchemaHelpers
  def article_schema(article)
    url = absolute_url(article.relative_url)
    schema = {
      "@context" => "https://schema.org",
      "@type" => "BlogPosting",
      "headline" => article.data.title.to_s,
      "description" => schema_value(article.data.description),
      "inLanguage" => schema_value(article.data.locale),
      "url" => url,
      "mainEntityOfPage" => {"@type" => "WebPage", "@id" => url},
      "datePublished" => article.date.iso8601,
      "dateModified" => article_date_modified(article).iso8601,
      "author" => article_schema_author(article),
      "publisher" => article_schema_publisher,
      "image" => article_image(article)
    }.compact

    json = JSON.generate(schema).gsub("</", "<\\/")
    %(<script type="application/ld+json">#{json}</script>).html_safe
  end

  private

  def schema_value(value)
    value = value.to_s.strip
    value.empty? ? nil : value
  end

  # Set `last_modified_at` in an article's front matter when it is updated.
  def article_date_modified(article)
    modified = article.data.last_modified_at
    modified = Time.parse(modified.to_s) if modified && !modified.respond_to?(:iso8601)
    modified || article.date
  end

  # Set `author` in front matter to a name, or a hash with `name` and `url`.
  # Falls back to Substance Lab as the author.
  def article_schema_author(article)
    author = article.data.author
    case author
    when String
      {"@type" => "Person", "name" => author}
    when Hash
      author = author.to_h.transform_keys(&:to_s)
      {"@type" => "Person", "name" => author["name"], "url" => author["url"]}.compact
    else
      article_schema_publisher.slice("@type", "name", "url")
    end
  end

  def article_schema_publisher
    {
      "@type" => "Organization",
      "name" => "Substance Lab",
      "url" => absolute_url("/"),
      "logo" => {
        "@type" => "ImageObject",
        "url" => absolute_url("/images/apple-touch-icon-152x152-precomposed.png")
      }
    }
  end
end
