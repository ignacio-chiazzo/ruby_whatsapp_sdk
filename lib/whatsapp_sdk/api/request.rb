# frozen_string_literal: true

require_relative "../../whatsapp_sdk"

module WhatsappSdk
  module Api
    class Request
      def initialize(client = WhatsappSdk.configuration.client)
        @client = client
      end

      def download_file(url:, content_type_header:, file_path: nil)
        @client.download_file(url: url, content_type_header: content_type_header, file_path: file_path)
      end

      def send_request(endpoint: nil, full_url: nil, http_method: "post", params: {}, headers: {}, multipart: false,
                       raw_response: false, authorization: true, logging: true)
        options = {}
        options[:raw_response] = true if raw_response
        options[:authorization] = false unless authorization
        options[:logging] = false unless logging
        @client.send_request(
          http_method: http_method,
          full_url: full_url,
          endpoint: endpoint,
          params: params,
          headers: headers,
          multipart: multipart,
          **options
        )
      end
    end
  end
end
