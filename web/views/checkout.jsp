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

.checkout-container {
  display: grid;
  grid-template-columns: 1fr 450px;
  gap: 30px;
  max-width: 1400px;
  margin: 0 auto;
}

.checkout-card {
  background: #ffffff;
  border: 2px solid #e5e5e5;
  border-radius: 12px;
  padding: 30px;
  margin-bottom: 20px;
}

.checkout-card-title {
  font-size: 22px;
  font-weight: bold;
  color: #1a1a2e;
  margin: 0 0 25px 0;
  padding-bottom: 15px;
  border-bottom: 2px solid #e5e5e5;
  display: flex;
  align-items: center;
  gap: 10px;
}

.form-group {
  margin-bottom: 20px;
}

.form-label {
  display: block;
  color: #1a1a2e;
  margin-bottom: 8px;
  font-weight: 500;
  font-size: 14px;
}

.form-input,
.form-textarea {
  width: 100%;
  padding: 12px 15px;
  background: #f9f9f9;
  border: 2px solid #e5e5e5;
  border-radius: 8px;
  color: #1a1a2e;
  font-size: 14px;
  transition: all 0.3s ease;
  font-family: inherit;
}

.form-input:focus,
.form-textarea:focus {
  outline: none;
  border-color: #8b5cf6;
  box-shadow: 0 0 15px rgba(139, 92, 246, 0.2);
  background: #ffffff;
}

.form-textarea {
  resize: vertical;
  min-height: 80px;
}

.payment-method-title {
  font-size: 20px;
  font-weight: bold;
  color: #1a1a2e;
  margin: 30px 0 20px 0;
  display: flex;
  align-items: center;
  gap: 10px;
}

.payment-methods {
  display: flex;
  flex-direction: column;
  gap: 15px;
  margin-bottom: 30px;
}

.payment-method-item {
  display: block;
  cursor: pointer;
}

.payment-method-item input[type="radio"] {
  display: none;
}

.payment-method-content {
  padding: 15px 20px;
  border: 2px solid #e5e5e5;
  border-radius: 8px;
  display: flex;
  align-items: center;
  gap: 15px;
  transition: all 0.3s ease;
  background: #f9f9f9;
}

.payment-method-item input[type="radio"]:checked + .payment-method-content {
  border-color: #8b5cf6;
  background: rgba(139, 92, 246, 0.1);
}

.payment-method-content i {
  font-size: 24px;
  color: #8b5cf6;
}

.payment-method-content span {
  font-size: 16px;
  font-weight: 500;
  color: #1a1a2e;
}

.btn-submit-order {
  width: 100%;
  padding: 18px;
  background: linear-gradient(135deg, #8b5cf6, #7c3aed);
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 18px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
}

.btn-submit-order:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
}

.order-summary-card {
  background: #ffffff;
  border: 2px solid #e5e5e5;
  border-radius: 12px;
  padding: 25px;
  position: sticky;
  top: 100px;
}

.summary-title {
  font-size: 20px;
  font-weight: bold;
  color: #1a1a2e;
  margin: 0 0 20px 0;
  padding-bottom: 15px;
  border-bottom: 2px solid #e5e5e5;
}

.order-items {
  margin-bottom: 20px;
}

.order-item {
  display: flex;
  gap: 15px;
  padding: 15px 0;
  border-bottom: 1px solid #e5e5e5;
}

.order-item:last-child {
  border-bottom: none;
}

