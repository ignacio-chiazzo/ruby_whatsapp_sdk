# Unreleased
- Add single product (`product`) and product list (`product_list`) interactive messages: `InteractiveAction` accepts `catalog_id` and `product_retailer_id`, and `InteractiveActionSection` accepts `product_items` via `add_product_item`. @sarthakshetty94
- Add the `sdk_raw_response` client and configuration option: `raw_response: true` then returns an SDK-owned `Responses::RawResponse` (`status`, `headers`, `body`, `success?`) instead of `Faraday::Response`. Returning `Faraday::Response` from `raw_response: true` is deprecated; the SDK-owned response becomes the default in the next major release, where `sdk_raw_response` stays accepted (`true` becomes a no-op). @KainanP [219](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/219)

# v 2.0.0
- Add support for v26.0 and v27.0 API. @dominikklein [213](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/213)
- Accept an `after` cursor in `templates.list` to read past the first page of message templates. @afonso-aguas [211](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/211)
- **Breaking:** Raise `HttpResponseError` for every HTTP response with status >= 400 in the default parsed mode (previously only >= 500 or bodies with a Graph `error` key). Use `raw_response: true` to inspect 4xx bodies yourself. @oitedi [209](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/209)
- Add explicit WhatsApp phone onboarding operations: `phone_numbers.add`, `request_code`, `verify_code`, `set_public_key`/`get_public_key`, and `business_accounts.subscribe_app` @oitedi [208](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/208)
- **Breaking:** Send marketing templates through the Marketing Messages API via `messages.send_marketing_template`, and expose `message_status` on message responses. `send_template` now raises on a blank `language` and when both `components` and `components_json` are given @oitedi [207](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/207)
- Add explicit WhatsApp Flow management operations through `client.flows` (`list`, `get`, `create`, `upload_json`, `publish`, `assets`) @oitedi [206](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/206)
- Configure and reuse the HTTP transport per client: connection reuse per origin, configurable `adapter`, `request_options`, `multipart_request_options`, and `middleware`, plus `Client#close` @oitedi [205](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/205)
- Allow callers to inspect the complete HTTP response with `raw_response: true` @oitedi [203](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/203)
- Stream upload session files and close them after requests @guizaols [202](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/202)
- Document public SDK contracts with YARD @guizaols [201](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/201)

# v 1.2.0
- Expose Graph media upload sessions through the configured client @oitedi [199](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/199)
- Support BSUID recipients and preserve user IDs in message responses @oitedi [198](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/198)
- Add voice message support to audio sends @oitedi [197](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/197)
- Guard `GenericErrorResponse.build_from_response` against non-Hash input @afonso-aguas [195](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/195)
- Fix false-positive `HttpResponseError` on bodies containing "error" substring @afonso-aguas [194](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/194)

# v 1.1.0
- Add support for pagination in template_analytics with 'after' cursor @osvaldo-santos [190](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/190) 
- Add template_analytics feature @osvaldo-santos [189](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/189) 
- Add Business Account API support @osvaldo-santos [187](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/187) 

# v 1.0.5
- Added GET template endpoint. @osvaldo-santos [185](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/185)
- Adding support for named paremeters in Templates API. @osvaldo-santos [184](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/184)
- Fixed bug for empty templates. @osvaldo-santos [183](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/183)

# v 1.0.4
- Support for version 23 and 24 API. [180](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/180)

