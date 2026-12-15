class ProductCategorySerializer < BaseSerializer
  include JSONAPI::Serializer

  attributes :name, :description

  has_many :products, meta: Proc.new { |product_category, params|
    { count: product_category.products.length }
  }
end
