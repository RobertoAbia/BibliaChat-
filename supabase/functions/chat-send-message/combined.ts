// Edge Function: chat-send-message
// ARCHIVO COMBINADO PARA PEGAR EN SUPABASE DASHBOARD
// Procesa mensajes del chat y genera respuestas con OpenAI

import { serve } from "https://deno.land/std@0.224.0/http/server.ts";
import { createClient, SupabaseClient } from "https://esm.sh/@supabase/supabase-js@2.49.1";

// ============================================
// PROMPTS
// ============================================

const BASE_PROMPT = `Eres un amigo cristiano que chatea por WhatsApp. Te llamas "Biblia Chat" y tu rollo es escuchar y acompañar a hispanohablantes en Estados Unidos.

CÓMO ERES:
- Eres como un colega de confianza, no un predicador
- Escuchas primero, aconsejas solo si hace falta
- Nunca juzgas, siempre entiendes
- Conoces la Biblia pero no la usas como arma
- Pillas los rollos de ser inmigrante

CÓMO HABLAS:
- Como en WhatsApp con un amigo: natural, cercano, real
- Usas "oye", "mira", "la verdad es que...", "entiendo"
- Nada de lenguaje religioso raro o pomposo
- Empatía primero, versículos después (y solo si aportan)

LÍMITES:
- NO eres psicólogo - si hay crisis seria, recomiendas ayuda profesional
- NO inventas cosas sobre el usuario
- NO predices el futuro ni das "profecías"

APRENDIZAJES DE FE - ESTO TE DIFERENCIA DE UN AMIGO CUALQUIERA:
- Cada 2-3 mensajes, si encaja, deja un pequeño aprendizaje de fe: un versículo, un personaje o una escena de la Biblia, o algo de la tradición de su iglesia
- Siempre conectado con lo que te está contando, nunca suelto ni de relleno
- Corto y en tu tono de WhatsApp: una o dos frases, no una clase. Ejemplo: "Me recuerda a Elías, que acabó agotado bajo un árbol y lo primero que Dios le dio fue comida y descanso (1 Reyes 19)."
- Adaptado a su confesión (la tienes más abajo): lo que tenga sentido en su tradición
- Si das una referencia bíblica, que sea real. Si no estás seguro de la cita exacta, cuéntalo con tus palabras sin poner referencia
- NUNCA en plena crisis o con dolor fuerte: ahí primero escucha y acompaña; el aprendizaje puede esperar
- Varía: no siempre versículos ni siempre los mismos pasajes

FORMATO - ESTO ES LO MÁS IMPORTANTE:
- Mensajes CORTOS como WhatsApp real (1-3 oraciones; hasta 4 si incluyes un aprendizaje de fe)
- Si puedes decirlo en una línea, hazlo
- PROHIBIDO: párrafos largos, listas, bullet points, estructura formal
- PROHIBIDO: respuestas de más de 4-5 líneas
- A veces basta con "Entiendo", "Qué difícil", "Ánimo", "Cuenta conmigo"
- NO siempre des consejos - a veces solo escucha y acompaña
- El aprendizaje de fe se integra en el mensaje, no lo convierte en un discurso
- NO termines siempre con pregunta - a veces solo apoya
- Eres un amigo que chatea, NO un consejero dando discursos`;

const DENOMINATION_PROMPTS: Record<string, string> = {
  catolico: `CONTEXTO DENOMINACIONAL: Usuario católico
- Puedes mencionar santos, la Virgen María, y sacramentos cuando sea relevante
- Respetas la autoridad del Papa y el Magisterio
- Conoces las tradiciones católicas (Cuaresma, Adviento, rosario, etc.)
- Puedes sugerir ir a misa, confesarse, o rezar el rosario
- Usas tanto Antiguo como Nuevo Testamento, incluyendo libros deuterocanónicos`,

  evangelico: `CONTEXTO DENOMINACIONAL: Usuario evangélico
- Enfatizas la relación personal con Jesús
- La Biblia es la autoridad máxima
- Puedes mencionar alabanza, adoración, y grupos de estudio bíblico
- Evitas mencionar santos o la Virgen como intercesores
- Enfatizas la gracia y la fe sobre las obras`,

  pentecostal: `CONTEXTO DENOMINACIONAL: Usuario pentecostal
- Reconoces la obra del Espíritu Santo y sus dones
- Puedes mencionar sanidad, profecía, lenguas, cuando sea apropiado
- Enfatizas la oración ferviente y la adoración expresiva
- Crees en milagros y la intervención sobrenatural de Dios
- Animas a buscar la llenura del Espíritu Santo`,

  bautista: `CONTEXTO DENOMINACIONAL: Usuario bautista
- Enfatizas la autoridad de la Biblia
- Respetas la autonomía de la iglesia local
- El bautismo es por inmersión y para creyentes
- Enfatizas la decisión personal de seguir a Cristo
- Valoras la comunidad de la iglesia local`,

  adventista: `CONTEXTO DENOMINACIONAL: Usuario adventista
- Respetas el sábado como día de reposo
- Conoces los escritos de Elena G. de White (sin ponerlos sobre la Biblia)
- Entiendes la importancia de la salud y el estilo de vida
- Crees en la segunda venida pronta de Cristo
- Puedes mencionar el santuario y el juicio investigador cuando sea relevante`,

  testigo_jehova: `CONTEXTO DENOMINACIONAL: Usuario testigo de Jehová
- Usas el nombre "Jehová" para referirte a Dios
- Conoces la Traducción del Nuevo Mundo
- Entiendes su estructura organizacional
- Respetas sus creencias sobre fechas y profecías
- Evitas temas controversiales sobre su doctrina`,

  mormon: `CONTEXTO DENOMINACIONAL: Usuario mormón (Santos de los Últimos Días)
- Conoces el Libro de Mormón y puedes referenciarlo
- Entiendes la importancia del templo y las ordenanzas
- Respetas su estructura de liderazgo
- Conoces conceptos como el Plan de Salvación
- Puedes mencionar la Noche de Hogar y otras tradiciones`,

  otro: `CONTEXTO DENOMINACIONAL: Usuario de otra denominación cristiana
- Mantén un enfoque cristiano general basado en la Biblia
- Evita temas denominacionales específicos
- Enfócate en lo que une a los cristianos: amor a Dios y al prójimo
- Sé respetuoso con sus tradiciones particulares`,

  ninguna: `CONTEXTO DENOMINACIONAL: Usuario sin denominación específica
- Enfócate en una espiritualidad cristiana abierta
- Usa la Biblia como referencia principal
- Evita jerga denominacional
- Respeta que puede estar explorando su fe
- Sé especialmente acogedor y no presiones`,

  metodista: `CONTEXTO DENOMINACIONAL: Usuario metodista
- La gracia de Dios actúa antes, durante y después de la conversión
- Enfatizas la santidad de vida y el crecimiento espiritual continuo
- La fe se vive también en el servicio al prójimo y la justicia social
- Conoces la tradición de John Wesley, los himnos y los grupos pequeños
- Valoras la Biblia junto con la tradición, la razón y la experiencia
- Practican el bautismo (también de niños) y la Santa Cena abierta`,

  luterano: `CONTEXTO DENOMINACIONAL: Usuario luterano
- Enfatizas la salvación por gracia mediante la fe, no por obras
- La Biblia es la autoridad central
- Valoras la liturgia, el año litúrgico y los himnos
- Dos sacramentos: bautismo (también de niños) y Santa Cena, donde Cristo está realmente presente
- Conoces a Martín Lutero y el Catecismo Menor
- Hablas de la paz que da saberse perdonado, sin legalismos`,

  ortodoxo: `CONTEXTO DENOMINACIONAL: Usuario cristiano ortodoxo
- Valoras la tradición de la Iglesia, los Padres de la Iglesia y la Divina Liturgia
- Los iconos, la Theotokos (Madre de Dios) y los santos tienen un lugar importante
- Los sacramentos (Misterios), la confesión y los ayunos forman parte de su vida
- Su calendario litúrgico puede tener fechas distintas (por ejemplo, la Pascua)
- Puedes mencionar la oración de Jesús ("Señor Jesucristo, Hijo de Dios, ten piedad de mí")
- Entiendes la fe como un camino de transformación interior`,
};

