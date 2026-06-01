<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8"><title>Editar Horario</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Segoe UI',Arial,sans-serif;background:#f0f4f8;display:flex;justify-content:center;padding:40px 16px}
.card{background:white;padding:36px;border-radius:12px;box-shadow:0 4px 20px rgba(0,0,0,.1);width:100%;max-width:500px}
h2{color:#f39c12;margin-bottom:24px;font-size:20px;border-bottom:2px solid #eef2f5;padding-bottom:12px}
label{display:block;margin-bottom:5px;font-weight:600;color:#555;font-size:13px}
input,select{width:100%;padding:10px 12px;margin-bottom:16px;border:1px solid #d1d5db;border-radius:7px;font-size:14px}
input:focus,select:focus{outline:none;border-color:#f39c12;box-shadow:0 0 0 3px rgba(243,156,18,.1)}
.btn-submit{width:100%;padding:12px;background:#27ae60;color:white;border:none;border-radius:7px;font-size:15px;font-weight:600;cursor:pointer}
.btn-submit:hover{background:#1e8449}
.back{display:block;text-align:center;margin-top:14px;color:#16a085;text-decoration:none;font-size:14px}
.error-box{background:#fdecea;color:#c0392b;border:1px solid #e74c3c;border-radius:7px;padding:11px;margin-bottom:18px;font-size:14px}
</style>
</head>
<body>
<div class="card">
    <h2>✏️ Editar Horario</h2>
    <c:if test="${not empty error}">
        <div class="error-box">⚠️ ${error}</div>
    </c:if>
    <form action="${pageContext.request.contextPath}/actualizarHorario" method="post">
        <input type="hidden" name="idHorario" value="${horario.idHorario}">
        <label>Médico *</label>
        <select name="ccMedico" required>
            <c:forEach var="m" items="${medicos}">
                <option value="${m.cc}" ${horario.ccMedico == m.cc ? 'selected' : ''}>${m.nombre} - ${m.especialidad}</option>
            </c:forEach>
        </select>
        <label>Día de la Semana *</label>
        <select name="diaSemana">
            <option value="LUNES" ${horario.diaSemana == 'LUNES' ? 'selected' : ''}>LUNES</option>
            <option value="MARTES" ${horario.diaSemana == 'MARTES' ? 'selected' : ''}>MARTES</option>
            <option value="MIERCOLES" ${horario.diaSemana == 'MIERCOLES' ? 'selected' : ''}>MIERCOLES</option>
            <option value="JUEVES" ${horario.diaSemana == 'JUEVES' ? 'selected' : ''}>JUEVES</option>
            <option value="VIERNES" ${horario.diaSemana == 'VIERNES' ? 'selected' : ''}>VIERNES</option>
            <option value="SABADO" ${horario.diaSemana == 'SABADO' ? 'selected' : ''}>SABADO</option>
            <option value="DOMINGO" ${horario.diaSemana == 'DOMINGO' ? 'selected' : ''}>DOMINGO</option>
        </select>
        <label>Hora de Inicio *</label>
        <input type="time" name="horaInicio" value="${horario.horaInicio}" required>
        <label>Hora de Fin *</label>
        <input type="time" name="horaFin" value="${horario.horaFin}" required>
        <button type="submit" class="btn-submit">✅ Actualizar Horario</button>
    </form>
    <a href="${pageContext.request.contextPath}/horarios" class="back">← Volver a la lista</a>
</div>
</body>
</html>
