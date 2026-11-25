
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    // configura a leitura dos dados recebidos em UTF-8
    request.setCharacterEncoding("UTF-8");

    // recebe os dados enviados pelo formulário HTML
    String nome = request.getParameter("nome");
    String telefone = request.getParameter("telefone");
    String produto = request.getParameter("produto");
    String descricao = request.getParameter("personalizacao");
    String prazo = request.getParameter("data");

    // recebe a quantidade como texto pra converter dps (n sei pq mas o chat falou pra faze)
    String quantidadeTexto = request.getParameter("quantidade");

    try {

        // converte a quantidade de texto para número inteiro
        int quantidade = Integer.parseInt(quantidadeTexto);

        // carrega o driver JDBC do MySQL que tive que baixar
        Class.forName("com.mysql.cj.jdbc.Driver");

        // informações para conectar ao banco de dados
        String url = "jdbc:mysql://localhost:3306/caneca_artes";
        String usuario = "root";
        String senha = "";

        // conexão com o MySQL
        Connection conexao = DriverManager.getConnection(url, usuario, senha);

        // comando SQL para inserir os dados na tabela
        String sql = "INSERT INTO orcamentos " +
                     "(nome_cliente, telefone, produto, quantidade, descricao, prazo) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";

        // prepara o comando para receber os valores
        PreparedStatement comando = conexao.prepareStatement(sql);

        // substitui cada interrogação pelos respectivos dados
        comando.setString(1, nome);
        comando.setString(2, telefone);
        comando.setString(3, produto);
        comando.setInt(4, quantidade);
        comando.setString(5, descricao);
        comando.setDate(6, java.sql.Date.valueOf(prazo));

        // faz a inserção no banco de dados
        comando.executeUpdate();

        // fecha o comando e a conexão
        comando.close();
        conexao.close();

%>

        <h1>Orçamento enviado com sucesso!</h1>
        <p>Recebemos sua solicitação. Obrigado por escolher a Caneca e Artes!</p>
        <a href="index.html">Voltar ao início</a>

<%
    } catch (Exception erro) {

        // exibe uma mensagem caso aconteça algum problema
%>

        <h1>Não foi possível enviar seu orçamento.</h1>
        <p>Ocorreu um erro ao processar sua solicitação.</p>
        <a href="orçamento.html">Voltar ao formulário</a>

        <p>Erro técnico: <%= erro.getMessage() %></p>
        // esse aqui acho bom deixar enquanto n ta pronto mas depois tira

<%
    }
%>
