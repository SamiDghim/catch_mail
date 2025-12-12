require 'rails_helper'

RSpec.describe 'CatchMail::MessagesController', type: :request do

  let(:mail) do
    Mail.new do
      from 'sender@example.com'
      to 'recipient@example.com'
      subject 'Test Subject'
      body 'Test body content'
    end
  end

  let!(:message) do
    CatchMail::DeliveryMethod.new.deliver!(mail)
    CatchMail::Message.last
  end

  describe 'GET #index' do
    it 'returns http success' do
      get catch_mail.messages_path
      expect(response).to have_http_status(:success)
    end

    it 'shows messages' do
      get catch_mail.messages_path
      expect(response).to have_http_status(:success)
      expect(response.body).to include('Test Subject')
    end

    context 'with search parameter' do
      it 'filters messages by search term' do
        get catch_mail.messages_path, params: { search: 'Test' }
        expect(response).to have_http_status(:success)
        expect(response.body).to include('Test Subject')
      end

      it 'returns empty when search term not found' do
        get catch_mail.messages_path, params: { search: 'nonexistent' }
        expect(response).to have_http_status(:success)
        expect(response.body).not_to include('Test Subject')
      end
    end

    context 'with date filters' do
      it 'filters messages by date range' do
        start_date = 1.day.ago.to_date
        end_date = Date.tomorrow

        get catch_mail.messages_path, params: { start_date: start_date, end_date: end_date }
        expect(response).to have_http_status(:success)
        expect(response.body).to include('Test Subject')
      end
    end

    context 'JSON response' do
      it 'returns JSON with html' do
        get catch_mail.messages_path, params: { format: :json }
        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key('html')
      end
    end
  end

  describe 'GET #show' do
    it 'returns http success' do
      get catch_mail.message_path(message.id)
      expect(response).to have_http_status(:success)
    end

    it 'shows message content' do
      get catch_mail.message_path(message.id)
      expect(response).to have_http_status(:success)
      expect(response.body).to include('Test Subject')
      expect(response.body).to include('sender@example.com')
    end

    context 'with invalid id' do
      it 'returns not found' do
        get catch_mail.message_path('invalid')
        expect(response).to have_http_status(:not_found)
      end
    end
  end

  describe 'DELETE #destroy' do
    it 'deletes the message' do
      expect {
        delete catch_mail.message_path(message.id)
      }.to change { CatchMail::Message.count }.by(-1)
    end

    it 'redirects to index' do
      delete catch_mail.message_path(message.id)
      expect(response).to redirect_to(catch_mail.messages_path)
    end
  end

  describe 'DELETE #clear_all' do
    it 'clears all messages' do
      expect {
        delete catch_mail.clear_all_messages_path
      }.to change { CatchMail::Message.count }.to(0)
    end

    it 'redirects to index' do
      delete catch_mail.clear_all_messages_path
      expect(response).to redirect_to(catch_mail.messages_path)
    end
  end
end