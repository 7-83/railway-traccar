FROM traccar/traccar:latest

# Expose Traccar ports
# 8082 - Web interface
# 5000-5150 - Device protocols
EXPOSE 8082 5000-5150

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=30s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://localhost:8082/ || exit 1
