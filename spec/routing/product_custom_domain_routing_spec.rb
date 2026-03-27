# frozen_string_literal: true

require "spec_helper"

describe "product custom domain routing", type: :routing do
  before do
    create(:custom_domain, :with_product, domain: "example.com")
  end

  it "routes product paths without a discount code" do
    expect(get: "https://example.com/l/test-product").to route_to(
      controller: "links",
      action: "show",
      id: "test-product",
      format: "html"
    )
  end

  it "routes product paths with a discount code" do
    expect(get: "https://example.com/l/test-product/launch").to route_to(
      controller: "links",
      action: "show",
      id: "test-product",
      code: "launch",
      format: "html"
    )
  end
end
