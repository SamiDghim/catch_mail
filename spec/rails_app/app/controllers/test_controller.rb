class TestController < ApplicationController
  def index
    render plain: "Test App Home"
  end

  def send_email
    TestMailer.test_email.deliver_now
    render plain: "Email sent!"
  end
end