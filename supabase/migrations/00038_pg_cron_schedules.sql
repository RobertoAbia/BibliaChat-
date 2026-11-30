-- =====================================================================
-- 00038: Tareas programadas dentro de Supabase (pg_cron + pg_net)
-- =====================================================================
-- Sustituye a los cron de GitHub Actions, que no cumplían su horario:
--   * send-notifications.yml (cada hora) solo se ejecutaba ~3 veces al día,
--     y como cada aviso se envía a quien le toca EN LA HORA de la ejecución,
--     la mayoría de usuarios no recibía sus notificaciones.
--   * daily-gospel.yml (00:00 UTC) se ejecutaba con 7-9 horas de retraso.
--   * Además GitHub desactiva los cron tras 60 días sin commits en main.
--
-- REQUISITO PREVIO (no va en este archivo porque es un secreto): guardar la
-- service_role key (JWT legacy, 219 caracteres) en Vault:
--
--   select vault.create_secret('<SERVICE_ROLE_KEY>', 'service_role_key',
--     'Clave para que el planificador llame a las Edge Functions');
--
-- Aplicado a mano en el SQL Editor el 30 nov 2026.
-- =====================================================================

create extension if not exists pg_cron;
create extension if not exists pg_net;

-- Notificaciones: en punto, cada hora. Una llamada por tipo de aviso (las
-- cuatro salen en paralelo; pg_net es asíncrono).
select cron.schedule(
  'notificaciones-cada-hora',
  '0 * * * *',
  $cron$
  select net.http_post(
    url := 'https://popqvhrgsokuviwtscid.supabase.co/functions/v1/send-daily-reminders',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'Authorization', 'Bearer ' || (
        select decrypted_secret from vault.decrypted_secrets
        where name = 'service_role_key')),
    body := jsonb_build_object('type', t),
    timeout_milliseconds := 120000
  )
  from unnest(array[
    'daily_reminder', 'stories_missed', 'plan_abandoned', 'streak_lost'
  ]) as t;
  $cron$
);

-- Evangelio del día: 00:05 UTC, con reintento a las 03:05. La función es
-- idempotente ("Already cached" si la fecha ya existe).
select cron.schedule(
  'evangelio-del-dia',
  '5 0,3 * * *',
  $cron$
  select net.http_post(
    url := 'https://popqvhrgsokuviwtscid.supabase.co/functions/v1/clever-worker',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'Authorization', 'Bearer ' || (
        select decrypted_secret from vault.decrypted_secrets
        where name = 'service_role_key')),
    body := '{}'::jsonb,
    timeout_milliseconds := 120000
  );
  $cron$
);

-- Evangelio de MAÑANA por adelantado: 12:05 UTC. La app pide el evangelio
-- de la fecha LOCAL del usuario, pero la función genera por fecha UTC: sin
-- esto, quien va por delante de UTC (Europa) se quedaba sin contenido desde
-- su medianoche hasta las 00:05 UTC. Generándolo 12 h antes, está listo en
-- la medianoche de cualquier zona horaria. La tarea anterior queda de red.
select cron.schedule(
  'evangelio-de-manana',
  '5 12 * * *',
  $cron$
  select net.http_post(
    url := 'https://popqvhrgsokuviwtscid.supabase.co/functions/v1/clever-worker',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'Authorization', 'Bearer ' || (
        select decrypted_secret from vault.decrypted_secrets
        where name = 'service_role_key')),
    body := jsonb_build_object(
      'date', to_char((now() at time zone 'utc') + interval '1 day', 'YYYY-MM-DD')),
    timeout_milliseconds := 120000
  );
  $cron$
);

-- Diagnóstico:
--   select jobid, jobname, schedule, active from cron.job;
--   select jobid, status, return_message, start_time
--     from cron.job_run_details order by start_time desc limit 10;
--   select id, status_code, left(content, 200), error_msg, created
--     from net._http_response order by created desc limit 10;
-- Parar una tarea:  select cron.unschedule('notificaciones-cada-hora');
