import { getRepository } from "@/lib/data/repository-provider";
import { apiError } from "@/lib/validation/api";

export async function GET(_: Request, { params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  const repository = getRepository();
  const coverage = await repository.campaignCoverage(id);
  if (!coverage) return apiError("CAMPAIGN_NOT_FOUND", "The Proof Campaign was not found.", 404);
  return Response.json({ ok: true, data: { coverage, persistence: repository.mode } });
}
