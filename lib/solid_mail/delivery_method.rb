require 'action_mailer'

module SolidMail
  class DeliveryMethod
    def deliver!(mail)
      message = SolidMail::Message.create(
        from: mail.from.join(', '),
        to: mail.to.join(', '),
        subject: mail.subject,
        body: mail.body.decoded,
        raw_message: mail.to_s
      )
      Rails.logger.info "SolidMail: Email intercepted and stored with ID #{message.id}"
    end
  end
end

ActionMailer::Base.add_delivery_method :solid_mail, SolidMail::DeliveryMethod