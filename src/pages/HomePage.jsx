import { Link } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth'
import { useTrivia } from '../hooks/useTrivia'
import TriviaCard from '../components/TriviaCard'
import AnswerFeedback from '../components/AnswerFeedback'

export default function HomePage() {
  const { user } = useAuth()
  const { question, answered, result, correctOption, loading, error, submitAnswer } = useTrivia(user?.id)

  if (loading) {
    return (
      <div className="flex min-h-[50vh] items-center justify-center">
        <p className="text-gray-400">Cargando la pregunta del día...</p>
      </div>
    )
  }

  if (error) {
    return (
      <div className="flex min-h-[50vh] items-center justify-center">
        <p className="text-red-400">No se pudo cargar la pregunta. Intentá de nuevo.</p>
      </div>
    )
  }

  if (!question) {
    return (
      <div className="flex min-h-[50vh] flex-col items-center justify-center gap-2 text-center">
        <p className="text-xl font-semibold">No hay pregunta para hoy todavía.</p>
        <p className="text-sm text-gray-400">Volvé más tarde.</p>
      </div>
    )
  }

  return (
    <div className="flex flex-col gap-6">
      <div className="text-center">
        <p className="text-xs uppercase tracking-widest text-gray-500">Pregunta del día</p>
        <p className="mt-0.5 text-sm text-gray-400">
          {new Date().toLocaleDateString('es-AR', {
            weekday: 'long',
            day: 'numeric',
            month: 'long',
          })}
        </p>
      </div>

      {!user && (
        <p className="text-center text-sm text-gray-400">
          <Link to="/login" className="text-yellow-400 underline underline-offset-2">
            Iniciá sesión
          </Link>{' '}
          para guardar tu resultado en la tabla.
        </p>
      )}

      <TriviaCard question={question} onAnswer={submitAnswer} answered={answered} />

      {answered && <AnswerFeedback result={result} correctOption={correctOption} />}
    </div>
  )
}
