<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.net.URLEncoder"%>
<%@page import="java.nio.charset.StandardCharsets"%>
<%@page import="payment.VNPayConfig"%>
<%@page import="java.util.*"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<style>
.payment-result-container {
  max-width: 800px;
  margin: 0 auto;
  padding: 40px 20px;
}

.payment-result {
  background: #ffffff;
  border: 2px solid #e5e5e5;
  border-radius: 16px;
  padding: 50px 40px;
  text-align: center;
}

.payment-result.success {
  border-color: #10b981;
}

.payment-result.error {
  border-color: #ef4444;
}

.result-icon {
  font-size: 80px;
  margin-bottom: 20px;
}

.success-icon {
  color: #10b981;
}

.error-icon {
  color: #ef4444;
}

.result-title {
  font-size: 32px;
  font-weight: 900;
  margin: 0 0 15px 0;
  font-family: "Orbitron", sans-serif;
}

.payment-result.success .result-title {
  color: #10b981;
}

.payment-result.error .result-title {
  color: #ef4444;
}

.result-message {
  font-size: 18px;
  color: #666666;
  margin-bottom: 40px;
}

.result-details {
  background: #f9f9f9;
  border-radius: 12px;
  padding: 25px;
  margin-bottom: 30px;
  text-align: left;
}

.detail-item {
  display: flex;
  justify-content: space-between;
  padding: 12px 0;
  border-bottom: 1px solid #e5e5e5;
}

.detail-item:last-child {
  border-bottom: none;
}

.detail-label {
  font-weight: 500;
  color: #666666;
}

.detail-value {
  font-weight: bold;
  color: #1a1a2e;
  font-family: "Orbitron", sans-serif;
}

.error-code {
  color: #ef4444;
}

.result-actions {
  display: flex;
  gap: 15px;
  justify-content: center;
  flex-wrap: wrap;
}

.btn-view-order,
.btn-retry-payment,
.btn-continue-shopping {
  padding: 12px 30px;
  border-radius: 8px;
  text-decoration: none;
  font-weight: bold;
  transition: all 0.3s ease;
  display: inline-flex;
  align-items: center;
  gap: 8px;
}

.btn-view-order {
  background: linear-gradient(135deg, #8b5cf6, #7c3aed);
  color: white;
}

.btn-view-order:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
  color: white;
}

.btn-retry-payment {
  background: #ef4444;
  color: white;
}

.btn-retry-payment:hover {
  background: #dc2626;
  transform: translateY(-2px);
  color: white;
}

.btn-continue-shopping {
  background: #ffffff;
  color: #8b5cf6;
  border: 2px solid #8b5cf6;
}

.btn-continue-shopping:hover {
  background: #8b5cf6;
  color: white;
}

@media (max-width: 576px) {
  .payment-result {
    padding: 30px 20px;
  }
  
  .result-icon {
    font-size: 60px;
  }
  
  .result-title {
    font-size: 24px;
  }
  
  .result-actions {
    flex-direction: column;
  }
  
  .btn-view-order,
  .btn-retry-payment,
  .btn-continue-shopping {
    width: 100%;
    justify-content: center;
  }
}
</style>

<%
    // Process return from VNPay
    Map<String, String> fields = new HashMap<>();
    Enumeration<String> params = request.getParameterNames();
    while (params.hasMoreElements()) {
        String fieldName = params.nextElement();
        String fieldValue = request.getParameter(fieldName);
        if (fieldValue != null && fieldValue.length() > 0) {
            fields.put(fieldName, fieldValue);
        }
    }

    String vnp_SecureHash = request.getParameter("vnp_SecureHash");
    if (fields.containsKey("vnp_SecureHashType")) {
        fields.remove("vnp_SecureHashType");
    }
    if (fields.containsKey("vnp_SecureHash")) {
        fields.remove("vnp_SecureHash");
    }
    String signValue = VNPayConfig.hashAllFields(fields);
    
    String responseCode = request.getParameter("vnp_ResponseCode");
    String transactionStatus = request.getParameter("vnp_TransactionStatus");
    boolean isValidSignature = signValue.equals(vnp_SecureHash);
    boolean isSuccess = false;
    
    if (isValidSignature && "00".equals(responseCode) && "00".equals(transactionStatus)) {
        isSuccess = true;
    }
%>

<!-- Import Header -->
<c:import url="/inc/header.jsp" />

<!-- Import Header Top -->
<c:import url="/inc/header-top.jsp" />

<!-- Import Navbar Main -->
<c:import url="/inc/navbar-main.jsp" />

<!-- Payment Result Section -->
<div class="container-fluid my-5">
    <div class="payment-result-container">
        <c:choose>
            <c:when test="<%= isSuccess %>">
                <div class="payment-result success">
                    <div class="result-icon success-icon">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <h1 class="result-title">Thanh toán thành công!</h1>
                    <p class="result-message">Đơn hàng của bạn đã được xử lý thành công.</p>
                    
                    <div class="result-details">
                        <div class="detail-item">
                            <span class="detail-label">Mã giao dịch:</span>
                            <span class="detail-value"><%= request.getParameter("vnp_TxnRef") %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Số tiền:</span>
                            <span class="detail-value">
                                <fmt:formatNumber value="<%= Long.parseLong(request.getParameter("vnp_Amount")) / 100 %>" 
                                                  maxFractionDigits="0" type="number"/>₫
                            </span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Mã giao dịch VNPay:</span>
                            <span class="detail-value"><%= request.getParameter("vnp_TransactionNo") %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Ngân hàng:</span>
                            <span class="detail-value"><%= request.getParameter("vnp_BankCode") != null ? request.getParameter("vnp_BankCode") : "N/A" %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Thời gian:</span>
                            <span class="detail-value"><%= request.getParameter("vnp_PayDate") != null ? request.getParameter("vnp_PayDate") : "N/A" %></span>
                        </div>
                    </div>
                    
                    <div class="result-actions">
                        <a href="chitietdonhang?code=<%= request.getParameter("vnp_TxnRef") %>" class="btn-view-order">
                            <i class="fas fa-eye"></i> Xem chi tiết đơn hàng
                        </a>
                        <a href="${baseURL}/trangchu" class="btn-continue-shopping">
                            <i class="fas fa-home"></i> Về trang chủ
                        </a>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <div class="payment-result error">
                    <div class="result-icon error-icon">
                        <i class="fas fa-times-circle"></i>
                    </div>
                    <h1 class="result-title">Thanh toán thất bại!</h1>
                    <p class="result-message">
                        <% if (!isValidSignature) { %>
                            Chữ ký không hợp lệ. Vui lòng liên hệ hỗ trợ.
                        <% } else { %>
                            Giao dịch không thành công. Mã lỗi: <%= responseCode != null ? responseCode : "N/A" %>
                        <% } %>
                    </p>
                    
                    <div class="result-details">
                        <div class="detail-item">
                            <span class="detail-label">Mã giao dịch:</span>
                            <span class="detail-value"><%= request.getParameter("vnp_TxnRef") != null ? request.getParameter("vnp_TxnRef") : "N/A" %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Mã lỗi:</span>
                            <span class="detail-value error-code"><%= responseCode != null ? responseCode : "N/A" %></span>
                        </div>
                    </div>
                    
                    <div class="result-actions">
                        <a href="giohang" class="btn-retry-payment">
                            <i class="fas fa-redo"></i> Thử lại thanh toán
                        </a>
                        <a href="${baseURL}/trangchu" class="btn-continue-shopping">
                            <i class="fas fa-home"></i> Về trang chủ
                        </a>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />

