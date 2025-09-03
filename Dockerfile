# Multi-stage Docker build for C application
# This creates a minimal production image

# Build stage
FROM registry.access.redhat.com/ubi9/ubi:latest AS builder

# Install build dependencies
RUN dnf update -y && \
    dnf install -y gcc make && \
    dnf clean all

# Set working directory
WORKDIR /app

# Copy source files
COPY main.c .
COPY Makefile .

# Build the application
RUN make clean && make

# Production stage - minimal runtime image
FROM registry.access.redhat.com/ubi9/ubi-minimal:latest

# Install minimal runtime dependencies if needed
RUN microdnf update -y && \
    microdnf clean all

# Create non-root user for security
RUN useradd -r -u 1001 -g root appuser

# Set working directory
WORKDIR /app

# Copy the compiled binary from builder stage
COPY --from=builder /app/hello-world /app/hello-world

# Change ownership to non-root user
RUN chown -R appuser:root /app && \
    chmod -R g+rwX /app

# Switch to non-root user
USER appuser

# Expose port (if needed for future web version)
# EXPOSE 8080

# Health check (optional)
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD /app/hello-world > /dev/null || exit 1

# Run the application
CMD ["/app/hello-world"]
