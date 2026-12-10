class FiberContentsController < ApplicationController
  before_action :set_fiber_content, only: %i[ show edit update destroy ]

  # GET /fiber_contents or /fiber_contents.json
  def index
    @fiber_contents = FiberContent.all
  end

  # GET /fiber_contents/1 or /fiber_contents/1.json
  def show
  end

  # GET /fiber_contents/new
  def new
    @fiber_content = FiberContent.new
  end

  # GET /fiber_contents/1/edit
  def edit
  end

  # POST /fiber_contents or /fiber_contents.json
  def create
    @fiber_content = FiberContent.new(fiber_content_params)

    respond_to do |format|
      if @fiber_content.save
        format.html { redirect_to @fiber_content, notice: "Fiber content was successfully created." }
        format.json { render :show, status: :created, location: @fiber_content }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @fiber_content.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /fiber_contents/1 or /fiber_contents/1.json
  def update
    respond_to do |format|
      if @fiber_content.update(fiber_content_params)
        format.html { redirect_to @fiber_content, notice: "Fiber content was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @fiber_content }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @fiber_content.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /fiber_contents/1 or /fiber_contents/1.json
  def destroy
    respond_to do |format|
      format.html { render :error, status: :forbidden }
      format.json { head :no_content, status: :forbidden }
    end

    # @fiber_content.destroy!

    # respond_to do |format|
    #   format.html { redirect_to fiber_contents_path, notice: "Fiber content was successfully destroyed.", status: :see_other }
      # format.json { head :no_content }
    # end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_fiber_content
      @fiber_content = FiberContent.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def fiber_content_params
      params.expect(fiber_content: [ :name, :natural, :washable ])
    end
end
