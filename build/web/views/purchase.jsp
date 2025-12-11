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

<div class="container my-5">
    <c:if test="${account != null}">
        <div class="purchase-container">
            <h1 class="page-title">Mua Tài Khoản</h1>
            
            <div class="purchase-account-info">
                <h3>${account.accountName != null ? account.accountName : 'LIÊN QUÂN VIP'.concat(account.id)}</h3>
                <p class="purchase-price">
                    <fmt:formatNumber value="${account.price}" maxFractionDigits="0" type="number"/>₫
                </p>
            </div>
            
            <form method="post" action="muahang" class="purchase-form">
                <input type="hidden" name="accountId" value="${account.id}"/>
                
                <div class="form-group">
                    <label>Phương thức thanh toán</label>
                    <select name="paymentMethod" class="form-control" required>
                        <option value="">Chọn phương thức thanh toán</option>
                        <option value="vnpay">VNPay</option>
                        <option value="bank">Chuyển khoản ngân hàng</option>
                    </select>
                </div>
                
                <c:if test="${error != null}">
                    <div class="alert alert-error">
                        <i class="fas fa-exclamation-circle"></i> ${error}
                    </div>
                </c:if>
                
                <button type="submit" class="btn-purchase">
                    <i class="fas fa-shopping-cart"></i> Xác Nhận Mua Hàng
                </button>
            </form>
        </div>
    </c:if>
    
    <c:if test="${account == null}">
        <div class="account-not-found">
            <i class="fas fa-exclamation-triangle"></i>
            <h2>Tài khoản không tồn tại</h2>
            <a href="${baseURL}/trangchu" class="btn-back">Quay về trang chủ</a>
        </div>
    </c:if>
</div>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />


