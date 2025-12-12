require 'spec_helper'

RSpec.describe SolidMail::DeliveryMethod do
  let(:mail) do
    Mail.new do
      from 'sender@example.com'
      to 'recipient@example.com'
      subject 'Test Subject'
      body 'Test body content'
    end
  end

  describe '.deliver!' do
    it 'stores the email in the database' do
      expect {
        subject.deliver!(mail)
      }.to change { SolidMail::Message.count }.by(1)
    end

    it 'stores the correct email data' do
      subject.deliver!(mail)

      message = SolidMail::Message.last
      expect(message.from).to eq('sender@example.com')
      expect(message.to).to eq('recipient@example.com')
      expect(message.subject).to eq('Test Subject')
      expect(message.body).to eq('Test body content')
      expect(message.created_at).to be_a(Time)
    end

    it 'logs the email interception' do
      expect(Rails.logger).to receive(:info).with(/SolidMail: Email intercepted/)

      subject.deliver!(mail)
    end
  end
end