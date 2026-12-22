O que é D-Shell.
Qual objetivo do D-shell.
O porquê ele existe.
Porquê o uso desta shell sendo que já existem outras no mercado.
Exemplos e explicação.
 
O que é D-Shell?
D-Shell é um software de automação de tarefas experimental para sistemas Linux e alguns BSD.
Qual objetivo do D-shell?
O objetivo deste software é automatizar tarefas básicas de forma estruturada e previsível para sistemas que o mesmo suporta.
O porquê ele existe? 
D-Shell existe, pois shells tradicionais lançam alguns erros que não são entendíveis. Erros como “syntax error near token X” é uma péssima mensagem de erro, porque não explica e nem dá dicas sobre a razão daquele erro, e para quem é iniciante acaba enfrentando essa dificuldade. O D-shell tem um diferencial, já que informa o motivo do erro e ainda marca onde o erro começou. Compare os dois exemplos:
echo ) 
syntax error near token ‘)’
dsh:
echo )
-dsh: unexpected token ): requires a ‘(‘  before. 
-dsh: echo ->)<-
Porquê o uso desta shell sendo que já existem outras no mercado?
O uso desta shell é para àqueles que desejam escrever seus scripts de automação de forma estruturada e previsível. 
Exemplos e explicação 

Condicional simples 
bash: 
if [ 5 -eq 5 ]; then
    echo yes
fi
           dsh:
           if (5==5)
              print yes
           end
       No dsh, após a palavra chave if, deve-se sempre colocar () + comando + end, o operador == é igual, onde avalia se os dois conteúdos são iguais ou não.qqq
      2) declaração de variáveis  + expansão 
           bash:
           name=’Jack’
           age=18
           echo $age $name
           dsh:

            set name ‘Jack’
            set age 18 
            print $age $name
         Observação:
        No bash/sh (Bourne Shell) caso a $VAR não exista, o interpretador troca o $VAR por vazio. No dsh esse comportamento acontece somente em expansões condicionais usando ?VAR ex:
           bash/sh:
              echo $VAR_NAO_EXISTENTE #saída 
           dsh:
              print ?VAR_NAO_EXISTENTE #saída  
       3)  loop com for  - repetição de um laço.
            bash/sh:
                 for fruit in kiwi melancia maçã; do
                        echo $fruit
                 done
           dsh: (dsh não existe for, é foreach)
                foreach (fruit; kiwi melancia maçã)
                         print $fruit
                end
           observação: após a palavra-chave foreach, deve-se colocar (IDENTIFICADOR_NOME; elementos) + comando + end. O foreach também suporta enumeração de índices ou interpolação de mapas. Ex:
           set mapa {
           “cidade”: “Porto Alegre”,
           “idade”:21,
           “nome”: “Ana Carolina dos Santos”}
           foreach (chave, valor; $mapa)
                      print “chave:$chave, valor:$valor”
           end
           foreach (index fruit; kiwi melancia maçã)
                  print $index $fruit
           end 
                
     4)  Loop com while - repetição de um laço.
           bash/sh:
                numero=0
                while [ $numero -lt 10 ]; do
                      echo $numero
                      numero=$((numero+1))
                 done
          dsh:
                  set numero = 0
                  while ($numero<10)
                       print $numero
                       numero++ #ou set numero = ?($numero + 1)
                  end
          
       Observação: $(()) ou ?() realiza operações de matemática ou condicional no dsh, o operador < , no contexto de condicional compara se o a é menor que b.
      5) declarar uma função com parâmetros
                bash/sh:
                    function soma() {
                    a=$1
                    b=$2
                    echo $((a+b))
                    }
                   soma 5 6 #chamada 
                dsh:
                   function soma(a,b)
                         print ?($a+$b)
                   end
                   soma 5 6  #chamada 
        Observação: caso uma função tenha parâmetros, o interpretador espera que o número de argumentos seja igual a dos parâmetros declarados. 
       
    6) switch-case:
           bash/sh (bash/sh possuem case )
           numero=80
           case “$numero” in
           80) echo sim ;;
            *) echo nenhum ;;
          esac
          dsh:
             set numero = 80
             switch ($numero)
             case 80:
                 print sim
             default:
                  print nenhum 
             end
   
               
                   
     
  
         
