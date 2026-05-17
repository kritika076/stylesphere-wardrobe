<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
<title>Server Error - StyleSphere</title>
</head>
<body>

<div class="error-page">
    <h1>500</h1>
    <h2>Something Went Wrong 🔧</h2>
    <p>We're experiencing a technical issue. Please try again in a moment.</p>
    <a href="<%= request.getContextPath() %>/dashboard" class="btn">Go Back Home</a>
</div>

</body>
</html>
