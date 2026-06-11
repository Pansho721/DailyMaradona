import Leaderboard from '../components/Leaderboard'

export default function LeaderboardPage() {
  return (
    <div className="flex flex-col gap-6">
      <div className="text-center">
        <h1 className="text-2xl font-bold">Tabla de Posiciones</h1>
        <p className="mt-1 text-sm text-gray-400">Los que sí saben de fútbol.</p>
      </div>
      <Leaderboard />
    </div>
  )
}