.order-item-image {
  width: 80px;
  height: 80px;
  border-radius: 8px;
  overflow: hidden;
  background: linear-gradient(135deg, #8b5cf6, #3b82f6);
  flex-shrink: 0;
}

.order-item-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.order-item-info {
  flex: 1;
}

.order-item-info h4 {
  font-size: 14px;
  font-weight: bold;
  color: #1a1a2e;
  margin: 0 0 5px 0;
}

.order-item-info p {
  font-size: 12px;
  color: #666666;
  margin: 0;
}

.order-item-price {
  font-size: 16px;
  font-weight: bold;
  color: #ef4444;
  align-self: center;
}

.summary-divider {
  margin: 20px 0;
  border: none;
  border-top: 2px solid #e5e5e5;
}

.summary-row {
  display: flex;
  justify-content: space-between;
  margin-bottom: 15px;
  font-size: 16px;
  color: #666666;
}

.summary-row.total {
  font-size: 20px;
  font-weight: bold;
  color: #1a1a2e;
  margin-top: 10px;
}

.total-price {
  color: #ef4444;
  font-family: "Orbitron", sans-serif;
}


.empty-checkout {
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

.empty-checkout h2 {
  color: #1a1a2e;
  margin-bottom: 30px;
}

.btn-back-shopping {
  display: inline-block;
  padding: 12px 30px;
  background: linear-gradient(135deg, #8b5cf6, #7c3aed);
  color: white;
  text-decoration: none;
  border-radius: 8px;
  font-weight: bold;
  transition: all 0.3s ease;
}

.btn-back-shopping:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
  color: white;
}

.alert {
  padding: 15px;
  border-radius: 8px;
  margin-bottom: 20px;
  display: flex;
  align-items: center;
  gap: 10px;
}

.alert-error {
  background: rgba(239, 68, 68, 0.2);
  border: 2px solid #ef4444;
  color: #ef4444;
}

@media (max-width: 991px) {
  .checkout-container {
    grid-template-columns: 1fr;
  }
  
  .order-summary-card {
    position: static;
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
            <li class="breadcrumb-item"><a href="giohang">Giỏ hàng</a></li>
            <li class="breadcrumb-item active">Thanh toán</li>
        </ol>
    </nav>
</div>

<!-- Checkout Section -->
<div class="container-fluid my-5">
    <h1 class="page-title">Thanh Toán</h1>
    
    <c:if test="${cartItems != null && cartItems.size() > 0}">
        <div class="checkout-container">
            <div class="checkout-form-section">
                <div class="checkout-card">
                    <h2 class="checkout-card-title">
                        <i class="fas fa-user"></i> Thông tin người nhận
                    </h2>
                    
                    <c:if test="${error != null}">
                        <div class="alert alert-error">
                            <i class="fas fa-exclamation-circle"></i> ${error}
                        </div>
                    </c:if>
                    
                    <form method="post" action="thanhtoan" id="checkoutForm">
                        <div class="form-group">
                            <label class="form-label">Họ và tên *</label>
                            <input type="text" name="buyerName" class="form-input" required
                                   autocomplete="name"
                                   value="${user != null ? user.name : ''}" placeholder="Nhập họ và tên"/>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Email *</label>
                            <input type="email" name="buyerEmail" class="form-input" required
                                   autocomplete="email"
                                   value="${user != null ? user.email : ''}" placeholder="Nhập email"/>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Số điện thoại *</label>
                            <input type="tel" name="buyerPhone" class="form-input" required
                                   autocomplete="tel"
                                   value="${user != null ? user.phone : ''}" placeholder="Nhập số điện thoại"/>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Ghi chú</label>
                            <textarea name="note" class="form-textarea" rows="3" 
                                      placeholder="Ghi chú cho đơn hàng (nếu có)"></textarea>
                        </div>
                        
                        <h3 class="payment-method-title">
                            <i class="fas fa-credit-card"></i> Phương thức thanh toán
                        </h3>
                        
                        <div class="payment-methods">
                            <label class="payment-method-item">
                                <input type="radio" name="paymentMethod" value="VNPAY" checked required>
                                <div class="payment-method-content">
                                    <i class="fab fa-cc-visa"></i>
                                    <span>Thanh toán qua VNPay</span>
                                </div>
                            </label>
                            
                            <label class="payment-method-item">
                                <input type="radio" name="paymentMethod" value="COD" required>
                                <div class="payment-method-content">
                                    <i class="fas fa-money-bill-wave"></i>
                                    <span>Thanh toán khi nhận hàng (COD)</span>
                                </div>
                            </label>
                        </div>
                        
                        <button type="submit" class="btn-submit-order">
                            <i class="fas fa-lock"></i> Đặt hàng và thanh toán
                        </button>
                    </form>
                </div>
            </div>
            
            <div class="checkout-summary-section">
                <div class="order-summary-card">
                    <h3 class="summary-title">Đơn hàng của bạn</h3>
                    
                    <div class="order-items">
                        <c:forEach items="${cartItems}" var="item">
                            <div class="order-item">
                                <div class="order-item-image">
                                    <img src="${item.account.image != null && item.account.image != '' ? baseURL.concat('/assets/images/').concat(item.account.image) : baseURL.concat('/assets/images/default-account.jpg')}" 
                                         alt="${item.account.accountName}"/>
                                </div>
                                <div class="order-item-info">
                                    <h4>${item.account.accountName != null ? item.account.accountName : 'LIÊN QUÂN VIP'.concat(item.account.id)}</h4>
                                    <p>Tướng: ${item.account.numChampions} | Skin: ${item.account.numSkins}</p>
                                </div>
                                <div class="order-item-price">
                                    <fmt:formatNumber value="${item.account.price}" maxFractionDigits="0" type="number"/>₫
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                    
                    <hr class="summary-divider">
                    
                    <div class="summary-row total">
                        <span>Tổng cộng:</span>
                        <span class="total-price"><fmt:formatNumber value="${cartTotal}" maxFractionDigits="0" type="number"/>₫</span>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
    
    <c:if test="${cartItems == null || cartItems.size() == 0}">
        <div class="empty-checkout">
            <i class="fas fa-shopping-cart empty-icon"></i>
            <h2>Giỏ hàng của bạn đang trống</h2>
            <a href="${baseURL}/trangchu" class="btn-back-shopping">Quay lại mua sắm</a>
        </div>
    </c:if>
</div>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />
