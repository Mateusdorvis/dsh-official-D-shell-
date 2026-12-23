What is D-Shell?

What is the purpose of D-Shell?

Why does it exist?

Why use this shell when there are already other shells on the market?

Examples and explanations

«WARNING

This project is still under development. You can already execute simple commands, but task management, pipelines, redirections, and some interactive programs may cause the shell to malfunction.»

Installation and usage

To use D-Shell, you must extract one of the available archives according to your processor architecture:

- "dshx32.tar.gz" — for processors using the x86 architecture (32-bit).
- "dshx64.tar.gz" — for processors using the x64 architecture (64-bit).
- "dsharm64.tar" — for processors using the ARM64 architecture.

Note: All three binary packages are intended exclusively for Linux systems.

After extracting the archive, simply execute the binary directly from the directory where it was extracted, as shown in the examples below:

./dsh off

Starts the command-line mode with verbose output disabled.

./dsh file off

Executes a script with verbose output disabled.

---

1. What is D-Shell?

D-Shell is experimental task automation software designed for Linux and some BSD systems.

2. What is the purpose of D-Shell?

The purpose of this software is to automate basic tasks in a structured and predictable way on supported systems.

3. Why does it exist?

D-Shell exists because traditional shells sometimes produce error messages that are difficult to understand.

Errors such as "syntax error near token X" are poor error messages because they neither explain the cause of the problem nor provide hints about what went wrong. Beginners, in particular, often struggle with this kind of feedback.

D-Shell has a different approach: it explains the reason for an error and highlights exactly where the error begins.

Compare the following examples:

Bash:

echo )

Output:

syntax error near token ')'

D-Shell:

echo )

Output:

-dsh: unexpected token ): requires a '(' before.
-dsh: echo ->)<-

The second message identifies the unexpected token, explains what is missing, and highlights the location of the problem.

4. Why use this shell when there are already other shells on the market?

D-Shell is intended for users who want to write automation scripts in a more structured and predictable way.

It offers an alternative approach to shell scripting, with explicit syntax rules and more informative error messages.

5. Examples and explanations

5.1 Simple conditional

Bash:

if [ 5 -eq 5 ]; then
    echo yes
fi

D-Shell:

if (5==5)
    print yes
end

In D-Shell, after the "if" keyword, you must always use "()" to enclose the condition, followed by the command and the "end" keyword to close the block.

The "==" operator checks whether both values are equal.

5.2 Variable declaration and expansion

Bash:

name='Jack'
age=18
echo $age $name

D-Shell:

set name 'Jack'
set age 18
print $age $name

Note:

In Bash/sh (Bourne Shell), if a variable such as "$VAR" does not exist, the interpreter replaces it with an empty value.

In D-Shell, this behavior occurs only with conditional expansions using "?VAR".

Example:

Bash/sh:

echo $VAR_DOES_NOT_EXIST

D-Shell:

print ?VAR_DOES_NOT_EXIST

Both examples produce empty output when the variable does not exist.

5.3 For loop (iteration)

Bash/sh:

for fruit in kiwi watermelon apple; do
    echo $fruit
done

D-Shell:

D-Shell does not use "for"; instead, it provides "foreach".

foreach (fruit; kiwi watermelon apple)
    print $fruit
end

Note:

After the "foreach" keyword, you must provide:

"(IDENTIFIER_NAME; elements)"

The block is then followed by the commands to execute and the "end" keyword.

"foreach" also supports index enumeration and map iteration.

Examples:

Map declaration:

set mapa {
    "cidade": "Porto Alegre",
    "idade": 21,
    "nome": "Ana Carolina dos Santos"
}

Map iteration:

foreach (chave, valor; $mapa)
    print "key:$chave, value:$valor"
end

Index enumeration:

foreach (index fruit; kiwi watermelon apple)
    print $index $fruit
end

5.4 While loop (repetition)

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
    chset numero++
    # Alternatively:
    # set numero = ?($numero + 1)
end

Note:

"$(())" or "?()" can be used to perform arithmetic or conditional operations in D-Shell.

Within a conditional expression, the "<" operator compares whether the left-hand value is less than the right-hand value.

5.5 Declaring a function with parameters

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

When a function declares parameters, the interpreter expects the number of arguments provided during the function call to match the number of declared parameters.

5.6 Switch-case

Bash/sh also provides "case" statements.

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

D-Shell uses "switch", "case", and "default" to organize multiple possible execution paths.
