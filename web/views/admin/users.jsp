<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<c:import url="/inc/admin-header.jsp" />

<c:if test="${param.success != null}">
    <div class="alert alert-success">
        <i class="fas fa-check-circle"></i>
        <c:choose>
            <c:when test="${param.success == 'create'}">Thêm người dùng thành công!</c:when>
            <c:when test="${param.success == 'update'}">Cập nhật thành công!</c:when>
            <c:when test="${param.success == 'delete'}">Xóa người dùng thành công!</c:when>
            <c:when test="${param.success == 'balance'}">Cập nhật số dư thành công!</c:when>
            <c:when test="${param.success == 'ban'}">Khóa tài khoản thành công!</c:when>
            <c:when test="${param.success == 'unban'}">Mở khóa tài khoản thành công!</c:when>
        </c:choose>
    </div>
</c:if>

<c:if test="${param.error != null}">
    <div class="alert alert-error">
        <i class="fas fa-exclamation-circle"></i>
        <c:choose>
            <c:when test="${param.error == 'update'}">Lỗi khi cập nhật!</c:when>
            <c:when test="${param.error == 'delete'}">Lỗi khi xóa người dùng!</c:when>
            <c:when test="${param.error == 'balance'}">Lỗi khi cập nhật số dư!</c:when>
            <c:when test="${param.error == 'selfdelete'}">Bạn không thể xóa chính mình!</c:when>
            <c:when test="${param.error == 'selfrole'}">Bạn không thể thay đổi vai trò của chính mình!</c:when>
            <c:when test="${param.error == 'selfban'}">Bạn không thể khóa chính mình!</c:when>
            <c:when test="${param.error == 'email_exists'}">Email đã tồn tại!</c:when>
            <c:when test="${param.error == 'create'}">Lỗi khi tạo người dùng!</c:when>
            <c:when test="${param.error == 'ban'}">Lỗi khi khóa/mở khóa tài khoản!</c:when>
            <c:otherwise>Có lỗi xảy ra!</c:otherwise>
        </c:choose>
    </div>
</c:if>

<div class="page-actions">
    <h2 style="color: #8b5cf6; font-family: 'Orbitron', sans-serif; margin: 0;">Quản Lý Người Dùng</h2>
    <a href="${baseURL}/admin/users?action=new" class="btn-admin btn-primary" style="text-decoration: none;">
        <i class="fas fa-plus"></i> Thêm Người Dùng Mới
    </a>
</div>

<!-- Statistics -->
<c:if test="${users != null}">
    <div class="stats-section">
        <div class="stat-card">
            <div class="stat-value">${users.size()}</div>
            <div class="stat-label">Tổng Người Dùng</div>
        </div>
        <div class="stat-card">
            <div class="stat-value">
                <c:set var="adminCount" value="0" />
                <c:forEach items="${users}" var="u">
                    <c:if test="${u.role == 'admin'}">
                        <c:set var="adminCount" value="${adminCount + 1}" />
                    </c:if>
                </c:forEach>
                ${adminCount}
            </div>
            <div class="stat-label">Admin</div>
        </div>
        <div class="stat-card">
            <div class="stat-value">
                <c:set var="userCount" value="0" />
                <c:forEach items="${users}" var="u">
                    <c:if test="${u.role == 'user'}">
                        <c:set var="userCount" value="${userCount + 1}" />
                    </c:if>
                </c:forEach>
                ${userCount}
            </div>
            <div class="stat-label">User</div>
        </div>
    </div>
</c:if>

<!-- Search and Filter -->
<div class="search-filter-section">
    <form method="GET" action="${baseURL}/admin/users">
        <div class="search-filter-row">
            <div class="search-group">
                <label class="search-label">Tìm kiếm</label>
                <input type="text" name="search" class="search-input" 
                       placeholder="Tên, Email, SĐT..." 
                       value="${param.search != null ? param.search : ''}"/>
            </div>
            <div class="filter-group">
                <label class="filter-label">Vai trò</label>
                <select name="role" class="filter-select">
                    <option value="">Tất cả</option>
                    <option value="admin" ${param.role == 'admin' ? 'selected' : ''}>Admin</option>
                    <option value="user" ${param.role == 'user' ? 'selected' : ''}>User</option>
                </select>
            </div>
            <button type="submit" class="btn-search">
                <i class="fas fa-search"></i> Tìm Kiếm
            </button>
            <c:if test="${param.search != null || param.role != null}">
                <a href="${baseURL}/admin/users" class="btn-search" style="background: rgba(239, 68, 68, 0.8);">
                    <i class="fas fa-times"></i> Xóa Bộ Lọc
                </a>
            </c:if>
        </div>
    </form>
</div>

