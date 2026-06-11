export default function TriviaCard({ question, onAnswer, answered }) {
  return (
    <div className="mx-auto max-w-xl rounded-2xl border border-gray-800 bg-gray-900 p-6 shadow-lg">
      <div className="mb-3 flex items-center justify-between">
        <span className="rounded-full bg-yellow-400/10 px-2.5 py-0.5 text-xs font-medium text-yellow-400">
          {question.category}
        </span>
        <span className="text-xs text-gray-500 capitalize">{question.difficulty}</span>
      </div>

      <h2 className="mb-6 text-lg font-semibold leading-snug">
        {question.question_text}
      </h2>

      <div className="grid gap-3">
        {question.options.map((option, index) => (
          <button
            key={index}
            onClick={() => !answered && onAnswer(option)}
            disabled={answered}
            className="rounded-xl border border-gray-700 bg-gray-800 px-4 py-3 text-left text-sm transition-colors hover:border-yellow-400 hover:bg-gray-700 disabled:cursor-not-allowed disabled:opacity-60"
          >
            <span className="mr-2 font-bold text-yellow-400">
              {String.fromCharCode(65 + index)}.
            </span>
            {option}
          </button>
        ))}
      </div>
    </div>
  )
}
