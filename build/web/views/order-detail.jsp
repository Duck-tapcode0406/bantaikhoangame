<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<style>
.order-detail-container {
  max-width: 1000px;
  margin: 0 auto;
}

.order-detail-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 30px;
  flex-wrap: wrap;
  gap: 15px;
}

.order-detail-title {
  font-size: 32px;
  font-weight: 900;
  color: #8b5cf6;
  margin: 0;
  font-family: "Orbitron", sans-serif;
}

.order-code-badge {
  padding: 10px 20px;
  background: linear-gradient(135deg, #8b5cf6, #7c3aed);
  color: white;
  border-radius: 25px;
  font-weight: bold;
  display: flex;
  align-items: center;
  gap: 8px;
}

.order-detail-card {
  background: #ffffff;
  border: 2px solid #e5e5e5;
  border-radius: 16px;
  padding: 30px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
}

.order-info-section,
.account-info-section,
.buyer-info-section {
  margin-bottom: 30px;
  padding-bottom: 30px;
  border-bottom: 2px solid #e5e5e5;
}

.order-info-section:last-child,
.account-info-section:last-child,
.buyer-info-section:last-child {
  border-bottom: none;
  margin-bottom: 0;
  padding-bottom: 0;
}

.section-title {
  font-size: 20px;
  font-weight: bold;
  color: #1a1a2e;
  margin: 0 0 20px 0;
  display: flex;
  align-items: center;
  gap: 10px;
  font-family: "Orbitron", sans-serif;
}

.section-title i {
  color: #8b5cf6;
}

.info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
}

