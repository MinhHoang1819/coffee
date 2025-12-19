<%-- 
    Document   : jumbotron
    Created on : Nov 24, 2025, 11:43:15 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<div class="bg-primary text-white py-5">
    <div class="container py-5">
        <h1>
            <c:if test="${id_category == null}">
                Best categories & <br>products in our store
            </c:if>
            <c:if test="${id_category != null}">
                <c:forEach items="${listCategory}" var="category">
                    <c:if test="${category.id == id_category}">
                        Best ${category.name} <br>in our store
                    </c:if>
                </c:forEach>
            </c:if>
        </h1>
        <p>Trendy Products, Factory Prices, Excellent Service</p>
        <button class="btn btn-outline-light">Learn more</button>
        <button class="btn btn-light shadow-0">Purchase now</button>
    </div>
</div>