<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@taglib
uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> <%@taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<c:import url="/inc/admin-header.jsp" />

<c:if test="${param.success != null}">
  <div class="alert alert-success">
    <i class="fas fa-check-circle"></i>
    <c:choose>
      <c:when test="${param.success == 'save'}"
        >Lưu danh mục thành công!</c:when
      >
      <c:when test="${param.success == 'delete'}"
        >Xóa danh mục thành công!</c:when
      >
    </c:choose>
  </div>
</c:if>

<c:if test="${param.error != null}">
  <div class="alert alert-error">
    <i class="fas fa-exclamation-circle"></i>
    <c:choose>
      <c:when test="${param.error == 'save'}">Lỗi khi lưu danh mục!</c:when>
      <c:when test="${param.error == 'delete'}">Lỗi khi xóa danh mục!</c:when>
      <c:otherwise>Có lỗi xảy ra!</c:otherwise>
    </c:choose>
  </div>
</c:if>

<div class="page-actions">
  <h2 class="page-title-admin">Quản Lý Danh Mục</h2>
  <a
    href="${baseURL}/admin/categories?action=new"
    class="btn-admin btn-primary"
  >
    <i class="fas fa-plus"></i> Thêm Danh Mục Mới
  </a>
</div>

<div class="categories-table">
  <table>
    <thead>
      <tr>
        <th>ID</th>
        <th>Tên Danh Mục</th>
        <th>Slug</th>
        <th>Mô Tả</th>
        <th>Trạng Thái</th>
        <th>Ngày Tạo</th>
        <th>Thao Tác</th>
      </tr>
    </thead>
    <tbody>
      <c:if test="${categories != null && categories.size() > 0}">
        <c:forEach items="${categories}" var="category">
          <tr>
            <td>${category.id}</td>
            <td>${category.name != null ? category.name : 'N/A'}</td>
            <td>${category.slug != null ? category.slug : 'N/A'}</td>
            <td>
              ${category.description != null ? category.description : 'N/A'}
            </td>
            <td>
              <span
                class="status-badge ${category.active ? 'status-active' : 'status-inactive'}"
              >
                ${category.active ? 'Hoạt động' : 'Tạm dừng'}
              </span>
            </td>
            <td>
              <fmt:formatDate
                value="${category.createdAt}"
                pattern="dd/MM/yyyy"
              />
            </td>
            <td>
              <a
                href="${baseURL}/admin/categories?action=edit&id=${category.id}"
                class="btn-action btn-edit"
              >
                <i class="fas fa-edit"></i> Sửa
              </a>
              <a
                href="javascript:void(0)"
                onclick="deleteCategory('${category.id}')"
                class="btn-action btn-delete"
              >
                <i class="fas fa-trash"></i> Xóa
              </a>
            </td>
          </tr>
        </c:forEach>
      </c:if>
      <c:if test="${categories == null || categories.size() == 0}">
        <tr>
          <td colspan="7" class="text-center-no-data">Chưa có danh mục nào</td>
        </tr>
      </c:if>
    </tbody>
  </table>
</div>

<script>
  function deleteCategory(id) {
    if (confirm("Bạn có chắc chắn muốn xóa danh mục này?")) {
      const form = document.createElement("form");
      form.method = "POST";
      form.action = "${baseURL}/admin/categories";

      const actionInput = document.createElement("input");
      actionInput.type = "hidden";
      actionInput.name = "action";
      actionInput.value = "delete";
      form.appendChild(actionInput);

      const idInput = document.createElement("input");
      idInput.type = "hidden";
      idInput.name = "id";
      idInput.value = id;
      form.appendChild(idInput);

      document.body.appendChild(form);
      form.submit();
    }
  }
</script>

<c:import url="/inc/admin-footer.jsp" />
