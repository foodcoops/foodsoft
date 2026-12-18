# Foodsoft-file import
class FoodsoftFile
  # parses a string from a foodsoft-file
  # returns two arrays with articles and outlisted_articles
  # the parsed article is a simple hash
  def self.parse(file, options = {})
    foodsoft_url = nil
    articles = []
    SpreadsheetFile.parse file, options do |row, index|
      foodsoft_url = row[18] if index == 1
      next if index == 1 || row[2].blank?

      article = { availability: row[0]&.strip == I18n.t('simple_form.yes'),
                  order_number: row[1],
                  name: row[2],
                  supplier_order_unit: FoodsoftFile.parse_unit(row[3], row[2]),
                  unit: row[4],
                  article_unit_ratios: FoodsoftFile.parse_ratios_cell(row[5], row[2]),
                  minimum_order_quantity: row[6],
                  billing_unit: FoodsoftFile.parse_unit(row[7], row[2]),
                  group_order_granularity: row[8],
                  group_order_unit: FoodsoftFile.parse_unit(row[9], row[2]),
                  price: row[10],
                  price_unit: FoodsoftFile.parse_unit(row[11], row[2]),
                  tax: row[12],
                  deposit: (row[13].nil? ? '0' : row[13]),
                  note: row[14],
                  article_category: row[15],
                  origin: row[16],
                  manufacturer: row[17] }
      article[:id] = row[18] unless foodsoft_url.blank? || foodsoft_url != options[:foodsoft_url]
      articles << article
    end

    articles
  end

  def self.parse_unit(unit_name, article_name)
    return nil if unit_name.blank?

    code = ArticleUnitsLib.get_code_for_unit_name(unit_name)
    raise I18n.t('foodsoft_file.invalid_unit', unit: unit_name, article: article_name) if code.nil?

    code
  end

  def self.parse_ratios_cell(ratios_cell, article_name)
    return [] if ratios_cell.blank?

    previous_quantity = nil
    ratios = ratios_cell.split(/(?<!\\), /).each_with_index.map do |ratio_str, index|
      md = ratio_str.gsub('\\\\', '\\').gsub('\\,', ',').match(/(?<quantity>[+-]?(?:[0-9]*[.])?[0-9]+) (?<unit_name>.*)/)
      quantity = md[:quantity].to_d
      calculated_quantity = previous_quantity.nil? ? quantity : quantity * previous_quantity
      previous_quantity = calculated_quantity
      {
        sort: index + 1,
        quantity: calculated_quantity,
        unit: FoodsoftFile.parse_unit(md[:unit_name], article_name)
      }
    end

    ratios.reject { |ratio| ratio[:unit].nil? }
  end
end
