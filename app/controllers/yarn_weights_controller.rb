class YarnWeightsController < ApplicationController
  before_action :set_yarn_weight, only: %i[ show edit update destroy ]

  # GET /yarn_weights or /yarn_weights.json
  def index
    @yarn_weights = YarnWeight.all
  end

  # GET /yarn_weights/1 or /yarn_weights/1.json
  def show
  end

  # GET /yarn_weights/new
  def new
    @yarn_weight = YarnWeight.new
  end

  # GET /yarn_weights/1/edit
  def edit
  end

  # POST /yarn_weights or /yarn_weights.json
  def create
    @yarn_weight = YarnWeight.new(yarn_weight_params)

    respond_to do |format|
      if @yarn_weight.save
        format.html { redirect_to @yarn_weight, notice: "Yarn weight was successfully created." }
        format.json { render :show, status: :created, location: @yarn_weight }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @yarn_weight.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /yarn_weights/1 or /yarn_weights/1.json
  def update
    respond_to do |format|
      if @yarn_weight.update(yarn_weight_params)
        format.html { redirect_to @yarn_weight, notice: "Yarn weight was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @yarn_weight }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @yarn_weight.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /yarn_weights/1 or /yarn_weights/1.json
  def destroy
    @yarn_weight.destroy!

    respond_to do |format|
      format.html { redirect_to yarn_weights_path, notice: "Yarn weight was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_yarn_weight
      @yarn_weight = YarnWeight.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def yarn_weight_params
      params.expect(yarn_weight: [ :number, :category ])
    end
end