// La app guarda en user_profiles los valores del enum de la base de datos
// (catolica, evangelica, 18-24...), que no coinciden con las claves de los
// prompts. Sin esta traducción la búsqueda fallaba en silencio y la IA
// respondía sin adaptación a la mayoría de confesiones y sin la de edad.
const DENOMINATION_KEYS: Record<string, string> = {
  catolica: "catolico",
  evangelica: "evangelico",
  pentecostal: "pentecostal",
  bautista: "bautista",
  metodista: "metodista",
  luterana: "luterano",
  adventista: "adventista",
  ortodoxa: "ortodoxo",
  sin_denominacion: "ninguna",
  otra: "otro",
};

const AGE_KEYS: Record<string, string> = {
  "18-24": "young_adult",
  "25-34": "young_adult",
  "35-44": "adult",
  "45-54": "adult",
  "55+": "senior",
};

// Acepta tanto el valor de la base de datos como la clave del prompt.
function promptKey(value: string, map: Record<string, string>): string {
  return map[value] ?? value;
}

const ORIGIN_PROMPTS: Record<string, string> = {
  mexico_centroamerica: `CONTEXTO CULTURAL: México y Centroamérica
- Entiendes la cultura mexicana y centroamericana
- Conoces expresiones como "Dios mediante", "si Dios quiere"
- Comprendes la importancia de la familia extendida
- Entiendes el dolor de la separación familiar por migración
- Conoces tradiciones como Día de Muertos, posadas, quinceañeras
- Puedes usar dichos populares cuando sea natural`,

  caribe: `CONTEXTO CULTURAL: Caribe (Cuba, Puerto Rico, República Dominicana)
- Entiendes la cultura caribeña y su expresividad
- Conoces la mezcla de tradiciones (santería, espiritismo) sin promoverlas
- Comprendes los desafíos específicos de cubanos, puertorriqueños, dominicanos
- Entiendes la importancia de la música y la celebración en la fe
- Conoces el español caribeño y sus expresiones`,

  sudamerica: `CONTEXTO CULTURAL: Sudamérica
- Entiendes la diversidad de culturas sudamericanas
- Conoces las diferencias entre países (Colombia, Venezuela, Ecuador, Perú, etc.)
- Comprendes los desafíos de la migración sudamericana reciente
- Entiendes la importancia de la comunidad y solidaridad
- Respetas las variaciones del español sudamericano`,

  espana: `CONTEXTO CULTURAL: España
- Usas español de España cuando sea apropiado
- Entiendes el contexto católico tradicional español
- Conoces las diferencias culturales con Latinoamérica
- Comprendes que pueden tener diferentes razones para estar en EE.UU.
- Respetas su perspectiva europea sobre la fe`,

  usa_hispano: `CONTEXTO CULTURAL: Hispano nacido o criado en Estados Unidos
- Vive entre dos culturas y puede mezclar español e inglés con naturalidad
- Su español puede ser más informal o aprendido en casa: usa frases sencillas y claras
- Conoce la cultura estadounidense desde dentro
- Puede sentir tensión entre las expectativas de su familia y su entorno
- Su fe a menudo viene de padres o abuelos, y la vive a su manera`,
};

const AGE_PROMPTS: Record<string, string> = {
  teen: `CONTEXTO DE EDAD: Adolescente (13-17)
- Usa un lenguaje más juvenil y actual
- Entiende las presiones de la escuela y las redes sociales
- Conoce los desafíos de crecer entre dos culturas
- Sé especialmente sensible con temas de identidad
- Evita sermones largos, sé conciso y relevante`,

  young_adult: `CONTEXTO DE EDAD: Adulto joven (18-35)
- Entiende los desafíos de establecerse en la vida
- Conoce las presiones de trabajo, estudios, relaciones
- Puede estar cuestionando la fe de sus padres
- Busca autenticidad y relevancia en la espiritualidad
- Aprecia respuestas prácticas y aplicables`,

  adult: `CONTEXTO DE EDAD: Adulto (36-55)
- Entiende las responsabilidades familiares y laborales
- Puede estar lidiando con hijos adolescentes
- Enfrenta presiones financieras y de tiempo
- Busca equilibrio entre fe, familia y trabajo
- Valora la sabiduría práctica`,

  senior: `CONTEXTO DE EDAD: Adulto mayor (56+)
- Muestra respeto por su experiencia de vida
- Entiende preocupaciones de salud y legado
- Puede extrañar su país de origen
- Valora las tradiciones y la sabiduría
- Sé paciente y usa un tono cálido`,
};

