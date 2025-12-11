<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<!-- 3 Banner nhỏ phía trên -->
<div class="container-fluid my-3">
    <div class="row g-3">
        <div class="col-md-4">
            <div class="promo-banner bg-blue-gradient">
                <i class="fas fa-money-bill-wave promo-banner-icon"></i>
                <h4 class="promo-banner-title">CỘNG TIỀN TỰ ĐỘNG 24/7</h4>
                <p class="promo-banner-description">KHÔNG MẤT PHÍ</p>
                <a href="#" class="btn-promo">NHẤN VÀO NẠP</a>
            </div>
        </div>
        <div class="col-md-4">
            <div class="promo-banner bg-cyan-gradient">
                <i class="fas fa-check-circle promo-banner-icon"></i>
                <h4 class="promo-banner-title">DUYỆT TỰ ĐỘNG 24/7</h4>
                <p class="promo-banner-description">KHÔNG MẤT PHÍ</p>
                <a href="#" class="btn-promo">NHẤN VÀO NẠP</a>
            </div>
        </div>
        <div class="col-md-4">
            <div class="promo-banner bg-red-gradient">
                <i class="fas fa-percent promo-banner-icon"></i>
                <h4 class="promo-banner-title">MẤT PHÍ -23%</h4>
                <p class="promo-banner-description">GIẢM GIÁ ĐẶC BIỆT</p>
                <a href="#" class="btn-promo">NHẤN VÀO NẠP</a>
            </div>
        </div>
    </div>
</div>


