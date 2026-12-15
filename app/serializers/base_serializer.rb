class BaseSerializer
  include ::JSONAPI::Serializer

  attribute :deleted, if: Proc.new {|record| record.destroyed? } do
    true
  end
end