<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<c:import url="/inc/admin-header.jsp" />

<div class="form-container">
    <h2 style="color: #8b5cf6; font-family: 'Orbitron', sans-serif; margin-bottom: 30px;">
        ${editUser != null ? 'Chỉnh Sửa Người Dùng' : 'Thêm Người Dùng Mới'}
    </h2>
    
    <c:if test="${param.error == 'email_exists'}">
        <div class="alert alert-error">
            <i class="fas fa-exclamation-circle"></i> Email đã tồn tại trong hệ thống!
        </div>
    </c:if>
    
    <c:if test="${editUser == null}">
        <!-- Create new user form -->
        <form method="POST" action="${baseURL}/admin/users">
            <input type="hidden" name="action" value="create"/>
            
            <div class="form-group">
                <label class="form-label">Họ và Tên *</label>
                <input type="text" name="name" class="form-input" required/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Email *</label>
                <input type="email" name="email" class="form-input" required/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Số Điện Thoại</label>
                <input type="tel" name="phone" class="form-input"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Mật Khẩu *</label>
                <input type="password" name="password" class="form-input" required/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Vai Trò</label>
                <select name="role" class="form-select">
                    <option value="user" selected>User</option>
                    <option value="admin">Admin</option>
                </select>
            </div>
            
            <div class="form-actions">
                <button type="submit" class="btn-admin btn-primary">
                    <i class="fas fa-save"></i> Tạo Người Dùng
                </button>
                <a href="${baseURL}/admin/users" class="btn-admin btn-cancel">
                    <i class="fas fa-times"></i> Hủy
                </a>
            </div>
        </form>
    </c:if>
    
    <c:if test="${editUser != null}">
        <!-- Edit user form -->
        <form method="POST" action="${baseURL}/admin/users">
            <input type="hidden" name="action" value="update"/>
            <input type="hidden" name="id" value="${editUser.id}"/>
            
            <div class="form-group">
                <label class="form-label">Họ và Tên *</label>
                <input type="text" name="name" class="form-input" 
                       value="${editUser.name}" required/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Email</label>
                <input type="email" class="form-input" 
                       value="${editUser.email}" disabled 
                       style="opacity: 0.6; cursor: not-allowed;"/>
                <small style="color: #a0a0b0; font-size: 12px;">Email không thể thay đổi</small>
            </div>
            
            <div class="form-group">
                <label class="form-label">Số Điện Thoại</label>
                <input type="tel" name="phone" class="form-input" 
                       value="${editUser.phone != null ? editUser.phone : ''}"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Vai Trò</label>
                <select name="role" class="form-select">
                    <option value="user" ${editUser.role == 'user' ? 'selected' : ''}>User</option>
                    <option value="admin" ${editUser.role == 'admin' ? 'selected' : ''}>Admin</option>
                </select>
                <c:if test="${editUser.id == sessionScope.user.id}">
                    <small style="color: #fbbf24; font-size: 12px;">Bạn không thể thay đổi vai trò của chính mình</small>
                </c:if>
            </div>
            
            <div class="balance-section">
                <h3 style="color: #8b5cf6; margin-bottom: 15px; font-size: 18px;">
                    <i class="fas fa-wallet"></i> Quản Lý Số Dư
                </h3>
                <div class="form-group">
                    <label class="form-label">Số Dư Hiện Tại</label>
                    <input type="text" class="form-input" 
                           value="<fmt:formatNumber value='${editUser.balance != null ? editUser.balance : 0}' type='number' pattern='#,###' /> ₫" 
                           disabled style="opacity: 0.6; cursor: not-allowed;"/>
                </div>
                <form method="POST" action="${baseURL}/admin/users" style="margin-top: 15px;">
                    <input type="hidden" name="action" value="updateBalance"/>
                    <input type="hidden" name="id" value="${editUser.id}"/>
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">Thay Đổi Số Dư (có thể âm để trừ)</label>
                            <input type="number" name="amount" class="form-input" 
                                   step="1000" placeholder="Nhập số tiền"/>
                        </div>
                    </div>
                    <button type="submit" class="btn-admin btn-primary">
                        <i class="fas fa-save"></i> Cập Nhật Số Dư
                    </button>
                </form>
            </div>
            
            <div class="form-actions">
                <button type="submit" class="btn-admin btn-primary">
                    <i class="fas fa-save"></i> Lưu Thay Đổi
                </button>
                <a href="${baseURL}/admin/users" class="btn-admin btn-cancel">
                    <i class="fas fa-times"></i> Hủy
                </a>
            </div>
        </form>
    </c:if>
</div>

<c:import url="/inc/admin-footer.jsp" />

