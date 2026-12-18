<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String url = "jdbc:postgresql://localhost:5432/duyuru_db";
    String user = "postgres";
    String password = "sifreniz";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String gonderen = request.getParameter("gonderen");
        String mesaj = request.getParameter("mesaj");
        if (gonderen != null && !gonderen.trim().isEmpty() && mesaj != null && !mesaj.trim().isEmpty()) {
            try (Connection conn = DriverManager.getConnection(url, user, password);
                 PreparedStatement ps = conn.prepareStatement(
                     "INSERT INTO t_duyurular (gonderen, mesaj) VALUES (?, ?)")) {
                ps.setString(1, gonderen.trim());
                ps.setString(2, mesaj.trim());
                ps.executeUpdate();
            } catch (Exception e) {
                out.println("<p style='color:red;'>Kayıt hatası: " + e.getMessage() + "</p>");
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Duyuru ve Mesaj Panosu</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f3f4f6; max-width: 650px; margin: 40px auto; padding: 0 16px; }
        form, .kart { background: #fff; padding: 18px; border-radius: 8px; box-shadow: 0 2px 6px rgba(0,0,0,0.06); margin-bottom: 16px; }
        input, textarea, button { width: 100%; padding: 10px; margin-top: 8px; box-sizing: border-box; }
        button { background: #2c4c47; color: #fff; border: none; border-radius: 4px; cursor: pointer; }
        .tarih { font-size: 12px; color: #666; }
    </style>
</head>
<body>
    <h2>Duyuru ve Mesaj Panosu</h2>
    <form method="POST" action="index.jsp">
        <input type="text" name="gonderen" placeholder="Adınız" required>
        <textarea name="mesaj" rows="3" placeholder="Duyuru veya mesajınız..." required></textarea>
        <button type="submit">Gönder</button>
    </form>

    <%
        try (Connection conn = DriverManager.getConnection(url, user, password);
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery("SELECT gonderen, mesaj, tarih FROM t_duyurular ORDER BY id DESC")) {
            while (rs.next()) {
    %>
        <div class="kart">
            <strong><%= rs.getString("gonderen") %></strong>
            <span class="tarih"> - <%= rs.getTimestamp("tarih") %></span>
            <p><%= rs.getString("mesaj") %></p>
        </div>
    <%
            }
        } catch (Exception e) {
            out.println("<p style='color:red;'>Listeleme hatası: " + e.getMessage() + "</p>");
        }
    %>
</body>
</html>
