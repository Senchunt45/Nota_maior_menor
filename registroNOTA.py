# Algoritmo: Maior e Menor Nota
# Autor original: Bruno Ferreira
# Recriação em Python

print("-----------------------------------------------")
print("Escola Santa Paciência")
print("-----------------------------------------------")

# 1. Entrada da quantidade de alunos
while True:
    try:
        qtde = int(input("Quantos alunos a turma tem? (1 a 50): "))
        if 1 <= qtde <= 50:
            break
        else:
            print("Quantidade inválida. Insira um número entre 1 e 50.")
    except ValueError:
        print("Digite apenas números inteiros.")

# Listas para armazenar dados
alunos = []
notas = []

# 2. Leitura dos dados e busca da maior e menor nota
for i in range(qtde):
    print("-------------------")
    print(f"ALUNO {i + 1}")

    nome = input("Nome do aluno: ")
    nota = float(input(f"Nota de {nome}: "))

    alunos.append(nome)
    notas.append(nota)

    if i == 0:
        # Inicialização com o primeiro aluno
        maior_nota = nota
        menor_nota = nota
        indice_maior = 0
        indice_menor = 0
    else:
        if nota > maior_nota:
            maior_nota = nota
            indice_maior = i

        if nota < menor_nota:
            menor_nota = nota
            indice_menor = i

# 3. Saída dos resultados
print("-----------------------------------------------")
print("RESULTADO:")
print(f"A maior nota é: {maior_nota:.2f}")
print(f"O aluno(a) que obteve a maior nota foi: {alunos[indice_maior]}")
print("---")
print(f"A menor nota é: {menor_nota:.2f}")
print(f"O aluno(a) que obteve a menor nota foi: {alunos[indice_menor]}")
print("-----------------------------------------------")
