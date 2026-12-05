# Avaliação de Estoque com Docker

Cadastro e listagem de equipamentos de TI com PHP 8.2, Apache e MySQL 8.0.

## Executar

1. Inicie o Docker Desktop ou o Docker Engine com Compose v2.
2. Pare o Apache e o MySQL do XAMPP ou do Laragon. Se um projeto anterior usar a porta 8080, rode `docker compose down` na pasta daquele projeto.
3. Abra o terminal na pasta `avaliacao-estoque-docker` e execute:

   ```bash
   docker compose up -d --builddocker compose up -d --buil
   docker compose ps
   ```

4. Abra [http://localhost:8080](http://localhost:8080).
5. Preencha o campo **Equipamento** com um nome ou número de matrícula, por exemplo `Notebook Dell - Paola Vitória`. Informe o patrimônio `PAT-2026`, o laboratório `Lab 03` e a quantidade `1`, clique em **Cadastrar** e confira se o item aparece junto com os três equipamentos iniciais.

O serviço `web` aguarda a inicialização do serviço `db`. O MySQL importa `banco.sql` ao inicializar um volume vazio e guarda os registros no volume nomeado `dados_mysql_oficial`. A configuração `root/root` é a da atividade local.

O projeto usa um volume separado dos pacotes anteriores, que tinham outra estrutura de tabela.

## Parar o ambiente

```bash
docker compose down
```

Os dados continuam no volume para a próxima execução. Se a página não abrir, confira os serviços com `docker compose logs web db`.
