export default function AnswerFeedback({ result, correctOption }) {
  const isCorrect = result?.is_correct

  return (
    <div
      className={`mx-auto max-w-xl rounded-xl border p-4 text-sm ${
        isCorrect
          ? 'border-green-700 bg-green-900/30 text-green-300'
          : 'border-red-700 bg-red-900/30 text-red-300'
      }`}
    >
      {isCorrect ? (
        <p className="font-semibold">✅ ¡Correcto! Sabés lo que hablás.</p>
      ) : (
        <>
          <p className="font-semibold">❌ Incorrecto, hermano.</p>
          {correctOption && (
            <p className="mt-1 text-gray-300">
              La respuesta correcta era:{' '}
              <span className="font-medium text-white">{correctOption}</span>
            </p>
          )}
        </>
      )}
      <p className="mt-2 text-xs text-gray-400">Volvé mañana para la próxima pregunta.</p>
    </div>
  )
}
