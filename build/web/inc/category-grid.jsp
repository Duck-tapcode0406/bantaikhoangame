<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<!-- Grid Categories -->
<div class="container-fluid my-5">
    <h2 class="category-grid-title">
        <i class="fas fa-th"></i> DANH MỤC TÀI KHOẢN
    </h2>
    <div class="category-grid-main">
        <!-- Row 1 -->
        <div class="category-card-main border-orange" onclick="window.location.href='danhmuc?max_price=300000'">
            <div class="category-icon-wrapper bg-orange">
                <i class="fas fa-tag"></i>
            </div>
            <h3 class="category-card-title">ACC GIÁ RẺ</h3>
            <p class="category-card-description">Acc giá dưới 300K</p>
        </div>
        
        <div class="category-card-main border-blue" onclick="window.location.href='danhmuc?min_price=300000&max_price=500000'">
            <div class="category-icon-wrapper bg-blue">
                <i class="fas fa-graduation-cap"></i>
            </div>
            <h3 class="category-card-title">ACC SINH VIÊN</h3>
            <p class="category-card-description">Giá acc 300K-500K</p>
        </div>
        
        <div class="category-card-main border-purple" onclick="window.location.href='danhmuc?min_price=500000&max_price=1000000'">
            <div class="category-icon-wrapper bg-purple">
                <i class="fas fa-star"></i>
            </div>
            <h3 class="category-card-title">ACC CẬN VIP</h3>
            <p class="category-card-description">Giá acc 500K-1tr</p>
        </div>
        
        <div class="category-card-main border-pink" onclick="window.location.href='danhmuc?min_price=1000000'">
            <div class="category-icon-wrapper bg-pink">
                <i class="fas fa-crown"></i>
            </div>
            <h3 class="category-card-title">ACC VIP GIÁ RẺ</h3>
            <p class="category-card-description">Acc giá trên 1tr</p>
        </div>
        
        <!-- Row 2 -->
        <div class="category-card-main border-red" onclick="window.location.href='danhmuc?sale=true'">
            <div class="category-badge">HOT</div>
            <div class="category-icon-wrapper bg-red">
                <i class="fas fa-fire"></i>
            </div>
            <h3 class="category-card-title">ACC XÃ KHO</h3>
            <p class="category-card-description">Acc giảm giá sâu</p>
        </div>
        
        <div class="category-card-main border-cyan" onclick="window.location.href='danhmuc?rank=Cao Thủ'">
            <div class="category-icon-wrapper bg-cyan">
                <i class="fas fa-trophy"></i>
            </div>
            <h3 class="category-card-title">ACC CAO THỦ</h3>
            <p class="category-card-description">Cao thủ mùa mới nhất</p>
        </div>
        
        <div class="category-card-main border-pink" onclick="window.location.href='danhmuc?min_champions=120'">
            <div class="category-icon-wrapper bg-pink">
                <i class="fas fa-users"></i>
            </div>
            <h3 class="category-card-title">ACC FULL TƯỚNG</h3>
            <p class="category-card-description">Acc trên 120 tướng</p>
        </div>
        
        <div class="category-card-main border-orange" onclick="window.location.href='danhmuc?min_runes=300'">
            <div class="category-icon-wrapper bg-orange">
                <i class="fas fa-gem"></i>
            </div>
            <h3 class="category-card-title">ACC FULL NGỌC</h3>
            <p class="category-card-description">Acc có 300v ngọc 3</p>
        </div>
        
        <!-- Row 3 -->
        <div class="category-card-main border-purple" onclick="window.location.href='danhmuc?min_skins=100&max_skins=199'">
            <div class="category-icon-wrapper bg-purple">
                <i class="fas fa-palette"></i>
            </div>
            <h3 class="category-card-title">ACC 100 SKIN</h3>
            <p class="category-card-description">Acc 100 đến 199 skin</p>
        </div>
        
        <div class="category-card-main border-blue" onclick="window.location.href='danhmuc?min_skins=200&max_skins=299'">
            <div class="category-icon-wrapper bg-blue">
                <i class="fas fa-paint-brush"></i>
            </div>
            <h3 class="category-card-title">ACC 200 SKIN</h3>
            <p class="category-card-description">Acc 200 đến 299 skin</p>
        </div>
        
        <div class="category-card-main border-pink" onclick="window.location.href='danhmuc?min_skins=300&max_skins=399'">
            <div class="category-icon-wrapper bg-pink">
                <i class="fas fa-star"></i>
            </div>
            <h3 class="category-card-title">ACC 300 SKIN</h3>
            <p class="category-card-description">Acc 300 đến 399 skin</p>
        </div>
        
        <div class="category-card-main border-orange" onclick="window.location.href='danhmuc?min_skins=400'">
            <div class="category-icon-wrapper bg-orange">
                <i class="fas fa-trophy"></i>
            </div>
            <h3 class="category-card-title">ACC 400 SKIN</h3>
            <p class="category-card-description">Acc có trên 400 skin</p>
        </div>
        
        <!-- Row 4 -->
        <div class="category-card-main border-green" onclick="window.location.href='danhmuc?has_namecard=true'">
            <div class="category-icon-wrapper bg-green">
                <i class="fas fa-id-card"></i>
            </div>
            <h3 class="category-card-title">ACC THẺ ĐỔI TÊN</h3>
            <p class="category-card-description">Acc nhiều thẻ đổi tên</p>
        </div>
        
        <div class="category-card-main border-cyan" onclick="window.location.href='danhmuc?badge=Chiến Tướng'">
            <div class="category-icon-wrapper bg-cyan">
                <i class="fas fa-medal"></i>
            </div>
            <h3 class="category-card-title">MÁC CHIẾN TƯỚNG</h3>
            <p class="category-card-description">Acc có mác chiến tướng</p>
        </div>
        
        <div class="category-card-main border-purple" onclick="window.location.href='danhmuc?badge=Chiến Thần'">
            <div class="category-icon-wrapper bg-purple">
                <i class="fas fa-award"></i>
            </div>
            <h3 class="category-card-title">MÁC CHIẾN THẦN</h3>
            <p class="category-card-description">Acc có mác chiến thần</p>
        </div>
        
        <div class="category-card-main border-yellow" onclick="window.location.href='danhmuc?min_gold=100000'">
            <div class="category-icon-wrapper bg-yellow">
                <i class="fas fa-coins"></i>
            </div>
            <h3 class="category-card-title">ACC 100K VÀNG</h3>
            <p class="category-card-description">Acc trên 100K vàng</p>
        </div>
        
        <!-- Row 5 -->
        <div class="category-card-main border-orange" onclick="window.location.href='danhmuc?max_price=100000'">
            <div class="category-icon-wrapper bg-orange">
                <i class="fas fa-dollar-sign"></i>
            </div>
            <h3 class="category-card-title">ACC DƯỚI 100K</h3>
            <p class="category-card-description">Acc LQ dưới 100K</p>
        </div>
        
        <div class="category-card-main border-blue" onclick="window.location.href='danhmuc?min_price=100000&max_price=199000'">
            <div class="category-icon-wrapper bg-blue">
                <i class="fas fa-dollar-sign"></i>
            </div>
            <h3 class="category-card-title">ACC 100K-199K</h3>
            <p class="category-card-description">Acc từ 100k đến 199k</p>
        </div>
        
        <div class="category-card-main border-purple" onclick="window.location.href='danhmuc?min_price=200000&max_price=299000'">
            <div class="category-icon-wrapper bg-purple">
                <i class="fas fa-dollar-sign"></i>
            </div>
            <h3 class="category-card-title">ACC 200K-299K</h3>
            <p class="category-card-description">Acc từ 200k đến 299k</p>
        </div>
        
        <div class="category-card-main border-pink" onclick="window.location.href='danhmuc?min_price=300000&max_price=399000'">
            <div class="category-icon-wrapper bg-pink">
                <i class="fas fa-dollar-sign"></i>
            </div>
            <h3 class="category-card-title">ACC 300K-399K</h3>
            <p class="category-card-description">Acc từ 300k đến 399k</p>
        </div>
        
        <!-- Row 6 -->
        <div class="category-card-main border-orange" onclick="window.location.href='danhmuc?min_price=400000&max_price=499000'">
            <div class="category-icon-wrapper bg-orange">
                <i class="fas fa-dollar-sign"></i>
            </div>
            <h3 class="category-card-title">ACC 400K-499K</h3>
            <p class="category-card-description">Acc từ 400k đến 499k</p>
        </div>
        
        <div class="category-card-main border-blue" onclick="window.location.href='danhmuc?min_price=500000&max_price=599000'">
            <div class="category-icon-wrapper bg-blue">
                <i class="fas fa-dollar-sign"></i>
            </div>
            <h3 class="category-card-title">ACC 500K-599K</h3>
            <p class="category-card-description">Acc từ 500k đến 599k</p>
        </div>
        
        <div class="category-card-main border-purple" onclick="window.location.href='danhmuc?min_price=600000&max_price=699000'">
            <div class="category-icon-wrapper bg-purple">
                <i class="fas fa-dollar-sign"></i>
            </div>
            <h3 class="category-card-title">ACC 600K-699K</h3>
            <p class="category-card-description">Acc từ 600k đến 699k</p>
        </div>
        
        <div class="category-card-main border-pink" onclick="window.location.href='danhmuc?min_price=700000&max_price=799000'">
            <div class="category-icon-wrapper bg-pink">
                <i class="fas fa-dollar-sign"></i>
            </div>
            <h3 class="category-card-title">ACC 700K-799K</h3>
            <p class="category-card-description">Acc từ 700k đến 799k</p>
        </div>
        
        <!-- Row 7 -->
        <div class="category-card-main border-orange" onclick="window.location.href='danhmuc?min_price=800000&max_price=899000'">
            <div class="category-icon-wrapper bg-orange">
                <i class="fas fa-dollar-sign"></i>
            </div>
            <h3 class="category-card-title">ACC 800K-899K</h3>
            <p class="category-card-description">Acc từ 800k đến 899k</p>
        </div>
        
        <div class="category-card-main border-blue" onclick="window.location.href='danhmuc?min_price=900000&max_price=999000'">
            <div class="category-icon-wrapper bg-blue">
                <i class="fas fa-dollar-sign"></i>
            </div>
            <h3 class="category-card-title">ACC 900K-999K</h3>
            <p class="category-card-description">Acc từ 900k đến 999k</p>
        </div>
        
        <div class="category-card-main border-purple" onclick="window.location.href='danhmuc?min_price=1000000&max_price=1999000'">
            <div class="category-icon-wrapper bg-purple">
                <i class="fas fa-dollar-sign"></i>
            </div>
            <h3 class="category-card-title">ACC 1000K-1999K</h3>
            <p class="category-card-description">Acc từ 1tr đến 1,99tr</p>
        </div>
        
        <div class="category-card-main border-pink" onclick="window.location.href='danhmuc?min_price=2000000'">
            <div class="category-icon-wrapper bg-pink">
                <i class="fas fa-dollar-sign"></i>
            </div>
            <h3 class="category-card-title">ACC TRÊN 2000K</h3>
            <p class="category-card-description">Acc có giá trên 2tr</p>
        </div>
    </div>
    
    <!-- Vòng quay may mắn - Card lớn hơn -->
    <div class="category-lucky-wheel-wrapper">
        <div class="category-card-lucky-wheel" onclick="window.location.href='vongquaymayman'">
            <div class="lucky-wheel-icon-wrapper">
                <i class="fas fa-dharmachakra"></i>
            </div>
            <h2 class="lucky-wheel-title">QUAY VÒNG QUAY MAY MẮN</h2>
            <p class="lucky-wheel-description">Nhận ngay phần thưởng hấp dẫn mỗi ngày!</p>
            <div class="lucky-wheel-badge">7.000₫</div>
        </div>
    </div>
</div>
