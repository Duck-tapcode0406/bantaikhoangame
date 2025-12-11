<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<style>
.page-title {
  font-size: 32px;
  font-weight: 900;
  color: #8b5cf6;
  margin-bottom: 30px;
  font-family: "Orbitron", sans-serif;
  text-align: center;
}

.orders-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
  max-width: 1200px;
  margin: 0 auto;
}

.order-card {
  background: #ffffff;
  border: 2px solid #e5e5e5;
  border-radius: 16px;
  padding: 25px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
}

.order-card:hover {
  border-color: #8b5cf6;
  box-shadow: 0 8px 30px rgba(139, 92, 246, 0.2);
  transform: translateY(-2px);
}

.order-card-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 20px;
  padding-bottom: 15px;
  border-bottom: 2px solid #e5e5e5;
  flex-wrap: wrap;
  gap: 15px;
}

.order-header-left {
  flex: 1;
}

.order-id {
  color: #1a1a2e;
  margin: 0 0 8px 0;
  font-size: 20px;
  font-weight: bold;
  font-family: "Orbitron", sans-serif;
}

.order-code {
  color: #666666;
  font-size: 14px;
  margin: 0 0 8px 0;
}

.order-date {
  color: #666666;
  margin: 0;
  font-size: 14px;
  display: flex;
  align-items: center;
  gap: 8px;
}

.order-header-right {
  flex: 0 0 auto;
}

.order-status-badge {
  padding: 8px 20px;
  border-radius: 20px;
  font-weight: bold;
  font-size: 12px;
  text-transform: uppercase;
  display: inline-block;
}

.status-pending {
  background: rgba(251, 191, 36, 0.2);
  color: #fbbf24;
  border: 2px solid #fbbf24;
}

.status-completed {
  background: rgba(16, 185, 129, 0.2);
  color: #10b981;
  border: 2px solid #10b981;
}

.status-cancelled {
  background: rgba(239, 68, 68, 0.2);
  color: #ef4444;
  border: 2px solid #ef4444;
}

.order-card-body {
  margin-bottom: 20px;
}

.order-account-info {
  display: flex;
  gap: 20px;
  margin-bottom: 20px;
  padding: 20px;
  background: #f9f9f9;
  border-radius: 12px;
}

