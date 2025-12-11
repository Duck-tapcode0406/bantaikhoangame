<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@taglib
uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> <%@taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>${title != null ? title : 'Admin Panel - DatArena'}</title>

    <!-- Bootstrap CSS -->
    <link
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
      rel="stylesheet"
    />
    <!-- Font Awesome -->
    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
    />
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700;900&family=Montserrat:wght@400;600;700&display=swap"
      rel="stylesheet"
    />

    <!-- Admin CSS -->
    <link
      rel="stylesheet"
      type="text/css"
      href="${baseURL}/assets/css/admin.css"
    />
  </head>
  <body>
    <div class="admin-container">
      <aside class="admin-sidebar">
        <div class="admin-logo">
          <h2><i class="fas fa-shield-alt"></i> Admin Panel</h2>
        </div>

        <ul class="admin-menu">
          <li class="admin-menu-item">
            <a
              href="${baseURL}/admin"
              class="admin-menu-link ${pageContext.request.requestURI.endsWith('/admin') || pageContext.request.requestURI.endsWith('/admin/') || pageContext.request.requestURI.endsWith('/admin/dashboard') ? 'active' : ''}"
            >
              <i class="fas fa-tachometer-alt"></i>
              <span>Dashboard</span>
            </a>
          </li>
          <li class="admin-menu-item">
            <a
              href="${baseURL}/admin/accounts"
              class="admin-menu-link ${pageContext.request.requestURI.contains('/admin/accounts') ? 'active' : ''}"
            >
              <i class="fas fa-gamepad"></i>
              <span>Quản Lý Tài Khoản</span>
            </a>
          </li>
          <li class="admin-menu-item">
            <a
              href="${baseURL}/admin/users"
              class="admin-menu-link ${pageContext.request.requestURI.contains('/admin/users') ? 'active' : ''}"
            >
              <i class="fas fa-users"></i>
              <span>Quản Lý Người Dùng</span>
            </a>
          </li>
          <li class="admin-menu-item">
            <a
              href="${baseURL}/admin/orders"
              class="admin-menu-link ${pageContext.request.requestURI.contains('/admin/orders') ? 'active' : ''}"
            >
              <i class="fas fa-shopping-cart"></i>
              <span>Quản Lý Đơn Hàng</span>
            </a>
          </li>
          <li class="admin-menu-item">
            <a
              href="${baseURL}/admin/categories"
              class="admin-menu-link ${pageContext.request.requestURI.contains('/admin/categories') ? 'active' : ''}"
            >
              <i class="fas fa-tags"></i>
              <span>Quản Lý Danh Mục</span>
            </a>
          </li>
          <li class="admin-menu-item">
            <hr style="border-color: rgba(139, 92, 246, 0.3); margin: 15px 0" />
          </li>
          <li class="admin-menu-item">
            <a href="${baseURL}/" class="admin-menu-link">
              <i class="fas fa-globe"></i>
              <span>Xem Website</span>
            </a>
          </li>
          <li class="admin-menu-item">
            <a href="${baseURL}/dangxuat" class="admin-menu-link">
              <i class="fas fa-sign-out-alt"></i>
              <span>Đăng Xuất</span>
            </a>
          </li>
        </ul>
      </aside>

      <main class="admin-content">
        <div class="admin-header">
          <h1>${title != null ? title : 'Admin Panel'}</h1>
          <div class="admin-user-info">
            <c:if test="${sessionScope.user != null}">
              <span><i class="fas fa-user"></i> ${sessionScope.user.name}</span>
              <a href="${baseURL}/thongtintaikhoan"
                ><i class="fas fa-user-circle"></i> Tài khoản</a
              >
            </c:if>
          </div>
        </div>
      </main>
    </div>
  </body>
</html>
