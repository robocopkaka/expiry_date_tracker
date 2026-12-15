class ProductsController < ApplicationController

  def index
    products = Product.all
    render json: ProductSerializer.new(products)
  end

  def show
    product = Product.find(params[:id])
    render json: ProductSerializer.new(product)
  end
  def create
    product = Product.create!(sanitize_params)
    serialized = ProductSerializer.new(product).serializable_hash
    render json: serialized
  end

  def update
    product = Product.find(params[:id])
    product.update(sanitize_params)
    serialized = ProductSerializer.new(product)
    render json: serialized
  end

  def destroy
    product = Product.find(params[:id])
    product.destroy
    serialized = ProductSerializer.new(product)
    render json: serialized
  end

  private

  def sanitize_params
    {
      id: params[:id],
      name: params[:name],
      purchase_date: params[:purchase_date],
      expiry_date: params[:expiry_date],
      product_category_id: params[:product_category_id]
    }.compact
  end
end