# HW03 Docker Image Size Report

| Repository           | Tag       | Size   |
|:---------------------|:----------|:-------|
| qbc12-airbnb-serving | optimized | 1.29GB |
| qbc12-airbnb-serving | naive     | 7.28GB |

## Analysis
The naive image is massive (7.28GB) because it uses the full Python base image and retains all heavy build tools. The optimized multi-stage build achieves a massive ~6GB reduction by using a slim base image and keeping only the compiled runtime site-packages. In production, the optimized image is essential to drastically reduce network pull times and security attack surface.
