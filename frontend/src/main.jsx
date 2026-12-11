import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import './index.css'
import App from './App.jsx'
import { AuthProvider } from './context'
import { SocketProvider } from './context/SocketContext'
import { Provider } from 'react-redux'
import { store } from './redux'

const storedTheme = localStorage.getItem('theme') || 'light';
const initialTheme = storedTheme === 'system'
  ? (typeof window !== 'undefined' && window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light')
  : storedTheme;
if (typeof document !== 'undefined') {
  document.documentElement.classList.toggle('dark', initialTheme === 'dark');
  document.documentElement.dataset.theme = storedTheme;
}

createRoot(document.getElementById('root')).render(
  <StrictMode>
    <Provider store={store}>
      <AuthProvider>
        <SocketProvider>
          <App />
        </SocketProvider>
      </AuthProvider>
    </Provider>
  </StrictMode>,
)
