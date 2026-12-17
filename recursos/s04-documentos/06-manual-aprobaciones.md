# Manual de estados de una solicitud

Estados posibles de una solicitud de compra (lista cerrada):
- **Pendiente**: creada y esperando decisión.
- **Aprobada**: el responsable dio el visto bueno.
- **Rechazada**: el responsable dijo no; el motivo se escribe en el comentario.
- **Escalada**: venció el plazo de decisión sin respuesta; pasa al siguiente nivel.
- **Error**: fallo técnico al registrar o notificar; alguien debe revisarlo.

Plazos:
- El responsable tiene **2 días hábiles** para decidir.
- Si no decide, la solicitud pasa a **Escalada** y se avisa al siguiente nivel (responsable del área).
- Cada solicitud guarda quién cambió el estado y cuándo.
