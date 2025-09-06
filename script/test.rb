require 'net/http'
require "json"

def fetch_users
  uri = URI("https://jsonplaceholder.typicode.com/users")
  response = Net::HTTP.get_response(uri)
  res = JSON.parse(response.body)
  res
end

def def_ordered_users
  users = fetch_users
  users.sort_by { |user| user["name"] }
end

puts def_ordered_users