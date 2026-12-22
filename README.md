# dsh-official-D-shell-
Official repository of the Dsh (D-Shell) project
1. What is D-Shell?

2. What is the goal of D-Shell?

3. Why does it exist?

4. Why use this shell when other shells already exist?

5. Examples and explanations

What is D-Shell?

D-Shell is an experimental task automation software designed for Linux systems and some BSD systems.

What is the goal of D-Shell?

The goal of this software is to automate basic tasks in a structured and predictable way on the systems it supports.

Why does it exist?

D-Shell exists because traditional shells sometimes produce error messages that are difficult to understand. Messages such as syntax error near token X are poor error messages because they neither explain the reason behind the error nor provide any hints about what caused it. Beginners often struggle with this kind of feedback.

D-Shell has a distinctive feature: it explains why an error occurred and highlights where the error started.

Compare the following examples:

Bash:

echo )

syntax error near token ')'

D-Shell:

echo )

-dsh: unexpected token ): requires a '(' before.

-dsh: echo ->)<-

Why use this shell when other shells already exist?

This shell is intended for those who want to write automation scripts in a structured and predictable way.

Examples and explanations

1. Simple conditional

Bash:

if [ 5 -eq 5 ]; then
    echo yes
fi

D-Shell:

if (5==5)
    print yes
end

In D-Shell, the if keyword must always be followed by () containing the condition, then the command, and finally end to close the block.

The == operator checks whether the two values are equal.

2. Variable declaration and expansion

Bash:

name='Jack'
age=18

echo $age $name

D-Shell:

set name 'Jack'
set age 18

print $age $name

Note:

In Bash/sh (Bourne Shell), if $VAR does not exist, the interpreter replaces it with an empty value.

In D-Shell, this behavior only occurs with conditional expansions using ?VAR.

For example:

Bash/sh:

echo $NON_EXISTENT_VAR
# Output:

D-Shell:

print ?NON_EXISTENT_VAR
# Output:

3. For loop

A loop is used to repeat a set of commands.

Bash/sh:

for fruit in kiwi watermelon apple; do
    echo $fruit
done

D-Shell:

D-Shell does not have a for loop. Instead, it uses foreach.

foreach (fruit; kiwi watermelon apple)
    print $fruit
end

Note:

After the foreach keyword, the expected syntax is:

(IDENTIFIER_NAME; elements) + commands + end

The foreach loop also supports index enumeration and map iteration.

For example:

set mapa {
    "cidade": "Porto Alegre",
    "idade": 21,
    "nome": "Ana Carolina dos Santos"
}

foreach (chave, valor; $mapa)
    print "chave:$chave, valor:$valor"
end

Enumerating indexes:

foreach (index fruit; kiwi watermelon apple)
    print $index $fruit
end

4. While loop

A loop used to repeat commands while a condition remains true.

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
    numero++ # or set numero = ?($numero + 1)
end

Note:

$(()) and ?() are used to perform mathematical or conditional operations in D-Shell.

The < operator, in a conditional context, checks whether the left-hand value is smaller than the right-hand value.

5. Declaring a function with parameters

Bash/sh:

function soma() {
    a=$1
    b=$2
    echo $((a+b))
}

soma 5 6 # Function call

D-Shell:

function soma(a,b)
    print ?($a+$b)
end

soma 5 6 # Function call

Note:

When a function declares parameters, the interpreter expects the number of supplied arguments to match the number of declared parameters.

6. Switch-case

Bash/sh supports case statements.

Bash/sh:

numero=80

case "$numero" in
    80) echo yes ;;
    *) echo none ;;
esac

D-Shell:

set numero = 80

switch ($numero)
    case 80:
        print yes

    default:
        print none
end
