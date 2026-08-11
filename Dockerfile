# ==============================================================================
# 🚀 ZENIKA ALPINE CHROME CONTAINER (Best Font Rendering & Production Ready)
# ==============================================================================
FROM zenika/alpine-chrome:latest

# Expose remote debugging port untuk Railway private network
EXPOSE 9222

# Gunakan ENTRYPOINT array agar parameter 0.0.0.0:9222 tidak di-override oleh Railway
ENTRYPOINT [ \
  "chromium-browser", \
  "--headless", \
  "--no-sandbox", \
  "--disable-gpu", \
  "--disable-dev-shm-usage", \
  "--remote-debugging-address=0.0.0.0", \
  "--remote-debugging-port=9222" \
]
