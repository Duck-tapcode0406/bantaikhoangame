<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<c:import url="/inc/admin-header.jsp" />

<c:if test="${param.success != null}">
    <div class="alert alert-success">
        <i class="fas fa-check-circle"></i>
        <c:choose>
            <c:when test="${param.success == 'save'}">Lưu tài khoản thành công!</c:when>
            <c:when test="${param.success == 'delete'}">Xóa tài khoản thành công!</c:when>
        </c:choose>
    </div>
</c:if>

<c:if test="${param.error != null}">
    <div class="alert alert-error">
        <i class="fas fa-exclamation-circle"></i>
        <c:choose>
            <c:when test="${param.error == 'save'}">Lỗi khi lưu tài khoản!</c:when>
            <c:when test="${param.error == 'delete'}">Lỗi khi xóa tài khoản!</c:when>
            <c:otherwise>Có lỗi xảy ra!</c:otherwise>
        </c:choose>
    </div>
</c:if>

<div class="page-actions">
    <h2 style="color: #8b5cf6; font-family: 'Orbitron', sans-serif; margin: 0;">Quản Lý Tài Khoản Game</h2>
    <a href="${baseURL}/admin/accounts?action=new" class="btn-admin btn-primary">
        <i class="fas fa-plus"></i> Thêm Tài Khoản Mới
    </a>
</div>

<div class="accounts-table">
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Tên Tài Khoản</th>
                <th>Rank</th>
                <th>Giá</th>
                <th>Trạng Thái</th>
                <th>Ngày Tạo</th>
                <th>Thao Tác</th>
            </tr>
        </thead>
        <tbody>
            <c:if test="${accounts != null && accounts.size() > 0}">
                <c:forEach items="${accounts}" var="account">
                    <tr>
                        <td>${account.id}</td>
                        <td>${account.accountName != null ? account.accountName : 'N/A'}</td>
                        <td>${account.rank != null ? account.rank : 'N/A'}</td>
                        <td>
                            <fmt:formatNumber value="${account.price}" type="number" pattern="#,###" /> ₫
                        </td>
                        <td>
                            <span class="status-badge ${account.status ? 'status-available' : 'status-sold'}">
                                ${account.status ? 'Còn hàng' : 'Đã bán'}
                            </span>
                        </td>
                        <td>
                            <fmt:formatDate value="${account.createdAt}" pattern="dd/MM/yyyy" />
                        </td>
                        <td>
                            <a href="${baseURL}/admin/accounts?action=edit&id=${account.id}" class="btn-action btn-edit">
                                <i class="fas fa-edit"></i> Sửa
                            </a>
                            <a href="javascript:void(0)" onclick="deleteAccount(${account.id})" class="btn-action btn-delete">
                                <i class="fas fa-trash"></i> Xóa
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </c:if>
            <c:if test="${accounts == null || accounts.size() == 0}">
                <tr>
                    <td colspan="7" style="text-align: center; padding: 40px; color: #a0a0b0;">
                        Chưa có tài khoản nào
                    </td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>

<script>
function deleteAccount(id) {
    if (confirm('Bạn có chắc chắn muốn xóa tài khoản này?')) {
        const form = document.createElement('form');
        form.method = 'POST';
        form.action = '${baseURL}/admin/accounts';
        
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
</script>

<c:import url="/inc/admin-footer.jsp" />

