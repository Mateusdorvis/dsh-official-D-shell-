O que é D-Shell?

- Qual é o objetivo do D-Shell?
- Por que ele existe?
- Por que utilizar esta shell se já existem outras no mercado?
- Exemplos e explicações.

AVISO

O projeto ainda está em fase de desenvolvimento. Já é possível executar comandos simples, mas o gerenciamento de tarefas, pipelines, redirecionamentos e alguns programas interativos podem causar problemas ou até interromper o funcionamento da shell.

Instalação e utilização

Para utilizar o D-Shell, é necessário descompactar um dos arquivos disponíveis, de acordo com a arquitetura do seu processador:

- "dshx32.tar.gz" — para processadores que utilizam a arquitetura x86.
- "dshx64.tar.gz" — para processadores que utilizam a arquitetura x64.
- "dsharm64.tar" — para processadores que utilizam a arquitetura ARM64.

Observação: Os três arquivos contendo os binários são destinados exclusivamente a sistemas Linux.

Após descompactar o arquivo, basta executar o binário diretamente pelo diretório onde ele foi extraído, conforme os exemplos abaixo:

./dsh off

Inicia diretamente o modo de linha de comando, com o modo verboso desativado.

./dsh file off

Executa um script com o modo verboso desativado.

O que é D-Shell?

D-Shell é um software experimental de automação de tarefas para sistemas Linux e alguns BSD.

Qual é o objetivo do D-Shell?

O objetivo deste software é automatizar tarefas básicas de forma estruturada e previsível nos sistemas que ele suporta.

Por que ele existe?

O D-Shell existe porque shells tradicionais apresentam, em algumas situações, mensagens de erro difíceis de compreender.

Mensagens como "syntax error near token X" são pouco esclarecedoras, pois não explicam nem fornecem dicas sobre a causa do erro. Para quem está começando, esse tipo de situação pode representar uma dificuldade adicional.

O D-Shell apresenta uma abordagem diferente: informa o motivo do erro e também indica exatamente onde ele começou.

Compare os dois exemplos:

Bash:

echo )

Saída:

syntax error near token ')'

D-Shell:

echo )

Saída:

-dsh: unexpected token ): requires a '(' before.
-dsh: echo ->)<-

Por que utilizar esta shell se já existem outras no mercado?

O uso desta shell é destinado àqueles que desejam escrever seus scripts de automação de forma estruturada e previsível.

Exemplos e explicações

1. Condicional simples

Bash:

if [ 5 -eq 5 ]; then
    echo yes
fi

D-Shell:

if (5==5)
    print yes
end

No D-Shell, após a palavra-chave "if", deve-se sempre utilizar "()" para delimitar a condição, seguida do comando e da palavra-chave "end" para encerrar o bloco.

O operador "==" verifica se os dois valores são iguais.

2. Declaração de variáveis e expansão

Bash:

name='Jack'
age=18
echo $age $name

D-Shell:

set name 'Jack'
set age 18
print $age $name

Observação:

No Bash/sh (Bourne Shell), caso uma variável como "$VAR" não exista, o interpretador substitui seu conteúdo por uma string vazia.

No D-Shell, esse comportamento ocorre somente em expansões condicionais utilizando "?VAR".

Exemplo:

Bash/sh:

echo $VAR_NAO_EXISTENTE

D-Shell:

print ?VAR_NAO_EXISTENTE

3. Laço com foreach — repetição

Bash/sh:

for fruit in kiwi melancia maçã; do
    echo $fruit
done

D-Shell:

No D-Shell, não existe o laço "for"; em seu lugar, utiliza-se "foreach".

foreach (fruit; kiwi melancia maçã)
    print $fruit
end

Observação:

Após a palavra-chave "foreach", deve-se informar "(IDENTIFICADOR_NOME; elementos)", seguido do comando e da palavra-chave "end" para encerrar o bloco.

O "foreach" também oferece suporte à enumeração de índices e à iteração sobre mapas.

Exemplos:

Declaração de um mapa:

set mapa {
    "cidade": "Porto Alegre",
    "idade": 21,
    "nome": "Ana Carolina dos Santos"
}

Iteração sobre um mapa:

foreach (chave, valor; $mapa)
    print "chave:$chave, valor:$valor"
end

Enumeração de índices:

foreach (index fruit; kiwi melancia maçã)
    print $index $fruit
end

4. Laço com while — repetição

Bash/sh:

numero=0

while [ $numero -lt 10 ]; do
    echo $numero
    numero=$((numero+1))
done

D-Shell:

set numero = 0

while ($numero<10)
    print $numero
    chset numero++ # ou set numero = ?($numero + 1)
end

Observação:

"$(())" ou "?()" realiza operações matemáticas ou condicionais no D-Shell.

No contexto de uma condição, o operador "<" compara se o valor à esquerda é menor que o valor à direita.

5. Declaração de uma função com parâmetros

Bash/sh:

function soma() {
    a=$1
    b=$2
    echo $((a+b))
}

soma 5 6 # Chamada da função

D-Shell:

function soma(a,b)
    print ?($a+$b)
end

soma 5 6 # Chamada da função

Observação:

Caso uma função possua parâmetros declarados, o interpretador espera que a quantidade de argumentos fornecidos durante sua chamada seja igual à quantidade de parâmetros declarados.

6. Switch-case

O Bash/sh também possui suporte à estrutura "case".

Bash/sh:

numero=80

case "$numero" in
    80) echo sim ;;
    *) echo nenhum ;;
esac

D-Shell:

set numero = 80

switch ($numero)
    case 80:
        print sim
    default:
        print nenhum
end
