<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<style>
/* ================================================= */
/* CART PAGE STYLES */
/* ================================================= */

.page-title {
  font-size: 20px;
  font-weight: 900;
  color: #8b5cf6;
  margin-bottom: 20px;
  font-family: "Orbitron", sans-serif;
  text-align: center;
}

.cart-container {
  display: grid;
  grid-template-columns: 1fr 350px;
  gap: 20px;
  max-width: 1600px;
  margin: 0 auto;
  padding: 0 200px;
  box-sizing: border-box;
}

.cart-items-section {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.cart-item {
  background: #ffffff;
  border: 2px solid #e5e5e5;
  border-radius: 12px;
  padding: 15px;
  display: grid;
  grid-template-columns: 100px 1fr 120px 90px;
  gap: 15px;
  align-items: center;
  transition: all 0.3s ease;
  max-width: 100%;
  box-sizing: border-box;
}

.cart-item:hover {
  box-shadow: 0 4px 15px rgba(139, 92, 246, 0.2);
  transform: translateY(-2px);
}

.cart-item-image {
  width: 100px;
  height: 100px;
  border-radius: 8px;
  overflow: hidden;
  background: linear-gradient(135deg, #8b5cf6, #3b82f6);
  flex-shrink: 0;
}

.cart-item-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.cart-item-info {
  flex: 1;
}

.cart-item-name {
  font-size: 16px;
  font-weight: bold;
  color: #1a1a2e;
  margin: 0 0 8px 0;
  font-family: "Orbitron", sans-serif;
  line-height: 1.3;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.cart-item-details {
  color: #666666;
  font-size: 13px;
  margin: 0;
  line-height: 1.4;
}

.cart-item-price {
  text-align: right;
}

.price-value {
  font-size: 18px;
  font-weight: bold;
  color: #ef4444;
  font-family: "Orbitron", sans-serif;
  white-space: nowrap;
}

.cart-item-actions {
  display: flex;
  justify-content: center;
}

.btn-remove-item {
  padding: 6px 12px;
  background: #ef4444;
  color: white;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  font-size: 13px;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 5px;
  white-space: nowrap;
}

.btn-remove-item:hover {
  background: #dc2626;
  transform: translateY(-1px);
}

.cart-summary-section {
  position: sticky;
  top: 100px;
  height: fit-content;
}

.cart-summary-card {
  background: #ffffff;
  border: 2px solid #e5e5e5;
  border-radius: 12px;
  padding: 20px;
}

.summary-title {
  font-size: 18px;
  font-weight: bold;
  color: #1a1a2e;
  margin: 0 0 15px 0;
  padding-bottom: 12px;
  border-bottom: 2px solid #e5e5e5;
}

.summary-row {
  display: flex;
  justify-content: space-between;
  margin-bottom: 12px;
  font-size: 15px;
  color: #666666;
}

.summary-row.total {
  font-size: 18px;
  font-weight: bold;
  color: #1a1a2e;
  margin-top: 8px;
}

.total-price {
  color: #ef4444;
  font-family: "Orbitron", sans-serif;
}

/* Removed - no shipping fee for digital products */


.summary-divider {
  margin: 20px 0;
  border: none;
  border-top: 2px solid #e5e5e5;
}

.btn-checkout {
  width: 100%;
  padding: 12px;
  background: linear-gradient(135deg, #8b5cf6, #7c3aed);
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 16px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  margin-bottom: 12px;
}

.btn-checkout:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
}

.btn-continue-shopping {
  display: flex;
  align-items: center;
  justify-content: center;
  text-align: center;
  padding: 10px;
  color: #8b5cf6;
  text-decoration: none;
  border: 2px solid #8b5cf6;
  border-radius: 8px;
  transition: all 0.3s ease;
  gap: 8px;
  font-size: 15px;
}

.btn-continue-shopping:hover {
  background: #8b5cf6;
  color: white;
}

.empty-cart {
  text-align: center;
  padding: 80px 20px;
  background: #ffffff;
  border: 2px solid #e5e5e5;
  border-radius: 16px;
  max-width: 600px;
  margin: 0 auto;
}

.empty-cart-icon {
  font-size: 80px;
  color: #a0a0b0;
  margin-bottom: 20px;
}

.empty-cart h2 {
  color: #1a1a2e;
  margin-bottom: 15px;
}

.empty-cart p {
  color: #666666;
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
  display: inline-flex;
  align-items: center;
  gap: 8px;
}

.btn-back-shopping:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
  color: white;
}

/* Responsive */
@media (max-width: 1400px) {
  .cart-container {
    padding: 0 100px;
  }
}

@media (max-width: 1200px) {
  .cart-container {
    padding: 0 50px;
  }
  
  .cart-item {
    grid-template-columns: 90px 1fr 110px 80px;
    gap: 12px;
    padding: 12px;
  }
  
  .cart-item-image {
    width: 90px;
    height: 90px;
  }
}

@media (max-width: 991px) {
  .cart-container {
    grid-template-columns: 1fr;
    padding: 0 20px;
  }
  
  .cart-item {
    grid-template-columns: 100px 1fr;
    gap: 15px;
  }
  
  .cart-item-price,
  .cart-item-actions {
    grid-column: 1 / -1;
    margin-top: 10px;
  }
  
  .cart-item-price {
    text-align: left;
  }
  
  .cart-summary-section {
    position: static;
  }
}

@media (max-width: 768px) {
  .cart-item {
    grid-template-columns: 80px 1fr;
    padding: 10px;
    gap: 12px;
  }
  
  .cart-item-image {
    width: 80px;
    height: 80px;
  }
  
  .cart-item-name {
    font-size: 15px;
  }
  
  .cart-item-details {
    font-size: 12px;
  }
  
  .price-value {
    font-size: 16px;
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
            <li class="breadcrumb-item active">Giỏ hàng</li>
        </ol>
    </nav>
</div>

<!-- Cart Section -->
<div class="container-fluid my-5">
    <h1 class="page-title">Giỏ Hàng Của Bạn</h1>
    
    <c:if test="${cartItems != null && cartItems.size() > 0}">
        <div class="cart-container">
            <div class="cart-items-section">
                <c:forEach items="${cartItems}" var="item">
                    <div class="cart-item" data-account-id="${item.account.id}">
                        <div class="cart-item-image">
                            <img src="${item.account.image != null && item.account.image != '' ? baseURL.concat('/assets/images/').concat(item.account.image) : baseURL.concat('/assets/images/default-account.jpg')}" 
                                 alt="${item.account.accountName}"/>
                        </div>
                        <div class="cart-item-info">
                            <h3 class="cart-item-name">${item.account.accountName != null ? item.account.accountName : 'LIÊN QUÂN VIP'.concat(item.account.id)}</h3>
                            <p class="cart-item-details">
                                Tướng: ${item.account.numChampions} | 
                                Skin: ${item.account.numSkins} | 
                                Rank: ${item.account.rank != null ? item.account.rank : 'N/A'}
                            </p>
                        </div>
                        <div class="cart-item-price">
                            <span class="price-value"><fmt:formatNumber value="${item.account.price}" maxFractionDigits="0" type="number"/>₫</span>
                        </div>
                        <div class="cart-item-actions">
                            <button class="btn-remove-item" onclick="removeFromCart(${item.account.id})">
                                <i class="fas fa-trash"></i> Xóa
                            </button>
                        </div>
                    </div>
                </c:forEach>
            </div>
            
            <div class="cart-summary-section">
                <div class="cart-summary-card">
                    <h3 class="summary-title">Tóm tắt đơn hàng</h3>
                    <hr class="summary-divider">
                    <div class="summary-row total">
                        <span>Tổng cộng:</span>
                        <span class="total-price"><fmt:formatNumber value="${cartTotal}" maxFractionDigits="0" type="number"/>₫</span>
                    </div>
                    <button class="btn-checkout" onclick="window.location.href='thanhtoan'">
                        <i class="fas fa-credit-card"></i> Thanh Toán
                    </button>
                    <a href="${baseURL}/trangchu" class="btn-continue-shopping">
                        <i class="fas fa-arrow-left"></i> Tiếp tục mua sắm
                    </a>
                </div>
            </div>
        </div>
    </c:if>
    
    <c:if test="${cartItems == null || cartItems.size() == 0}">
        <div class="empty-cart">
            <i class="fas fa-shopping-cart empty-cart-icon"></i>
            <h2>Giỏ hàng của bạn đang trống</h2>
            <p>Hãy thêm sản phẩm vào giỏ hàng để tiếp tục mua sắm</p>
            <a href="${baseURL}/trangchu" class="btn-back-shopping">
                <i class="fas fa-arrow-left"></i> Quay lại mua sắm
            </a>
        </div>
    </c:if>
</div>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />

<script>
function removeFromCart(accountId) {
    if (confirm('Bạn có chắc chắn muốn xóa sản phẩm này khỏi giỏ hàng?')) {
        fetch('giohang?action=remove&id=' + accountId, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            }
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                location.reload();
            } else {
                alert('Có lỗi xảy ra: ' + data.message);
            }
        })
        .catch(error => {
            console.error('Error:', error);
            alert('Có lỗi xảy ra khi xóa sản phẩm');
        });
    }
}
</script>

