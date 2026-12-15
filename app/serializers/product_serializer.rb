class ProductSerializer < BaseSerializer
  include JSONAPI::Serializer
  attributes :name, :expiry_date, :purchase_date
  set_key_transform :camel_lower
end
