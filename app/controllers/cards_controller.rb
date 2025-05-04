class CardsController < ApplicationController
  def validate
    raw_input = params[:card_number] || ""

    raw_digits = raw_input.gsub(/\D/, "")
    raw_digits = raw_digits.slice(0, 16) if raw_digits.length > 16

    formatted_value = ""
    raw_digits.chars.each_slice(4).with_index do |slice, i|
      formatted_value << "-" if i > 0
      formatted_value << slice.join
    end

    @card_number = formatted_value
    @valid = raw_digits.length == 16 ? validate_card(raw_digits) : nil

    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
                 turbo_stream.replace("card_number_result", partial: "card_number", locals: { card_number: @card_number, valid: @valid }),
                 turbo_stream.update("card_digits", @card_number),
               ]
      end
      format.html
    end
  end

  def validate_card(card_number)
    digits = card_number.gsub(/\D/, "").split("").map(&:to_i).reverse

    sum = 0
    digits.each_with_index do |digit, i|
      if i.odd?
        digit *= 2
        digit -= 9 if digit > 9
      end
      sum += digit
    end

    (sum % 10).zero?
  end
end
