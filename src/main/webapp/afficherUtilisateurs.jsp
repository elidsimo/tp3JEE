<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<html>
<head><title>Liste des utilisateurs</title></head>
<body>

<sql:setDataSource var="ds" driver="com.mysql.cj.jdbc.Driver"
                   url="jdbc:mysql://localhost:3306/databasejee"
                   user="root"
                   password="2003" />

<sql:query dataSource="${ds}" var="result">
    SELECT * FROM utilisateurs;
</sql:query>

<c:choose>
    <c:when test="${not empty result.rows}">
        <table border="1">
            <tr><th>ID</th><th>Nom</th><th>Email</th></tr>
            <c:forEach var="user" items="${result.rows}">
                <tr>
                    <td>${user.id}</td>
                    <td>${user.nom}</td>
                    <td>${user.email}</td>
                </tr>
            </c:forEach>
        </table>
    </c:when>
    <c:otherwise>
        <p>Aucun utilisateur trouvé.</p>
    </c:otherwise>
</c:choose>

</body>
</html>
