export default function Home() {
  return (
    <main className="flex min-h-screen flex-col items-center justify-center p-24">
      <div className="z-10 max-w-5xl w-full items-center justify-center font-mono text-sm">
        <h1 className="text-4xl font-bold text-center mb-8">
          🎬 Mood-Based Movie Recommendation
        </h1>
        <p className="text-center text-xl mb-8">
          Discover the perfect movie for your current mood
        </p>
        <div className="text-center">
          <p className="text-gray-600">
            AI-powered recommendations using advanced mood detection
          </p>
        </div>
      </div>
    </main>
  )
}
