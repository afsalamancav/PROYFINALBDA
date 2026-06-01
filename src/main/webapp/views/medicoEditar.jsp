<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8"><title>Editar Médico</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Segoe UI',Arial,sans-serif;background:#f0f4f8;display:flex;justify-content:center;padding:40px 16px}
.card{background:white;padding:36px;border-radius:12px;box-shadow:0 4px 20px rgba(0,0,0,.1);width:100%;max-width:500px}
h2{color:#f39c12;margin-bottom:24px;font-size:20px;border-bottom:2px solid #eef2f5;padding-bottom:12px}
label{display:block;margin-bottom:5px;font-weight:600;color:#555;font-size:13px}
input,select{width:100%;padding:10px 12px;margin-bottom:16px;border:1px solid #d1d5db;border-radius:7px;font-size:14px;transition:border-color .2s}
input:focus,select:focus{outline:none;border-color:#f39c12;box-shadow:0 0 0 3px rgba(243,156,18,.1)}
input[readonly]{background:#f8f9fa;color:#6c757d;cursor:not-allowed}
.btn-submit{width:100%;padding:12px;background:#27ae60;color:white;border:none;border-radius:7px;font-size:15px;font-weight:600;cursor:pointer}
.btn-submit:hover{background:#1e8449}
.back{display:block;text-align:center;margin-top:14px;color:#1a6fa0;text-decoration:none;font-size:14px}
.error-box{background:#fdecea;color:#c0392b;border:1px solid #e74c3c;border-radius:7px;padding:11px;margin-bottom:18px;font-size:14px}
.cc-note{font-size:12px;color:#7f8c8d;margin-top:-12px;margin-bottom:16px}
</style>
</head>
<body>
<div class="card">
    <h2>✏️ Editar Médico</h2>
    <c:if test="${not empty error}">
        <div class="error-box">⚠️ ${error}</div>
    </c:if>
    <form action="${pageContext.request.contextPath}/actualizarMedico" method="post">
        <label>Cédula</label>
        <input type="number" name="cc" value="${medico.cc}" readonly>
        <p class="cc-note">🔒 La cédula no se puede modificar</p>
        <label>Nombre Completo *</label>
        <input type="text" name="nombre" value="${medico.nombre}" required>
        <label>Dirección *</label>
        <input type="text" name="direccion" value="${medico.direccion}" required>
        <label>Municipio de Residencia *</label>
        <input type="text" name="municipio" value="${medico.municipioResidencia}" required>
        <label>Número de Licencia *</label>
        <input type="text" name="licencia" value="${medico.numeroLicencia}" required>
        <label>Especialidad *</label>
        <input type="text" name="especialidad" value="${medico.especialidad}" required>
        <label>Tipo de Médico *</label>
        <select name="tipo">
            <option value="TITULAR" ${medico.tipoMedico == 'TITULAR' ? 'selected' : ''}>TITULAR</option>
            <option value="INTERINO" ${medico.tipoMedico == 'INTERINO' ? 'selected' : ''}>INTERINO</option>
            <option value="SUSTITUTO" ${medico.tipoMedico == 'SUSTITUTO' ? 'selected' : ''}>SUSTITUTO</option>
        </select>
        <button type="submit" class="btn-submit">✅ Actualizar Médico</button>
    </form>
    <a href="${pageContext.request.contextPath}/medicos" class="back">← Volver a la lista</a>
</div>
</body>
</html>
