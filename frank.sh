#!/usr/bin/env bash

# -----------------------------------------------------------------------
# Projeto   : Frank 
# Arquivo   : frank.sh
# Descrição : Script para pegar metadados de filmes do OMDB - Frank - In Memorian - Um dos grandes personagens do cineclubismo brasileiro
# Versão    : 0.0.3
# Data      : 16/10/2026 - 15:49
# Autor     : Alan Fernandes <4lan7ernandes@proton.me>
# Licença   : GNU/GPL v3.0
# -----------------------------------------------------------------------
# Uso: frank.sh "filme"
# -----------------------------------------------------------------------

# PROCEDIMENTOS DE VALIDAÇÃO
msg_erro[1]='Número incorreto de parâmetros'
msg_erro[2]='Variável vazia'

#Função para encerrar script com mensagem de erro
erro() {
	echo ${msg_erro[$1]}
	echo "uso: frank.sh 'Título do Filme'"
	exit $1
}

# FUNÇÃO PARA ARMAZENAR A CHAVE DA API NO BASHRC
chave_api() {
	
	menu_chave() {

		titulo='ESCOLHA A FORMA COMO VOCÊ QUER TRABALHAR COM A CHAVE API DO OMDB 
		Você pode usar o pass para armazenar a chave api ou pode adicionar ao bashrc'

		# Vetor do menu
		menu=(pass bashrc sair)

		# Limpa o terminal
		clear

		# Exibe o titulo
		echo "$titulo"

		select opt in ${menu[@]}; do

			# Sai do loop se escolher opção igual ao 
			# Número de elementos do vetor 'menu'
			[[ $REPLY == ${#menu[@]} ]] && break

			# Qualquer opção maior do que o número de
			# Elementos do vetor é invalida
			[[ $REPLY -gt ${#menu[@]} ]] && {
				# Informa opção inválida
				echo 'Você deve escolher:
				      1) pass
				      2) bashrc
				      3) sair '
		        } || {
			       # Exibe o número e a string da escolha
			       echo "Você escolheu $REPLY: ${opt,,}"

			       [[ $REPLY == '1' ]] && {
				       # Se escolher o pass, verifica se está instalado, caso contrário, instala
                                       verifica_instalacao=$(dpkg -l | grep -o $opt)

				       apt update && apt install $opt -y &>/dev/null
                       	}
		        
		        
	
	}


	read -p 'Você já tem uma chave api no OMBD? [y/N] ' omdb_chave

	[[ $ombd_chave == 'y' ]] || [[ -z $omdb_chave ]] &&

}

# FORMATAÇÃO DA URL
# Passa $1 para o sed e troca espaço por + e coloca dentro da variável $filme
filme=$(sed -E 's| |\+|g' <<< $1)      

url_format() {
	# Troca titulo por $filme e coloca dentro da variável $omdb   
	omdb=$(sed -E "s|\=.*([\&])|=$1/\1|g; s| |%20|g" <<< "https://www.omdbapi.com/?t=titulo\&apikey=a18669d5")         
}

# FORMATAÇÃO DOS METADADOS 
metadados_format() {
	# Coloca os metadados do $filme em $metadadosfilmes
	metadadosfilmes=$(curl -s $omdb)                                                                      

	# Coloca o campo do pôster do filme dentro de $poster
	poster=$(grep --color -Eo 'https.+\.jpg' <<< $metadadosfilmes)
	                         
	dadosordenados=$(sed -E 's|\,+|\n|g ;                                                     # Tudo que for seguido de vírgula, acrescenta nova linha
				             s|"||g ;                                                         # Apaga aspas
				             s|\{||g ;                                                        # Apaga {
				             s|\}||g ;                                                        # Apaga }
				             s|\n([0-9]+)|,\1|g ;                                             # Substitui \n por vírgula seguida de (numeros)
			            	 s|:([[:alnum:]])|: \1|g ;                                        # Coloca um espaço em tudo que for seguido de :
			             	 s|\n ||g;                                                        # Remove \n
			            	 s|([a-z])([A-Z])|\1; \2|g ;                                      # Coloca ;+espaço entre ([a-z])([A-Z])
			            	 s|imdb; |IMDB|g ;                                                # Troca imdb; por IMDB
			             	 s|Box; |Box|g  ;                                                 # Retira o ; de Box
			                 s|Poster.+\.jpg||g' <<< $metadadosfilmes)                        # Apaga a url do poster

	# Envia dados ordenados para o sed removendo as linhas vazias
	sed -E '/^$/d' <<< "$dadosordenados"
} 

# Valida o número de parâmetros, encerrando a execução caso seja diferente de 1
[[ $# -ne 1 ]] && erro 1

# Valida se a variável $filme ($PS1) tem contéudo, encerrando caso seja vazia e dando continuidade caso contrário
if [[ -z $filme ]]; then
	echo "Variável vazia"
	erro 2
else
       	url_format $filme && metadados_format
fi









