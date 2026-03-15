# frozen_string_literal: true

class ContactsController < ApplicationController
  def new
    @contact_request = ContactRequest.new
  end

  def create
    @contact_request = ContactRequest.new(contact_params)

    if @contact_request.save
      ContactMailer.new_request(@contact_request).deliver_later
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to contact_path, notice: "Ihre Anfrage wurde erfolgreich gesendet!" }
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def contact_params
    params.require(:contact_request).permit(:name, :email, :phone, :company, :service, :message)
  end
end
