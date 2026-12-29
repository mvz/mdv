# frozen_string_literal: true

require_relative "../test_helper"

require "mdv/markdown_viewer"

describe MDV::MarkdownViewer do
  it "lets WebKit follow a clicked link to the current document's heading" do
    document = MDV::Document.new("test.md")
    request = WebKit2::URIRequest.new("#{document.base_uri}#test")
    action = Struct.new(:request, :is_user_gesture).new(request, true)
    decision = Struct.new(:navigation_action).new(action)

    # Exercise the policy callback without creating a GTK window.
    viewer = MDV::MarkdownViewer.allocate
    viewer.instance_variable_set(:@document, document)

    _(viewer.send(:handle_decide_policy, decision, :navigation_action)).must_equal false
  end
end
