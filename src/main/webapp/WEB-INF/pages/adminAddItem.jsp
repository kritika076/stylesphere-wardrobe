<%@ page import="java.util.*" %>

<%
List<String[]> categories =
    (List<String[]>) request.getAttribute("categories");

if (categories == null) {
    categories = new ArrayList<>();
}

String pageName = "items";
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Item</title>
    <style>

        .form-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-top: 40px;
        }

        .form-card {
            background: white;
            padding: 40px;
            border-radius: 14px;
            border: 1px solid #ececec;
            width: 80%;
            max-width: 600px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.05);
        }

        .form-title {
            margin: 0 0 25px 0;
            font-size: 18px;
            color: #333;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .form-label {
            font-size: 13px;
            color: #666;
            font-weight: 500;
        }

        .form-input {
            padding: 11px 14px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
            background: white;
        }

        .form-input:focus {
            border-color: #a78bfa;
        }

        .form-btn-wrapper {
            display: flex;
            justify-content: center;
            margin-top: 10px;
        }

    </style>
</head>
<body>

<%@ include file="sidebar.jsp" %>

<div class="main">

    <div class="topbar">
        <h1>Add Item</h1>
        <p>Create new wardrobe item</p>
    </div>

    <div class="form-wrapper">

        <div class="form-card">

            <h2 class="form-title">Item Details</h2>

            <form method="post"
            action="<%=request.getContextPath()%>/admin/items">

                <input type="hidden" name="action" value="addItem">
                <input type="hidden" name="page" value="items">

                <!-- ROW 1 -->
                <div class="form-grid">

                    <div class="form-group">
                        <label class="form-label">Item Name</label>
                        <input type="text"
                        name="item_name"
                        
                        class="form-input"
                        required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Color</label>
                        <input type="text"
                        name="color"
                        
                        class="form-input"
                        required>
                    </div>

                </div>

                <!-- ROW 2 -->
                <div class="form-grid">

                    <div class="form-group">
                        <label class="form-label">Price (Rs)</label>
                        <input type="number"
                        name="price"
                        class="form-input"
                        required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Category</label>
                        <select name="category_id" class="form-input">
                            <% for(String[] c : categories){ %>
                                <option value="<%=c[0]%>"><%=c[1]%></option>
                            <% } %>
                        </select>
                    </div>

                </div>

                <!-- BUTTON -->
                <div class="form-btn-wrapper">
                    <button type="submit" class="btn add-btn">
                        + Add Item
                    </button>
                </div>

            </form>

        </div>

    </div>

</div>
<%@ include file="footer.jsp" %>
</body>
</html>