module SolidMail
  class MessagesController < ApplicationController
    def index
      all_messages = SolidMail::Message.all
      @messages = all_messages.sort_by(&:created_at).reverse

      if params[:search].present?
        @messages = @messages.select do |m|
          [m.subject, m.body, m.from, m.to].any? { |field| field&.downcase&.include?(params[:search].downcase) }
        end
      end

      if params[:start_date].present? && params[:end_date].present?
        start = Date.parse(params[:start_date])
        end_d = Date.parse(params[:end_date])
        @messages = @messages.select do |m|
          date = m.created_at.to_date
          date >= start && date <= end_d
        end
      end

      @messages = @messages.first(50) # Simple limit instead of pagination

      respond_to do |format|
        format.html
        format.json { render json: { html: render_to_string(partial: 'messages', formats: [:html]) } }
      end
    end

    def show
      @message = SolidMail::Message.find(params[:id])
    end

    def destroy
      @message = SolidMail::Message.find(params[:id])
      @message.destroy
      redirect_to solid_mail.messages_path, notice: 'Message deleted'
    end

    def clear_all
      SolidMail::Message.delete_all
      redirect_to solid_mail.messages_path, notice: 'All messages cleared'
    end
  end
end