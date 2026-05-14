# 📊 Análisis de Churn en Ecommerce

Proyecto de análisis de abandono de clientes sobre un dataset de **200.000 registros**, utilizando **SQL** para investigación analítica y **Power BI** para visualización ejecutiva.

El objetivo fue identificar los factores con mayor impacto en la pérdida de clientes y transformar los hallazgos en recomendaciones accionables para estrategias de retención.

---

# 🎯 Problema de negocio

Una empresa de ecommerce presenta una pérdida constante de clientes, pero no tiene visibilidad sobre:

- Qué variables explican el abandono.
- Qué segmentos presentan mayor riesgo.
- En qué momento conviene intervenir.
- Cuánto ingreso potencial está en riesgo.

---

# 🛠 Herramientas utilizadas

- SQL
- SQLite
- Power BI
- DAX
- Análisis exploratorio de datos (EDA)

---

# 🔍 Metodología

El análisis se desarrolló en 4 etapas:

### 1. Exploración inicial

Se calcularon los indicadores generales del negocio:

- Total de clientes
- Tasa global de churn
- Clientes perdidos
- Revenue en riesgo

### 2. Análisis univariable

Se evaluó individualmente el impacto de:

- Edad
- Tickets de soporte
- Tiempo desde la última compra

### 3. Análisis de comportamiento

Se buscaron relaciones y patrones de crecimiento en la tasa de churn.

### 4. Análisis multivariable

Se combinaron variables de soporte e inactividad para identificar segmentos críticos.

---

# 📈 Dashboard ejecutivo

Se desarrolló un dashboard en Power BI para monitorear:

- KPIs principales
- Revenue en riesgo
- Churn por soporte
- Churn por actividad
- Heatmap de segmentos críticos

![Dashboard](images/dashboard.png)

---

# 🧠 Hallazgos principales

## 1. Churn general

- Clientes analizados: **200.000**
- Tasa global de churn: **37.21%**
- Clientes perdidos: **74.000+**

El volumen de abandono representa una oportunidad significativa de mejora en retención.

---

## 2. Edad

Se segmentaron los clientes en 6 rangos etarios.

### Hallazgo

La tasa de churn se mantuvo estable entre:

**36.87% — 37.48%**

### Conclusión

La edad no mostró ser una variable determinante para explicar el abandono.

---

## 3. Soporte al cliente

Se analizó la relación entre tickets de soporte y churn.

### Hallazgo

Se observó una relación positiva y casi lineal:

- 0–5 tickets → **25.81%**
- 6–15 tickets → **30.27%**
- 16–25 tickets → **35.26%**
- 26–35 tickets → **40.44%**
- 36+ tickets → **46.23%**

### Conclusión

Cada ~10 tickets adicionales incrementan la tasa de churn entre **5 y 6 puntos porcentuales**.

---

## 4. Inactividad

Se analizó el tiempo desde la última compra.

### Hallazgo

Se detectó una relación creciente:

- 0–100 días → **19.86%**
- 101–200 días → **25.76%**
- 201–300 días → **31.06%**
- 301–400 días → **36.40%**
- 401–500 días → **42.42%**
- 501–600 días → **47.04%**
- 601–700 días → **52.50%**
- 701+ días → **56.47%**

### Conclusión

Cada 100 días sin comprar incrementan el churn entre **4 y 6 puntos porcentuales**.

---

## 5. Análisis multivariable

Se cruzaron:

- Nivel de soporte
- Nivel de actividad

### Segmento más saludable

🟢 Bajo soporte + Activo

**17.14% churn**

### Segmento más crítico

🔴 Alto soporte + Inactivo

**58.36% churn**

### Conclusión

La combinación entre fricción operativa e inactividad genera el mayor riesgo de abandono.

---

# Consulta SQL utilizada

Ejemplo del análisis multivariable que permitió identificar segmentos críticos:

![Consulta SQL](images/consulta_multivariable.png)

---


# 💡 Recomendaciones de negocio

## Retención temprana

Activar campañas preventivas para clientes con más de **300 días sin comprar**.

## Escalamiento de soporte

Priorizar seguimiento en clientes con más de **15 tickets de soporte**.

## Segmentación de riesgo

Crear alertas automáticas para clientes con combinación de:

- Alta inactividad
- Alto soporte
- Alto valor económico

---

# 📂 Estructura del proyecto

```text
ecommerce-churn-analysis/
│
├── sql/
├── images/
└── README.md
```

---

# 👨‍💻 Autor

**Lautaro Luchesi**  
Estudiante de la Tecnicatura Universitaria en Programación (UTN) con orientación hacia **análisis de datos, inteligencia de negocio y toma de decisiones basada en datos**.

Actualmente desarrollo proyectos aplicando:

- SQL
- Python
- Pandas
- Power BI
- Excel

con foco en transformar datos en insights accionables para negocio.

### Contacto

- GitHub: `github.com/LautaroLuchesi`
- LinkedIn: `https://www.linkedin.com/in/lautaro-luchesi-1b5819329/`