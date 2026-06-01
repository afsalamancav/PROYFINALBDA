<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Vacaciones - Centro de Salud</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}body{font-family:'Segoe UI',Arial,sans-serif;background:#f0f4f8;color:#2c3e50}.header{background:#e67e22;color:white;padding:16px 24px;display:flex;justify-content:space-between;align-items:center}.header h1{font-size:20px}.header a{color:white;text-decoration:none;background:rgba(255,255,255,.2);padding:7px 14px;border-radius:6px;font-size:14px}.content{max-width:1150px;margin:24px auto;padding:0 16px}.error-box{background:#fdecea;color:#c0392b;border:1px solid #e74c3c;border-radius:8px;padding:12px 16px;margin-bottom:20px;font-size:14px}table{width:100%;border-collapse:collapse;background:white;border-radius:10px;overflow:hidden;box-shadow:0 2px 10px rgba(0,0,0,.08)}th{background:#e67e22;color:white;padding:13px 14px;text-align:left;font-size:14px}td{padding:11px 14px;border-bottom:1px solid #eef2f5;font-size:14px}tr:last-child td{border-bottom:none}tr:hover td{background:#f7fafc}.btn{display:inline-block;padding:6px 11px;color:white;text-decoration:none;border-radius:5px;font-size:13px;margin-right:3px}.btn-edit{background:#f39c12}.btn-edit:hover{background:#d68910}.btn-del{background:#e74c3c}.btn-del:hover{background:#c0392b}.top-bar{display:flex;justify-content:space-between;align-items:center;margin-bottom:18px}.top-bar h2{font-size:18px}.btn-new{background:#e67e22;color:white;text-decoration:none;padding:9px 18px;border-radius:7px;font-size:14px;font-weight:600}.btn-new:hover{background:#ca6f1e}.emp-chip{display:inline-block;background:#fae5d3;color:#a04000;padding:3px 8px;border-radius:12px;font-size:12px;font-weight:600}.badge{display:inline-block;padding:3px 9px;border-radius:12px;font-size:12px;font-weight:600}.badge-encurso{background:#d4efdf;color:#196f3d}.badge-pendiente{background:#fcf3cf;color:#9a7d0a}.badge-finalizada{background:#eaecee;color:#566573}.tipo-tag{display:inline-block;padding:3px 8px;border-radius:5px;font-size:12px;font-weight:600}.tipo-disfrutada{background:#d6eaf8;color:#1a5276}.tipo-planificada{background:#fdebd0;color:#a04000}.cards{display:flex;gap:14px;margin-bottom:22px;flex-wrap:wrap}.scard{flex:1;min-width:160px;background:white;border-radius:10px;padding:16px 18px;box-shadow:0 2px 10px rgba(0,0,0,.08);border-left:5px solid #ccc}.scard b{display:block;font-size:30px;margin-bottom:3px}.scard span{font-size:13px;color:#7f8c8d}.scard.curso{border-color:#27ae60}.scard.curso b{color:#27ae60}.scard.pend{border-color:#f1c40f}.scard.pend b{color:#d4ac0d}.scard.fin{border-color:#95a5a6}.scard.fin b{color:#7f8c8d}.filtros{margin-bottom:16px;display:flex;gap:8px;flex-wrap:wrap}.filtros a{padding:7px 14px;border-radius:20px;text-decoration:none;font-size:13px;font-weight:600;background:white;color:#e67e22;border:1px solid #f5cba7}.filtros a.activo{background:#e67e22;color:white;border-color:#e67e22}
</style>
</head>
<body>
<div class="header">
    <h1>🏖️ Gestión de Vacaciones</h1>
    <a href="${pageContext.request.contextPath}/">← Inicio</a>
</div>
<div class="content">
    <c:if test="${not empty error}">
        <div class="error-box">⚠️ ${error}</div>
    </c:if>

    <div class="cards">
        <div class="scard curso"><b>${resumen.EN_CURSO}</b><span>🟢 En vacaciones ahora</span></div>
        <div class="scard pend"><b>${resumen.PENDIENTE}</b><span>🟡 Pendientes / planificadas</span></div>
        <div class="scard fin"><b>${resumen.FINALIZADA}</b><span>⚪ Finalizadas</span></div>
    </div>

    <div class="top-bar">
        <h2>Lista de Vacaciones (${vacaciones.size()} registros)</h2>
        <a href="${pageContext.request.contextPath}/nuevaVacacion" class="btn-new">+ Nueva Vacación</a>
    </div>
    <div class="filtros">
        <a href="vacaciones?filtro=TODAS" class="${filtro=='TODAS'?'activo':''}">Todas</a>
        <a href="vacaciones?filtro=EN_CURSO" class="${filtro=='EN_CURSO'?'activo':''}">🟢 En curso</a>
        <a href="vacaciones?filtro=PENDIENTE" class="${filtro=='PENDIENTE'?'activo':''}">🟡 Pendientes</a>
        <a href="vacaciones?filtro=FINALIZADA" class="${filtro=='FINALIZADA'?'activo':''}">⚪ Finalizadas</a>
        <a href="vacaciones?filtro=MEDICO" class="${filtro=='MEDICO'?'activo':''}">👨‍⚕️ Solo médicos</a>
    </div>
    <table>
        <tr><th>#</th><th>Empleado</th><th>Cargo</th><th>Inicio</th><th>Fin</th><th>Tipo</th><th>Estado</th><th>Acciones</th></tr>
        <c:forEach var="v" items="${vacaciones}">
        <tr>
            <td><strong>${v.idVacaciones}</strong></td>
            <td><span class="emp-chip">${v.nombreEmpleado}</span></td>
            <td>${v.tipoEmpleado}</td>
            <td>${v.fechaInicio}</td>
            <td>${v.fechaFin}</td>
            <td><span class="tipo-tag tipo-${v.tipo.toLowerCase()}">${v.tipo}</span></td>
            <td>
                <c:choose>
                    <c:when test="${v.estadoActual == 'EN CURSO'}"><span class="badge badge-encurso">🟢 EN CURSO</span></c:when>
                    <c:when test="${v.estadoActual == 'PENDIENTE'}"><span class="badge badge-pendiente">🟡 PENDIENTE</span></c:when>
                    <c:otherwise><span class="badge badge-finalizada">⚪ FINALIZADA</span></c:otherwise>
                </c:choose>
            </td>
            <td>
                <a href="${pageContext.request.contextPath}/editarVacacion?id=${v.idVacaciones}" class="btn btn-edit">✏️</a>
                <a href="${pageContext.request.contextPath}/eliminarVacacion?id=${v.idVacaciones}" class="btn btn-del"
                   onclick="return confirm('¿Eliminar este registro de vacaciones?')">🗑️</a>
            </td>
        </tr>
        </c:forEach>
        <c:if test="${empty vacaciones}">
        <tr><td colspan="8" style="text-align:center;padding:30px;color:#7f8c8d">No hay vacaciones para este filtro.</td></tr>
        </c:if>
    </table>
</div>
</body>
</html>
