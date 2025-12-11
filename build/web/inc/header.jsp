<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />
<c:set var="cssPath" value="${baseURL}/assets/css" />

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>${title != null ? title : 'DatArena - Bán Tài Khoản Liên Quân'}</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700;900&family=Montserrat:wght@400;600;700&display=swap" rel="stylesheet">
        
        <!-- Global CSS -->
        <link rel="stylesheet" type="text/css" href="${cssPath}/variables.css"/>
        <link rel="stylesheet" type="text/css" href="${cssPath}/header.css"/>
        <link rel="stylesheet" type="text/css" href="${cssPath}/header-top.css"/>
        <link rel="stylesheet" type="text/css" href="${cssPath}/navbar-main.css"/>
        <link rel="stylesheet" type="text/css" href="${cssPath}/body.css"/>
        <link rel="stylesheet" type="text/css" href="${cssPath}/footer.css"/>
        <link rel="stylesheet" type="text/css" href="${cssPath}/category-grid.css"/>
        <link rel="stylesheet" type="text/css" href="${cssPath}/info-banners.css"/>
        <link rel="stylesheet" type="text/css" href="${cssPath}/jumbotron.css"/>
        <link rel="stylesheet" type="text/css" href="${cssPath}/promo-banners.css"/>
    </head>
    <body>

