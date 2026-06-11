import { Link } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth'

export default function Header() {
  const { user, signOut } = useAuth()

  return (
    <header className="border-b border-gray-800 bg-gray-950">
      <div className="container mx-auto flex items-center justify-between px-4 py-4">
        <Link to="/" className="flex items-center gap-2 text-xl font-bold text-yellow-400">
          ⚽ WorldCup Trivia
        </Link>
        <nav className="flex items-center gap-4">
          <Link to="/leaderboard" className="text-sm text-gray-300 hover:text-white transition-colors">
            Tabla
          </Link>
          {user ? (
            <button
              onClick={signOut}
              className="rounded-lg bg-gray-800 px-3 py-1.5 text-sm hover:bg-gray-700 transition-colors"
            >
              Salir
            </button>
          ) : (
            <Link
              to="/login"
              className="rounded-lg bg-yellow-400 px-3 py-1.5 text-sm font-semibold text-black hover:bg-yellow-300 transition-colors"
            >
              Entrar
            </Link>
          )}
        </nav>
      </div>
    </header>
  )
}
