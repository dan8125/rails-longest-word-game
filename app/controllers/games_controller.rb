require 'open-uri'
require 'json'

class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { ('a'..'z').to_a.sample }
  end

  def score
    @word = params[:word].downcase
    @letters = params[:letters].split("")

    if !included_in_grid?
      @result = "Sorry but #{@word.upcase} can't be built out of #{@letters.join(" ").upcase}."
    elsif !english_word?(@word)
      @result = "Sorry but #{@word.upcase} does not seem to be a valid English word."
    else
      @result = "Congratulations! #{@word.upcase} is a valid English word!"
    end
  end

  private

  def included_in_grid?
    word_letters = @word.split("")

    word_letters.all? do |letter|
      letters_needed = word_letters.count(letter)
      letters_available = @letters.count(letter)
      letters_needed <= letters_available
    end
  end

  def english_word?(word)
    url = "https://dictionary.lewagon.com/#{word}"
    response = URI.open(url).read
    data = JSON.parse(response)
    data["found"]
  end
end
