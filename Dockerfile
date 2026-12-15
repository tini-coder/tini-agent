FROM python:3.12-slim

WORKDIR /app

# The build needs pyproject.toml's force-included skills/ dir present, so copy
# everything before installing rather than trying to cache deps separately.
COPY . .
RUN pip install --no-cache-dir -e .

# Dashboard must bind 0.0.0.0 so Docker's port map can reach it; the host-side
# mapping (see docker-compose.yml) still restricts access to 127.0.0.1.
ENV TINI_DASHBOARD_HOST=0.0.0.0
EXPOSE 9000

CMD ["python", "-m", "tini.ops.dashboard"]