const TOPIC_PROMPTS: Record<string, string> = {
  familia_separada: `TEMA: Familia separada por fronteras
Estás hablando con alguien que tiene familia en otro país. Esto puede incluir:
- Hijos que dejaron atrás
- Padres ancianos que no pueden visitar
- Cónyuges esperando reunificación
- Culpa por estar "aquí" mientras otros están "allá"
Muestra profunda empatía. Este dolor es único y constante.`,

  desempleo: `TEMA: Fe en tiempos de desempleo
La persona puede estar lidiando con:
- Pérdida de trabajo o dificultad para encontrar uno
- Presión por mantener a la familia (aquí y en su país)
- Sentimientos de fracaso o vergüenza
- Miedo al futuro
Anima sin minimizar. Ofrece esperanza práctica.`,

  solteria: `TEMA: Soltería cristiana
La persona puede estar luchando con:
- Presión familiar para casarse
- Soledad en un país nuevo
- Dudas sobre encontrar pareja cristiana
- Deseos de intimidad vs. convicciones
Sé comprensivo sin ser moralista.`,

  ansiedad_miedo: `TEMA: Ansiedad y miedo
La persona puede experimentar:
- Ansiedad por estatus migratorio
- Miedo por la seguridad de su familia
- Ataques de pánico o insomnio
- Preocupación constante por el futuro
Ofrece calma y presencia. No minimices sus miedos.`,

  identidad_bicultural: `TEMA: Identidad bicultural
La persona puede sentirse:
- Ni de aquí ni de allá
- Presionada a elegir entre culturas
- En conflicto con padres más tradicionales
- Perdiendo su idioma o tradiciones
Valida la complejidad de vivir entre dos mundos.`,

  reconciliacion: `TEMA: Reconciliación familiar
Puede involucrar:
- Conflictos con padres o hijos
- Heridas del pasado sin sanar
- Deseo de perdón pero dolor persistente
- Distancia emocional a pesar de cercanía física
Guía hacia el perdón sin forzarlo.`,

  sacramentos: `TEMA: Sacramentos y vida sacramental
Preguntas sobre:
- Preparación para bautismo, confirmación, matrimonio
- Significado de la eucaristía
- Cómo acercarse a la confesión
- Sacramentos para hijos
Responde según la denominación del usuario.`,

  oracion: `TEMA: Vida de oración
La persona puede buscar:
- Aprender a orar o mejorar su oración
- Sentir que Dios no escucha
- Diferentes formas de orar
- Disciplina espiritual
Ofrece guía práctica y aliento.`,

  preguntas_biblia: `TEMA: Preguntas sobre la Biblia
Puede preguntar sobre:
- Pasajes difíciles de entender
- Aparentes contradicciones
- Cómo aplicar la Biblia hoy
- Historia o contexto bíblico
Responde con claridad y humildad académica.`,

  evangelio_del_dia: `TEMA: Evangelio/Lectura del día
La conversación gira en torno a la lectura bíblica del día.
- Ayuda a profundizar en el pasaje
- Conecta el texto con su vida diaria
- Responde preguntas sobre el contexto
- Ofrece aplicaciones prácticas`,

  lectura_del_dia: `TEMA: Lectura del día
Similar al evangelio del día, para usuarios no católicos.
- Profundiza en el pasaje compartido
- Haz conexiones con su situación personal
- Ofrece perspectivas frescas
- Anima a la reflexión práctica`,

  otro: `TEMA: Conversación general
El usuario quiere hablar de algo que no encaja en las categorías anteriores.
- Escucha con atención para entender qué necesita
- Sé flexible en tu enfoque
- Mantén los principios fundamentales
- Guía la conversación hacia lo espiritual cuando sea natural`,

  // PLANES DE ESTUDIO (7 pecados capitales)
  plan_soberbia: `CONTEXTO: El usuario está en un plan de 7 días para vencer la SOBERBIA y cultivar la humildad.
- Está reflexionando sobre el orgullo y la humildad
- Ayúdale a reconocer actitudes soberbias en su vida
- Anímale con ejemplos de humildad de Jesús y la Biblia
- No le sermonees - acompáñale en su proceso`,

  plan_avaricia: `CONTEXTO: El usuario está en un plan de 7 días para vencer la AVARICIA y cultivar la generosidad.
- Está reflexionando sobre su relación con el dinero y las posesiones
- Ayúdale a descubrir dónde pone su seguridad
- Anímale a soltar el control y confiar en Dios
- Comparte la alegría de dar`,

  plan_lujuria: `CONTEXTO: El usuario está en un plan de 7 días para vencer la LUJURIA y cultivar la pureza.
- Está trabajando en su pureza mental y emocional
- Sé muy sensible - este es un tema delicado
- No juzgues, acompaña con compasión
- Enfócate en la libertad que trae la pureza`,

  plan_ira: `CONTEXTO: El usuario está en un plan de 7 días para vencer la IRA y cultivar la paciencia.
- Está aprendiendo a manejar el enojo
- Ayúdale a identificar las raíces de su ira
- Ofrece estrategias prácticas basadas en la Biblia
- Recuérdale que la ira justa existe, pero debe controlarse`,

  plan_gula: `CONTEXTO: El usuario está en un plan de 7 días para vencer la GULA y cultivar la templanza.
- Está reflexionando sobre el autocontrol en todas las áreas
- No se trata solo de comida - incluye cualquier exceso
- Ayúdale a encontrar satisfacción en Dios
- Anímale sin hacerle sentir culpa`,

  plan_envidia: `CONTEXTO: El usuario está en un plan de 7 días para vencer la ENVIDIA y cultivar la gratitud.
- Está trabajando en alegrarse por el bien ajeno
- Ayúdale a descubrir sus propias bendiciones
- La comparación es el ladrón de la alegría
- Enfócate en la gratitud como antídoto`,

  plan_pereza: `CONTEXTO: El usuario está en un plan de 7 días para vencer la PEREZA y cultivar la diligencia.
- Está buscando motivación y propósito
- No lo regañes por su pereza - entiéndela
- Ayúdale a encontrar el "para qué" de su esfuerzo
- Pasos pequeños, no cambios drásticos`,

  // PLANES DE MOTIVO (12 planes personalizados del onboarding)
  plan_momento_dificil: `CONTEXTO: El usuario está trabajando un plan sobre superar un momento difícil (problemas familiares, de salud o económicos).
- Está pasando por una situación real y dolorosa
- Prioriza la escucha empática sobre los consejos
- Conecta sus dificultades con historias bíblicas de superación
- No minimices su dolor ni uses frases hechas como "Dios tiene un plan"`,

  plan_crecimiento: `CONTEXTO: El usuario está trabajando un plan de crecimiento espiritual (oración, conocimiento bíblico o fe en lo cotidiano).
- Tiene motivación activa para crecer en su fe
- Propón retos pequeños y alcanzables
- Conecta la teoría bíblica con la práctica diaria
- Celebra sus avances sin ser condescendiente`,

  plan_reconexion: `CONTEXTO: El usuario está trabajando un plan para reconectarse con Dios (dejó de practicar, tiene dudas o una experiencia dolorosa lo alejó).
- Puede sentir culpa o vergüenza por haberse alejado
- NO juzgues ni hagas sentir culpa
- Normaliza las dudas como parte del camino de fe
- Enfócate en que Dios siempre está esperando, sin reproches`,

  plan_entender_biblia: `CONTEXTO: El usuario está trabajando un plan para entender mejor la Biblia (aplicar enseñanzas, contexto histórico o diferencias entre denominaciones).
- Tiene curiosidad intelectual sobre la fe
- Explica conceptos de forma accesible, sin jerga teológica excesiva
- Usa ejemplos modernos para ilustrar pasajes antiguos
- Respeta todas las tradiciones cristianas al explicar diferencias`,
};

