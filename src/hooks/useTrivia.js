import { useState, useEffect } from 'react'
import { supabase } from '../lib/supabase'

export function useTrivia(userId) {
  const [question, setQuestion] = useState(null)
  const [answered, setAnswered] = useState(false)
  const [result, setResult] = useState(null)
  const [correctOption, setCorrectOption] = useState(null)
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState(null)

  useEffect(() => {
    fetchTodayQuestion()
  }, [userId])

  async function fetchTodayQuestion() {
    setLoading(true)
    setError(null)
    try {
      const today = new Date().toISOString().split('T')[0]

      const { data: question, error: qErr } = await supabase
        .from('questions')
        .select('id, question_text, options, category, difficulty')
        .eq('scheduled_date', today)
        .maybeSingle()

      if (qErr) throw qErr
      setQuestion(question)

      if (userId) {
        const { data: existingAnswer } = await supabase
          .from('answers')
          .select('selected_option, is_correct')
          .eq('question_id', question.id)
          .eq('user_id', userId)
          .maybeSingle()

        if (existingAnswer) {
          setAnswered(true)
          setResult(existingAnswer)
        }
      }
    } catch (err) {
      setError(err.message)
    } finally {
      setLoading(false)
    }
  }

  async function submitAnswer(selectedOption) {
    if (answered || !question) return

    // Fetch correct answer after user has committed — safe at this point
    const { data: q } = await supabase
      .from('questions')
      .select('correct_option')
      .eq('id', question.id)
      .single()

    const correct = q?.correct_option
    setCorrectOption(correct)

    if (userId) {
      const { data, error } = await supabase
        .from('answers')
        .insert({ user_id: userId, question_id: question.id, selected_option: selectedOption })
        .select('selected_option, is_correct')
        .single()

      if (!error && data) {
        setAnswered(true)
        setResult(data)
      }
    } else {
      // Anonymous: compute result locally, nothing saved to DB
      setAnswered(true)
      setResult({ selected_option: selectedOption, is_correct: selectedOption === correct })
    }
  }

  return { question, answered, result, correctOption, loading, error, submitAnswer }
}
