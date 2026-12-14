class ProductSerializer
  include JSONAPI::Serializer
  attributes :name, :expiry_date, :category, :purchase_date
  set_key_transform :camel_lower

  attribute :deleted, if: Proc.new {|record| record.destroyed? } do
    true
  end
end
