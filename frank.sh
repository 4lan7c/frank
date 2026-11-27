#!/usr/bin/env bash

# -----------------------------------------------------------------------
# Projeto   : Frank 
# Arquivo   : frank.sh
# Descrição : Script para pegar metadados de filmes do OMDB - Frank - In Memorian - Um dos grandes personagens do cineclubismo brasileiro
# Versão    : 0.0.2
# Data      : 16/10/2026 - 15:49
# Autor     : Alan Fernandes <4lan7ernandes@proton.me>
# Licença   : GNU/GPL v3.0
# -----------------------------------------------------------------------
# Uso: frank.sh "filme"
# -----------------------------------------------------------------------

# PROCEDIMENTOS DE VALIDAÇÃO

# FORMATAÇÃO DA URL
url_format() {
	# Passa $1 para o sed e troca espaço por + e coloca dentro da variável $filme
	filme=$(sed -E 's| |\+|g' <<< "$1")      

	# Troca titulo por $filme e coloca dentro da variável $omdb   
	omdb=$(sed -E "s|\=.*([\&])|=$filme/\1|g; s| |%20|g" <<< "https://www.omdbapi.com/?t=titulo\&apikey=a18669d5")         
}

# FORMATAÇÃO DOS METADADOS 
metadados_format() {
	# Coloca os metadados do $filme em $metadadosfilmes
	metadadosfilmes=$(curl -s $omdb)                                                                      

	# Coloca o campo do pôster do filme dentro de $poster
	poster=$(grep --color -Eo 'https.+\.jpg' <<< $metadadosfilmes)                                        

dadosordenados=$(sed -E 's|\,+|\n|g ;                                                                 # Tudo que for seguido de vírgula, acrescenta nova linha
                         s|"||g ;                                                                     # Apaga aspas
                         s|\{||g ;                                                                    # Apaga {
			             s|\}||g ;                                                                    # Apaga }
                         s|\n([0-9]+)|,\1|g ;                                                         # Substitui \n por vírgula seguida de (numeros)
<<<<<<< HEAD
		                 s|:([[:alnum:]])|: \1|g ;                                                    # Coloca um espaço em tudo que for seguido de :
			             s|\n ||g;                                                                    # Remove \n
			             s|([a-z])([A-Z])|\1; \2|g ;                                                  # Coloca ;+espaço entre ([a-z])([A-Z])
		             	 s|imdb; |IMDB|g ;                                                            # Troca imdb; por IMDB 
		            	 s|Box; |Box|g  ;                                                             # Retira o ; de Box
		            	 s|Poster.+\.jpg||g' <<< $metadadosfilmes)                                    # Apaga a url do poster
=======
		         s|:([[:alnum:]])|: \1|g ;                                                    # Coloca um espaço em tudo que for seguido de :
			 s|\n ||g;                                                                    # Remove \n
			 s|([a-z])([A-Z])|\1; \2|g ;                                                  # Coloca ;+espaço entre ([a-z])([A-Z])
			 s|imdb; |IMDB|g ;                                                            # Troca imdb; por IMDB 
			 s|Box; |Box|g  ;                                                             # Retira o ; de Box
			 s|Poster.+\.jpg||g' <<< $metadadosfilmes)                                    # Apaga a url do poster
}
<<<<<<< HEAD
>>>>>>> 1a2e60b (Fix syntax errors and clean up script formatting)
=======
>>>>>>> 1a2e60b8d25b422f021a58c7a66df882abbdac70

# Envia dados ordenados para o sed removendo as linhas vazias
sed -E '/^$/d' <<< "$dadosordenados"


  













