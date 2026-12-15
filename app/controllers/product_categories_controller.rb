class ProductCategoriesController < ApplicationController
  before_action :find_product_category, only: %i[update show destroy]
  def create
    pc = ProductCategory.create!(sanitized_params)
    render json: ProductCategorySerializer.new(pc)
  end

  def update
    @product_category&.update(sanitized_params)
    render json: ProductCategorySerializer.new(@product_category)
  end

  def index
    pcs = ProductCategory.all
    render json: ProductCategorySerializer.new(pcs)
  end

  def show
    render json: ProductCategorySerializer.new(@product_category)
  end

  def destroy
    @product_category&.destroy
    render json: ProductCategorySerializer.new(@product_category)
  end

  private

  def find_product_category
    @product_category = ProductCategory.find_by(id: params[:id])
  end

  def sanitized_params
    {
      id: params[:id],
      name: params[:name],
      description: params[:description]
    }.compact
  end
end