<div class="users-table">
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Họ Tên</th>
                <th>Email</th>
                <th>Số Điện Thoại</th>
                <th>Số Dư</th>
                <th>Vai Trò</th>
                <th>Trạng Thái</th>
                <th>Ngày Tạo</th>
                <th>Thao Tác</th>
            </tr>
        </thead>
        <tbody>
            <c:if test="${users != null && users.size() > 0}">
                <c:forEach items="${users}" var="u">
                    <tr>
                        <td>${u.id}</td>
                        <td>${u.name}</td>
                        <td>${u.email}</td>
                        <td>${u.phone != null ? u.phone : 'N/A'}</td>
                        <td>
                            <fmt:formatNumber value="${u.balance != null ? u.balance : 0}" type="number" pattern="#,###" /> ₫
                        </td>
                        <td>
                            <span class="role-badge ${u.role == 'admin' ? 'role-admin' : 'role-user'}">
                                ${u.role == 'admin' ? 'Admin' : 'User'}
                            </span>
                        </td>
                        <td>
                            <c:if test="${u.banned}">
                                <span class="role-badge" style="background: rgba(239, 68, 68, 0.2); color: #ef4444; border: 1px solid #ef4444;">
                                    <i class="fas fa-lock"></i> Đã khóa
                                </span>
                            </c:if>
                            <c:if test="${!u.banned}">
                                <span class="role-badge" style="background: rgba(16, 185, 129, 0.2); color: #10b981; border: 1px solid #10b981;">
                                    <i class="fas fa-check-circle"></i> Hoạt động
                                </span>
                            </c:if>
                        </td>
                        <td>
                            <fmt:formatDate value="${u.createdAt}" pattern="dd/MM/yyyy" />
                        </td>
                        <td>
                            <div style="display: flex; gap: 5px; flex-wrap: wrap;">
                                <a href="${baseURL}/admin/users?action=edit&id=${u.id}" class="btn-action btn-edit" title="Chỉnh sửa">
                                    <i class="fas fa-edit"></i> Sửa
                                </a>
                                <a href="${baseURL}/admin/orders?userId=${u.id}" class="btn-action" style="background: rgba(16, 185, 129, 0.2); color: #10b981;" title="Xem đơn hàng">
                                    <i class="fas fa-shopping-cart"></i> Đơn hàng
                                </a>
                                <c:if test="${u.id != sessionScope.user.id}">
                                    <c:if test="${u.banned}">
                                        <a href="javascript:void(0)" onclick="banUser(${u.id}, false)" class="btn-action" style="background: rgba(16, 185, 129, 0.2); color: #10b981;" title="Mở khóa">
                                            <i class="fas fa-unlock"></i> Mở khóa
                                        </a>
                                    </c:if>
                                    <c:if test="${!u.banned}">
                                        <a href="javascript:void(0)" onclick="banUser(${u.id}, true)" class="btn-action" style="background: rgba(251, 191, 36, 0.2); color: #fbbf24;" title="Khóa">
                                            <i class="fas fa-lock"></i> Khóa
                                        </a>
                                    </c:if>
                                    <a href="javascript:void(0)" onclick="deleteUser(${u.id})" class="btn-action btn-delete" title="Xóa">
                                        <i class="fas fa-trash"></i> Xóa
                                    </a>
                                </c:if>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
            </c:if>
            <c:if test="${users == null || users.size() == 0}">
                <tr>
                    <td colspan="8" style="text-align: center; padding: 40px; color: #a0a0b0;">
                        Chưa có người dùng nào
                    </td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>

<script>
function deleteUser(id) {
    if (confirm('Bạn có chắc chắn muốn xóa người dùng này?')) {
        const form = document.createElement('form');
        form.method = 'POST';
        form.action = '${baseURL}/admin/users';
        
        const actionInput = document.createElement('input');
        actionInput.type = 'hidden';
        actionInput.name = 'action';
        actionInput.value = 'delete';
        form.appendChild(actionInput);
        
        const idInput = document.createElement('input');
        idInput.type = 'hidden';
        idInput.name = 'id';
        idInput.value = id;
        form.appendChild(idInput);
        
        document.body.appendChild(form);
        form.submit();
    }
}

function banUser(id, ban) {
    const actionText = ban ? 'khóa' : 'mở khóa';
    if (confirm('Bạn có chắc chắn muốn ' + actionText + ' tài khoản này?')) {
        const form = document.createElement('form');
        form.method = 'POST';
        form.action = '${baseURL}/admin/users';
        
        const actionInput = document.createElement('input');
        actionInput.type = 'hidden';
        actionInput.name = 'action';
        actionInput.value = 'ban';
        form.appendChild(actionInput);
        
        const idInput = document.createElement('input');
        idInput.type = 'hidden';
        idInput.name = 'id';
        idInput.value = id;
        form.appendChild(idInput);
        
        const bannedInput = document.createElement('input');
        bannedInput.type = 'hidden';
        bannedInput.name = 'banned';
        bannedInput.value = ban;
        form.appendChild(bannedInput);
        
        document.body.appendChild(form);
        form.submit();
    }
}
</script>

<c:import url="/inc/admin-footer.jsp" />

