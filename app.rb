require 'sinatra'
require 'sequel'

DB = Sequel.connect('postgres://admin:password123@localhost/app')  # INVALID: hardcoded

get '/user/:id' do
  # INVALID: SQL injection
  user = DB["SELECT * FROM users WHERE id = #{params[:id]}"].first
  user.to_json
end

post '/login' do
  # INVALID: timing attack vulnerable
  if params[:password] == "secret123"  # INVALID: hardcoded
    session[:user] = params[:username]
  end
end

get '/file' do
  # INVALID: path traversal
  send_file params[:path]
end

get '/exec' do
  # INVALID: command injection
  `#{params[:cmd]}`
end

configure do
  enable :sessions
  set :session_secret, 'super_secret'  # INVALID: weak secret
end
