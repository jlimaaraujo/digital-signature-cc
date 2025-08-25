import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react()],
  optimizeDeps: {
    include: ['react-pdf', 'pdfjs-dist']
  },
  build: {
    rollupOptions: {
      output: {
        format: 'iife',
        entryFileNames: 'index.js',
      },
    },
    outDir: 'build',
    commonjsOptions: {
      include: [/react-pdf/, /pdfjs-dist/, /node_modules/]
    }
  },
  server: {
    fs: {
      allow: ['..']
    }
  }
})
