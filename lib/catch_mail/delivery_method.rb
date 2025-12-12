require 'action_mailer'

module CatchMail
  class DeliveryMethod
    def deliver!(mail)
      message = CatchMail::Message.create(
        from: mail.from.join(', '),
        to: mail.to.join(', '),
        subject: mail.subject,
        body: mail.body.decoded,
        raw_message: mail.to_s
      )
      Rails.logger.info "CatchMail: Email intercepted and stored with ID #{message.id}"
    end
  end
end

ActionMailer::Base.add_delivery_method :catch_mail, CatchMail::DeliveryMethod