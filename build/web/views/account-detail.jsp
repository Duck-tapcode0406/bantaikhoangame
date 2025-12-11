<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@taglib
uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> <%@taglib
uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %> <%@taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<style>
  .breadcrumb-custom {
    list-style: none;
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 0;
    margin: 0;
    flex-wrap: wrap;
  }
  .breadcrumb-item {
    display: flex;
    align-items: center;
    color: #a0a0b0;
    font-size: 14px;
  }
  .breadcrumb-item::after {
    content: ">";
    margin-left: 10px;
    color: #a0a0b0;
  }
  .breadcrumb-item:last-child::after {
    display: none;
  }
  .breadcrumb-item a {
    color: #3b82f6;
    text-decoration: none;
    transition: color 0.3s ease;
  }
  .breadcrumb-item a:hover {
    color: #8b5cf6;
  }
  .breadcrumb-item.active {
    color: #ef4444;
  }
  .account-detail-layout {
    display: grid;
    grid-template-columns: 1fr 320px;
    gap: 20px;
    max-width: 1600px;
    margin: 0 auto;
    padding: 20px 200px;
    box-sizing: border-box;
  }
  .account-detail-main {
    display: flex;
    flex-direction: column;
    gap: 30px;
  }
  .account-hexagon-section {
    background: #ffffff;
    border: 2px solid #e5e5e5;
    border-radius: 16px;
    padding: 20px;
  }
  .account-hexagon-grid-large {
    display: grid;
    grid-template-columns: repeat(5, 1fr);
    gap: 8px;
    margin-bottom: 20px;
  }
  .hexagon-large-item {
    position: relative;
    width: 100%;
    padding-bottom: 115.47%;
    clip-path: polygon(50% 0%, 100% 25%, 100% 75%, 50% 100%, 0% 75%, 0% 25%);
    background: linear-gradient(135deg, #8b5cf6, #3b82f6);
    overflow: hidden;
    margin: 0 auto;
  }
  .hexagon-large-image {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    object-fit: cover;
  }
  .thumbnail-grids {
    display: flex;
    gap: 15px;
    margin-bottom: 20px;
  }
  .thumbnail-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 5px;
    flex: 1;
  }
  .hexagon-thumbnail {
    width: 100%;
    padding-bottom: 115.47%;
    clip-path: polygon(50% 0%, 100% 25%, 100% 75%, 50% 100%, 0% 75%, 0% 25%);
    background: linear-gradient(135deg, #8b5cf6, #3b82f6);
    overflow: hidden;
    position: relative;
  }
  .hexagon-thumbnail-image {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    object-fit: cover;
  }
  .view-more-section {
    text-align: center;
    padding-top: 20px;
    border-top: 2px solid #e5e5e5;
  }
  .view-more-text {
    color: #ef4444;
    font-weight: bold;
    margin-bottom: 15px;
    font-size: 14px;
  }
  .view-more-highlight {
    color: #8b5cf6;
    text-decoration: underline;
  }
  .view-buttons {
    display: flex;
    gap: 10px;
    justify-content: center;
    flex-wrap: wrap;
  }
  .btn-view-item {
    padding: 10px 20px;
    background: linear-gradient(135deg, #8b5cf6, #7c3aed);
    color: white;
    border: none;
    border-radius: 8px;
    font-weight: bold;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    gap: 8px;
  }
  .btn-view-item:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 15px rgba(139, 92, 246, 0.4);
  }
  .account-info-section {
    background: #ffffff;
    border: 2px solid #e5e5e5;
    border-radius: 12px;
    padding: 20px;
  }
  .account-detail-name {
    font-size: 18px;
    font-weight: 900;
    color: #8b5cf6;
    margin: 0 0 15px 0;
    font-family: "Orbitron", sans-serif;
    text-transform: uppercase;
    line-height: 1.3;
  }
  .account-basic-info {
    margin-bottom: 15px;
    padding-bottom: 15px;
    border-bottom: 2px solid #e5e5e5;
  }
  .info-item {
    margin: 0 0 8px 0;
    font-size: 14px;
    line-height: 1.5;
    color: #333333;
  }
  .info-label {
    color: #666666;
    font-weight: 500;
  }
  .info-value {
    color: #1a1a2e;
    font-weight: bold;
  }
  .info-separator {
    color: #999999;
    margin: 0 5px;
  }
  .status-available {
    color: #10b981;
  }
  .warning-box {
    background: #fef3c7;
    border: 2px solid #fbbf24;
    border-radius: 8px;
    padding: 15px;
    margin-bottom: 20px;
    display: flex;
    align-items: center;
    gap: 10px;
    color: #92400e;
    font-size: 14px;
  }
  .warning-box i {
    color: #f59e0b;
    font-size: 14px;
  }
  .warning-box span {
    font-size: 14px;
  }
  .account-pricing-section {
    margin-bottom: 15px;
    padding-bottom: 15px;
    border-bottom: 2px solid #e5e5e5;
  }
  .price-display {
    display: flex;
    align-items: center;
    gap: 12px;
    flex-wrap: wrap;
  }
  .account-current-price {
    font-size: 18px;
    font-weight: 900;
    color: #ef4444;
    font-family: "Orbitron", sans-serif;
  }
  .account-original-price {
    font-size: 14px;
    color: #999999;
    text-decoration: line-through;
  }
  .discount-badge {
    background: #ef4444;
    color: white;
    padding: 4px 12px;
    border-radius: 15px;
    font-weight: bold;
    font-size: 12px;
  }
  .purchase-section {
    margin-bottom: 30px;
  }
  .btn-purchase-main {
    width: 100%;
    padding: 12px;
    background: #1a1a2e;
    color: white;
    border: 2px solid #8b5cf6;
    border-radius: 8px;
    font-size: 14px;
    font-weight: bold;
    cursor: pointer;
    transition: all 0.3s ease;
    margin-bottom: 10px;
    text-transform: uppercase;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
  }
  .btn-purchase-main:hover {
    background: #8b5cf6;
    transform: translateY(-2px);
    box-shadow: 0 4px 15px rgba(139, 92, 246, 0.4);
  }
  .btn-buy-now {
    width: 100%;
    padding: 12px;
    background: linear-gradient(135deg, #8b5cf6, #7c3aed);
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 14px;
    font-weight: bold;
    cursor: pointer;
    transition: all 0.3s ease;
    margin-bottom: 15px;
    text-transform: uppercase;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
  }
  .btn-buy-now:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 15px rgba(139, 92, 246, 0.4);
  }
  .social-icons {
    display: flex;
    justify-content: center;
    gap: 15px;
  }
  .social-icon {
    width: 45px;
    height: 45px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 20px;
    text-decoration: none;
    transition: all 0.3s ease;
  }
  .social-icon.zalo {
    background: #0068ff;
  }
  .social-icon.whatsapp {
    background: #25d366;
  }
  .social-icon.instagram {
    background: linear-gradient(
      45deg,
      #f09433,
      #e6683c,
      #dc2743,
      #cc2366,
      #bc1888
    );
  }
  .social-icon.telegram {
    background: #0088cc;
  }
  .social-icon:hover {
    transform: scale(1.1);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
  }
  .account-features {
    display: flex;
    flex-direction: column;
    gap: 10px;
    margin-top: 15px;
  }
  .feature-item {
    display: flex;
    align-items: flex-start;
    gap: 10px;
    padding: 10px;
    border-radius: 8px;
    font-size: 14px;
    line-height: 1.5;
  }
  .feature-item span {
    font-size: 14px;
  }
  .feature-item.success {
    background: #d1fae5;
    border-left: 4px solid #10b981;
    color: #065f46;
  }
  .feature-item.success i {
    color: #10b981;
    margin-top: 2px;
  }
  .feature-item.warning {
    background: #fef3c7;
    border-left: 4px solid #f59e0b;
    color: #92400e;
  }
  .feature-item.warning i {
    color: #f59e0b;
    margin-top: 2px;
  }
  .account-sidebar {
    display: flex;
    flex-direction: column;
    gap: 20px;
  }
  .sidebar-box {
    background: #ffffff;
    border: 2px solid #e5e5e5;
    border-radius: 12px;
    padding: 15px;
    margin-bottom: 15px;
  }
  .notes-box {
    border-color: #ef4444;
  }
  .support-box {
    border-color: #1a1a2e;
  }
  .sidebar-header {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 15px;
    padding-bottom: 12px;
    border-bottom: 2px solid #e5e5e5;
  }
  .sidebar-header i {
    font-size: 20px;
    color: #8b5cf6;
  }
  .notes-box .sidebar-header i {
    color: #ef4444;
  }
  .support-box .sidebar-header i {
    color: #1a1a2e;
  }
  .sidebar-header h3 {
    margin: 0;
    font-size: 14px;
    color: #1a1a2e;
    font-weight: bold;
  }
  .sidebar-content {
    display: flex;
    flex-direction: column;
    gap: 15px;
  }
  .note-item {
    display: flex;
    align-items: flex-start;
    gap: 8px;
    font-size: 14px;
    line-height: 1.5;
    margin-bottom: 10px;
  }
  .note-item span {
    font-size: 14px;
  }
  .note-item:last-child {
    margin-bottom: 0;
  }
  .note-item.warning {
    color: #92400e;
  }
  .note-item.warning i {
    color: #f59e0b;
    margin-top: 2px;
  }
  .note-item.important {
    color: #991b1b;
  }
  .note-item.important i {
    color: #ef4444;
    margin-top: 2px;
  }
  .support-item {
    display: flex;
    gap: 12px;
    align-items: flex-start;
    padding: 12px;
    background: #f9f9f9;
    border-radius: 8px;
    margin-bottom: 10px;
  }
  .support-item:last-child {
    margin-bottom: 0;
  }
  .support-icon {
    width: 45px;
    height: 45px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 20px;
    color: white;
    position: relative;
    flex-shrink: 0;
  }
  .support-icon.gift {
    background: linear-gradient(135deg, #8b5cf6, #7c3aed);
  }
  .support-icon.bag {
    background: linear-gradient(135deg, #3b82f6, #2563eb);
  }
  .support-icon.person {
    background: linear-gradient(135deg, #10b981, #059669);
  }
  .support-badge {
    position: absolute;
    top: -5px;
    right: -5px;
    background: #ef4444;
    color: white;
    padding: 2px 6px;
    border-radius: 10px;
    font-size: 10px;
    font-weight: bold;
  }
  .support-text {
    flex: 1;
  }
  .support-text strong {
    display: block;
    color: #1a1a2e;
    margin-bottom: 4px;
    font-size: 14px;
  }
  .support-text p {
    margin: 0;
    color: #666666;
    font-size: 14px;
    line-height: 1.4;
  }
  .image-modal {
    display: none;
    position: fixed;
    z-index: 2000;
    left: 0;
    top: 0;
    width: 100%;
    height: 100%;
    background-color: rgba(0, 0, 0, 0.9);
    overflow-y: auto;
  }
  .modal-content {
    background-color: #ffffff;
    margin: 50px auto;
    padding: 30px;
    border-radius: 16px;
    max-width: 1200px;
    width: 90%;
    position: relative;
    max-height: 90vh;
    overflow-y: auto;
  }
  .modal-close {
    position: absolute;
    top: 15px;
    right: 20px;
    color: #999999;
    font-size: 32px;
    font-weight: bold;
    cursor: pointer;
    transition: color 0.3s ease;
  }
  .modal-close:hover {
    color: #ef4444;
  }
  .modal-title {
    font-size: 24px;
    font-weight: bold;
    color: #8b5cf6;
    margin-bottom: 20px;
    text-align: center;
    font-family: "Orbitron", sans-serif;
  }
  .modal-image-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
    gap: 15px;
  }
  .modal-image-item {
    position: relative;
    width: 100%;
    padding-bottom: 115.47%;
    clip-path: polygon(50% 0%, 100% 25%, 100% 75%, 50% 100%, 0% 75%, 0% 25%);
    background: linear-gradient(135deg, #8b5cf6, #3b82f6);
    overflow: hidden;
  }
  .modal-image-item img {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    object-fit: cover;
  }
  
  /* Bag Modal Styles */
  .bag-image-row {
    width: 100%;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  }
  .bag-image-row img {
    width: 100%;
    height: auto;
    display: block;
    max-height: 600px;
    object-fit: contain;
    background: #f9f9f9;
  }
  .account-not-found {
    text-align: center;
    padding: 60px 20px;
    background: #16213e;
    border-radius: 16px;
    border: 2px solid rgba(139, 92, 246, 0.5);
  }
  .account-not-found i {
    font-size: 64px;
    color: #ef4444;
    margin-bottom: 20px;
  }
  .account-not-found h2 {
    color: #ffffff;
    margin-bottom: 20px;
  }
  .btn-back-home {
    display: inline-block;
    padding: 12px 30px;
    background: #8b5cf6;
    color: white;
    text-decoration: none;
    border-radius: 8px;
    font-weight: bold;
    transition: all 0.3s ease;
  }
  .btn-back-home:hover {
    background: #7c3aed;
    transform: translateY(-2px);
    color: white;
  }
  @media (max-width: 1400px) {
    .account-detail-layout {
      padding: 20px 100px;
    }
  }
  
  @media (max-width: 1200px) {
    .account-detail-layout {
      padding: 20px 50px;
    }
  }
  
  @media (max-width: 1400px) {
    .account-detail-layout {
      padding: 20px 100px;
    }
  }
  
  @media (max-width: 1200px) {
    .account-detail-layout {
      padding: 20px 50px;
    }
  }
  
  @media (max-width: 991px) {
    .account-detail-layout {
      grid-template-columns: 1fr;
      padding: 20px;
    }
    .account-detail-name {
      font-size: 18px;
    }
    .account-current-price {
      font-size: 18px;
    }
  }
  
  @media (max-width: 576px) {
    .view-buttons {
      flex-direction: column;
    }
    .btn-view-item {
      width: 100%;
      justify-content: center;
    }
    .account-detail-name {
      font-size: 16px;
    }
    .account-current-price {
      font-size: 16px;
    }
    .modal-image-grid {
      grid-template-columns: repeat(auto-fill, minmax(100px, 1fr));
      gap: 10px;
    }
  }
</style>

<!-- Import Header -->
<c:import url="/inc/header.jsp" />

<!-- Import Header Top -->
<c:import url="/inc/header-top.jsp" />

<!-- Import Navbar Main -->
<c:import url="/inc/navbar-main.jsp" />

<!-- Breadcrumb -->
<div class="container-fluid my-3">
  <nav aria-label="breadcrumb">
    <ol class="breadcrumb-custom">
      <li class="breadcrumb-item"><a href="${baseURL}/trangchu">Trang chủ</a></li>
      <li class="breadcrumb-item">
        <a href="${baseURL}/trangchu">Nick game liên quân VIP</a>
      </li>
      <li class="breadcrumb-item active">
        ${account != null ? fn:toLowerCase(account.accountName) : 'chi tiết tài
        khoản'}
      </li>
    </ol>
  </nav>
</div>

<!-- Account Detail Section -->
<div class="container-fluid my-5">
  <c:if test="${account != null}">
    <div class="account-detail-layout">
      <!-- Main Content Area -->
      <div class="account-detail-main">
        <!-- Product Image Section - Full Image -->
        <div class="account-image-section" style="width: 100%; margin-bottom: 20px; border-radius: 12px; overflow: hidden; background: #f9f9f9; padding: 15px; display: flex; justify-content: center; align-items: center;">
          <div style="width: 450px; height: 600px; display: flex; justify-content: center; align-items: center;">
            <img
              src="${account.image != null && account.image != '' ? baseURL.concat('/assets/images/').concat(account.image) : baseURL.concat('/assets/images/default-account.jpg')}"
              alt="${account.accountName}"
              style="width: 450px; height: 600px; object-fit: contain; display: block; border-radius: 8px;"
              onerror="this.src='${baseURL}/assets/images/default-account.jpg'"
            />
          </div>
        </div>

        <!-- View More Buttons -->
        <div class="view-more-section" style="margin-bottom: 20px;">
          <div class="view-buttons">
            <button class="btn-view-item" onclick="showImageModal('bag')" style="font-size: 13px; padding: 8px 12px;">
              <i class="fas fa-shopping-bag"></i> XEM TÚI ĐỒ
            </button>
            <button class="btn-view-item" onclick="showImageModal('skin')" style="font-size: 13px; padding: 8px 12px;">
              <i class="fas fa-palette"></i> XEM SKIN
            </button>
            <button class="btn-view-item" onclick="showImageModal('hero')" style="font-size: 13px; padding: 8px 12px;">
              <i class="fas fa-user-ninja"></i> XEM TƯỚNG
            </button>
            <button class="btn-view-item" onclick="showImageModal('gem')" style="font-size: 13px; padding: 8px 12px;">
              <i class="fas fa-gem"></i> XEM NGỌC
            </button>
          </div>
        </div>

        <!-- Account Info Section -->
        <div class="account-info-section">
          <h1 class="account-detail-name">
            ${account.accountName != null ? account.accountName : 'LIÊN QUÂN
            VIP'.concat(account.id)}
          </h1>

          <div class="account-basic-info">
            <p class="info-item">
              <span class="info-label">Mã:</span>
              <span class="info-value">${account.id}</span>
            </p>
            <p class="info-item">
              <span class="info-label">Game:</span>
              <span class="info-value">Liên Quân</span>
              <span class="info-separator">»</span>
              <span class="info-label">Tình trạng:</span>
              <span class="info-value status-available">acc còn</span>
            </p>
            <p class="info-item">
              <span class="info-label">Tướng:</span>
              <span class="info-value">${account.numChampions}</span>
              <span class="info-separator">»</span>
              <span class="info-label">Skin:</span>
              <span class="info-value">${account.numSkins}</span>
              <span class="info-separator">»</span>
              <span class="info-label">Ngọc III:</span>
              <span class="info-value">${account.runes != null ? account.runes : 0} viên</span>
            </p>
            <c:if test="${account.rank != null || account.previousRank != null}">
              <p class="info-item">
                <c:choose>
                  <c:when test="${account.previousRank != null && account.previousRank != ''}">
                    <span class="info-label">Rank hiện tại:</span>
                    <span class="info-value">${account.rank != null ? account.rank : 'N/A'}</span>
                    <c:if test="${account.previousRank != null}">
                      <span class="info-separator">»</span>
                      <span class="info-label">Rank mùa trước:</span>
                      <span class="info-value">${account.previousRank}</span>
                    </c:if>
                  </c:when>
                  <c:otherwise>
                    <span class="info-label">Rank hiện tại:</span>
                    <span class="info-value">${account.rank != null ? account.rank : 'N/A'}</span>
                  </c:otherwise>
                </c:choose>
              </p>
            </c:if>
            <c:if test="${account.winRate != null || account.nameCards > 0 || account.preciousStones > 0 || account.totalMatches > 0 || account.reputation > 0}">
              <p class="info-item">
                <c:if test="${account.winRate != null}">
                  <span class="info-label">Tỉ lệ thắng:</span>
                  <span class="info-value">${account.winRate}%</span>
                </c:if>
                <c:if test="${account.nameCards > 0}">
                  <c:if test="${account.winRate != null}"><span class="info-separator">»</span></c:if>
                  <span class="info-label">Thẻ đổi tên:</span>
                  <span class="info-value">${account.nameCards}</span>
                </c:if>
                <c:if test="${account.preciousStones > 0}">
                  <span class="info-separator">»</span>
                  <span class="info-label">Đá quý:</span>
                  <span class="info-value">${account.preciousStones}</span>
                </c:if>
                <c:if test="${account.totalMatches > 0}">
                  <span class="info-separator">»</span>
                  <span class="info-label">Số trận:</span>
                  <span class="info-value"><fmt:formatNumber value="${account.totalMatches}" maxFractionDigits="0" type="number"/></span>
                </c:if>
                <c:if test="${account.reputation > 0}">
                  <span class="info-separator">»</span>
                  <span class="info-label">Uy tín:</span>
                  <span class="info-value">${account.reputation}</span>
                </c:if>
                <c:if test="${account.badge != null && account.badge != ''}">
                  <span class="info-separator">»</span>
                  <span class="info-label">Dấu ấn:</span>
                  <span class="info-value">${account.badge}</span>
                </c:if>
              </p>
            </c:if>
          </div>


          <!-- Warning -->
          <c:if test="${account.previousRank != null}">
            <div class="warning-box">
              <i class="fas fa-exclamation-triangle"></i>
              <span>Chú ý: acc đang mức rank mùa cũ nhé!</span>
            </div>
          </c:if>

          <!-- Pricing -->
          <div class="account-pricing-section">
            <div class="price-display">
              <span class="account-current-price"
                ><fmt:formatNumber
                  value="${account.price}"
                  maxFractionDigits="0"
                  type="number"
                />₫</span
              >
              <c:if
                test="${account.originalPrice != null && account.originalPrice > account.price}"
              >
                <span class="account-original-price"
                  ><fmt:formatNumber
                    value="${account.originalPrice}"
                    maxFractionDigits="0"
                    type="number"
                  />₫</span
                >
                <span class="discount-badge">-${account.discount}%</span>
              </c:if>
            </div>
          </div>

          <!-- Purchase Button & Social -->
          <div class="purchase-section">
            <button
              class="btn-purchase-main"
              onclick="addToCart('${account.id}')"
            >
              <i class="fas fa-shopping-cart"></i> THÊM VÀO GIỎ HÀNG
            </button>
            <button
              class="btn-buy-now"
              onclick="window.location.href='muahang?id=${account.id}'"
            >
              MUA & NHẬN ACC (Auto 24/7)
            </button>
            <div class="social-icons">
              <a
                href="https://zalo.me/0931881502"
                target="_blank"
                class="social-icon zalo"
                ><i class="fab fa-zalo"></i
              ></a>
              <a
                href="https://wa.me/0931881502"
                target="_blank"
                class="social-icon whatsapp"
                ><i class="fab fa-whatsapp"></i
              ></a>
              <a href="#" target="_blank" class="social-icon instagram"
                ><i class="fab fa-instagram"></i
              ></a>
              <a
                href="https://t.me/datarena"
                target="_blank"
                class="social-icon telegram"
                ><i class="fab fa-telegram"></i
              ></a>
            </div>
          </div>

          <!-- Account Features -->
          <div class="account-features">
            <div class="feature-item success">
              <i class="fas fa-check-circle"></i>
              <span>Tài khoản đăng nhập Garena, chưa liên kết Facebook</span>
            </div>
            <div class="feature-item success">
              <i class="fas fa-check-circle"></i>
              <span>Email xóa được - Thêm được CCCD.</span>
            </div>
            <div class="feature-item warning">
              <i class="fas fa-asterisk"></i>
              <span>Chú ý: Thêm CCCD bạn vào để xóa email. Shop hướng dẫn đầy đủ cho người mua acc.</span>
            </div>
            <div class="feature-item warning">
              <i class="fas fa-exclamation-triangle"></i>
              <span
                >Lưu ý: Không vào bất cứ link lạ nào để tránh mất sát đăng ký là
                không khôi phục được acc. Nhắn vào Zalo shop để được tư vấn bảo
                mật tránh bị lừa đảo nhé!</span
              >
            </div>
            <c:if test="${account.hasPhoneNumber}">
              <div class="feature-item success">
                <i class="fas fa-check-circle"></i>
                <span>Có số điện thoại » Hỗ trợ đổi sđt liền cho người mua</span>
              </div>
            </c:if>
            <div class="feature-item warning">
              <i class="fas fa-exclamation-triangle"></i>
              <span>Quan trọng: Nhắn tin ở Chat Web/Zalo để được hỗ trợ thay đổi thông tin và bảo mật tránh mất acc. Để thời gian quá lâu không liên hệ, shop không hỗ trợ được ạ. (Xin chú ý).</span>
            </div>
          </div>
        </div>
      </div>

      <!-- Sidebar -->
      <div class="account-sidebar">
        <!-- Notes Before Buying -->
        <div class="sidebar-box notes-box">
          <div class="sidebar-header">
            <i class="fas fa-gift"></i>
            <h3>Lưu ý trước khi mua</h3>
          </div>
          <div class="sidebar-content">
            <div class="note-item warning">
              <i class="fas fa-exclamation-triangle"></i>
              <span
                >MIỄN PHÍ thay đổi thông tin khi mua acc. Liên hệ shop để được
                hỗ trợ.</span
              >
            </div>
            <div class="note-item warning">
              <i class="fas fa-exclamation-triangle"></i>
              <span
                >KHÔNG phát sinh thêm chi phí. Bán đúng giá đã ghi trên
                shop.</span
              >
            </div>
            <div class="note-item warning">
              <i class="fas fa-exclamation-triangle"></i>
              <span
                >KHÔNG giao dịch qua FACEBOOK để tránh mọi người bị kẻ gian lừa
                đảo.</span
              >
            </div>
            <div class="note-item important">
              <i class="fas fa-asterisk"></i>
              <span>CỌC GIỮ ACC từ 30%-50% giá trị acc cần cọc (liên hệ zalo shop để được hỗ trợ chi tiết hơn).</span>
            </div>
            <div class="note-item warning">
              <i class="fas fa-exclamation-triangle"></i>
              <span>LƯU Ý: Cọc giữ acc chỉ áp dụng giá acc 500K trở lên.</span>
            </div>
          </div>
        </div>

        <!-- Support Policy -->
        <div class="sidebar-box support-box">
          <div class="sidebar-header">
            <i class="fas fa-check-circle"></i>
            <h3>Chính sách hỗ trợ</h3>
          </div>
          <div class="sidebar-content">
            <div class="support-item">
              <div class="support-icon gift">
                <i class="fas fa-gift"></i>
                <span class="support-badge">FREE</span>
              </div>
              <div class="support-text">
                <strong>Hỗ trợ đổi thông tin</strong>
                <p>Acc của shop đều đổi được thông tin</p>
              </div>
            </div>
            <div class="support-item">
              <div class="support-icon bag">
                <i class="fas fa-shopping-bag"></i>
              </div>
              <div class="support-text">
                <strong>Hướng dẫn bảo mật</strong>
                <p>Giúp cho các bạn tránh bị mất acc</p>
              </div>
            </div>
            <div class="support-item">
              <div class="support-icon person">
                <i class="fas fa-headset"></i>
              </div>
              <div class="support-text">
                <strong>Chăm sóc khách hàng</strong>
                <p>Zalo: 0931 881 502 (9H-23H)</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </c:if>

  <c:if test="${account == null}">
    <div class="account-not-found">
      <i class="fas fa-exclamation-triangle"></i>
      <h2>Tài khoản không tồn tại</h2>
      <a href="${baseURL}/trangchu" class="btn-back-home">Quay về trang chủ</a>
    </div>
  </c:if>
</div>

<!-- Modal for Viewing Images -->
<div id="imageModal" class="image-modal">
  <div class="modal-content">
    <span class="modal-close" onclick="closeModal()">&times;</span>
    <h2 id="modalTitle" class="modal-title"></h2>
    <div id="modalImageGrid" class="modal-image-grid"></div>
  </div>
</div>

<!-- Modal for Bag Items -->
<div id="bagModal" class="image-modal">
  <div class="modal-content" style="max-width: 900px;">
    <span class="modal-close" onclick="closeImageModal('bag')">&times;</span>
    <h2 class="modal-title">CHI TIẾT TÚI ĐỒ</h2>
    <div id="bagImagesContainer" style="display: flex; flex-direction: column; gap: 15px;">
      <!-- Images will be loaded here, each on a new line -->
    </div>
  </div>
</div>

<!-- Modal for Skin Items -->
<div id="skinModal" class="image-modal">
  <div class="modal-content" style="max-width: 900px;">
    <span class="modal-close" onclick="closeImageModal('skin')">&times;</span>
    <h2 class="modal-title">CHI TIẾT SKIN</h2>
    <div id="skinImagesContainer" style="display: flex; flex-direction: column; gap: 15px;">
      <!-- Images will be loaded here, each on a new line -->
    </div>
  </div>
</div>

<!-- Modal for Hero Items -->
<div id="heroModal" class="image-modal">
  <div class="modal-content" style="max-width: 900px;">
    <span class="modal-close" onclick="closeImageModal('hero')">&times;</span>
    <h2 class="modal-title">CHI TIẾT TƯỚNG</h2>
    <div id="heroImagesContainer" style="display: flex; flex-direction: column; gap: 15px;">
      <!-- Images will be loaded here, each on a new line -->
    </div>
  </div>
</div>

<!-- Modal for Gem Items -->
<div id="gemModal" class="image-modal">
  <div class="modal-content" style="max-width: 900px;">
    <span class="modal-close" onclick="closeImageModal('gem')">&times;</span>
    <h2 class="modal-title">CHI TIẾT NGỌC</h2>
    <div id="gemImagesContainer" style="display: flex; flex-direction: column; gap: 15px;">
      <!-- Images will be loaded here, each on a new line -->
    </div>
  </div>
</div>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />

<script>
  // Image loading functions
  const baseURL = "${baseURL}";
  const accountId = ${account != null ? account.id : 0};
  
  const imageTypes = {
    bag: { container: 'bagImagesContainer', folder: 'bag', title: 'Túi đồ' },
    skin: { container: 'skinImagesContainer', folder: 'skin', title: 'Skin' },
    hero: { container: 'heroImagesContainer', folder: 'hero', title: 'Tướng' },
    gem: { container: 'gemImagesContainer', folder: 'gem', title: 'Ngọc' }
  };

  // Load images from server
  function loadImages(type) {
    fetch(baseURL + '/api/account-images?type=' + type + '&id=' + accountId)
      .then(response => response.json())
      .then(data => {
        if (data.success && data.images) {
          displayImages(type, data.images);
        } else {
          displayImages(type, []);
        }
      })
      .catch(error => {
        console.error('Error loading ' + type + ' images:', error);
        displayImages(type, []);
      });
  }

  function displayImages(type, images) {
    const config = imageTypes[type];
    const container = document.getElementById(config.container);
    container.innerHTML = '';
    
    if (images.length === 0) {
      container.innerHTML = '<p style="text-align: center; color: #a0a0b0; padding: 40px;">Chưa có ảnh ' + config.title.toLowerCase() + '</p>';
      return;
    }
    
    images.forEach((imgSrc, index) => {
      const row = document.createElement('div');
      row.className = 'bag-image-row';
      const img = document.createElement('img');
      img.src = baseURL + '/assets/images/' + config.folder + '/' + imgSrc;
      img.alt = config.title + ' ' + (index + 1);
      img.onerror = function() {
        this.style.display = 'none';
      };
      row.appendChild(img);
      container.appendChild(row);
    });
  }

  function showImageModal(type) {
    const modal = document.getElementById(type + 'Modal');
    if (modal) {
      modal.style.display = 'block';
      loadImages(type);
    }
  }

  function closeImageModal(type) {
    const modal = document.getElementById(type + 'Modal');
    if (modal) {
      modal.style.display = 'none';
    }
  }
  
  // Close modals when clicking outside
  window.onclick = function (event) {
    Object.keys(imageTypes).forEach(type => {
      const modal = document.getElementById(type + 'Modal');
      if (event.target == modal) {
        closeImageModal(type);
      }
    });
  };

  // Close modal when clicking outside
  window.onclick = function (event) {
    const modal = document.getElementById("imageModal");
    if (event.target == modal) {
      closeModal();
    }
  };

  function handlePurchase(accountId) {
    // Handle purchase logic
    window.location.href = "muahang?id=" + accountId;
  }

  function addToCart(accountId) {
    fetch("giohang?action=add&id=" + accountId, {
      method: "POST",
      headers: {
        "Content-Type": "application/x-www-form-urlencoded",
      },
    })
      .then((response) => response.json())
      .then((data) => {
        if (data.success) {
          if (
            confirm("Đã thêm vào giỏ hàng! Bạn có muốn xem giỏ hàng không?")
          ) {
            window.location.href = "giohang";
          }
        } else {
          alert(data.message || "Có lỗi xảy ra khi thêm vào giỏ hàng");
        }
      })
      .catch((error) => {
        console.error("Error:", error);
        alert("Có lỗi xảy ra khi thêm vào giỏ hàng");
      });
  }
</script>