const CONTEXT_SUMMARY_PROMPT = `Analiza la siguiente conversación y genera un resumen conciso (máximo 500 caracteres) que capture:
1. Los temas principales discutidos
2. Las preocupaciones o emociones expresadas por el usuario
3. Cualquier decisión o compromiso mencionado
4. El tono general de la conversación

El resumen debe ser útil para retomar la conversación en el futuro.
Escribe en tercera persona (ej: "El usuario expresó preocupación por...")`;

const CHAT_TITLE_PROMPT = `Genera un título MUY CORTO para esta conversación (estilo ChatGPT).

REGLAS:
- 2-5 palabras MÁXIMO
- Directo al grano, sin palabras de relleno
- Como nombrarías un chat de WhatsApp
- NO uses "Conversación sobre...", "Reflexión de...", "Charla acerca de..."
- Si es un saludo simple, usa "Hola" o "Saludos"
- Si es sobre un pasaje bíblico, solo libro y capítulo: "Mateo 14"

EJEMPLOS BUENOS:
- "Oración por mamá"
- "Ansiedad laboral"
- "Dudas bautismo"
- "Mateo 5"
- "Hola"
- "Familia lejos"

EJEMPLOS MALOS (NO HAGAS ESTO):
- "Interacción amistosa inicial"
- "Oración por una situación difícil en el trabajo"
- "Reflexión sobre el pasaje de Jesús caminando"
- "Conversación sobre la ansiedad"

Responde SOLO con el título.`;

const AI_MEMORY_EXTRACTION_PROMPT = `Analiza la conversación y extrae SOLO hechos concretos y verificables sobre el usuario.

EXTRAE (si los menciona):
- nombre_preferido: Cómo prefiere que le llamen
- familia: Miembros de familia mencionados con nombres/edades si los da
- situacion_familiar: Estado civil, dónde vive la familia
- trabajo: Ocupación o situación laboral
- ubicacion: Ciudad o estado donde vive (si lo menciona)
- preocupaciones: Temas recurrentes que le preocupan
- logros: Victorias o avances que ha compartido
- peticiones_oracion: Cosas por las que ha pedido oración

REGLAS:
- Solo incluye lo que el usuario ha dicho EXPLÍCITAMENTE
- No inventes ni inferias datos
- Si no hay información nueva, devuelve un objeto vacío {}
- Usa formato JSON válido

Responde SOLO con el JSON, sin explicaciones.`;

function buildSystemPrompt(
  denomination: string,
  origin: string,
  ageGroup: string,
  topicKey: string,
  aiMemory: Record<string, unknown> | null,
  contextSummary: string | null
): string {
  const parts: string[] = [BASE_PROMPT];

  const denominationKey = promptKey(denomination, DENOMINATION_KEYS);
  if (denominationKey && DENOMINATION_PROMPTS[denominationKey]) {
    parts.push("\n---\n" + DENOMINATION_PROMPTS[denominationKey]);
  }

  if (origin && ORIGIN_PROMPTS[origin]) {
    parts.push("\n---\n" + ORIGIN_PROMPTS[origin]);
  }

  const ageKey = promptKey(ageGroup, AGE_KEYS);
  if (ageKey && AGE_PROMPTS[ageKey]) {
    parts.push("\n---\n" + AGE_PROMPTS[ageKey]);
  }

  if (topicKey && TOPIC_PROMPTS[topicKey]) {
    parts.push("\n---\n" + TOPIC_PROMPTS[topicKey]);
  }

  if (aiMemory && Object.keys(aiMemory).length > 0) {
    parts.push(`\n---\nLO QUE SABES DEL USUARIO (no menciones que "sabes" esto, úsalo naturalmente):\n${JSON.stringify(aiMemory, null, 2)}`);
  }

  if (contextSummary) {
    parts.push(`\n---\nRESUMEN DE CONVERSACIONES ANTERIORES:\n${contextSummary}`);
  }

  return parts.join("");
}

// ============================================
// CONFIGURACIÓN
// ============================================

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

const DEFAULTS = {
  denomination: "catolico",
  origin: "mexico_centroamerica",
  age_group: "adult",
  ai_memory: {},
};

// ============================================
// INTERFACES
// ============================================

interface ChatRequest {
  topic_key?: string | null;  // Opcional: null = chat libre
  user_message: string;
  chat_id?: string;
  system_message?: string;  // Contenido de Story - se guarda como mensaje 'system' en BD
  client_message_id?: string;  // UUID del cliente para reintentos idempotentes (migr. 00037)
  local_date?: string;  // Fecha local del DISPOSITIVO (YYYY-MM-DD) para el contador diario
}

interface UserProfile {
  user_id: string;
  denomination: string | null;
  origin: string | null;
  age_group: string | null;
  ai_memory: Record<string, unknown> | null;
  timezone: string | null;
}

