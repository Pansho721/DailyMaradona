import { useState, useEffect } from 'react'
import { supabase } from '../lib/supabase'

export default function Leaderboard() {
  const [entries, setEntries] = useState([])
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    supabase
      .from('leaderboard')
      .select('user_id, display_name, correct_answers, total_answers, accuracy_pct')
      .order('correct_answers', { ascending: false })
      .limit(20)
      .then(({ data }) => {
        setEntries(data ?? [])
        setLoading(false)
      })
  }, [])

  if (loading) {
    return <p className="text-center text-gray-400">Cargando tabla...</p>
  }

  if (entries.length === 0) {
    return <p className="text-center text-gray-400">Nadie respondió todavía. Sé el primero.</p>
  }

  return (
    <div className="mx-auto max-w-md overflow-hidden rounded-2xl border border-gray-800 bg-gray-900">
      <div className="border-b border-gray-800 px-6 py-4">
        <h2 className="font-bold text-yellow-400">🏆 Tabla de Posiciones</h2>
      </div>
      <ul>
        {entries.map((entry, index) => (
          <li
            key={entry.user_id}
            className="flex items-center justify-between border-b border-gray-800 px-6 py-3 last:border-0"
          >
            <div className="flex items-center gap-3">
              <span className="w-6 text-center text-sm font-bold text-gray-500">
                {index + 1}
              </span>
              <span className="text-sm">{entry.display_name ?? 'Anónimo'}</span>
            </div>
            <div className="flex items-center gap-3 text-right">
              <span className="text-xs text-gray-500">{entry.accuracy_pct}%</span>
              <span className="text-sm font-semibold text-yellow-400">
                {entry.correct_answers} ✓
              </span>
            </div>
          </li>
        ))}
      </ul>
    </div>
  )
}