# v 1.0.3
-  Fix configuration bug setting `api_version` on Configure. @frenesim [#168](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/168)

# v 1.0.2
- Send the current client instance to the initializer of the client resource #165
 [#165](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/165) @omarowns

#v 1.0.1
- Update `require error` @guizaols [162](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/162)

# v 1.0.0
- Implement a Better response API [159](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/156)
- Implement a Better API for calling the Cloud API [156](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/156)
- Used [VCR gem]() for tests @igacio-chiazzo [153](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/153)
- Added support for  API v20.0 and v21.0 @guizaols [152](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/152)
- Increased minimum required Ruby version to 2.7.0 @ignacio-chiazzo [151](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/151)

# v 0.13.0

- Remove sorbet dependency @ignacio-chiazzo [148](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/148) 
- Added the ability to specify the `filename` [via the document](https://developers.facebook.com/docs/whatsapp/cloud-api/reference/messages) API. @sahilas [#137](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/137)

# v 0.12.1
- Fix bug using `client/api_versions` @mgruner [#134](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/134)

# v 0.12.0
- Added ability to specify logger @chahmedejaz [#129](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/129)
- Allow download of unsupported media types @dvuckovic [#128](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/128)
- Allow users to specify the API version. @conr [#126](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/126)
- Use HTTP multipart only when needed. @ignacio-chiazzo [#123](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/123)
- Validate Vertical on BusinessProfile update API. @ignacio-chiazzo [#120](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/120)
- Added ability to specify fields param in the business profile API. @ignacio-chiazzo [#119](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/119)

# v 0.11.0
- Bumped API version to v19. @paulomcnally  https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/116

# v 0.10.0
- Implement Templates API @emersonu, @ignacio-chiazzo [#90](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/90)
- Using compatible Gem versions instead of fixed dependency versions @nbluis [#108](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/108)
- [Breaking Change] Rename `error` module with `errors`. @ignacio-chiazzo [#101](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/101)

If you are calling an error using `WhatsappSdk::Resource::Error`, you should update it to `WhatsappSdk::Resource::Errors`, e.g. `WhatsappSdk::Resource::Errors::MissingArgumentError`

# v 0.9.2
- Add Support to image/webp sticker media. @renatovico [#94](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/issues/94)

# v 0.9.1
- Invalidate unsupported and invalid media types @ignacio-chiazzo [#89](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/89)

# v 0.9.0
- Use binary mode to download files @ignacio-chiazzo [#88](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/87)
- Added support for downloading media by specifying the type @ignacio-chiazzo [#87](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/87)

# v 0.8.0
- Added Send interactive message @alienware [#82](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/82) 
- Support JRuby @ignacio-chiazzo [#83](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/83)
- Send interactive Reply Buttons Message @alienware [#79](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/79)

# v 0.7.3
- Added the ability to reply messages. @alienware [#77](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/77)

# v 0.7.2
- Added new fields to phone numbers API. @ignacio-chiazzo [#73](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/73)
- Upgraded API version to v16. @ignacio-chiazzo [#73](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/73)
- Make sorbet-runtime a runtime dependency. @ignacio-chiazzo [#70](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/70)

# v 0.7.1
Add Register API @andresyebra [#65](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/65)

# v 0.7.0
Add message reaction @sanchezpaco [#58](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/58)
Add Business update API @sahilbansal17 [#56](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/56)
Fix Sorbet bug BusinessAPI [#60](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/60)

# v 0.6.2
Add Business Profiles API @sahilbansal17 [#53](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/53)

# v 0.6.1
Add raw_response to response [#47](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/46)

# v 0.6.0
Fix issue on Linux when files are not sorted [#45](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/45)

# v 0.5.1
Remove warnings [#41](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/41)

# v 0.5.0
Require Faraday [#40](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/40)

# v 0.4.0
- Make the gem strictly typed using Sorbet [#34](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/34), [#35](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/35), [#37](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/37)
- Object IDs are Strings in development [#37](https://github.com/ignacio-chiazzo/ruby_whatsapp_sdk/pull/37)

# v 0.3.2
- Include Zeitwerk

# v 0.3.1
- Update Meta API to v14

# v 0.3.0
- Allow Apps to have a singleton global authentication client.

# v 0.2.0
- Added Media API
- Added error and successful responses
- Added faraday-multipart as part of the library
 
# v 0.1.0
- Added Message Template API.
- Added Currency and DateTime resources.
- Added Media resource.
- Added Component and ParameterObject resource.
- Fixed bug in recipient_number in Messages API.

# v 0.0.2
- Implement read message.
- Implement Yard doc.
