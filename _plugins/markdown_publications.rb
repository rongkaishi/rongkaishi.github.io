# Personal-site adapter: retain al-folio's cards while sourcing records from Markdown.
require 'jekyll/scholar'
require 'yaml'
require 'date'

module Jekyll
  class MarkdownPublications < Scholar::BibliographyTag
    def update_dependency_tree
      # These inputs are Markdown, not Scholar bibliography files.
    end

    def bibliography
      return @markdown_bibliography if @markdown_bibliography
      @record_bibtex = {}
      @record_dates = {}
      @record_asterisk_names = {}
      bib = BibTeX::Bibliography.new
      paths = Dir[File.join(site.source, '_bibliography', '*.md')].sort
      raise 'No publication Markdown records found directly in _bibliography' if paths.empty?
      paths.each do |path|
        begin
          text = File.read(path, encoding: 'bom|utf-8')
          front = text.match(/\A---\s*\n(.*?)\n---\s*\n/m)
          raise 'Missing YAML frontmatter' unless front
          meta = YAML.safe_load(front[1], permitted_classes: [Date, Time], aliases: false)
          raise 'Expected YAML properties' unless meta.is_a?(Hash)
          body = text[front.end(0)..]
          section = body.split(/^##\s+BibTex\s*$/i, 2)[1]
          raise 'Missing ## BibTex section' unless section
          section = section.split(/^##\s+/, 2).first
          blocks = section.scan(/^```bibtex\s*\n(.*?)^```\s*$/mi).flatten
          raise 'Expected one BibTeX code block' unless blocks.length == 1
          raw = blocks.first.strip
          parsed = BibTeX.parse(raw)
          raise 'Expected one valid BibTeX entry' unless parsed.errors.empty? && parsed.entries.length == 1
          entry = parsed.entries.values.first
          id = meta.fetch('id').to_s
          raise 'Invalid or duplicate id' unless id.match?(/\A[\w.:-]+\z/) && !@record_bibtex.key?(id)
          entry.key = id
          %w[title year doi].each { |field| entry[field] = meta[field].to_s if meta[field] && !meta[field].to_s.empty? }
          if meta['authors'].is_a?(Array) && !meta['authors'].empty?
            entry[:author] = BibTeX::Names.parse(meta['authors'].join(' and '))
          end
          %w[title author year].each { |field| raise "Missing #{field}" unless entry[field] && !entry[field].to_s.empty? }
          if entry[:doi]
            entry[:doi] = entry[:doi].to_s.sub(%r{\Ahttps?://(?:dx\.)?doi\.org/}i, '')
          end
          selected = meta.fetch('website_selected', false)
          raise 'website_selected must be true or false' unless [true, false].include?(selected)
          entry[:selected] = selected.to_s
          entry[:bibtex_show] = 'true'
          {'website_thumbnail' => ['preview', 'assets/img/publication_preview'], 'website_pdf' => ['pdf', 'assets/pdf']}.each do |property, (field, directory)|
            entry.delete(field)
            value = meta[property]
            next if value.nil? || value == '' || value == false
            raise "#{property} must be a filename, not a boolean" unless value.is_a?(String)
            relative = value.sub(%r{\A/}, '')
            relative = "#{directory}/#{value}" unless relative.start_with?(directory + '/')
            asset = File.expand_path(relative, site.source)
            raise "Invalid asset path: #{value}" unless asset.start_with?(File.expand_path(directory, site.source) + '/')
            unless File.file?(asset)
              Jekyll.logger.warn("Publications:", "#{id}: skipping missing #{field} #{value}")
              next
            end
            entry[field] = relative.delete_prefix(directory + '/')
          end
          date = meta['scholar_date'].to_s.strip
          @record_dates[id] = publication_order(date.empty? ? entry[:year].to_s : date, id)
          entry[:publication_year] = (-@record_dates[id].first).to_s
          @record_asterisk_names[id] = Array(meta['asterisk_name']).map { |name| name.to_s.strip }.reject(&:empty?)
          @record_bibtex[id] = raw
          bib.add(entry) if !@publication_set || Array(meta['sets']).include?(@publication_set)
        rescue StandardError => e
          raise Jekyll::Errors::FatalException, "Publication #{File.basename(path)}: #{e.message}"
        end
      end
      bib.replace_strings
      bib.join
      @markdown_bibliography = bib
    end

    # Zero puts an unspecified day/month after known ones in descending order.
    def publication_order(value, id)
      match = /\A(\d{4})(?:[-\/](\d{1,2})(?:[-\/](\d{1,2}))?)?\z/.match(value)
      raise "Invalid scholar_date: #{value}" unless match
      year, month, day = match.captures.map { |part| part && Integer(part, 10) }
      Date.new(year, month || 1, day || 1)
      [-year, -(month || 0), -(day || 0), id]
    end

    def sort(entries)
      entries.sort_by { |entry| @record_dates.fetch(entry.key.to_s) }
    end

    def render(context)
      # A fresh parse for every render avoids stale data during watch/rebuild.
      @publication_set = context['page']['publication_set']
      @markdown_bibliography = nil
      super
    end

    def liquidify(entry)
      super.merge('record_bibtex' => @record_bibtex.fetch(entry.key.to_s),
                  'asterisk_names' => @record_asterisk_names.fetch(entry.key.to_s))
    end
  end
end
Liquid::Template.register_tag('markdown_publications', Jekyll::MarkdownPublications)
