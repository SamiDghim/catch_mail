class TestMailer < ApplicationMailer
  def test_email
    mail(
      to: 'test@example.com',
      subject: 'Test Email',
      body: 'This is a test email body'
    )
  end
end