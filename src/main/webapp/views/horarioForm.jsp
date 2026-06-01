<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8"><title>Nuevo Horario</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Segoe UI',Arial,sans-serif;background:#f0f4f8;display:flex;justify-content:center;padding:40px 16px}
.card{background:white;padding:36px;border-radius:12px;box-shadow:0 4px 20px rgba(0,0,0,.1);width:100%;max-width:500px}
h2{color:#16a085;margin-bottom:24px;font-size:20px;border-bottom:2px solid #eef2f5;padding-bottom:12px}
label{display:block;margin-bottom:5px;font-weight:600;color:#555;font-size:13px}
input,select{width:100%;padding:10px 12px;margin-bottom:16px;border:1px solid #d1d5db;border-radius:7px;font-size:14px;transition:border-color .2s}
input:focus,select:focus{outline:none;border-color:#16a085;box-shadow:0 0 0 3px rgba(22,160,133,.1)}
.btn-submit{width:100%;padding:12px;background:#16a085;color:white;border:none;border-radius:7px;font-size:15px;font-weight:600;cursor:pointer}
.btn-submit:hover{background:#117a65}
.back{display:block;text-align:center;margin-top:14px;color:#16a085;text-decoration:none;font-size:14px}
.error-box{background:#fdecea;color:#c0392b;border:1px solid #e74c3c;border-radius:7px;padding:11px;margin-bottom:18px;font-size:14px}
</style>
</head>
<body>
<div class="card">
    <h2>🕒 Registrar Nuevo Horario</h2>
    <c:if test="${not empty error}">
        <div class="error-box">⚠️ ${error}</div>
    </c:if>
    <form action="${pageContext.request.contextPath}/guardarHorario" method="post">
        <label>Médico *</label>
        <select name="ccMedico" required>
            <option value="">-- Seleccione un médico --</option>
            <c:forEach var="m" items="${medicos}">
                <option value="${m.cc}" ${horario.ccMedico == m.cc ? 'selected' : ''}>${m.nombre} - ${m.especialidad}</option>
            </c:forEach>
        </select>
        <label>Día de la Semana *</label>
        <select name="diaSemana">
            <option value="LUNES">LUNES</option>
            <option value="MARTES">MARTES</option>
            <option value="MIERCOLES">MIERCOLES</option>
            <option value="JUEVES">JUEVES</option>
            <option value="VIERNES">VIERNES</option>
            <option value="SABADO">SABADO</option>
            <option value="DOMINGO">DOMINGO</option>
        </select>
        <label>Hora de Inicio *</label>
        <input type="time" name="horaInicio" value="${horario.horaInicio}" required>
        <label>Hora de Fin *</label>
        <input type="time" name="horaFin" value="${horario.horaFin}" required>
        <button type="submit" class="btn-submit">💾 Guardar Horario</button>
    </form>
    <a href="${pageContext.request.contextPath}/horarios" class="back">← Volver a la lista</a>
</div>
</body>
</html>
