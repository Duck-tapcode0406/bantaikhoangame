<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<!-- Import Header -->
<c:import url="/inc/header.jsp" />

<!-- Import Header Top -->
<c:import url="/inc/header-top.jsp" />

<!-- Import Navbar Main -->
<c:import url="/inc/navbar-main.jsp" />

<!-- Import Jumbotron -->
<c:import url="/inc/jumbotron.jsp" />

<!-- Import Category Grid -->
<c:import url="/inc/category-grid.jsp" />

<!-- VIP Accounts Section -->
<div class="container-fluid my-5">
    <div class="vip-accounts-section">
        <div class="vip-accounts-header">
            <h2 class="vip-section-title">
                <i class="fas fa-crown"></i> ACC VIP GIÁ TRỊ CAO
            </h2>
            <a href="accvip" class="btn-view-all">
                XEM FULL KHO ACC VIP <i class="fas fa-arrow-right"></i>
            </a>
        </div>
        
        <div class="vip-accounts-horizontal-scroll">
            <div class="vip-accounts-row">
                <c:forEach items="${listVipAccount}" var="account">
                    <div class="vip-account-card-horizontal">
                        <div class="vip-card-header">
                            ${account.accountName != null ? account.accountName : 'LIÊN QUÂN VIP'.concat(account.id)}
                        </div>
                        <div class="vip-card-image-section">
                            <img src="${account.image != null && account.image != '' ? baseURL.concat('/assets/images/').concat(account.image) : baseURL.concat('/assets/images/default-account.jpg')}" 
                                 alt="${account.accountName}" 
                                 class="vip-card-image"
                                 onerror="this.src='${baseURL}/assets/images/default-account.jpg'"/>
                        </div>
                        <div class="vip-card-body">
                            <h3 class="vip-card-title">
                                ${account.accountName != null ? account.accountName : 'LIÊN QUÂN VIP'.concat(account.id)}
                            </h3>
                            <div class="vip-card-info">
                                <span class="vip-info-item">Tướng: <strong>${account.numChampions}</strong></span>
                                <span class="vip-info-item">Skin: <strong>${account.numSkins}</strong></span>
                                <span class="vip-info-item">Rank: <strong>${account.rank != null ? account.rank : 'N/A'}</strong></span>
                            </div>
                            <div class="vip-card-price">
                                <fmt:formatNumber value="${account.price}" maxFractionDigits="0" type="number"/>₫
                            </div>
                            <a href="chitiet?id=${account.id}" class="vip-card-btn">
                                Xem Chi Tiết
                            </a>
                        </div>
                    </div>
                </c:forEach>
                
                <c:if test="${listVipAccount == null || listVipAccount.size() == 0}">
                    <div class="no-vip-accounts">
                        <p>Chưa có acc VIP nào</p>
                    </div>
                </c:if>
            </div>
        </div>
        
        <div class="vip-scroll-hint" style="text-align: center; margin-top: 15px; color: #a0a0b0; font-size: 14px;">
            <i class="fas fa-arrows-alt-h"></i> Kéo qua trái/phải để xem thêm
        </div>
    </div>
</div>

<style>
.vip-accounts-section {
    max-width: 1600px;
    margin: 0 auto;
    padding: 0 20px;
}

.vip-accounts-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 30px;
    padding-bottom: 20px;
    border-bottom: 2px solid rgba(139, 92, 246, 0.3);
}

.vip-section-title {
    font-size: 32px;
    font-weight: 900;
    color: #8b5cf6;
    margin: 0;
    font-family: "Orbitron", sans-serif;
    display: flex;
    align-items: center;
    gap: 15px;
}

.vip-section-title i {
    color: #fbbf24;
}

.btn-view-all {
    padding: 12px 30px;
    background: linear-gradient(135deg, #8b5cf6, #3b82f6);
    color: white;
    text-decoration: none;
    border-radius: 8px;
    font-weight: bold;
    font-size: 14px;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    gap: 10px;
}

.btn-view-all:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
    color: white;
}

.vip-accounts-horizontal-scroll {
    overflow-x: auto;
    overflow-y: hidden;
    padding-bottom: 20px;
    scrollbar-width: thin;
    scrollbar-color: #8b5cf6 #0a0a0f;
}

.vip-accounts-horizontal-scroll::-webkit-scrollbar {
    height: 8px;
}

.vip-accounts-horizontal-scroll::-webkit-scrollbar-track {
    background: #0a0a0f;
    border-radius: 4px;
}

.vip-accounts-horizontal-scroll::-webkit-scrollbar-thumb {
    background: #8b5cf6;
    border-radius: 4px;
}

.vip-accounts-horizontal-scroll::-webkit-scrollbar-thumb:hover {
    background: #7c3aed;
}

.vip-accounts-row {
    display: flex;
    gap: 25px;
    padding: 10px 0;
    width: max-content;
}

.vip-account-card-horizontal {
    width: 280px;
    flex-shrink: 0;
    background: #16213e;
    border: 2px solid rgba(139, 92, 246, 0.3);
    border-radius: 16px;
    overflow: hidden;
    transition: all 0.3s ease;
    display: flex;
    flex-direction: column;
}

.vip-account-card-horizontal:hover {
    transform: translateY(-5px);
    border-color: #8b5cf6;
    box-shadow: 0 8px 30px rgba(139, 92, 246, 0.3);
}

.vip-card-header {
    background: linear-gradient(135deg, #8b5cf6, #3b82f6);
    padding: 15px 20px;
    color: white;
    font-weight: bold;
    font-size: 16px;
    text-align: center;
    font-family: "Orbitron", sans-serif;
}

.vip-card-image-section {
    width: 100%;
    height: 200px;
    background: #0a0a0f;
    overflow: hidden;
}

.vip-card-image {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.vip-card-body {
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
    display: block;
}

.vip-info-item strong {
    color: #3b82f6;
    font-weight: bold;
}

.vip-card-price {
    font-size: 24px;
    font-weight: 900;
    color: #3b82f6;
    font-family: "Orbitron", sans-serif;
    margin-top: auto;
}

.vip-card-btn {
    padding: 10px 20px;
    background: linear-gradient(135deg, #8b5cf6, #3b82f6);
    color: white;
    text-decoration: none;
    border-radius: 8px;
    text-align: center;
    font-weight: bold;
    font-size: 14px;
    transition: all 0.3s ease;
}

.vip-card-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 15px rgba(139, 92, 246, 0.4);
    color: white;
}

.no-vip-accounts {
    padding: 60px 40px;
    text-align: center;
    color: #a0a0b0;
    font-size: 16px;
}

@media (max-width: 768px) {
    .vip-accounts-header {
        flex-direction: column;
        align-items: flex-start;
        gap: 15px;
    }
    
    .vip-section-title {
        font-size: 24px;
    }
    
    .btn-view-all {
        width: 100%;
        justify-content: center;
    }
    
    .vip-account-card-horizontal {
        width: 250px;
    }
}
</style>

<!-- Import Body (Search, Filter, Account List) -->
<c:import url="/inc/body.jsp" />

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />

