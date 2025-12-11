<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<!-- 2 Banner thông tin bên dưới banner chính -->
<div class="container-fluid my-4">
    <div class="row g-4">
        <!-- Banner trái: Đồng hành trọn đời -->
        <div class="col-md-6">
            <div class="info-banner bg-blue-gradient">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <h3 class="info-banner-title">ĐỒNG HÀNH TRỌN ĐỜI</h3>
                        <p class="info-banner-text">
                            MUA ACC GIÁ HỜI - ĐỒNG HÀNH TRỌN ĐỜI<br>
                            CHÍNH SÁCH BẢO MẬT – HỖ TRỢ TRỌN ĐỜI MIỄN PHÍ
                        </p>
                        <a href="#" class="btn-info-banner">
                            <i class="fas fa-hand-point-right"></i> ĐỌC NGAY ĐI
                        </a>
                    </div>
                    <div class="col-md-4 text-center">
                        <div class="info-banner-icon-wrapper square">
                            <span>BEST<br>CHOICE<br>DatArena.com</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Banner phải: Chia sẻ quan trọng -->
        <div class="col-md-6">
            <div class="info-banner bg-red-gradient">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <div class="info-banner-icon-large">
                            <i class="fas fa-exclamation-triangle info-banner-warning-icon"></i>
                        </div>
                        <h3 class="info-banner-title">CHIA SẺ QUAN TRỌNG</h3>
                        <p class="info-banner-text">
                            LÀM CÁCH NÀO ĐỂ PHÒNG TRÁNH SHOP LỪA ĐẢO?<br>
                            CÁCH KIỂM TRA ĐỂ BIẾT SHOP CÓ UY TÍN HAY KHÔNG?
                        </p>
                        <a href="#" class="btn-info-banner">
                            <i class="fas fa-eye"></i> XEM NHANH
                        </a>
                    </div>
                    <div class="col-md-4 text-center">
                        <div class="info-banner-icon-box">
                            <i class="fas fa-book info-banner-icon"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>