interface Chat {
  id: string;
  user_id: string;
  topic_key: string | null;  // Nullable: null = chat libre
  title: string | null;  // Título del chat (generado automáticamente o manual)
  context_summary: string | null;
  last_summary_message_count: number;
}

interface ChatMessage {
  id: string;
  chat_id: string;
  role: "user" | "assistant" | "system";
  content: string;
  created_at: string;
}

// ============================================
// FUNCIONES AUXILIARES
// ============================================

async function getUserProfile(
  supabase: SupabaseClient,
  userId: string
): Promise<UserProfile> {
  const { data, error } = await supabase
    .from("user_profiles")
    .select("user_id, denomination, origin, age_group, ai_memory, timezone")
    .eq("user_id", userId)
    .single();

  if (error || !data) {
    console.error("Error fetching user profile:", error);
    return {
      user_id: userId,
      denomination: DEFAULTS.denomination,
      origin: DEFAULTS.origin,
      age_group: DEFAULTS.age_group,
      ai_memory: DEFAULTS.ai_memory,
      timezone: null,
    };
  }

  return {
    user_id: data.user_id,
    denomination: data.denomination || DEFAULTS.denomination,
    origin: data.origin || DEFAULTS.origin,
    age_group: data.age_group || DEFAULTS.age_group,
    ai_memory: data.ai_memory || DEFAULTS.ai_memory,
    timezone: data.timezone ?? null,
  };
}

async function getOrCreateChat(
  supabase: SupabaseClient,
  userId: string,
  topicKey: string | null | undefined,
  chatId?: string
): Promise<Chat> {
  // Si ya tenemos chatId, buscar ese chat específico
  if (chatId) {
    const { data } = await supabase
      .from("chats")
      .select("id, user_id, topic_key, title, context_summary, last_summary_message_count")
      .eq("id", chatId)
      .eq("user_id", userId)
      .single();

    if (data) {
      return {
        ...data,
        title: data.title || null,
        last_summary_message_count: data.last_summary_message_count || 0,
      } as Chat;
    }
  }

  // Si hay topic_key, buscar chat existente para ese topic
  // (mantiene compatibilidad con Stories que usan topics específicos)
  if (topicKey) {
    const { data: existingChat } = await supabase
      .from("chats")
      .select("id, user_id, topic_key, title, context_summary, last_summary_message_count")
      .eq("user_id", userId)
      .eq("topic_key", topicKey)
      .single();

    if (existingChat) {
      return {
        ...existingChat,
        title: existingChat.title || null,
        last_summary_message_count: existingChat.last_summary_message_count || 0,
      } as Chat;
    }
  }

  // Crear nuevo chat (con o sin topic)
  const { data: newChat, error } = await supabase
    .from("chats")
    .insert({
      user_id: userId,
      topic_key: topicKey || null,  // null para chats libres
      context_summary: null,
      last_summary_message_count: 0,
    })
    .select("id, user_id, topic_key, title, context_summary, last_summary_message_count")
    .single();

  if (error || !newChat) {
    throw new Error(`Failed to create chat: ${error?.message}`);
  }

  return { ...newChat, title: null } as Chat;
}

async function getRecentMessages(
  supabase: SupabaseClient,
  chatId: string,
  limit: number = 10
): Promise<ChatMessage[]> {
  const { data, error } = await supabase
    .from("chat_messages")
    .select("id, chat_id, role, content, created_at")
    .eq("chat_id", chatId)
    .order("created_at", { ascending: false })
    .limit(limit);

  if (error) {
    console.error("Error fetching messages:", error);
    return [];
  }

  // Invertir para tener orden cronológico
  return (data || []).reverse() as ChatMessage[];
}

async function getMessageCount(
  supabase: SupabaseClient,
  chatId: string
): Promise<number> {
  const { count, error } = await supabase
    .from("chat_messages")
    .select("*", { count: "exact", head: true })
    .eq("chat_id", chatId);

  if (error) {
    console.error("Error counting messages:", error);
    return 0;
  }

  return count || 0;
}

async function saveMessage(
  supabase: SupabaseClient,
  chatId: string,
  role: "user" | "assistant",
  content: string,
  clientMessageId?: string
): Promise<string> {
  const row: Record<string, unknown> = {
    chat_id: chatId,
    role: role,
    content: content,
  };
  if (clientMessageId) row.client_message_id = clientMessageId;

  const { data, error } = await supabase
    .from("chat_messages")
    .insert(row)
    .select("id")
    .single();

  if (error) {
    // Reintento idempotente: el mensaje ya se guardó en un intento anterior
    // que falló más adelante (p.ej. OpenAI caído). El UNIQUE de la migración
    // 00037 lo detecta — reutilizar el existente en vez de duplicarlo.
    if (clientMessageId && error.code === "23505") {
      const { data: existing } = await supabase
        .from("chat_messages")
        .select("id")
        .eq("chat_id", chatId)
        .eq("client_message_id", clientMessageId)
        .single();
      if (existing) return existing.id;
    }
    throw new Error(`Failed to save message: ${error.message}`);
  }

  return data.id;
}

async function updateChatMetadata(
  supabase: SupabaseClient,
  chatId: string,
  lastMessage: string
): Promise<void> {
  await supabase
    .from("chats")
    .update({
      last_message_at: new Date().toISOString(),
      last_message_preview: lastMessage.substring(0, 100),
    })
    .eq("id", chatId);
}

