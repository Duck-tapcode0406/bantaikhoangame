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
.account-info-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 40px 20px;
}

.page-header {
  margin-bottom: 30px;
}

.page-title {
  font-size: 32px;
  font-weight: 900;
  color: #8b5cf6;
  margin-bottom: 10px;
  font-family: "Orbitron", sans-serif;
}

.page-subtitle {
  color: #a0a0b0;
  font-size: 14px;
}

.account-info-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 30px;
  margin-bottom: 30px;
}

.info-card {
  background: #16213e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  border-radius: 16px;
  padding: 30px;
}

.card-title {
  font-size: 20px;
  font-weight: bold;
  color: #8b5cf6;
  margin-bottom: 20px;
  display: flex;
  align-items: center;
  gap: 10px;
  font-family: "Orbitron", sans-serif;
}

.info-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 0;
  border-bottom: 1px solid rgba(139, 92, 246, 0.2);
}

.info-row:last-child {
  border-bottom: none;
}

.info-label {
  color: #a0a0b0;
  font-size: 14px;
}

.info-value {
  color: #ffffff;
  font-size: 16px;
  font-weight: 500;
}

.balance-value {
  color: #8b5cf6;
  font-size: 24px;
  font-weight: bold;
  font-family: "Orbitron", sans-serif;
}

.alert {
  padding: 15px;
  border-radius: 8px;
  margin-bottom: 20px;
  display: flex;
  align-items: center;
  gap: 10px;
}

.alert-success {
  background: rgba(16, 185, 129, 0.2);
  border: 2px solid #10b981;
  color: #10b981;
}

.alert-error {
  background: rgba(239, 68, 68, 0.2);
  border: 2px solid #ef4444;
  color: #ef4444;
}

.form-group {
  margin-bottom: 20px;
}

.form-label {
  display: block;
  color: #ffffff;
  margin-bottom: 8px;
  font-weight: 500;
  font-size: 14px;
}

.form-input {
  width: 100%;
  padding: 12px 15px;
  background: #0a0a0f;
  border: 2px solid rgba(139, 92, 246, 0.3);
  border-radius: 8px;
  color: #ffffff;
  font-size: 14px;
  transition: all 0.3s ease;
}

.form-input:focus {
  outline: none;
  border-color: #8b5cf6;
  box-shadow: 0 0 15px rgba(139, 92, 246, 0.3);
}

.btn-update {
  padding: 12px 30px;
  background: linear-gradient(135deg, #8b5cf6, #3b82f6);
  border: none;
  border-radius: 8px;
  color: white;
  font-weight: bold;
  font-size: 14px;
  cursor: pointer;
  transition: all 0.3s ease;
  display: inline-flex;
  align-items: center;
  gap: 8px;
}

.btn-update:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
}

.orders-section {
  margin-top: 30px;
}

.orders-table {
  width: 100%;
  background: #16213e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  border-radius: 16px;
  overflow: hidden;
}

.orders-table-header {
  background: rgba(139, 92, 246, 0.2);
  padding: 15px 20px;
  display: grid;
  grid-template-columns: 100px 1fr 150px 120px 120px;
  gap: 15px;
  font-weight: bold;
  color: #8b5cf6;
  font-size: 14px;
}

.orders-table-row {
  padding: 15px 20px;
  display: grid;
  grid-template-columns: 100px 1fr 150px 120px 120px;
  gap: 15px;
  align-items: center;
  border-top: 1px solid rgba(139, 92, 246, 0.2);
  transition: background 0.3s ease;
}

.orders-table-row:hover {
  background: rgba(139, 92, 246, 0.1);
}

.order-code {
  color: #3b82f6;
  font-weight: 500;
  text-decoration: none;
}

.order-code:hover {
  color: #8b5cf6;
  text-decoration: underline;
}

.status-badge {
  padding: 4px 12px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: bold;
  display: inline-block;
}

.status-pending {
  background: rgba(251, 191, 36, 0.2);
  color: #fbbf24;
}

.status-completed {
  background: rgba(16, 185, 129, 0.2);
  color: #10b981;
}

.status-cancelled {
  background: rgba(239, 68, 68, 0.2);
  color: #ef4444;
}

.empty-orders {
  text-align: center;
  padding: 60px 20px;
  color: #a0a0b0;
}

.empty-orders i {
  font-size: 60px;
  margin-bottom: 20px;
  opacity: 0.5;
}

@media (max-width: 991px) {
  .account-info-grid {
    grid-template-columns: 1fr;
  }
  
  .orders-table-header,
  .orders-table-row {
    grid-template-columns: 1fr;
    gap: 10px;
  }
  
  .orders-table-header {
    display: none;
  }
  
  .orders-table-row {
    border: 1px solid rgba(139, 92, 246, 0.3);
    border-radius: 8px;
    margin-bottom: 15px;
    padding: 15px;
  }
}
</style>