.info-item {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.info-label {
  color: #666666;
  font-size: 14px;
  font-weight: 500;
}

.info-value {
  color: #1a1a2e;
  font-size: 16px;
  font-weight: bold;
}

.price-value {
  color: #ef4444;
  font-family: "Orbitron", sans-serif;
  font-size: 20px;
}

.status-badge {
  display: inline-block;
  padding: 6px 15px;
  border-radius: 20px;
  font-size: 14px;
  font-weight: bold;
  text-transform: uppercase;
}

.status-completed {
  background: rgba(16, 185, 129, 0.2);
  color: #10b981;
  border: 2px solid #10b981;
}

.status-pending {
  background: rgba(251, 191, 36, 0.2);
  color: #fbbf24;
  border: 2px solid #fbbf24;
}

.account-detail-box,
.buyer-info-box {
  background: #f9f9f9;
  border-radius: 12px;
  padding: 20px;
}

.account-detail-row,
.buyer-info-row {
  display: flex;
  justify-content: space-between;
  padding: 12px 0;
  border-bottom: 1px solid #e5e5e5;
}

.account-detail-row:last-child,
.buyer-info-row:last-child {
  border-bottom: none;
}

.detail-label {
  color: #666666;
  font-weight: 500;
}

.detail-value {
  color: #1a1a2e;
  font-weight: bold;
}

.order-actions {
  display: flex;
  gap: 15px;
  margin-top: 30px;
  flex-wrap: wrap;
}

.btn-back-to-history,
.btn-view-account {
  flex: 1;
  min-width: 150px;
  padding: 12px 25px;
  border-radius: 8px;
  text-decoration: none;
  font-weight: bold;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
}

.btn-back-to-history {
  background: #1a1a2e;
  color: #ffffff;
  border: 2px solid #1a1a2e;
}

.btn-back-to-history:hover {
  background: #8b5cf6;
  border-color: #8b5cf6;
  color: white;
}

.btn-view-account {
  background: linear-gradient(135deg, #8b5cf6, #7c3aed);
  color: white;
  border: none;
}

.btn-view-account:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
  color: white;
}

.order-not-found {
  text-align: center;
  padding: 80px 20px;
  background: #ffffff;
  border: 2px solid #e5e5e5;
  border-radius: 16px;
  max-width: 600px;
  margin: 0 auto;
}

.order-not-found i {
  font-size: 80px;
  color: #ef4444;
  margin-bottom: 20px;
}

.order-not-found h2 {
  color: #1a1a2e;
  margin-bottom: 30px;
}

.btn-back {
  display: inline-block;
  padding: 12px 30px;
  background: linear-gradient(135deg, #8b5cf6, #7c3aed);
  color: white;
  text-decoration: none;
  border-radius: 8px;
  font-weight: bold;
  transition: all 0.3s ease;
}

.btn-back:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
  color: white;
}

@media (max-width: 768px) {
  .order-detail-header {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .info-grid {
    grid-template-columns: 1fr;
  }
  
  .order-actions {
    flex-direction: column;
  }
  
  .btn-back-to-history,
  .btn-view-account {
    width: 100%;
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
            <li class="breadcrumb-item"><a href="lichsudonhang">Lịch sử đơn hàng</a></li>
            <li class="breadcrumb-item active">Chi tiết đơn hàng</li>
        </ol>
    </nav>
</div>

<!-- Order Detail Section -->
<div class="container-fluid my-5">
    <c:if test="${order != null}">
        <div class="order-detail-container">
            <div class="order-detail-header">
                <h1 class="order-detail-title">Chi Tiết Đơn Hàng</h1>
                <div class="order-code-badge">
                    <i class="fas fa-receipt"></i> Mã đơn: ${order.orderCode}
                </div>
            </div>
            
            <div class="order-detail-card">
                <div class="order-info-section">
                    <h3 class="section-title">
                        <i class="fas fa-info-circle"></i> Thông Tin Đơn Hàng
                    </h3>
                    <div class="info-grid">
                        <div class="info-item">
                            <span class="info-label">Mã đơn hàng:</span>
                            <span class="info-value">#${order.id}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Mã giao dịch:</span>
                            <span class="info-value">${order.orderCode}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Ngày đặt:</span>
                            <span class="info-value">
                                <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                            </span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Phương thức thanh toán:</span>
                            <span class="info-value">${order.paymentMethod}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Trạng thái:</span>
                            <span class="info-value status-badge status-${order.status}">
                                <c:choose>
                                    <c:when test="${order.status == 'completed'}">Hoàn thành</c:when>
                                    <c:when test="${order.status == 'pending'}">Đang xử lý</c:when>
                                    <c:otherwise>${order.status}</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Tổng tiền:</span>
                            <span class="info-value price-value">
                                <fmt:formatNumber value="${order.totalPrice}" maxFractionDigits="0" type="number"/>₫
                            </span>
                        </div>
                    </div>
                </div>
                
                <c:if test="${order.account != null}">
                    <div class="account-info-section">
                        <h3 class="section-title">
                            <i class="fas fa-user-circle"></i> Thông Tin Tài Khoản
                        </h3>
                        <div class="account-detail-box">
                            <div class="account-detail-row">
                                <span class="detail-label">Tên tài khoản:</span>
                                <span class="detail-value">${order.account.accountName != null ? order.account.accountName : 'LIÊN QUÂN VIP'.concat(order.account.id)}</span>
                            </div>
                            <c:if test="${order.status == 'completed' && order.account.loginUsername != null && !empty order.account.loginUsername}">
                                <div class="account-detail-row" style="background: rgba(139, 92, 246, 0.1); padding: 15px; border-radius: 8px; margin: 10px 0;">
                                    <div style="display: flex; flex-direction: column; gap: 10px;">
                                        <div style="display: flex; justify-content: space-between; align-items: center;">
                                            <span class="detail-label" style="font-weight: bold; color: #8b5cf6;">
                                                <i class="fas fa-user"></i> Tài khoản đăng nhập:
                                            </span>
                                            <span class="detail-value" style="font-family: monospace; font-size: 16px; color: #1a1a2e; font-weight: bold;">
                                                ${order.account.loginUsername}
                                            </span>
                                        </div>
                                        <div style="display: flex; justify-content: space-between; align-items: center;">
                                            <span class="detail-label" style="font-weight: bold; color: #8b5cf6;">
                                                <i class="fas fa-lock"></i> Mật khẩu:
                                            </span>
                                            <span class="detail-value" style="font-family: monospace; font-size: 16px; color: #1a1a2e; font-weight: bold;">
                                                ${order.account.loginPassword}
                                            </span>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                            <div class="account-detail-row">
                                <span class="detail-label">Rank:</span>
                                <span class="detail-value">${order.account.rank != null ? order.account.rank : 'N/A'}</span>
                            </div>
                            <div class="account-detail-row">
                                <span class="detail-label">Tướng:</span>
                                <span class="detail-value">${order.account.numChampions}</span>
                            </div>
                            <div class="account-detail-row">
                                <span class="detail-label">Skin:</span>
                                <span class="detail-value">${order.account.numSkins}</span>
                            </div>
                            <div class="account-detail-row">
                                <span class="detail-label">Ngọc III:</span>
                                <span class="detail-value">${order.account.runes != null ? order.account.runes : 0} viên</span>
                            </div>
                            <div class="account-detail-row">
                                <span class="detail-label">Giá:</span>
                                <span class="detail-value price-value">
                                    <fmt:formatNumber value="${order.account.price}" maxFractionDigits="0" type="number"/>₫
                                </span>
                            </div>
                        </div>
                    </div>
                </c:if>
                
                <div class="buyer-info-section">
                    <h3 class="section-title">
                        <i class="fas fa-user"></i> Thông Tin Người Mua
                    </h3>
                    <div class="buyer-info-box">
                        <div class="buyer-info-row">
                            <span class="info-label">Email:</span>
                            <span class="info-value">${order.buyerEmail != null ? order.buyerEmail : 'N/A'}</span>
                        </div>
                        <div class="buyer-info-row">
                            <span class="info-label">Số điện thoại:</span>
                            <span class="info-value">${order.buyerPhone != null ? order.buyerPhone : 'N/A'}</span>
                        </div>
                    </div>
                </div>
                
                <div class="order-actions">
                    <a href="lichsudonhang" class="btn-back-to-history">
                        <i class="fas fa-arrow-left"></i> Quay lại lịch sử
                    </a>
                    <c:if test="${order.status == 'completed' && order.account != null}">
                        <a href="chitiet?id=${order.account.id}" class="btn-view-account">
                            <i class="fas fa-eye"></i> Xem tài khoản
                        </a>
                    </c:if>
                </div>
            </div>
        </div>
    </c:if>
    
    <c:if test="${order == null}">
        <div class="order-not-found">
            <i class="fas fa-exclamation-triangle"></i>
            <h2>Đơn hàng không tồn tại</h2>
            <a href="lichsudonhang" class="btn-back">Quay lại lịch sử</a>
        </div>
    </c:if>
</div>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />
