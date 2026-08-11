FROM chromedp/headless-shell:latest

EXPOSE 9222

ENTRYPOINT ["/headless-shell/headless-shell"]
CMD [ \
  "--headless", \
  "--no-sandbox", \
  "--disable-gpu", \
  "--disable-dev-shm-usage", \
  "--disable-software-rasterizer", \
  "--disable-extensions", \
  "--disable-background-networking", \
  "--disable-sync", \
  "--disable-translate", \
  "--metrics-recording-only", \
  "--safebrowsing-disable-auto-update", \
  "--remote-debugging-address=0.0.0.0", \
  "--remote-debugging-port=9222" \
]