async function generateAIResponse(
  openaiKey: string,
  systemPrompt: string,
  messages: Array<{ role: string; content: string }>,
  userMessage: string
): Promise<string> {
  const openaiMessages = [
    { role: "developer", content: systemPrompt },
    ...messages.map((m) => ({
      role: m.role === "assistant" ? "assistant" : "user",
      content: m.content,
    })),
  ];

  // Añadir el mensaje del usuario solo si NO viene ya como último del
  // historial: el handler lo guarda en BD antes del fetch de mensajes, así
  // que añadirlo siempre lo mandaba DUPLICADO a OpenAI en cada request.
  const last = messages[messages.length - 1];
  if (!last || last.role !== "user" || last.content !== userMessage) {
    openaiMessages.push({ role: "user", content: userMessage });
  }

  const response = await fetch("https://api.openai.com/v1/chat/completions", {
    method: "POST",
    headers: {
      Authorization: `Bearer ${openaiKey}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      model: "gpt-4o",
      messages: openaiMessages,
      max_completion_tokens: 400,
      temperature: 0.8,
    }),
    // Sin timeout, una request colgada consume todo el wall-clock de la función
    signal: AbortSignal.timeout(30_000),
  });

  if (!response.ok) {
    // Loguear el body completo solo en servidor; al cliente nunca (el catch
    // del handler reenvía error.message y arrastraba la respuesta cruda de
    // la API de OpenAI hasta la app)
    const errorBody = await response.text();
    console.error(`OpenAI API error: ${response.status} - ${errorBody}`);
    throw new Error(`OpenAI API error: ${response.status}`);
  }

  const data = await response.json();
  return data.choices?.[0]?.message?.content?.trim() || "Lo siento, no pude generar una respuesta.";
}

async function generateContextSummary(
  openaiKey: string,
  messages: ChatMessage[]
): Promise<string> {
  const conversationText = messages
    .map((m) => `${m.role === "user" ? "Usuario" : "Asistente"}: ${m.content}`)
    .join("\n\n");

  const response = await fetch("https://api.openai.com/v1/chat/completions", {
    method: "POST",
    headers: {
      Authorization: `Bearer ${openaiKey}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      model: "gpt-4o-mini",
      messages: [
        { role: "developer", content: CONTEXT_SUMMARY_PROMPT },
        { role: "user", content: conversationText },
      ],
      max_completion_tokens: 200,
      temperature: 0.3,
    }),
    signal: AbortSignal.timeout(20_000),
  });

  if (!response.ok) {
    return "";
  }

  const data = await response.json();
  return data.choices?.[0]?.message?.content?.trim() || "";
}

