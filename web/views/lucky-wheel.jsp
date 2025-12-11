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
.lucky-wheel-container {
  max-width: 900px;
  margin: 0 auto;
  background: #16213e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  border-radius: 16px;
  padding: 40px;
  text-align: center;
}

.balance-info {
  background: rgba(139, 92, 246, 0.1);
  border: 2px solid rgba(139, 92, 246, 0.3);
  border-radius: 12px;
  padding: 15px 20px;
  margin-bottom: 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.balance-label {
  color: #a0a0b0;
  font-size: 14px;
}

.balance-amount {
  color: #8b5cf6;
  font-size: 20px;
  font-weight: bold;
  font-family: "Orbitron", sans-serif;
}

.spin-cost {
  color: #f59e0b;
  font-size: 16px;
  font-weight: bold;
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

.alert-info {
  background: rgba(59, 130, 246, 0.2);
  border: 2px solid #3b82f6;
  color: #3b82f6;
}

.prize-result {
  background: linear-gradient(135deg, rgba(16, 185, 129, 0.2), rgba(59, 130, 246, 0.2));
  border: 2px solid #10b981;
  border-radius: 12px;
  padding: 30px;
  margin-bottom: 30px;
  animation: pulse 2s infinite;
}

@keyframes pulse {
  0%, 100% { transform: scale(1); }
  50% { transform: scale(1.02); }
}

.prize-result h2 {
  color: #10b981;
  margin-bottom: 10px;
  font-size: 28px;
  font-family: "Orbitron", sans-serif;
}

.prize-result p {
  color: #ffffff;
  font-size: 20px;
  font-weight: bold;
}

.wheel-wrapper {
  position: relative;
  width: 500px;
  height: 500px;
  margin: 40px auto;
}

.wheel {
  width: 100%;
  height: 100%;
  border-radius: 50%;
  border: 15px solid #8b5cf6;
  position: relative;
  overflow: hidden;
  transition: transform 4s cubic-bezier(0.17, 0.67, 0.12, 0.99);
  transform: rotate(0deg);
}

.wheel {
  background: conic-gradient(
    #8b5cf6 0deg 60deg,
    #3b82f6 60deg 120deg,
    #ec4899 120deg 180deg,
    #f59e0b 180deg 240deg,
    #10b981 240deg 300deg,
    #06b6d4 300deg 360deg
  );
}

.wheel-item {
  position: absolute;
  top: 0;
  left: 50%;
  width: 50%;
  height: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-weight: bold;
  font-size: 13px;
  text-align: center;
  padding: 10px;
  text-shadow: 1px 1px 2px rgba(0,0,0,0.5);
  box-sizing: border-box;
  transform-origin: 0 100%;
  transform: rotate(calc(var(--index) * 60deg));
}

.wheel-item:nth-child(1) {
  --index: 0;
}

.wheel-item:nth-child(2) {
  --index: 1;
}

.wheel-item:nth-child(3) {
  --index: 2;
}

.wheel-item:nth-child(4) {
  --index: 3;
}

.wheel-item:nth-child(5) {
  --index: 4;
}

.wheel-item:nth-child(6) {
  --index: 5;
}

.wheel-pointer {
  position: absolute;
  top: -25px;
  left: 50%;
  transform: translateX(-50%);
  width: 0;
  height: 0;
  border-left: 25px solid transparent;
  border-right: 25px solid transparent;
  border-top: 40px solid #ef4444;
  z-index: 10;
  filter: drop-shadow(0 2px 4px rgba(0,0,0,0.3));
}

.spin-form {
  margin-top: 40px;
}

.btn-spin {
  padding: 18px 50px;
  background: linear-gradient(135deg, #8b5cf6, #ec4899);
  border: none;
  border-radius: 50px;
  color: white;
  font-weight: bold;
  font-size: 20px;
  cursor: pointer;
  transition: all 0.3s ease;
  display: inline-flex;
  align-items: center;
  gap: 10px;
  box-shadow: 0 4px 20px rgba(139, 92, 246, 0.4);
}

.btn-spin:hover:not(:disabled) {
  transform: scale(1.05);
  box-shadow: 0 6px 30px rgba(139, 92, 246, 0.6);
}

.btn-spin:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

@media (max-width: 768px) {
  .wheel-wrapper {
    width: 350px;
    height: 350px;
  }
  
  .wheel-item {
    font-size: 11px;
    padding: 5px;
  }
}
</style>

<div class="container my-5">
    <div class="lucky-wheel-container">
        <h1 class="page-title"><i class="fas fa-dharmachakra"></i> Vòng Quay May Mắn</h1>
        
        <!-- Balance Info -->
        <c:if test="${user != null}">
            <div class="balance-info">
                <div>
                    <div class="balance-label">Số dư của bạn</div>
                    <div class="balance-amount">
                        <fmt:formatNumber value="${user.balance}" type="number" pattern="#,###" /> ₫
                    </div>
                </div>
                <div>
                    <div class="balance-label">Chi phí mỗi lần quay</div>
                    <div class="spin-cost">
                        <fmt:formatNumber value="${spinCost != null ? spinCost : 7000}" type="number" pattern="#,###" /> ₫
                    </div>
                </div>
            </div>
        </c:if>
        
        <!-- Messages -->
        <c:if test="${success != null}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> 
                <div>${success}</div>
            </div>
        </c:if>
        
        <c:if test="${message != null}">
            <div class="alert alert-info">
                <i class="fas fa-info-circle"></i> 
                <div>${message}</div>
            </div>
        </c:if>
        
        <c:if test="${error != null}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> 
                <div>${error}</div>
            </div>
        </c:if>
        
        <!-- Prize Result -->
        <c:if test="${prize != null}">
            <div class="prize-result">
                <h2><i class="fas fa-trophy"></i> Kết Quả</h2>
                <p>${prize.name}</p>
                <c:if test="${prize.type == 'account'}">
                    <p style="font-size: 14px; margin-top: 10px; opacity: 0.9;">
                        <i class="fas fa-gift"></i> Phần thưởng sẽ được gửi vào tài khoản của bạn
                    </p>
                </c:if>
                <c:if test="${prize.type == 'discount'}">
                    <p style="font-size: 14px; margin-top: 10px; opacity: 0.9;">
                        <i class="fas fa-tag"></i> Mã giảm giá ${prize.value}% đã được thêm vào tài khoản
                    </p>
                </c:if>
            </div>
        </c:if>
        
        <!-- Wheel -->
        <div class="wheel-wrapper">
            <div class="wheel" id="wheel">
                <c:if test="${prizes != null && prizes.size() > 0}">
                    <c:forEach items="${prizes}" var="prize" varStatus="loop">
                        <div class="wheel-item" data-prize-id="${prize.id}" data-prize-name="${prize.name}">
                            ${prize.name}
                        </div>
                    </c:forEach>
                </c:if>
            </div>
            <div class="wheel-pointer"></div>
        </div>
        
        <!-- Spin Button -->
        <form method="post" action="vongquaymayman" class="spin-form" id="spinForm">
            <button type="submit" class="btn-spin" id="spinBtn">
                <i class="fas fa-dharmachakra"></i> Quay Ngay (7.000₫)
            </button>
        </form>
    </div>
</div>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />

<script>
let isSpinning = false;
let currentRotation = 0;

// Lưu phần thưởng được chọn từ server (nếu có)
<c:if test="${prize != null}">
    const selectedPrizeId = ${prize.id};
    const prizeIndex = [1, 2, 3, 4, 5, 6].indexOf(selectedPrizeId);
    
    // Tính góc để con trỏ chỉ vào phần thưởng
    // Mỗi phần thưởng chiếm 60 độ, con trỏ ở vị trí 0 độ (top)
    // Cần quay để phần thưởng ở vị trí -90 độ (trên cùng)
    const targetAngle = (prizeIndex * 60) - 90;
    const finalRotation = 1440 - targetAngle; // 4 vòng quay + góc đến phần thưởng
    
    // Set rotation sau khi page load
    window.addEventListener('load', function() {
        const wheel = document.getElementById('wheel');
        wheel.style.transform = `rotate(${finalRotation}deg)`;
        wheel.style.transition = 'none'; // Không có animation khi load lại
        currentRotation = finalRotation % 360;
    });
</c:if>

document.getElementById('spinForm').addEventListener('submit', function(e) {
    if (isSpinning) {
        e.preventDefault();
        return false;
    }
    
    const btn = document.getElementById('spinBtn');
    const wheel = document.getElementById('wheel');
    
    // Disable button
    isSpinning = true;
    btn.disabled = true;
    btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Đang quay...';
    
    // Calculate rotation: 4 full rotations + random angle
    // Con trỏ ở vị trí 0 độ (top), cần tính để phần thưởng ở vị trí đó
    const randomAngle = Math.floor(Math.random() * 360);
    const totalRotation = currentRotation + 1440 + randomAngle; // 4 vòng + góc ngẫu nhiên
    
    wheel.style.transition = 'transform 4s cubic-bezier(0.17, 0.67, 0.12, 0.99)';
    wheel.style.transform = `rotate(${totalRotation}deg)`;
    
    currentRotation = totalRotation % 360;
    
    // Re-enable after animation (form sẽ submit)
    setTimeout(function() {
        isSpinning = false;
    }, 4000);
});
</script>

