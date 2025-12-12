require 'rails_helper'

RSpec.describe 'SolidMail Integration', type: :request do
  describe 'email interception and web interface' do
    it 'intercepts emails and displays them in the web interface' do
      # Send a test email
      TestMailer.test_email.deliver_now

      # Check that email was intercepted
      expect(SolidMail::Message.count).to eq(1)

      # Test the web interface
      get solid_mail.messages_path
      expect(response).to have_http_status(:success)
      expect(response.body).to include('Test Email')

      # Test JSON API
      get solid_mail.messages_path(format: :json)
      expect(response).to have_http_status(:success)
      json_response = JSON.parse(response.body)
      expect(json_response).to have_key('html')
    end

    it 'allows viewing email details' do
      TestMailer.test_email.deliver_now
      message = SolidMail::Message.last

      get solid_mail.message_path(message.id)
      expect(response).to have_http_status(:success)
      expect(response.body).to include('Test Email')
      expect(response.body).to include('test@example.com')
    end

    it 'allows deleting emails' do
      TestMailer.test_email.deliver_now
      message = SolidMail::Message.last

      expect {
        delete solid_mail.message_path(message.id)
      }.to change { SolidMail::Message.count }.by(-1)

      expect(response).to redirect_to(solid_mail.messages_path)
    end

    it 'allows clearing all emails' do
      3.times { TestMailer.test_email.deliver_now }

      expect(SolidMail::Message.count).to eq(3)

      delete solid_mail.clear_all_messages_path

      expect(SolidMail::Message.count).to eq(0)
      expect(response).to redirect_to(solid_mail.messages_path)
    end
  end
end