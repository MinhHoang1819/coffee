<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    /* ===== COFFEE PRODUCT STYLE ===== */
    .product-card {
        border-radius: 16px;
        transition: transform .2s, box-shadow .2s;
    }

    .product-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 8px 25px rgba(0,0,0,.15);
    }

    .product-img {
        aspect-ratio: 1 / 1;
        object-fit: cover;
        border-top-left-radius: 16px;
        border-top-right-radius: 16px;
    }

    .price {
        font-weight: 600;
        color: #c07a3d;
        font-size: 18px;
    }

    .category-title {
        border-left: 5px solid #c07a3d;
        padding-left: 12px;
    }
    
    .category-title {
        color: white;
    }
</style>

<!-- ================= HIỂN THỊ TẤT CẢ DANH MỤC ================= -->
<c:if test="${id_category == null}">
    <c:forEach var="category" items="${listCategory}">
        <section class="container my-5">
            <header class="mb-4">
                <h3 class="category-title">${category.name}</h3>
            </header>

            <div class="row g-4">
                <c:forEach var="product" items="${listProduct}">
                    <c:if test="${category.id == product.id_category && product.status == true}">
                        <div class="col-xl-3 col-lg-4 col-md-6">
                            <div class="card product-card h-100">
                                <img src="assets/images/${product.image}"
                                     class="card-img-top product-img">

                                <div class="card-body d-flex flex-column">
                                    <h5 class="card-title">${product.name}</h5>
                                    <p class="price mb-3">
                                        ${product.price} $
                                    </p>
                                    <div class="mt-auto">
                                        <a href="
                                           <c:choose>
                                               <c:when test='${user == null}'>login</c:when>
                                               <c:otherwise>home?id_product=${product.id}</c:otherwise>
                                           </c:choose>"
                                           class="btn btn-warning w-100">
                                            ☕ Thêm vào giỏ
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:if>
                </c:forEach>
            </div>
        </section>
    </c:forEach>
</c:if>

<!-- ================= HIỂN THỊ THEO 1 DANH MỤC ================= -->
<c:if test="${id_category != null}">
    <c:forEach var="category" items="${listCategory}">
        <c:if test="${category.id == id_category}">
            <section class="container my-5">
                <header class="mb-4">
                    <h3 class="category-title">${category.name}</h3>
                </header>

                <div class="row g-4">
                    <c:forEach var="product" items="${listProduct}">
                        <c:if test="${category.id == product.id_category}">
                            <div class="col-xl-3 col-lg-4 col-md-6">
                                <div class="card product-card h-100">
                                    <img src="assets/images/${product.image}"
                                         class="card-img-top product-img">

                                    <div class="card-body d-flex flex-column">
                                        <h5 class="card-title">${product.name}</h5>

                                        <p class="price mb-3">
                                            ${product.price} $
                                        </p>

                                        <div class="mt-auto">
                                            <a href="
                                               <c:choose>
                                                   <c:when test='${user == null}'>login</c:when>
                                                   <c:otherwise>
                                                       home?id_product=${product.id}&id_category=${category.id}
                                                   </c:otherwise>
                                               </c:choose>"
                                               class="btn btn-warning w-100">
                                                🛒 Thêm vào giỏ
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                    </c:forEach>
                </div>
            </section>
        </c:if>
    </c:forEach>
</c:if>
