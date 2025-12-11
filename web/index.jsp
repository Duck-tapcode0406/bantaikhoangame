<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@taglib
uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> <% // This file should not
be used as welcome file // The servlet with pattern "/" handles the root path
directly response.sendRedirect(request.getContextPath() + "/"); %>
