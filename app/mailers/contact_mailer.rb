# frozen_string_literal: true

class ContactMailer < ApplicationMailer
  def new_request(contact_request)
    @contact_request = contact_request
    mail(
      to: "info@logilag.de",
      subject: "Neue Kontaktanfrage von #{contact_request.name} (#{contact_request.company})"
    )
  end
end
