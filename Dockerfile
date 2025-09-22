# Use nginx-unprivileged for better security defaults
FROM nginxinc/nginx-unprivileged:alpine

# Copy static files to nginx html directory
COPY index.html /usr/share/nginx/html/
COPY bsv2.js /usr/share/nginx/html/

# Copy custom nginx config if needed (optional)
# COPY nginx.conf /etc/nginx/nginx.conf

# Expose port 8080 (unprivileged nginx uses 8080)
EXPOSE 8080

# Add health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://localhost:8080/ || exit 1

# No CMD needed - uses nginx default