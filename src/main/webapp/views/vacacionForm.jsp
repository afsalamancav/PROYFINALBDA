<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8"><title>Nueva Vacación</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Segoe UI',Arial,sans-serif;background:#f0f4f8;display:flex;justify-content:center;padding:40px 16px}
.card{background:white;padding:36px;border-radius:12px;box-shadow:0 4px 20px rgba(0,0,0,.1);width:100%;max-width:500px}
h2{color:#e67e22;margin-bottom:24px;font-size:20px;border-bottom:2px solid #eef2f5;padding-bottom:12px}
label{display:block;margin-bottom:5px;font-weight:600;color:#555;font-size:13px}
input,select{width:100%;padding:10px 12px;margin-bottom:16px;border:1px solid #d1d5db;border-radius:7px;font-size:14px;transition:border-color .2s}
input:focus,select:focus{outline:none;border-color:#e67e22;box-shadow:0 0 0 3px rgba(230,126,34,.1)}
.btn-submit{width:100%;padding:12px;background:#e67e22;color:white;border:none;border-radius:7px;font-size:15px;font-weight:600;cursor:pointer}
.btn-submit:hover{background:#ca6f1e}
.back{display:block;text-align:center;margin-top:14px;color:#e67e22;text-decoration:none;font-size:14px}
.error-box{background:#fdecea;color:#c0392b;border:1px solid #e74c3c;border-radius:7px;padding:11px;margin-bottom:18px;font-size:14px}
.nota{font-size:12px;color:#7f8c8d;margin-top:-12px;margin-bottom:16px}
</style>
</head>
<body>
<div class="card">
    <h2>🏖️ Registrar Nuevas Vacaciones</h2>
    <c:if test="${not empty error}">
        <div class="error-box">⚠️ ${error}</div>
    </c:if>
    <form action="${pageContext.request.contextPath}/guardarVacacion" method="post">
        <label>Empleado *</label>
        <select name="ccEmpleado" required>
            <option value="">-- Seleccione un empleado --</option>
            <c:forEach var="e" items="${empleados}">
                <option value="${e.cc}" ${vacacion.ccEmpleado == e.cc ? 'selected' : ''}>${e.nombre} (${e.tipo})</option>
            </c:forEach>
        </select>
        <label>Fecha de Inicio *</label>
        <input type="date" name="fechaInicio" value="${vacacion.fechaInicio}" required>
        <label>Fecha de Fin *</label>
        <input type="date" name="fechaFin" value="${vacacion.fechaFin}" required>
        <label>Tipo *</label>
        <select name="tipo">
            <option value="PLANIFICADA">PLANIFICADA</option>
            <option value="DISFRUTADA">DISFRUTADA</option>
        </select>
        <p class="nota">ℹ️ No se permiten vacaciones que se crucen con otras del mismo empleado.</p>
        <button type="submit" class="btn-submit">💾 Guardar Vacaciones</button>
    </form>
    <a href="${pageContext.request.contextPath}/vacaciones" class="back">← Volver a la lista</a>
</div>
</body>
</html>
