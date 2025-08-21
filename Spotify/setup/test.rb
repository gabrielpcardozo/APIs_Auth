require_relative 'services'
Dotenv.load('teste.env')

access_token = ENV['ACCESS_TOKEN']

puts format_profile(access_token)
