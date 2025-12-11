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
.recharge-container {
  min-height: 70vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
}

.recharge-card {
  background: #16213e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  border-radius: 16px;
  padding: 40px;
  width: 100%;
  max-width: 500px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
}

.recharge-card h2 {
  color: #8b5cf6;
  text-align: center;
  margin-bottom: 30px;
  font-size: 28px;
  font-weight: bold;
  font-family: "Orbitron", sans-serif;
}

.balance-info {
  background: rgba(139, 92, 246, 0.1);
  border: 2px solid rgba(139, 92, 246, 0.3);
  border-radius: 12px;
  padding: 20px;
  margin-bottom: 30px;
  text-align: center;
}

.balance-info-label {
  color: #a0a0b0;
  font-size: 14px;
  margin-bottom: 8px;
}

.balance-info-amount {
  color: #8b5cf6;
  font-size: 32px;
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

.alert-error {
  background: rgba(239, 68, 68, 0.2);
  border: 2px solid #ef4444;
  color: #ef4444;
}

.alert-success {
  background: rgba(16, 185, 129, 0.2);
  border: 2px solid #10b981;
  color: #10b981;
  animation: slideIn 0.5s ease;
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(-10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.recharge-form-group {
  margin-bottom: 20px;
}

.recharge-form-label {
  display: block;
  color: #ffffff;
  margin-bottom: 8px;
  font-weight: 500;
  font-size: 14px;
}

.recharge-form-input {
  width: 100%;
  padding: 12px 15px;
  background: #0a0a0f;
  border: 2px solid rgba(139, 92, 246, 0.3);
  border-radius: 8px;
  color: #ffffff;
  font-size: 16px;
  transition: all 0.3s ease;
}

.recharge-form-input:focus {
  outline: none;
  border-color: #8b5cf6;
  box-shadow: 0 0 15px rgba(139, 92, 246, 0.3);
}

.amount-presets {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 10px;
  margin-bottom: 20px;
}

.amount-preset-btn {
  padding: 12px;
  background: rgba(139, 92, 246, 0.1);
  border: 2px solid rgba(139, 92, 246, 0.3);
  border-radius: 8px;
  color: #8b5cf6;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  text-align: center;
}

.amount-preset-btn:hover {
  background: rgba(139, 92, 246, 0.2);
  border-color: #8b5cf6;
  transform: translateY(-2px);
}

.recharge-submit-btn {
  width: 100%;
  padding: 15px;
  background: linear-gradient(135deg, #8b5cf6, #3b82f6);
  border: none;
  border-radius: 8px;
  color: #ffffff;
  font-size: 16px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
  font-family: "Orbitron", sans-serif;
}

.recharge-submit-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 5px 20px rgba(139, 92, 246, 0.4);
}

.recharge-submit-btn:active {
  transform: translateY(0);
}

.note-text {
  color: #a0a0b0;
  font-size: 12px;
  text-align: center;
  margin-top: 20px;
  line-height: 1.6;
}
</style>

<div class="recharge-container">
    <div class="recharge-card">
        <h2><i class="fas fa-wallet"></i> Nạp Tiền</h2>
        
        <!-- Current Balance -->
        <div class="balance-info">
            <div class="balance-info-label">Số dư hiện tại</div>
            <div class="balance-info-amount">
                <fmt:formatNumber value="${user.balance}" type="number" pattern="#,###" /> đ
            </div>
        </div>
        
        <!-- Error/Success Messages -->
        <c:if test="${error != null}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i>
                <span>${error}</span>
            </div>
        </c:if>
        
        <c:if test="${success != null}">
            <div class="alert alert-success" style="animation: slideIn 0.5s ease;">
                <i class="fas fa-check-circle"></i>
                <div>
                    <strong>Thành công!</strong>
                    <p style="margin: 5px 0 0 0;">${success}</p>
                    <p style="margin: 10px 0 0 0; font-size: 12px; opacity: 0.9;">
                        <i class="fas fa-info-circle"></i> Số dư của bạn đã được cập nhật.
                    </p>
                </div>
            </div>
        </c:if>
        
        <!-- Recharge Form -->
        <form method="post" action="naptien">
            <div class="recharge-form-group">
                <label class="recharge-form-label" for="amount">Số tiền nạp (VNĐ)</label>
                <input type="number" 
                       id="amount" 
                       name="amount" 
                       class="recharge-form-input" 
                       placeholder="Nhập số tiền cần nạp"
                       min="10000"
                       max="100000000"
                       step="1000"
                       required/>
            </div>
            
            <!-- Amount Presets -->
            <div class="amount-presets">
                <button type="button" class="amount-preset-btn" onclick="setAmount(50000)">50,000 đ</button>
                <button type="button" class="amount-preset-btn" onclick="setAmount(100000)">100,000 đ</button>
                <button type="button" class="amount-preset-btn" onclick="setAmount(200000)">200,000 đ</button>
                <button type="button" class="amount-preset-btn" onclick="setAmount(500000)">500,000 đ</button>
                <button type="button" class="amount-preset-btn" onclick="setAmount(1000000)">1,000,000 đ</button>
                <button type="button" class="amount-preset-btn" onclick="setAmount(2000000)">2,000,000 đ</button>
            </div>
            
            <input type="hidden" name="paymentMethod" value="VNPAY"/>
            
            <button type="submit" class="recharge-submit-btn">
                <i class="fas fa-credit-card"></i> Nạp Tiền Qua VNPay
            </button>
        </form>
        
        <div class="note-text">
            <i class="fas fa-info-circle"></i> 
            Số tiền nạp tối thiểu: 10,000 VNĐ<br>
            Số tiền nạp tối đa: 100,000,000 VNĐ
        </div>
    </div>
</div>

<script>
function setAmount(amount) {
    document.getElementById('amount').value = amount;
}
</script>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />


