<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Page Not Found - StyleSphere</title>
</head>
<body>

<div class="error-page">
    <h1>404</h1>
    <h2>Page Not Found 😕</h2>
    <p>The page you are looking for doesn't exist or has been moved.</p>
    <a href="<%= request.getContextPath() %>/dashboard" class="btn">Go Back Home</a>
</div>

</body>
</html>
