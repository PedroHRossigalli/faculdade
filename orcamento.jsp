
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    // Configura a leitura dos dados recebidos em UTF-8
    request.setCharacterEncoding("UTF-8");

    // Recebe os dados enviados pelo formulário HTML
    String nome = request.getParameter("nome");
    String telefone = request.getParameter("telefone");
    String produto = request.getParameter("produto");
    String descricao = request.getParameter("personalizacao");
    String prazo = request.getParameter("data");

    // Recebe a quantidade como texto para converter depois
    String quantidadeTexto = request.getParameter("quantidade");

    try {

        // Converte a quantidade para número inteiro
        int quantidade = Integer.parseInt(quantidadeTexto);

        // Carrega o driver JDBC do MySQL
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Informações para conectar ao banco de dados
        String url = "jdbc:mysql://localhost:3306/caneca_artes";
        String usuario = "root";
        String senha = "";

        // Conexão com o MySQL
        Connection conexao = DriverManager.getConnection(url, usuario, senha);

        // Comando SQL para inserir os dados na tabela
        String sql = "INSERT INTO orcamentos " +
                     "(nome_cliente, telefone, produto, quantidade, descricao, prazo) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";

        // Prepara o comando para receber os valores
        PreparedStatement comando = conexao.prepareStatement(sql);

        // Substitui cada interrogação pelos respectivos valores
        comando.setString(1, nome);
        comando.setString(2, telefone);
        comando.setString(3, produto);
        comando.setInt(4, quantidade);
        comando.setString(5, descricao);
        comando.setDate(6, java.sql.Date.valueOf(prazo));

        // Faz a inserção no banco de dados
        comando.executeUpdate();

        // Fecha o comando e a conexão
        comando.close();
        conexao.close();

%>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Orçamento enviado</title>

    <style>
        body {
            margin: 0;
            min-height: 100vh;
            background-color: #ffdbe3;
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            box-sizing: border-box;
        }

        .caixa-resultado {
            background-color: white;
            width: 100%;
            max-width: 550px;
            padding: 40px;
            border-radius: 25px;
            text-align: center;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.15);
            box-sizing: border-box;
        }

        .caixa-resultado h1 {
            font-size: 28px;
            margin-bottom: 20px;
        }

        .caixa-resultado p {
            font-size: 16px;
            color: #666;
            line-height: 1.5;
            margin-bottom: 25px;
        }

        .sucesso h1 {
            color: #ff4bc0;
        }

        .botao-resultado {
            display: inline-block;
            background-color: #ff75cf;
            color: white;
            padding: 12px 25px;
            border-radius: 50px;
            text-decoration: none;
            transition: background-color 0.2s ease-in-out;
        }

        .botao-resultado:hover {
            background-color: #7e0083;
            color: white;
        }

        .erro h1 {
            color: #c03955;
        }

        .erro-tecnico {
            margin-top: 25px;
            font-size: 12px !important;
            color: #999 !important;
            overflow-wrap: anywhere;
        }
    </style>
</head>

<body>

    <div class="caixa-resultado sucesso">

        <h1>Orçamento enviado com sucesso!</h1>

        <p>
            Recebemos sua solicitação.<br>
            Obrigado por escolher a Caneca e Artes!
        </p>

        <a class="botao-resultado" href="index.html">
            Voltar ao início
        </a>

    </div>

</body>
</html>

<%
    } catch (Exception erro) {
%>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Erro no orçamento</title>

    <style>
        body {
            margin: 0;
            min-height: 100vh;
            background-color: #ffdbe3;
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            box-sizing: border-box;
        }

        .caixa-resultado {
            background-color: white;
            width: 100%;
            max-width: 550px;
            padding: 40px;
            border-radius: 25px;
            text-align: center;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.15);
            box-sizing: border-box;
        }

        .erro h1 {
            color: #c03955;
            font-size: 28px;
            margin-bottom: 20px;
        }

        .caixa-resultado p {
            font-size: 16px;
            color: #666;
            line-height: 1.5;
            margin-bottom: 25px;
        }

        .botao-resultado {
            display: inline-block;
            background-color: #ff75cf;
            color: white;
            padding: 12px 25px;
            border-radius: 50px;
            text-decoration: none;
            transition: background-color 0.2s ease-in-out;
        }

        .botao-resultado:hover {
            background-color: #7e0083;
            color: white;
        }

        .erro-tecnico {
            margin-top: 25px;
            font-size: 12px !important;
            color: #999 !important;
            overflow-wrap: anywhere;
        }
    </style>
</head>

<body>

    <div class="caixa-resultado erro">

        <h1>Não foi possível enviar seu orçamento.</h1>

        <p>
            Ocorreu um erro ao processar sua solicitação.
        </p>

        <a class="botao-resultado" href="orçamento.html">
            Voltar ao formulário
        </a>

        <p class="erro-tecnico">
            Erro técnico: <%= erro.getMessage() %>
        </p>

    </div>

</body>
</html>

<%
    }
%>
