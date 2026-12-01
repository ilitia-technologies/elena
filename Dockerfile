# Run `npm run build` on the host first: this image only packages dist/, dist-server/ and data/.
FROM node:24-alpine
WORKDIR /app
ENV NODE_ENV=production PORT=8787
COPY package.prod.json package.json
COPY package-lock.json ./
# Install only express with its dependencies
RUN npm ci --omit=dev --ignore-scripts \
 && npm cache clean --force
COPY --chown=node:node dist ./dist
COPY --chown=node:node dist-server ./dist-server
COPY --chown=node:node data ./data
USER node
EXPOSE 8787
CMD ["node", "--import", "./dist-server/telemetry.js", "dist-server/index.js"]
