<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="hero-coffee text-white">
    <div class="overlay"></div>
    <div class="container position-relative py-5">
        <div class="row">
            <div class="col-lg-7">
                <h1 class="display-5 fw-bold">
                    <c:if test="${id_category == null}">
                        Thưởng thức cà phê <br>
                        <span class="text-warning">đậm vị – chuẩn gu</span>
                    </c:if>

                    <c:if test="${id_category != null}">
                        <c:forEach items="${listCategory}" var="category">
                            <c:if test="${category.id == id_category}">
                                ${category.name} <br>
                                <span class="text-warning">ngon nhất hôm nay</span>
                            </c:if>
                        </c:forEach>
                    </c:if>
                </h1>

                <p class="lead mt-3">
                    Cà phê rang xay nguyên chất – Giá hợp lý – Phục vụ tận tâm
                </p>

                <div class="mt-4">
                    <a href="menu" class="btn btn-warning btn-lg me-2">
                        ☕ Xem menu
                    </a>
                    <a href="order" class="btn btn-outline-light btn-lg">
                        🛒 Đặt hàng ngay
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>
<style>
.hero-coffee {
    background-image: url('https://images.unsplash.com/photo-1509042239860-f550ce710b93');
    background-size: cover;
    background-position: center;
    position: relative;
    min-height: 420px;
    display: flex;
    align-items: center;
}

.hero-coffee .overlay {
    position: absolute;
    inset: 0;
    background: rgba(60, 35, 20, 0.75); /* nâu cà phê */
}

.hero-coffee h1,
.hero-coffee p {
    text-shadow: 1px 1px 6px rgba(0,0,0,0.6);
}
</style>