<div class="container-fluid my-5">
    <div class="account-info-container">
        <div class="page-header">
            <h1 class="page-title">
                <i class="fas fa-user-circle"></i> Thông Tin Tài Khoản
            </h1>
            <p class="page-subtitle">Quản lý thông tin cá nhân và xem lịch sử đơn hàng</p>
        </div>
        
        <!-- Messages -->
        <c:if test="${success != null}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> ${success}
            </div>
        </c:if>
        
        <c:if test="${error != null}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>
        
        <c:if test="${user != null}">
            <div class="account-info-grid">
                <!-- Thông tin cá nhân -->
                <div class="info-card">
                    <h2 class="card-title">
                        <i class="fas fa-user"></i> Thông Tin Cá Nhân
                    </h2>
                    
                    <form method="post" action="thongtintaikhoan">
                        <input type="hidden" name="action" value="updateProfile"/>
                        
                        <div class="form-group">
                            <label class="form-label">Họ và tên</label>
                            <input type="text" name="name" class="form-input" 
                                   value="${user.name}" required/>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-input" 
                                   value="${user.email}" disabled 
                                   style="opacity: 0.6; cursor: not-allowed;"/>
                            <small style="color: #a0a0b0; font-size: 12px; margin-top: 5px; display: block;">
                                Email không thể thay đổi
                            </small>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Số điện thoại</label>
                            <input type="tel" name="phone" class="form-input" 
                                   value="${user.phone != null ? user.phone : ''}" 
                                   placeholder="Nhập số điện thoại"/>
                        </div>
                        
                        <button type="submit" class="btn-update">
                            <i class="fas fa-save"></i> Cập Nhật Thông Tin
                        </button>
                    </form>
                </div>
                
                <!-- Thông tin tài khoản -->
                <div class="info-card">
                    <h2 class="card-title">
                        <i class="fas fa-wallet"></i> Thông Tin Tài Khoản
                    </h2>
                    
                    <div class="info-row">
                        <span class="info-label">Số dư hiện tại:</span>
                        <span class="balance-value">
                            <fmt:formatNumber value="${user.balance}" type="number" pattern="#,###" /> ₫
                        </span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Vai trò:</span>
                        <span class="info-value">
                            <c:choose>
                                <c:when test="${user.role == 'admin'}">
                                    <span style="color: #ef4444; font-weight: bold;">Quản trị viên</span>
                                </c:when>
                                <c:otherwise>
                                    <span style="color: #3b82f6;">Khách hàng</span>
                                </c:otherwise>
                            </c:choose>
                        </span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Ngày tham gia:</span>
                        <span class="info-value">
                            <fmt:formatDate value="${user.createdAt}" pattern="dd/MM/yyyy" />
                        </span>
                    </div>
                    
                    <c:if test="${user == null || user.role != 'admin'}">
                        <div style="margin-top: 20px;">
                            <a href="naptien" class="btn-update" style="text-decoration: none; display: inline-block;">
                                <i class="fas fa-plus-circle"></i> Nạp Tiền
                            </a>
                        </div>
                    </c:if>
                </div>
            </div>
            
            <!-- Lịch sử đơn hàng -->
            <div class="orders-section">
                <div class="info-card">
                    <h2 class="card-title">
                        <i class="fas fa-history"></i> Lịch Sử Đơn Hàng
                    </h2>
                    
                    <c:if test="${orders != null && orders.size() > 0}">
                        <div class="orders-table">
                            <div class="orders-table-header">
                                <div>Mã đơn</div>
                                <div>Tài khoản</div>
                                <div>Ngày đặt</div>
                                <div>Tổng tiền</div>
                                <div>Trạng thái</div>
                            </div>
                            
                            <c:forEach items="${orders}" var="order">
                                <div class="orders-table-row">
                                    <div>
                                        <a href="chitietdonhang?code=${order.orderCode}" class="order-code">
                                            ${order.orderCode}
                                        </a>
                                    </div>
                                    <div>
                                        <c:if test="${order.account != null}">
                                            ${order.account.accountName != null ? order.account.accountName : 'LIÊN QUÂN VIP'.concat(order.account.id)}
                                        </c:if>
                                        <c:if test="${order.account == null}">
                                            <span style="color: #a0a0b0;">Đã xóa</span>
                                        </c:if>
                                    </div>
                                    <div>
                                        <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm" />
                                    </div>
                                    <div style="color: #8b5cf6; font-weight: bold;">
                                        <fmt:formatNumber value="${order.totalPrice}" type="number" pattern="#,###" /> ₫
                                    </div>
                                    <div>
                                        <span class="status-badge status-${order.status}">
                                            <c:choose>
                                                <c:when test="${order.status == 'pending'}">Chờ xử lý</c:when>
                                                <c:when test="${order.status == 'completed'}">Hoàn thành</c:when>
                                                <c:when test="${order.status == 'cancelled'}">Đã hủy</c:when>
                                                <c:otherwise>${order.status}</c:otherwise>
                                            </c:choose>
                                        </span>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:if>
                    
                    <c:if test="${orders == null || orders.size() == 0}">
                        <div class="empty-orders">
                            <i class="fas fa-shopping-bag"></i>
                            <p>Bạn chưa có đơn hàng nào</p>
                            <a href="${baseURL}/trangchu" style="color: #8b5cf6; text-decoration: none; margin-top: 20px; display: inline-block;">
                                <i class="fas fa-arrow-left"></i> Tiếp tục mua sắm
                            </a>
                        </div>
                    </c:if>
                </div>
            </div>
        </c:if>
    </div>
</div>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />

