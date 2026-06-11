// Supabase Edge Function — daily-unlock
// Invoked once per day via a pg_cron schedule or Supabase Dashboard scheduled function.
// Verifies there's a question for today and can be extended with notifications.
//
// Schedule example (in Supabase Dashboard → Database → Extensions → pg_cron):
//   select cron.schedule('daily-unlock', '0 6 * * *', $$
//     select net.http_post(
//       url := current_setting('app.edge_function_url') || '/daily-unlock',
//       headers := jsonb_build_object('Authorization', 'Bearer ' || current_setting('app.service_role_key'))
//     );
//   $$);

import { serve } from 'https://deno.land/std@0.177.0/http/server.ts'
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

serve(async (_req) => {
  const supabase = createClient(
    Deno.env.get('SUPABASE_URL')!,
    Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!,
  )

  const today = new Date().toISOString().split('T')[0]

  const { data: question, error } = await supabase
    .from('questions')
    .select('id, question_text, category')
    .eq('scheduled_date', today)
    .maybeSingle()

  if (error) {
    return new Response(
      JSON.stringify({ error: error.message }),
      { status: 500, headers: { 'Content-Type': 'application/json' } },
    )
  }

  if (!question) {
    return new Response(
      JSON.stringify({ message: 'No question scheduled for today', date: today }),
      { status: 200, headers: { 'Content-Type': 'application/json' } },
    )
  }

  // TODO: send push notifications / email digest to subscribed users here

  return new Response(
    JSON.stringify({ message: 'Daily question is live', question_id: question.id, date: today }),
    { status: 200, headers: { 'Content-Type': 'application/json' } },
  )
})
