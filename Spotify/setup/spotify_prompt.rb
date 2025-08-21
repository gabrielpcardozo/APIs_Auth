require 'tty-prompt'
require 'dotenv'
Dotenv.load('teste.env')

# Suas funções existentes aqui (as que você forneceu)
require_relative 'services'
# Função principal que exibe o menu

def menu_principal
  TTY::Prompt.new

  {
    'Procurar Playlist dentro da conta' => :procurar_playlist,
    'Procurar informações da conta' => :info_conta,
    'Visualizar todas as playlists da conta' => :ver_playlists,
    'Visualizar todas as músicas dentro de uma playlist' => :ver_musicas_playlist,
    'Criar uma playlist dentro da conta' => :criar_playlist,
    'Deletar uma playlist dentro da conta' => :deletar_playlist,
    'Atualizar uma playlist dentro da conta' => :atualizar_playlist,
    'Reordenar uma playlist dentro da conta' => :reordenar_playlist,
    'Sair' => :sair
  }
end

puts menu_principal

def menu_principal(access_token)
  prompt = TTY::Prompt.new

  choices = {
    'Procurar Playlist dentro da conta' => :procurar_playlist,
    'Procurar informações da conta' => :info_conta,
    'Visualizar todas as playlists da conta' => :ver_playlists,
    'Visualizar todas as músicas dentro de uma playlist' => :ver_musicas_playlist,
    'Criar uma playlist dentro da conta' => :criar_playlist,
    'Deletar uma playlist dentro da conta' => :deletar_playlist,
    'Atualizar uma playlist dentro da conta' => :atualizar_playlist,
    'Reordenar uma playlist dentro da conta' => :reordenar_playlist,
    'Sair' => :sair
  }

  loop do
    escolha = prompt.select('Selecione uma opção:', choices)

    case escolha
    when :procurar_playlist
      procurar_playlist(access_token, prompt)
    when :info_conta
      info_conta(access_token)
    when :ver_playlists
      ver_playlists(access_token)
    when :ver_musicas_playlist
      ver_musicas_playlist(access_token, prompt)
    when :criar_playlist
      criar_playlist(access_token, prompt)
    when :deletar_playlist
      deletar_playlist(access_token, prompt)
    when :atualizar_playlist
      atualizar_playlist(access_token, prompt)
    when :reordenar_playlist
      reordenar_playlist(access_token, prompt)
    when :sair
      puts 'Saindo...'
      break
    else
      puts 'Opção inválida.'
    end
  end
end

# Implementação das funções do menu
def procurar_playlist(access_token, prompt)
  playlist_name = prompt.ask('Digite o nome da playlist que deseja procurar:')
  playlist_id = get_playlist_id(access_token, playlist_name)
  if playlist_id
    puts "Playlist encontrada: #{playlist_name}, ID: #{playlist_id}"
  else
    puts 'Playlist não encontrada.'
  end
end
