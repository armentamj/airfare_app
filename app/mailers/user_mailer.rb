class UserMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.user_mailer.verification.subject
  #
  def verification
    @user = user
    @token = user.generate_token_for(:email_verification)
    mail(to: @user.email_address, subject: "Verify your email address")

    mail to: "to@example.org"
  end

  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.user_mailer.password_reset.subject
  #
  def password_reset
    @user = user
    @token = user.generate_token_for(:password_reset)
    mail(to: @user.email_address, subject: "Reset your password")
  end
end
