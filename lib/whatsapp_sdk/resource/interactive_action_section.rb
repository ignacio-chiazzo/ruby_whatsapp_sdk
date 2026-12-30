# frozen_string_literal: true

module WhatsappSdk
  module Resource
    class InteractiveActionSection
      # Returns the ActionSection title you want to send.
      #
      # @returns title [String]. The character limit is 24 characters.
      attr_accessor :title

      # Returns the ActionSection rows you want to send.
      #
      # @returns an array of InteractiveActionSectionRow. There must be at least one rows object.
      attr_accessor :rows

      # Returns the product retailer ids of the ActionSection, for product_list messages.
      #
      # @returns product_items [Array<String>] .
      attr_accessor :product_items

      def add_row(row)
        @rows << row
      end

      def add_product_item(product_retailer_id)
        @product_items << product_retailer_id
      end

      ACTION_SECTION_TITLE_MAXIMUM = 24
      ACTION_SECTION_ROWS_MAXIMUM = 10

      def initialize(title:, rows: [], product_items: [])
        @title = title
        @rows = rows
        @product_items = product_items
        validate(skip_rows: true)
      end

      def to_json
        if product_items.any?
          {
            title: title,
            product_items: product_items.map { |item| { product_retailer_id: product_retailer_id(item) } }
          }
        else
          {
            title: title,
            rows: rows.map(&:to_json)
          }
        end
      end

      def validate(skip_rows: false)
        validate_title
        validate_rows unless skip_rows
      end

      private

      def product_retailer_id(item)
        return item[:product_retailer_id] || item["product_retailer_id"] if item.is_a?(Hash)

        item
      end

      def validate_title
        title_length = title.length
        return if title_length <= ACTION_SECTION_TITLE_MAXIMUM

        raise Errors::InvalidInteractiveActionSection,
              "Invalid length #{title_length} for title in section. Maximum length: " \
              "#{ACTION_SECTION_TITLE_MAXIMUM} characters."
      end

      def validate_rows
        rows_length = rows.length
        return if rows_length <= ACTION_SECTION_ROWS_MAXIMUM

        raise Errors::InvalidInteractiveActionSection,
              "Invalid number of rows #{rows_length} in section. Maximum count: " \
              "#{ACTION_SECTION_ROWS_MAXIMUM}."
      end
    end
  end
end
