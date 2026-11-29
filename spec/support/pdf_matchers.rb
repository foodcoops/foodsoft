require 'pdf-reader'

# Matchers for asserting on the text of a rendered PDF document.
#
#   expect(pdf).to include_text('foo', 'bar')
#   expect(pdf).to include_text('foo').and not_include_text('baz')
#
# Whitespace is collapsed before comparing, so text wrapped across lines
# (e.g. inside table cells) still matches.
module PdfMatchers
  def self.text_of(pdf)
    reader = PDF::Reader.new(StringIO.new(pdf))
    reader.pages.map(&:text).join("\n").gsub(/\s+/, ' ')
  end

  def self.normalize(string)
    string.to_s.gsub(/\s+/, ' ').strip
  end
end

RSpec::Matchers.define :include_text do |*expected|
  match do |pdf|
    text = PdfMatchers.text_of(pdf)
    @missing = expected.reject { |s| text.include?(PdfMatchers.normalize(s)) }
    @missing.empty?
  end

  failure_message do
    "expected PDF to include #{@missing.map(&:inspect).join(', ')}"
  end
end

RSpec::Matchers.define :not_include_text do |*unexpected|
  match do |pdf|
    text = PdfMatchers.text_of(pdf)
    @present = unexpected.select { |s| text.include?(PdfMatchers.normalize(s)) }
    @present.empty?
  end

  failure_message do
    "expected PDF not to include #{@present.map(&:inspect).join(', ')}"
  end
end
