<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<style>
.auth-container {
  min-height: 70vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
}

.auth-card {
  background: #16213e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  border-radius: 16px;
  padding: 40px;
  width: 100%;
  max-width: 450px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
}

.auth-card h2 {
  color: #8b5cf6;
  text-align: center;
  margin-bottom: 30px;
  font-size: 28px;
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
}

.auth-form-group {
  margin-bottom: 20px;
}

.auth-form-label {
  display: block;
  color: #ffffff;
  margin-bottom: 8px;
  font-weight: 500;
  font-size: 14px;
}

.auth-form-input {
  width: 100%;
  padding: 12px 15px;
  background: #1a1a2e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  border-radius: 8px;
  color: #ffffff;
  font-size: 14px;
  transition: all 0.3s ease;
}

.auth-form-input:focus {
  outline: none;
  border-color: #8b5cf6;
  box-shadow: 0 0 15px rgba(139, 92, 246, 0.3);
}

.auth-form-input::placeholder {
  color: #a0a0b0;
  opacity: 0.6;
}

.auth-submit-btn {
  width: 100%;
  padding: 15px;
  background: linear-gradient(135deg, #8b5cf6, #3b82f6);
  border: none;
  border-radius: 8px;
  color: white;
  font-weight: bold;
  font-size: 16px;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  margin-top: 10px;
}

.auth-submit-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
}

.auth-link-text {
  text-align: center;
  margin-top: 20px;
  color: #a0a0b0;
  font-size: 14px;
}

.auth-link-text a {
  color: #8b5cf6;
  text-decoration: none;
  font-weight: bold;
  transition: color 0.3s ease;
}

.auth-link-text a:hover {
  color: #3b82f6;
}

.password-match-msg {
  display: block;
  margin-top: 5px;
  font-size: 12px;
}
</style>

<!-- Import Header -->
<c:import url="/inc/header.jsp" />

<!-- Import Header Top -->
<c:import url="/inc/header-top.jsp" />

<!-- Import Navbar Main -->
<c:import url="/inc/navbar-main.jsp" />

<div class="auth-container">
    <div class="auth-card">
        <h2>Đăng Ký Tài Khoản Mới</h2>

        <c:if test="${error != null}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>

        <c:if test="${success != null}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> ${success}
            </div>
        </c:if>

        <form method="post" action="dangky">
            <div class="auth-form-group">
                <label class="auth-form-label">Tên người dùng</label>
                <input type="text" name="name" class="auth-form-input" required
                       autocomplete="name"
                       placeholder="Nhập tên của bạn" value="${param.name}"/>
            </div>
            <div class="auth-form-group">
                <label class="auth-form-label">Email</label>
                <input type="email" name="email" class="auth-form-input" required
                       autocomplete="email"
                       placeholder="Nhập email của bạn" value="${param.email}"/>
            </div>
            <div class="auth-form-group">
                <label class="auth-form-label">Mật khẩu</label>
                <input type="password" name="password" id="password" class="auth-form-input" required
                       autocomplete="new-password"
                       placeholder="Nhập mật khẩu"/>
            </div>
            <div class="auth-form-group">
                <label class="auth-form-label">Xác nhận mật khẩu</label>
                <input type="password" name="confirmPassword" id="confirmPassword" class="auth-form-input" required
                       autocomplete="new-password"
                       placeholder="Nhập lại mật khẩu"/>
                <span id="passwordMatchMsg" class="password-match-msg"></span>
            </div>
            <button type="submit" class="auth-submit-btn">
                <i class="fas fa-user-plus"></i> Đăng Ký
            </button>
        </form>

        <div class="auth-link-text">
            Đã có tài khoản?
            <a href="dangnhap">Đăng nhập ngay</a>
        </div>
    </div>
</div>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />

<script>
document.getElementById('confirmPassword').addEventListener('input', function() {
    const password = document.getElementById('password').value;
    const confirmPassword = this.value;
    const msg = document.getElementById('passwordMatchMsg');
    
    if (confirmPassword.length > 0) {
        if (password === confirmPassword) {
            msg.textContent = 'Mật khẩu khớp';
            msg.style.color = '#10b981';
        } else {
            msg.textContent = 'Mật khẩu không khớp';
            msg.style.color = '#ef4444';
        }
    } else {
        msg.textContent = '';
    }
});
</script>


