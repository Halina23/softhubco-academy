# Exercícios SoftHub - Fase 1: Linux & Git (Aula 1)

Pasta de laboratório: `~/lab_terminal` (todos os testes são feitos aqui).

## Checklist

- [x] 1. Criar a pasta de testes: `mkdir -p ~/lab_terminal && cd ~/lab_terminal`
- [x] 2. Gerar um log simulado com 50 linhas (códigos 200, 404, 500) → `acessos.log`
- [x] 3. Pipeline `grep` + `awk` + `sort` + `uniq -c` para listar os status mais frequentes
- [x] 4. `sed -i` para alterar uma palavra no arquivo e conferir com `git diff` ou `cat`
- [x] 5. Redirecionar um erro simulado para `erros.log`, com o STDOUT indo para `/dev/null`
- [x] 6. Busca recursiva com `grep -rn --exclude-dir`, ignorando pastas específicas

## Comandos usados

### Item 1
```bash
mkdir -p ~/lab_terminal && cd ~/lab_terminal
```

### Item 2
```bash
codigos=(200 404 500); for i in $(seq 1 50); do echo "$(date '+%Y-%m-%d %H:%M:%S') GET /pagina$i HTTP/1.1 ${codigos[$RANDOM % 3]}" >> acessos.log; done
wc -l acessos.log
head -5 acessos.log
```

### Item 3
```bash
grep "HTTP" acessos.log | awk '{print $NF}' | sort | uniq -c | sort -rn
```

Resultado (26/11/2026): 20 × 200, 16 × 500, 14 × 404 = 50 linhas.

### Item 4
```bash
git init
git add acessos.log
git commit -m "log original com 50 linhas"   # "foto" antes de alterar
sed 's/GET/POST/g' acessos.log | head -3     # prévia: só mostra, não altera
sed -i 's/GET/POST/g' acessos.log            # -i grava no arquivo
git diff --word-diff                         # mostra [-GET-]{+POST+}
```

- `-i` é uma opção (onde vai o resultado: arquivo em vez de tela). `s/antigo/novo/g` é a receita (substituir em todas as ocorrências).
- Sair do `git diff` com `q`. Ctrl+Z só pausa (ver com `jobs`, trazer com `fg`).
- `git restore acessos.log` desfaz alterações não commitadas.

### Item 5
```bash
ls acessos.log arquivo_que_nao_existe                          # as duas saídas na tela
ls acessos.log arquivo_que_nao_existe > /dev/null              # só o erro fica na tela
ls acessos.log arquivo_que_nao_existe > /dev/null 2> erros.log # tela vazia
cat erros.log                                                  # o erro está no arquivo
```

- STDOUT (canal 1) = resultado normal; STDERR (canal 2) = erros.
- `>` redireciona só o canal 1; `2>` redireciona o canal 2. `/dev/null` descarta o texto (não apaga arquivo nenhum).
- Lógica: descartar o "deu certo" (ruído) e guardar o que deu errado (o que precisa de ação).
- `2>>` acumula erros no arquivo em vez de sobrescrever.

### Item 6
```bash
mkdir -p app config node_modules
echo "ERRO: falha ao conectar no banco" > app/servidor.log
echo "porta=8080 ERRO de configuracao" > config/app.conf
echo "ERRO interno de uma biblioteca" > node_modules/lib.js
ls -R                                               # lista as subpastas também
grep -rn "ERRO" .                                   # 3 resultados
grep -rn --exclude-dir=node_modules "ERRO" .        # 2 resultados
grep -rn --exclude-dir={node_modules,.git} "ERRO" . # várias pastas (sem espaço)
```

- `-r` entra nas subpastas; `-n` mostra o número da linha; `-i` ignora maiúsculas.
- Resultado: `arquivo:linha:texto encontrado`.
