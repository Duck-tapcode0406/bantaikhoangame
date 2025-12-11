<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<!-- Import Header -->
<c:import url="/inc/header.jsp" />

<!-- Import Header Top -->
<c:import url="/inc/header-top.jsp" />

<!-- Import Navbar Main -->
<c:import url="/inc/navbar-main.jsp" />

<style>
.acc-vip-page {
    max-width: 1600px;
    margin: 0 auto;
    padding: 40px 20px;
}

.vip-page-header {
    text-align: center;
    margin-bottom: 40px;
    padding-bottom: 30px;
    border-bottom: 3px solid rgba(139, 92, 246, 0.3);
}

.vip-page-title {
    font-size: 42px;
    font-weight: 900;
    color: #8b5cf6;
    margin: 0 0 15px 0;
    font-family: "Orbitron", sans-serif;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 15px;
}

.vip-page-title i {
    color: #fbbf24;
    font-size: 36px;
}

.vip-page-subtitle {
    color: #a0a0b0;
    font-size: 16px;
    margin: 0;
}

.vip-accounts-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
    gap: 25px;
    margin-bottom: 40px;
}

.vip-account-card {
    background: #16213e;
    border: 2px solid rgba(139, 92, 246, 0.3);
    border-radius: 16px;
    overflow: hidden;
    transition: all 0.3s ease;
    display: flex;
    flex-direction: column;
}

.vip-account-card:hover {
    transform: translateY(-5px);
    border-color: #8b5cf6;
    box-shadow: 0 8px 30px rgba(139, 92, 246, 0.3);
}

.vip-card-image {
    width: 100%;
    height: 200px;
    background: linear-gradient(135deg, #8b5cf6, #3b82f6);
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
}

.vip-card-image img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.vip-card-content {
    padding: 20px;
    flex: 1;
    display: flex;
    flex-direction: column;
    gap: 15px;
}

.vip-card-title {
    font-size: 20px;
    font-weight: 900;
    color: #8b5cf6;
    margin: 0;
    font-family: "Orbitron", sans-serif;
    text-transform: uppercase;
}

.vip-card-info {
    display: flex;
    flex-direction: column;
    gap: 8px;
    font-size: 14px;
    color: #a0a0b0;
}

.vip-info-item {
    display: flex;
    justify-content: space-between;
}

.vip-info-label {
    color: #a0a0b0;
}

.vip-info-value {
    color: #3b82f6;
    font-weight: bold;
}

.vip-card-price {
    font-size: 28px;
    font-weight: 900;
    color: #3b82f6;
    font-family: "Orbitron", sans-serif;
    margin-top: auto;
    padding-top: 15px;
    border-top: 1px solid rgba(139, 92, 246, 0.2);
}

.vip-card-btn {
    padding: 12px 20px;
    background: linear-gradient(135deg, #8b5cf6, #3b82f6);
    color: white;
    text-decoration: none;
    border-radius: 8px;
    text-align: center;
    font-weight: bold;
    font-size: 14px;
    transition: all 0.3s ease;
    display: block;
}

.vip-card-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 15px rgba(139, 92, 246, 0.4);
    color: white;
}

.empty-vip-accounts {
    text-align: center;
    padding: 80px 20px;
    background: #16213e;
    border: 2px solid rgba(139, 92, 246, 0.3);
    border-radius: 16px;
}

.empty-vip-accounts i {
    font-size: 80px;
    color: #8b5cf6;
    opacity: 0.5;
    margin-bottom: 20px;
}

.empty-vip-accounts h3 {
    color: #ffffff;
    font-size: 24px;
    margin-bottom: 10px;
}

.empty-vip-accounts p {
    color: #a0a0b0;
    font-size: 16px;
}

@media (max-width: 1200px) {
    .vip-accounts-grid {
        grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    }
}

@media (max-width: 768px) {
    .vip-accounts-grid {
        grid-template-columns: 1fr;
    }
    
    .vip-page-title {
        font-size: 28px;
        flex-direction: column;
    }
}
</style>

<div class="container-fluid my-5">
    <div class="acc-vip-page">
        <div class="vip-page-header">
            <h1 class="vip-page-title">
                <i class="fas fa-crown"></i>
                ACC VIP GIÁ TRỊ CAO
            </h1>
            <p class="vip-page-subtitle">Tổng hợp tất cả tài khoản VIP giá trị từ 20 triệu trở lên</p>
        </div>
        
        <c:if test="${listVipAccount != null && listVipAccount.size() > 0}">
            <div class="vip-accounts-grid">
                <c:forEach items="${listVipAccount}" var="account">
                    <div class="vip-account-card">
                        <div class="vip-card-image">
                            <img src="${account.image != null && account.image != '' ? baseURL.concat('/assets/images/').concat(account.image) : baseURL.concat('/assets/images/default-account.jpg')}" 
                                 alt="${account.accountName}"
                                 onerror="this.src='${baseURL}/assets/images/default-account.jpg'"/>
                        </div>
                        
                        <div class="vip-card-content">
                            <h3 class="vip-card-title">
                                ${account.accountName != null ? account.accountName : 'LIÊN QUÂN VIP'.concat(account.id)}
                            </h3>
                            
                            <div class="vip-card-info">
                                <div class="vip-info-item">
                                    <span class="vip-info-label">Tướng:</span>
                                    <span class="vip-info-value">${account.numChampions}</span>
                                </div>
                                <div class="vip-info-item">
                                    <span class="vip-info-label">Skin:</span>
                                    <span class="vip-info-value">${account.numSkins}</span>
                                </div>
                                <div class="vip-info-item">
                                    <span class="vip-info-label">Rank:</span>
                                    <span class="vip-info-value">${account.rank != null ? account.rank : 'N/A'}</span>
                                </div>
                            </div>
                            
                            <div class="vip-card-price">
                                <fmt:formatNumber value="${account.price}" maxFractionDigits="0" type="number"/>₫
                            </div>
                            
                            <a href="chitiet?id=${account.id}" class="vip-card-btn">
                                <i class="fas fa-eye"></i> Xem Chi Tiết
                            </a>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
        
        <c:if test="${listVipAccount == null || listVipAccount.size() == 0}">
            <div class="empty-vip-accounts">
                <i class="fas fa-crown"></i>
                <h3>Chưa có acc VIP nào</h3>
                <p>Hiện tại chưa có tài khoản VIP nào trong hệ thống</p>
            </div>
        </c:if>
    </div>
</div>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />







