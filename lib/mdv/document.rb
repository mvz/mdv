# frozen_string_literal: true

require "commonmarker"
require "gir_ffi"

module MDV
  # Markdown document class
  class Document
    def initialize(file)
      @file = file
    end

    def base_uri
      @base_uri ||= GLib.filename_to_uri(fullpath, nil)
    end

    # WebKit only scrolls in place if the URL before the fragment matches exactly.
    def anchor_uri(uri)
      target, fragment = uri.split("#", 2)
      return unless fragment
      return uri if target.empty? || target == base_uri

      "#{base_uri}##{fragment}" if same_file?(target)
    end

    def html
      content = File.read(fullpath)
      Commonmarker.to_html(content,
        options: {render: {github_pre_lang: true},
                  extension: {header_ids: "",
                              tagfilter: true,
                              autolink: true,
                              table: true,
                              strikethrough: true}},
        plugins: {})
    end

    private

    def same_file?(target)
      return false unless target.start_with?("file:///")
      return false if target.include?("?")

      GLib.uri_unescape_string(target.delete_prefix("file://"), "/") == fullpath
    end

    def fullpath
      @fullpath ||= File.expand_path(@file, Dir.pwd)
    end
  end
end
