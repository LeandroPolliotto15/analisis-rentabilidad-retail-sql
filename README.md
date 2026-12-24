# Análisis de Rentabilidad y Descuentos en Retail (SQL)

Análisis exploratorio y de negocio sobre el dataset **Sample Superstore** (9.993 operaciones) con el objetivo de identificar qué productos, regiones y políticas comerciales están impulsando o destruyendo la rentabilidad de la empresa.

## Herramientas utilizadas
* **Base de datos:** SQLite
* **Cliente SQL:** DBeaver
* **Archivo de consultas:** [`analisis_superstore.sql`](./analisis_superstore.sql)
* **Python (Google Colab):** Pandas, Matplotlib y Seaborn — limpieza de datos (17 registros duplicados eliminados) y visualización en [`analisis_superstore_python.ipynb`](./analisis_superstore_python.ipynb).


## KPIs Generales
| Métrica | Valor |
| :--- | :--- |
| **Operaciones totales** | 9.993 |
| **Unidades vendidas** | 37.871 |
| **Facturación total** | $2.296.957,70 |
| **Ganancia neta** | $286.324,07 |
| **Margen global** | 12,47% |
| **Descuento promedio** | 15,62% |

## Hallazgos Clave

### 1. Los descuentos mayores al 20% son la causa raíz de las pérdidas
* **Sin descuento (0%):** 4.797 operaciones | Margen del **29,50%** (+$320.914,66).
* **Descuento bajo (1% – 20%):** 3.803 operaciones | Margen del **11,91%** (+$100.785,47).
* **Descuento medio (21% – 40%):** 460 operaciones | Margen del **-15,30%** (-$35.817,47).
* **Descuento alto (> 40%):** 933 operaciones | Margen del **-77,40%** (-$99.558,59).
* **Conclusión:** Solo en descuentos superiores al 20% la empresa pierde más de **$135.000**. En particular, los descuentos mayores al 40% destruyen el margen sin lograr generar un volumen alto de facturación ($128.632,25).

### 2. Categorías y foco rojo en sub-categorías
* **Technology** lidera la rentabilidad con **$145.454,95** de ganancia y un **17,40%** de margen (descuento promedio de 13,23%).
* Dentro de *Furniture*, la sub-categoría **Tables** es el principal foco de pérdida: factura $206.965,53 pero pierde **-$17.725,48** (**-8,56%** de margen) impulsada por un descuento promedio del **26,13%**.

### 3. Desempeño geográfico desigual
* **West** es la región más saludable: mayor volumen (3.202 operaciones), mayor ganancia (**$108.345,50**), mejor margen (**14,94%**) y menor descuento promedio (**10,94%**).
* **Central** cae al último lugar en ganancia (**$39.706,36** y **7,92%** de margen) por aplicar un descuento promedio del **24,04%**.
* **Estados críticos:** Los 10 estados con peor rentabilidad tienen descuentos promedio superiores al 28%. **Texas** encabeza las pérdidas (**-$25.729,36**; margen **-15,12%**; descuento **37,02%**), seguido por **Ohio** (**-$16.971,38**; margen **-21,69%**), **Pennsylvania** (**-$15.559,96**) e **Illinois** (**-$12.607,89**).

### 4. Hipótesis descartadas (Segmentos y Envíos)
* **Segmentos de clientes:** Todos son rentables (márgenes entre 11,54% y 14,03%). **Consumer** aporta el mayor volumen (5.190 operaciones y $1,16M en ventas) y **Home Office** el mejor margen (**14,03%**).
* **Métodos de envío:** Todos operan en positivo (márgenes entre 12,08% y 13,93%). **Standard Class** concentra el grueso operativo (5.968 operaciones) y **First Class** obtiene el mejor margen (**13,93%**).

## Recomendaciones de Negocio
1. **Establecer un tope de descuento del 20%:** Eliminar o requerir aprobación gerencial para descuentos mayores al 20%, donde la operación deja de ser rentable.
2. **Revisar la estrategia comercial de *Tables*:** Ajustar precios o reducir agresividad promocional en mesas, que hoy operan con -8,56% de margen.
3. **Auditoría comercial en Texas, Ohio, Pennsylvania e Illinois:** Replicar la política comercial de la región *West* (descuentos controlados cercanos al 11%) en los estados críticos de *Central* y *East*.
