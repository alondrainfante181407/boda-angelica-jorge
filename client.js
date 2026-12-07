import {URL,KEY} from './config.js';
export const db=URL&&KEY?(await import('https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/+esm')).createClient(URL,KEY):null;
export const bucket='recuerdos';