<%-- 
    Document   : navbar
    Created on : Nov 24, 2025, 11:42:52 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="data.utils.API" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<nav class="navbar navbar-expand-lg bg-body-tertiary section-content" style="padding: 0;">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">
            <h2>☕ Coffee</h2>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0" style="margin: 0 auto">
                <li class="nav-item">
                    <a class="nav-link active" aria-current="page" href="home">Home</a>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                        Category
                    </a>
                    <ul class="dropdown-menu">
                        <c:forEach var="category" items="${listCategory}">
                            <li><a class="dropdown-item" href="./home?id_category=${category.id}">
                                    ${category.name}
                                </a></li>
                            </c:forEach>
                    </ul>
                </li>
                <c:if test="${user == null}">
                    <li class="nav-item">
                        <a class="nav-link" href="login">Login</a>
                    </li>
                </c:if>
                <c:if test="${user != null}">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            Hi
                            <c:set var="s" value="${user.getName()}"></c:set>
                            <%
                                String name = (String) pageContext.getAttribute("s");
                                out.print(API.getName(name));
                            %>
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="#">Profile</a></li>
                            <li><a class="dropdown-item" href="./views/logout.jsp">Logout</a></li>
                        </ul>
                    </li>
                </c:if>
                <li class="nav-item">
                    <a class="nav-link" href="cart">
                        <img src="assets/icon/cart.png" width="30" height="30"/>
                        <i>${cart.size()}</i>
                    </a>
                </li>
            </ul>
            <form class="d-flex" role="search">
                <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search"/>
                <button class="btn btn-outline-success" type="submit">Search</button>
            </form>
        </div>
    </div>
</nav>

<style>
    .container-fluid {
        background: #3b141c;
    }

    .navbar .navbar-brand {
        color: white;
    }

    .navbar .nav-item .nav-link {
        padding: 10px 18px;
        color: white;
        font-size: 1.12rem;
        border-radius: 30px;
        transition: 0.3s ease;
    }

    .navbar .nav-item .nav-link:hover {
        color: #3b141c;
        background: #f3961c;
    }

    .section-content {
        margin: 0 auto;
        padding: 0 20px;
        max-width: 1300px;
    }
</style>