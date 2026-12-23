#script oficial teste para executar no dsh
set name "Jamily" #isso é comentário sobre linha linha única, os comentários começam quando antes do #  há espaço ou quando # começa na linha
set age 18 
echo "Age: $age" #expande o id registrado no programa set com $
echo "name:$name" #expande o id registrado no programa set
#teste condicional 
set number = 23
if ($number>=20) 
    echo sim
else 
    echo falso
end 
#fazendo matemática no Shell com ?() ou $(()) ($(()) é alias sintático para ?())
echo ?($numero+4*2) 
