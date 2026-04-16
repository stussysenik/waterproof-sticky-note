class WaitlistController < ApplicationController
  def create
    @entry = WaitlistEntry.new(email: params[:email])
    
    if @entry.save
      render json: { success: true, message: "You're on the list! We'll notify you when AquaNote launches." }, status: :created
    else
      if @entry.errors[:email].include?("has already been taken")
        render json: { success: false, message: "You're already on the waitlist! We'll be in touch." }, status: :unprocessable_entity
      else
        render json: { success: false, message: @entry.errors.full_messages.join(", ") }, status: :unprocessable_entity
      end
    end
  end
end