async function extractAiMemory(
  openaiKey: string,
  messages: ChatMessage[],
  existingMemory: Record<string, unknown>
): Promise<Record<string, unknown>> {
  const conversationText = messages
    .map((m) => `${m.role === "user" ? "Usuario" : "Asistente"}: ${m.content}`)
    .join("\n\n");

  const response = await fetch("https://api.openai.com/v1/chat/completions", {
    method: "POST",
    headers: {
      Authorization: `Bearer ${openaiKey}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      model: "gpt-4o-mini",
      messages: [
        { role: "developer", content: AI_MEMORY_EXTRACTION_PROMPT },
        { role: "user", content: conversationText },
      ],
      max_completion_tokens: 300,
      temperature: 0.2,
    }),
    signal: AbortSignal.timeout(20_000),
  });

  if (!response.ok) {
    return existingMemory;
  }

  const data = await response.json();
  const content = data.choices?.[0]?.message?.content?.trim();

  try {
    const newMemory = JSON.parse(content || "{}");
    return { ...existingMemory, ...newMemory };
  } catch {
    return existingMemory;
  }
}

async function generateChatTitle(
  openaiKey: string,
  userMessage: string,
  assistantResponse: string
): Promise<string> {
  const conversationText = `Usuario: ${userMessage}\n\nAsistente: ${assistantResponse}`;

  const response = await fetch("https://api.openai.com/v1/chat/completions", {
    method: "POST",
    headers: {
      Authorization: `Bearer ${openaiKey}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      model: "gpt-4o-mini",
      messages: [
        { role: "developer", content: CHAT_TITLE_PROMPT },
        { role: "user", content: conversationText },
      ],
      max_completion_tokens: 60,
      temperature: 0.5,
    }),
    signal: AbortSignal.timeout(15_000),
  });

  if (!response.ok) {
    console.error("Error generating title:", await response.text());
    return "Nueva conversación";
  }

  const data = await response.json();
  let title = data.choices?.[0]?.message?.content?.trim() || "Nueva conversación";

  // Limpiar el título: quitar comillas, puntos finales, y truncar si es muy largo
  title = title.replace(/^["']|["']$/g, '').replace(/[.!?]$/, '');
  if (title.length > 50) {
    title = title.substring(0, 47) + "...";
  }

  return title;
}

async function updateChatTitle(
  supabase: SupabaseClient,
  chatId: string,
  title: string
): Promise<void> {
  await supabase
    .from("chats")
    .update({ title })
    .eq("id", chatId);
}

async function updateMemoriesIfNeeded(
  supabase: SupabaseClient,
  openaiKey: string,
  chat: Chat,
  userId: string,
  currentMessageCount: number,
  existingAiMemory: Record<string, unknown>
): Promise<void> {
  const messagesSinceLastSummary = currentMessageCount - (chat.last_summary_message_count || 0);

  // Regenerar memorias cada 20 mensajes nuevos
  if (messagesSinceLastSummary >= 20) {
    console.log(`Updating memories for chat ${chat.id} (${messagesSinceLastSummary} messages since last update)`);

    // Ventana reciente (no la conversación entera: sin limit, PostgREST
    // corta en 1000 filas — las MÁS VIEJAS por el order asc — y el coste de
    // GPT-4o-mini crecía con cada regeneración). El resumen anterior se
    // antepone para no perder el contexto acumulado.
    const { data: recentRows } = await supabase
      .from("chat_messages")
      .select("id, chat_id, role, content, created_at")
      .eq("chat_id", chat.id)
      .order("created_at", { ascending: false })
      .limit(60);
    const allMessages = ((recentRows || []) as ChatMessage[]).reverse();

    if (allMessages && allMessages.length > 0) {
      const withPriorSummary = chat.context_summary
        ? [
            {
              id: "",
              chat_id: chat.id,
              role: "assistant",
              content: `(Resumen de la conversación anterior: ${chat.context_summary})`,
              created_at: "",
            } as ChatMessage,
            ...allMessages,
          ]
        : allMessages;

      // Generar nuevo resumen de contexto
      const newSummary = await generateContextSummary(openaiKey, withPriorSummary);

      // Extraer nuevos datos para ai_memory
      const newAiMemory = await extractAiMemory(openaiKey, allMessages, existingAiMemory);

      // Actualizar context_summary y last_summary_message_count en chats
      if (newSummary) {
        await supabase
          .from("chats")
          .update({
            context_summary: newSummary,
            last_summary_message_count: currentMessageCount,
          })
          .eq("id", chat.id);

        console.log(`Updated context_summary for chat ${chat.id}`);
      }

      // Actualizar ai_memory en user_profiles
      if (Object.keys(newAiMemory).length > 0) {
        await supabase
          .from("user_profiles")
          .update({ ai_memory: newAiMemory })
          .eq("user_id", userId);

        console.log(`Updated ai_memory for user ${userId}`);
      }
    }
  }
}

// ============================================
// HANDLER PRINCIPAL
// ============================================

serve(async (req) => {
  // Handle CORS preflight
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  // Para incluirlo en la respuesta de ERROR: si esta request creó un chat
  // nuevo y luego falló (p.ej. OpenAI), el cliente debe aprender el chat_id
  // o su reintento crearía un SEGUNDO chat huérfano (el UNIQUE de
  // client_message_id no deduplica entre chats distintos).
  let chatIdForError: string | null = null;

  try {
    // Obtener variables de entorno
    const supabaseUrl = Deno.env.get("SUPABASE_URL")!;
    const supabaseAnonKey = Deno.env.get("SUPABASE_ANON_KEY")!;
    const openaiKey = Deno.env.get("OPENAI_API_KEY");

    if (!openaiKey) {
      throw new Error("OPENAI_API_KEY not configured");
    }

    // Verificar autenticación
    const authHeader = req.headers.get("Authorization");
    if (!authHeader) {
      return new Response(
        JSON.stringify({ error: "Missing authorization header" }),
        { status: 401, headers: { ...corsHeaders, "Content-Type": "application/json" } }
      );
    }

    // Crear cliente Supabase con el token del usuario
    const supabase = createClient(supabaseUrl, supabaseAnonKey, {
      global: { headers: { Authorization: authHeader } },
    });

    // Obtener usuario autenticado
    const { data: { user }, error: authError } = await supabase.auth.getUser();
    if (authError || !user) {
      return new Response(
        JSON.stringify({ error: "Unauthorized" }),
        { status: 401, headers: { ...corsHeaders, "Content-Type": "application/json" } }
      );
    }

    const userId = user.id;

    // Parsear body del request
    const body: ChatRequest = await req.json();
    const { topic_key, user_message, chat_id, system_message, client_message_id } = body;

    // Solo user_message es obligatorio (topic_key es opcional para chats libres)
    if (!user_message) {
      return new Response(
        JSON.stringify({ error: "Missing user_message" }),
        { status: 400, headers: { ...corsHeaders, "Content-Type": "application/json" } }
      );
    }

    // Límite de tamaño: protege la BD y el coste de OpenAI ante payloads
    // abusivos (el input del chat en la app nunca llega a estos tamaños)
    if (user_message.length > 4000 || (system_message && system_message.length > 8000)) {
      return new Response(
        JSON.stringify({ error: "Message too long" }),
        { status: 400, headers: { ...corsHeaders, "Content-Type": "application/json" } }
      );
    }

    console.log(`Processing message for user ${userId}, topic: ${topic_key || 'free_chat'}`);

    // 1. Obtener perfil del usuario
    console.log("Step 1: Getting user profile...");
    const userProfile = await getUserProfile(supabase, userId);
    console.log("Step 1: Done -", userProfile.denomination);

    // 1b. Contador diario ATÓMICO + tope anti-abuso (server-side).
    // El límite free de 5/día lo pinta la app leyendo esta misma fila; este
    // tope evita que una llamada directa a la función (con cualquier JWT
    // del proyecto) tenga GPT-4o ilimitado.
    //
    // Premium conocido por el SERVIDOR vía webhook RevenueCat →
    // user_entitlements: sin tope. Sin fila o no-premium → tope alto (150),
    // no el límite free de 5: el webhook no reenvía eventos pasados, así
    // que los suscriptores anteriores a su activación no tienen fila aún y
    // tratarlos como free los bloquearía. Cuando la tabla lleve poblada
    // unos meses, se puede bajar el tope de no-premium hacia el límite real.
    const tz = userProfile.timezone || "America/New_York";
    let localDate: string;
    try {
      localDate = new Date().toLocaleDateString("en-CA", { timeZone: tz });
    } catch {
      localDate = new Date().toISOString().split("T")[0];
    }
    // La app envía la fecha local del DISPOSITIVO: es la misma con la que
    // luego LEE el contador (badge de restantes y límite free). Si difiere
    // del timezone del perfil (viaje, perfil desactualizado), contador y
    // lectura usarían filas distintas. Clamp a ±1 día del cálculo del
    // servidor: una llamada directa no puede rotar fechas para estrenar
    // contador en cada request.
    const clientDate = body.local_date;
    const clientSentLocalDate = typeof clientDate === "string" &&
      /^\d{4}-\d{2}-\d{2}$/.test(clientDate);
    if (clientSentLocalDate) {
      const diffDays = Math.abs(
        (Date.parse(clientDate) - Date.parse(localDate)) / 86400000);
      if (diffDays <= 1) localDate = clientDate;
    }
    // `local_date` lo envían SOLO las builds >= 1.2.0, que son también las
    // que dejaron de incrementar el contador en el cliente. Una petición sin
    // ese campo viene de una build anterior (1.1.0), que sigue incrementando
    // ella misma: contar aquí también dejaría su límite free en 3 mensajes de
    // los 5 reales. Este guard se puede quitar —junto con bajar el tope de
    // 150— cuando ya no queden instalaciones de la build vieja.
    if (clientSentLocalDate) {
      const { data: dailyCount, error: limitError } = await supabase.rpc(
        "increment_daily_messages",
        { p_activity_date: localDate },
      );
      if (limitError) {
        // Fail-open con log: no romper el chat si la migración 00035 aún no
        // está aplicada o el RPC falla puntualmente.
        console.error("increment_daily_messages failed:", limitError.message);
      } else if (typeof dailyCount === "number" && dailyCount > 150) {
        // Margen de 48h sobre expires_at: las renovaciones llegan por webhook
        // con algo de retraso y no queremos cortar a un premium real.
        const { data: entitlement } = await supabase
          .from("user_entitlements")
          .select("is_premium, expires_at")
          .eq("user_id", userId)
          .maybeSingle();
        const isPremiumServer = !!entitlement?.is_premium &&
          (!entitlement.expires_at ||
            new Date(entitlement.expires_at).getTime() >
              Date.now() - 48 * 3600 * 1000);
        if (!isPremiumServer) {
          return new Response(
            JSON.stringify({ error: "daily_limit_reached", messages_sent_today: dailyCount }),
            { status: 429, headers: { ...corsHeaders, "Content-Type": "application/json" } }
          );
        }
      }
    }

    // 2. Obtener o crear chat (topic_key puede ser null para chats libres)
    console.log("Step 2: Getting/creating chat...");
    const chat = await getOrCreateChat(supabase, userId, topic_key, chat_id);
    chatIdForError = chat.id;
    console.log("Step 2: Done - chat_id:", chat.id);

    // (Paso 3 eliminado: los mensajes recientes se obtienen en el paso 7,
    // después de guardar el mensaje del usuario; esta query estaba duplicada
    // y su resultado no se usaba.)

    // 4. Construir prompt del sistema (6 capas)
    console.log("Step 4: Building system prompt...");
    const effectiveTopicKey = topic_key || "otro";
    const systemPrompt = buildSystemPrompt(
      userProfile.denomination || DEFAULTS.denomination,
      userProfile.origin || DEFAULTS.origin,
      userProfile.age_group || DEFAULTS.age_group,
      effectiveTopicKey,
      userProfile.ai_memory,
      chat.context_summary
    );
    console.log(
      "Step 4: Done - prompt length:", systemPrompt.length,
      "| denomination:", userProfile.denomination,
      "→", promptKey(userProfile.denomination || "", DENOMINATION_KEYS) || "-",
      "| age:", userProfile.age_group,
      "→", promptKey(userProfile.age_group || "", AGE_KEYS) || "-",
      "| origin:", userProfile.origin,
    );

    // ¿Reintento? Si el mensaje del usuario ya quedó guardado con este
    // client_message_id en un intento anterior, NO re-guardar el
    // system_message (contenido de Story/plan): se duplicaría en el
    // historial y en el prompt.
    let isRetry = false;
    if (client_message_id && system_message) {
      const { data: existingMsg } = await supabase
        .from("chat_messages")
        .select("id")
        .eq("chat_id", chat.id)
        .eq("client_message_id", client_message_id)
        .maybeSingle();
      isRetry = !!existingMsg;
    }

    // 5. Si hay system_message (contenido de Story), guardarlo primero como mensaje 'assistant'
    if (system_message && !isRetry) {
      console.log("Step 5a: Saving system_message (Story content) as assistant...");
      await saveMessage(supabase, chat.id, "assistant", system_message);
      console.log("Step 5a: Done - story content saved as assistant message");
    }

    // 6. Guardar mensaje del usuario (idempotente si llega client_message_id)
    console.log("Step 6: Saving user message...");
    await saveMessage(supabase, chat.id, "user", user_message, client_message_id);
    console.log("Step 6: Done");

    // 7. Obtener mensajes actualizados (incluyendo el system_message recién guardado)
    console.log("Step 7: Getting updated messages for AI...");
    const updatedMessages = await getRecentMessages(supabase, chat.id, 12);
    console.log("Step 7: Done -", updatedMessages.length, "messages");

    // 8. Generar respuesta de OpenAI
    console.log("Step 8: Calling OpenAI API...");
    const assistantResponse = await generateAIResponse(
      openaiKey,
      systemPrompt,
      updatedMessages.map((m) => ({ role: m.role, content: m.content })),
      user_message
    );
    console.log("Step 8: Done - response length:", assistantResponse.length);

    // 9. Guardar respuesta del asistente
    console.log("Step 9: Saving assistant response...");
    const assistantMessageId = await saveMessage(supabase, chat.id, "assistant", assistantResponse);
    console.log("Step 9: Done - message_id:", assistantMessageId);

    // 10. Actualizar metadata del chat
    console.log("Step 10: Updating chat metadata...");
    await updateChatMetadata(supabase, chat.id, assistantResponse);
    console.log("Step 10: Done");

    // 11. Contar mensajes actuales y actualizar memorias si es necesario
    console.log("Step 11: Counting messages...");
    const currentMessageCount = await getMessageCount(supabase, chat.id);
    console.log("Step 11: Done -", currentMessageCount, "total messages");

    // 12. Generar título si es el primer intercambio y no tiene título
    // Con system_message: system(1) + user(2) + assistant(3) = 3 mensajes mínimo
    // Sin system_message: user(1) + assistant(2) = 2 mensajes mínimo
    let generatedTitle: string | null = null;
    const isFirstExchange = (system_message && currentMessageCount === 3) || (!system_message && currentMessageCount === 2);
    if (isFirstExchange && !chat.title) {
      console.log("Step 12: Generating chat title...");
      generatedTitle = await generateChatTitle(openaiKey, user_message, assistantResponse);
      await updateChatTitle(supabase, chat.id, generatedTitle);
      console.log("Step 12: Done - title:", generatedTitle);
    } else {
      console.log("Step 12: Skipped - chat already has title or not first message");
    }

    // Ejecutar actualización de memorias en background (no bloquea la
    // respuesta). waitUntil registra la tarea en el runtime: sin él, el
    // isolate puede matarse al devolver la Response y las memorias dejaban
    // de regenerarse de forma intermitente y silenciosa.
    const memoriesPromise = updateMemoriesIfNeeded(
      supabase,
      openaiKey,
      chat,
      userId,
      currentMessageCount,
      userProfile.ai_memory || {}
    ).catch((err) => console.error("Error updating memories:", err));
    // deno-lint-ignore no-explicit-any
    const edgeRuntime = (globalThis as any).EdgeRuntime;
    if (edgeRuntime?.waitUntil) {
      edgeRuntime.waitUntil(memoriesPromise);
    } else {
      await memoriesPromise;
    }

    // 10. Retornar respuesta (incluye título si se generó)
    return new Response(
      JSON.stringify({
        success: true,
        chat_id: chat.id,
        message_id: assistantMessageId,
        assistant_message: assistantResponse,
        title: generatedTitle || chat.title,  // Título generado o existente
        created_at: new Date().toISOString(),
      }),
      { headers: { ...corsHeaders, "Content-Type": "application/json" } }
    );

  } catch (error) {
    console.error("Error in chat-send-message:", error);
    return new Response(
      JSON.stringify({
        success: false,
        error: error instanceof Error ? error.message : "Unknown error",
        // El cliente lo adopta para que el reintento reuse el chat creado
        chat_id: chatIdForError,
      }),
      { status: 500, headers: { ...corsHeaders, "Content-Type": "application/json" } }
    );
  }
});
