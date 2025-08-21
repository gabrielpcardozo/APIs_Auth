require 'tty-prompt'
require_relative 'services'
require 'dotenv'
Dotenv.load('teste.env')

access_token = ENV['ACCESS_TOKEN']

def split
  puts "\n --------"
end

def terminal(access_token)
  prompt = TTY::Prompt.new

  puts 'Olá! Bem-vindo à API Spotify.'
  puts 'O que deseja fazer com a nossa API, hoje?'

  system_choices = [
    { name: 'Visualizar conta.', value: 1 },
    { name: 'Criar uma playlist.', value: 2 },
    { name: 'Editar conta', value: 3 },
    { name: 'Deletar uma playlist.', value: 4 },
    { name: 'Exit.', value: 5 }
  ]

  loop do
    input_prompt = prompt.select("Escolha uma opção: \n", system_choices)

    case input_prompt
    when 1
      split
      puts 'Visualizando informações do usuário...'
      puts format_profile(access_token)
      puts "\n Sua conta possui #{list_playlist(access_token).size} playlists."
    when 2
      split
      puts "Criando uma nova playlist..."
      create_playlist(access_token)
    when 3
      split
      puts "Editando informações da conta..."
      # Implemente a edição de dados aqui
    when 4
      split
      puts "Deletar uma playlist..."
      playlist_name = prompt.ask("Digite o nome da playlist que deseja deletar:")
      delete_playlist(access_token, playlist_name)
    when 5
      puts "Saindo..."
      break
    end

    config_choices = [
      { name: 'Sair', value: 1 },
      { name: 'Voltar ao menu principal', value: 2 }
    ]

    input_config = prompt.select('Opções:', config_choices)
    break if input_config == 1
  end
end



terminal(access_token)