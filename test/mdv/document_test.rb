# frozen_string_literal: true

require_relative "../test_helper"

require "mdv/document"

describe MDV::Document do
  let(:fixtures_dir) { File.expand_path("../fixtures/", __dir__) }
  let(:document) { MDV::Document.new(File.join(fixtures_dir, "test.md")) }
  let(:readme) { MDV::Document.new(File.expand_path("../../README.md", __dir__)) }

  it "escapes special characters in the base URI" do
    _(MDV::Document.new("/tmp/a #1?.md").base_uri).must_equal "file:///tmp/a%20%231%3F.md"
  end

  describe "#html" do
    it "renders a matching target for a link to a heading" do
      html = document.html

      _(html).must_include '<p><a href="#test">Test</a></p>'
      _(html).must_include '<h1 id="test">'
      _(html).must_include "<p>This is a test document.</p>"
    end

    it "renders the correct html for this project's README" do
      expected = File.read File.join(fixtures_dir, "README.html")

      _(readme.html).must_equal expected
    end
  end
end

describe MDV::Document, "#anchor_uri" do
  let(:document) { MDV::Document.new("/tmp/a;b.md") }

  it "keeps the fragment and uses the same URL as the rendered document" do
    _(document.anchor_uri("#test")).must_equal "#test"
    _(document.anchor_uri("#{document.base_uri}#")).must_equal "#{document.base_uri}#"
    _(document.anchor_uri("file:///tmp/a;b.md#test")).must_equal "#{document.base_uri}#test"
  end

  it "excludes other resources and links without a fragment" do
    _(document.anchor_uri(document.base_uri)).must_be_nil
    _(document.anchor_uri("#{document.base_uri}.bak#test")).must_be_nil
    _(document.anchor_uri("#{document.base_uri}?v=1#test")).must_be_nil
    _(document.anchor_uri("file://host/tmp/a;b.md#test")).must_be_nil
    _(document.anchor_uri("https://example.org/#test")).must_be_nil
  end
end
