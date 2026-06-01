<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Médicos - Centro de Salud</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}body{font-family:'Segoe UI',Arial,sans-serif;background:#f0f4f8;color:#2c3e50}.header{background:#1a6fa0;color:white;padding:16px 24px;display:flex;justify-content:space-between;align-items:center}.header h1{font-size:20px}.header a{color:white;text-decoration:none;background:rgba(255,255,255,.2);padding:7px 14px;border-radius:6px;font-size:14px}.content{max-width:1100px;margin:24px auto;padding:0 16px}.error-box{background:#fdecea;color:#c0392b;border:1px solid #e74c3c;border-radius:8px;padding:12px 16px;margin-bottom:20px;font-size:14px}table{width:100%;border-collapse:collapse;background:white;border-radius:10px;overflow:hidden;box-shadow:0 2px 10px rgba(0,0,0,.08)}th{background:#1a6fa0;color:white;padding:13px 14px;text-align:left;font-size:14px}td{padding:11px 14px;border-bottom:1px solid #eef2f5;font-size:14px}tr:last-child td{border-bottom:none}tr:hover td{background:#f7fafc}.btn{display:inline-block;padding:6px 13px;color:white;text-decoration:none;border-radius:5px;font-size:13px;margin-right:4px}.btn-edit{background:#f39c12}.btn-edit:hover{background:#d68910}.btn-del{background:#e74c3c}.btn-del:hover{background:#c0392b}.top-bar{display:flex;justify-content:space-between;align-items:center;margin-bottom:18px}.top-bar h2{font-size:18px}.btn-new{background:#27ae60;color:white;text-decoration:none;padding:9px 18px;border-radius:7px;font-size:14px;font-weight:600}.badge{display:inline-block;padding:3px 8px;border-radius:12px;font-size:12px;font-weight:600}.badge-titular{background:#d5f5e3;color:#1e8449}.badge-interino{background:#d6eaf8;color:#1a5276}.badge-sustituto{background:#fdebd0;color:#a04000}
</style>
</head>
<body>
<div class="header">
    <h1>👨‍⚕️ Gestión de Médicos</h1>
    <a href="${pageContext.request.contextPath}/">← Inicio</a>
</div>
<div class="content">
    <c:if test="${not empty error}">
        <div class="error-box">⚠️ ${error}</div>
    </c:if>
    <div class="top-bar">
        <h2>Lista de Médicos (${medicos.size()} registros)</h2>
        <a href="${pageContext.request.contextPath}/views/medicoForm.jsp" class="btn-new">+ Nuevo Médico</a>
    </div>
    <table>
        <tr><th>Cédula</th><th>Nombre</th><th>Licencia</th><th>Especialidad</th><th>Tipo</th><th>Acciones</th></tr>
        <c:forEach var="m" items="${medicos}">
        <tr>
            <td><strong>${m.cc}</strong></td>
            <td>${m.nombre}</td>
            <td>${m.numeroLicencia}</td>
            <td>${m.especialidad}</td>
            <td>
                <span class="badge badge-${m.tipoMedico.toLowerCase()}">${m.tipoMedico}</span>
            </td>
            <td>
                <a href="${pageContext.request.contextPath}/editarMedico?cc=${m.cc}" class="btn btn-edit">✏️ Editar</a>
                <a href="${pageContext.request.contextPath}/eliminarMedico?cc=${m.cc}" class="btn btn-del"
                   onclick="return confirm('¿Eliminar al médico ${m.nombre}? Esta acción no se puede deshacer.')">🗑️ Eliminar</a>
            </td>
        </tr>
        </c:forEach>
        <c:if test="${empty medicos}">
        <tr><td colspan="6" style="text-align:center;padding:30px;color:#7f8c8d">No hay médicos registrados.</td></tr>
        </c:if>
    </table>
</div>
</body>
</html>