.account-image {
  width: 100px;
  height: 100px;
  border-radius: 8px;
  overflow: hidden;
  background: linear-gradient(135deg, #8b5cf6, #3b82f6);
  flex-shrink: 0;
}

.account-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.account-details {
  flex: 1;
}

.account-name {
  color: #1a1a2e;
  margin: 0 0 10px 0;
  font-size: 18px;
  font-weight: bold;
  font-family: "Orbitron", sans-serif;
}

.account-specs {
  color: #666666;
  margin: 0;
  font-size: 14px;
}

.order-summary {
  display: flex;
  justify-content: space-between;
  padding: 15px 20px;
  background: #f9f9f9;
  border-radius: 8px;
  flex-wrap: wrap;
  gap: 15px;
}

.summary-item {
  display: flex;
  gap: 10px;
}

.summary-label {
  color: #666666;
  font-weight: 500;
}

.summary-value {
  color: #1a1a2e;
  font-weight: bold;
}

.summary-value.price {
  color: #ef4444;
  font-family: "Orbitron", sans-serif;
  font-size: 18px;
}

.order-card-footer {
  display: flex;
  justify-content: flex-end;
}

.btn-view-detail {
  padding: 12px 25px;
  background: linear-gradient(135deg, #8b5cf6, #7c3aed);
  color: white;
  text-decoration: none;
  border-radius: 8px;
  font-weight: bold;
  transition: all 0.3s ease;
  display: inline-flex;
  align-items: center;
  gap: 8px;
}

.btn-view-detail:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
  color: white;
}

.empty-orders {
  text-align: center;
  padding: 80px 20px;
  background: #ffffff;
  border: 2px solid #e5e5e5;
  border-radius: 16px;
  max-width: 600px;
  margin: 0 auto;
}

.empty-icon {
  font-size: 80px;
  color: #a0a0b0;
  margin-bottom: 20px;
}

.empty-orders h2 {
  color: #1a1a2e;
  margin-bottom: 15px;
}

.empty-orders p {
  color: #666666;
  margin-bottom: 30px;
}

.btn-shop-now {
  display: inline-block;
  padding: 12px 30px;
  background: linear-gradient(135deg, #8b5cf6, #7c3aed);
  color: white;
  text-decoration: none;
  border-radius: 8px;
  font-weight: bold;
  transition: all 0.3s ease;
  display: inline-flex;
  align-items: center;
  gap: 8px;
}

.btn-shop-now:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
  color: white;
}

@media (max-width: 768px) {
  .order-card-header {
    flex-direction: column;
  }
  
  .order-account-info {
    flex-direction: column;
  }
  
  .account-image {
    width: 100%;
    height: 200px;
  }
  
  .order-summary {
    flex-direction: column;
  }
}
</style>

<!-- Import Header -->
<c:import url="/inc/header.jsp" />

<!-- Import Header Top -->
<c:import url="/inc/header-top.jsp" />

<!-- Import Navbar Main -->
<c:import url="/inc/navbar-main.jsp" />

<!-- Breadcrumb -->
<div class="container-fluid my-3">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb-custom">
            <li class="breadcrumb-item"><a href="${baseURL}/trangchu">Trang chủ</a></li>
            <li class="breadcrumb-item active">Lịch sử đơn hàng</li>
        </ol>
    </nav>
</div>

<!-- Order History Section -->
<div class="container-fluid my-5">
    <h1 class="page-title">Lịch Sử Đơn Hàng</h1>
    
    <c:if test="${orders != null && orders.size() > 0}">
        <div class="orders-list">
            <c:forEach items="${orders}" var="order">
                <div class="order-card">
                    <div class="order-card-header">
                        <div class="order-header-left">
                            <h3 class="order-id">Đơn hàng #${order.id}</h3>
                            <p class="order-code">Mã: ${order.orderCode}</p>
                            <p class="order-date">
                                <i class="fas fa-calendar"></i>
                                <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                            </p>
                        </div>
                        <div class="order-header-right">
                            <span class="order-status-badge status-${order.status}">
                                <c:choose>
                                    <c:when test="${order.status == 'completed'}">Hoàn thành</c:when>
                                    <c:when test="${order.status == 'pending'}">Đang xử lý</c:when>
                                    <c:otherwise>${order.status}</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                    </div>
                    
                    <div class="order-card-body">
                        <c:if test="${order.account != null}">
                            <div class="order-account-info">
                                <div class="account-image">
                                    <img src="${order.account.image != null && order.account.image != '' ? baseURL.concat('/assets/images/').concat(order.account.image) : baseURL.concat('/assets/images/default-account.jpg')}" 
                                         alt="${order.account.accountName}"/>
                                </div>
                                <div class="account-details">
                                    <h4 class="account-name">
                                        ${order.account.accountName != null ? order.account.accountName : 'LIÊN QUÂN VIP'.concat(order.account.id)}
                                    </h4>
                                    <p class="account-specs">
                                        Tướng: ${order.account.numChampions} | 
                                        Skin: ${order.account.numSkins} | 
                                        Rank: ${order.account.rank != null ? order.account.rank : 'N/A'}
                                    </p>
                                </div>
                            </div>
                        </c:if>
                        
                        <div class="order-summary">
                            <div class="summary-item">
                                <span class="summary-label">Phương thức:</span>
                                <span class="summary-value">${order.paymentMethod}</span>
                            </div>
                            <div class="summary-item">
                                <span class="summary-label">Tổng tiền:</span>
                                <span class="summary-value price">
                                    <fmt:formatNumber value="${order.totalPrice}" maxFractionDigits="0" type="number"/>₫
                                </span>
                            </div>
                        </div>
                    </div>
                    
                    <div class="order-card-footer">
                        <a href="chitietdonhang?id=${order.id}" class="btn-view-detail">
                            <i class="fas fa-eye"></i> Xem Chi Tiết
                        </a>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>
    
    <c:if test="${orders == null || orders.size() == 0}">
        <div class="empty-orders">
            <i class="fas fa-shopping-bag empty-icon"></i>
            <h2>Bạn chưa có đơn hàng nào</h2>
            <p>Hãy mua sắm để tạo đơn hàng đầu tiên của bạn</p>
            <a href="${baseURL}/trangchu" class="btn-shop-now">
                <i class="fas fa-shopping-cart"></i> Mua Ngay
            </a>
        </div>
    </c:if>
</div>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />
