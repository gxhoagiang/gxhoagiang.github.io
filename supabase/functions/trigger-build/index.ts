// Edge Function "trigger-build": khi người có quyền (editor trở lên) bấm Xuất bản, yêu cầu GitHub dựng lại website.
// Triển khai:  supabase functions deploy trigger-build
// Secrets cần đặt (supabase secrets set ...):
//   GITHUB_TOKEN     fine-grained token, CHỈ cho repository này, quyền "Actions: Read and write" (không cần quyền ghi mã nguồn)
//   GITHUB_REPO      ví dụ: gxhoagiang/gxhoagiang.github.io
//   GITHUB_REF       nhánh chứa workflow (mặc định: main)
//   ALLOWED_ORIGIN   ví dụ: https://gxhoagiang.github.io
// SUPABASE_URL và SUPABASE_ANON_KEY do Supabase tự cấp cho Edge Function.
import { createClient } from "jsr:@supabase/supabase-js@2";

const ORIGIN = Deno.env.get("ALLOWED_ORIGIN") ?? "";
const cors = {
  "Access-Control-Allow-Origin": ORIGIN,
  "Access-Control-Allow-Headers": "authorization, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Vary": "Origin",
};
const json = (status: number, body: unknown) =>
  new Response(JSON.stringify(body), { status, headers: { ...cors, "Content-Type": "application/json" } });

let lastDispatch = 0; // chống gửi dồn dập (best-effort trong một instance)

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: cors });
  if (req.method !== "POST") return json(405, { error: "method_not_allowed" });

  const auth = req.headers.get("Authorization") ?? "";
  if (!auth.startsWith("Bearer ")) return json(401, { error: "unauthorized" });

  // Xác thực người gọi bằng chính JWT của họ + kiểm tra vai trò qua RLS (hồ sơ của chính họ).
  const supabase = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_ANON_KEY")!, {
    global: { headers: { Authorization: auth } },
    auth: { persistSession: false },
  });
  const { data: u, error: ue } = await supabase.auth.getUser();
  if (ue || !u?.user) return json(401, { error: "unauthorized" });
  const { data: prof } = await supabase.from("profiles").select("role,is_active").eq("id", u.user.id).maybeSingle();
  if (!prof?.is_active || !["editor", "admin", "super_admin"].includes(prof.role)) return json(403, { error: "forbidden" });

  const now = Date.now();
  if (now - lastDispatch < 15_000) return json(202, { status: "coalesced" });
  lastDispatch = now;

  const repo = Deno.env.get("GITHUB_REPO"), token = Deno.env.get("GITHUB_TOKEN");
  if (!repo || !token) return json(500, { error: "not_configured" });
  const r = await fetch(`https://api.github.com/repos/${repo}/actions/workflows/deploy.yml/dispatches`, {
    method: "POST",
    headers: { Authorization: `Bearer ${token}`, Accept: "application/vnd.github+json", "X-GitHub-Api-Version": "2022-11-28", "User-Agent": "gxhoagiang-cms" },
    body: JSON.stringify({ ref: Deno.env.get("GITHUB_REF") ?? "main" }),
  });
  if (!r.ok) return json(502, { error: "github_failed", status: r.status });
  return json(200, { status: "dispatched" });
});
