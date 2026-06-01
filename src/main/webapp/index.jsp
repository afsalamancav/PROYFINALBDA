<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Centro de Salud</title>
    <style>
        *{box-sizing:border-box;margin:0;padding:0}
        body{font-family:'Segoe UI',Arial,sans-serif;background:linear-gradient(135deg,#1a6fa0,#27ae60);min-height:100vh;display:flex;justify-content:center;align-items:center;padding:40px 16px}
        .card{background:white;padding:46px 50px;border-radius:16px;box-shadow:0 10px 40px rgba(0,0,0,.2);text-align:center;max-width:760px;width:100%}
        h1{color:#2c3e50;font-size:28px;margin-bottom:8px}
        p{color:#7f8c8d;margin-bottom:30px;font-size:15px}
        .grid{display:grid;grid-template-columns:repeat(2,1fr);gap:14px}
        a{display:flex;flex-direction:column;align-items:center;justify-content:center;padding:20px 18px;color:white;text-decoration:none;border-radius:10px;font-size:16px;font-weight:600;transition:transform .15s,box-shadow .15s;gap:6px}
        a:hover{transform:translateY(-3px);box-shadow:0 8px 22px rgba(0,0,0,.18)}
        a .em{font-size:30px}
        .btn-medicos{background:#1a6fa0}
        .btn-pacientes{background:#27ae60}
        .btn-diag{background:#c0392b}
        .btn-horarios{background:#16a085}
        .btn-vac{background:#e67e22}
        .icon{font-size:50px;margin-bottom:12px}
    </style>
</head>
<body>
    <div class="card">
        <div class="icon">🏥</div>
        <h1>Centro de Salud</h1>
        <p>Sistema de gestión médica</p>
        <div class="grid">
            <a href="medicos" class="btn-medicos"><span class="em">👨‍⚕️</span>Médicos</a>
            <a href="pacientes" class="btn-pacientes"><span class="em">🧑</span>Pacientes</a>
            <a href="diagnosticos" class="btn-diag"><span class="em">🩺</span>Diagnósticos</a>
            <a href="horarios" class="btn-horarios"><span class="em">🕒</span>Horarios</a>
            <a href="vacaciones" class="btn-vac"><span class="em">🏖️</span>Vacaciones</a>
        </div>
    </div>
</body>
</html>
