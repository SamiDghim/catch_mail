module CatchMail
  class Message
    attr_accessor :id, :from, :to, :subject, :body, :raw_message, :created_at, :updated_at

    @@messages = []
    @@next_id = 1

    def initialize(attributes = {})
      @id = @@next_id
      @@next_id += 1
      @from = attributes[:from]
      @to = attributes[:to]
      @subject = attributes[:subject]
      @body = attributes[:body]
      @raw_message = attributes[:raw_message]
      @created_at = Time.now
      @updated_at = Time.now
    end

    def save
      @@messages << self
      self
    end

    def self.create(attributes = {})
      new(attributes).save
    end

    def self.all
      @@messages
    end

    def self.find(id)
      @@messages.find { |m| m.id == id.to_i }
    end

    def self.order(created_at: :desc)
      if created_at == :desc
        @@messages.sort_by(&:created_at).reverse
      else
        @@messages.sort_by(&:created_at)
      end
    end

    def self.search(query)
      @@messages.select do |m|
        [m.subject, m.body, m.from, m.to].any? { |field| field&.downcase&.include?(query.downcase) }
      end
    end

    def self.filter_by_date(start_date, end_date)
      start = Date.parse(start_date)
      end_d = Date.parse(end_date)
      @@messages.select do |m|
        date = m.created_at.to_date
        date >= start && date <= end_d
      end
    end

    def self.delete_all
      @@messages.clear
      @@next_id = 1
    end

    def destroy
      @@messages.delete(self)
    end

    def self.limit(n)
      all.first(n)
    end

    def self.where(*args)
      # Simple implementation, not full AR
      all
    end

    def self.count
      @@messages.size
    end

    def self.last
      @@messages.max_by(&:created_at)
    end

    def self.first
      @@messages.min_by(&:created_at)
    end
  end
end