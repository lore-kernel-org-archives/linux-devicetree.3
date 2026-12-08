Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764938;
	b=zJQIF+PgQ1ndwZ/OS9w4qdLa5qQMBrUM82SQdQ3n8qKpJ3t6acYvbA5ohccDNIludjlL
	 juslb9xFqU/Rp9mF9Cnyq9jj9HkiDq3gJEyQrGKUGZhyc+D4g2Y+kAOEb5YwU34kTBR59
	 a7jOsv7dpBElY0mshIr9pNnqRbwNTdhDtgUJnrivAc5cyQ798p79bpIxegaEHOt0v6Spn
	 DozQwIA4+z5v4iVfqIswPj3ds7yRd/VRwlRDSqKIFQ4g9fNYHa6tW3L4DcvVNu6VvdDLl
	 9Ma7LI/DNTgqH/8KjopAt8WffauxhjhYhMoTMF9jiryThVm9FJSfTZ6c554p0eM5fRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764938;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4IKkk91iwFznPjv1qqDoYYKMn2jYSfrrPxGLECEEcK4=;
	b=qO1kg8AAo4twl+sJtU4Yt6V5sCBGmMRb0CMkbWsA0obyCOcToE0ppY/yyfEToLHuvgFt
	 SlRQRNzcW2sEiD3wnT6cP5ubhJGYEgU7GdE/i3IgtwmIPU7dDLwxJbnwM2/yKOWMP4hKY
	 BpzntRLUC9mpi5bWtOB4II8okBQ9Dk0m+9k2+0UhcJYDvmmITuVT40jX057832fp8IcJz
	 7cyMrOJG4izVLkRgwfIykVb/XVt7Twn2YpdUOPmqBd0v950VujR2xs0GWMhRlnJseCbCQ
	 Eo/L8aZ2NeUkEd1bitFVM5dtG18bCURQcAPfpdXdFESJbNMQG7duMbDHxsOauM7qq8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXYMPlRj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DF1606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 21:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXYMPlRj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DB781F00A07;
	Tue,  8 Dec 2026 21:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764938;
	bh=4IKkk91iwFznPjv1qqDoYYKMn2jYSfrrPxGLECEEcK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JXYMPlRjGF5HVorTL7gfWeN1+ND+ZySX9UN7sXMqF4Z2MoSUUJy/LN1oPB1Jn1b5D
	 nWH5pKcmX65QQUF/IylFyspKkk6rYnU7tKWdrPmSRTfFUlxxGsUq0fz27FoNONVmI3
	 3wSo+k2Jda2tsxwh+Jwmz2wEaoUbYUlZVovNdfnTgP945ag5ik1GEUSoLnlzFFdoKV
	 ZMnj3gE3yqKOV0C8fyTiJHjuAzHa0yLZzuiDWt/y/CMIuzrDRVp3zklaM9vgFADFHe
	 BhOBnkooOqp4Yg8pbm67b3hawtn2biCJkN1pBAcWtYEIApZcO0ilCt98jp5O8s14cw
	 fFW8nUtdNLPWw==
Message-ID: <sashiko-outbox-257498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/27] media: mali-vpu: handle firmware RPC requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-15-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-15-charvi.mehta@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:22:18 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] media: mali-vpu: free pages and return RPC before MMU TLB flush
- [Medium] media: mali-vpu: double-fetch TOCTOU on shared RPC DMA memory
- [Medium] media: mali-vpu: retry VA search on fatal errors in
  mali_vpu_rpc_mem_alloc()
- [Medium] media: mali-vpu: use dma_mb() instead of dma_wmb() on RPC
  return
- [Low] media: mali-vpu: CPU read of RPC DMA buffer after
  sync_for_device
- [Low] media: mali-vpu: log2_alignment ignored in
  mali_vpu_rpc_mem_alloc()
- [Low] media: mali-vpu: speculative MMU map/rollback in
  mali_vpu_rpc_mem_alloc()
- [Low] media: mali-vpu: unratelimited dev_info() for firmware debug RPC
--

commit 2f3fa24ea77eb827ffdb801ba9f22a318ae0d5b8
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: handle firmware RPC requests

This commit adds firmware RPC handling for debug output and memory
allocation, resizing, and release, tracking RPC allocations by firmware
virtual address and freeing them during firmware cleanup.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c b/dr=
ivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
> index d74d2674e72be..adc79a7cff87c 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c

[ ... ]

> @@ -768,3 +790,277 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, s=
truct mali_vpu_fw_msg *msg)

[ ... ]

> +static mali_vpu_mmu_va
> +mali_vpu_rpc_mem_alloc(struct mali_vpu_fw *fw,
> +		       const struct mve_rpc_communication_area *rpc_area)
> +{
> +	const union mve_rpc_params *p =3D &rpc_area->params;
> +	enum mali_vpu_fw_region region;
> +	struct mali_vpu_mmu_pages *pages;
> +	size_t npages, max_pages;
> +	mali_vpu_mmu_va end, begin =3D 0;
> +	int ret;
> +
> +	if (!p->mem_alloc.size ||
> +	    p->mem_alloc.size > p->mem_alloc.max_size) {
> +		dev_warn(fw->dev,
> +			 "invalid RPC allocation:size=3D%u max_size=3D%u alignment=3D%u\n",
> +			 p->mem_alloc.size, p->mem_alloc.max_size,
> +			 p->mem_alloc.log2_alignment);
> +		goto err;
> +	}

[Severity: Low]
Is p->mem_alloc.log2_alignment ever validated or applied when placing the
allocation?

union mve_rpc_params.mem_alloc specifies that newly allocated memory must be
placed on at least a 2^(log2_alignment) boundary, yet
mali_vpu_rpc_mem_alloc() only logs log2_alignment on invalid size and steps
begin by a fixed MALI_VPU_RPC_VA_GRANULE (16 MiB).  If firmware requests
log2_alignment > 24, an allocation at an odd 16 MiB multiple such as
0x21000000 silently violates the requested alignment, and out-of-range valu=
es
(>=3D 32) are accepted without failing.

Validating log2_alignment against the supported ceiling (returning VA 0 if
unsupported) or aligning begin and the search stride to at least
2^(log2_alignment) would enforce the protocol contract.

[ ... ]

> +	pages =3D mali_vpu_mmu_alloc_pages(fw->dev, npages, max_pages);
> +	if (IS_ERR(pages)) {
> +		begin =3D 0;
> +		goto err;
> +	}
> +
> +	ret =3D -EINVAL;
> +	/*
> +	 * Each retry moves the base closer to the region end. Check that
> +	 * the full reservation, including slots for later growth, fits.
> +	 */
> +	while (begin < end &&
> +	       pages->capacity <=3D (end - begin) / MALI_VPU_PAGE_SIZE) {
> +		ret =3D mali_vpu_mmu_map_pages(fw->mmu, begin, pages,
> +					     MALI_VPU_ATTR_SHARED_RW,
> +					     MALI_VPU_ACCESS_READ_WRITE);
> +		if (!ret)
> +			break;
> +
> +		begin +=3D MALI_VPU_RPC_VA_GRANULE;
> +	}

[Severity: Medium]
Should this retry loop break immediately when mali_vpu_mmu_map_pages() fails
with an error other than -EAGAIN?

In mali_vpu_map_page(), only -EAGAIN indicates an already-occupied PTE,
whereas -ENOMEM (L2 page-table allocation failure) and -EFAULT are fatal
errors that emit dev_err().  Continuing across every 16 MiB granule in the
region on -ENOMEM spams dev_err() and allocates additional empty L2 page
tables at later L1 indices that are not freed until session teardown,
worsening memory pressure.

[Severity: Low]
Can mali_vpu_rpc_mem_alloc() check VA range availability before allocating
backing pages and mapping PTEs speculatively?

On a fragmented region where a 16 MiB-aligned hole is smaller than
pages->capacity, mali_vpu_mmu_map_pages() walks with alloc=3Dtrue in
mali_vpu_page_table_walk(), permanently allocating unused L2 tables and
performing per-PTE DMA syncs while mapping and then rolling back on -EAGAIN.
If no contiguous VA slot fits, all npages backing pages were also needlessly
allocated, zeroed, DMA-mapped, and freed.

Checking whether [begin, begin + pages->capacity * MALI_VPU_PAGE_SIZE) is
free read-only first would avoid both premature page allocation and the
map/rollback churn.

[ ... ]

> +		case MVE_RPC_FUNCTION_DEBUG_PRINTF: {
> +			if (!rpc_area->size ||
> +			    rpc_area->size > sizeof(rpc_area->params.debug_print.string)) {
> +				ret =3D -EPROTO;
> +				break;
> +			}
> +
> +			const char *s =3D rpc_area->params.debug_print.string;
> +			size_t len =3D strnlen(s, rpc_area->size);

[Severity: Medium]
Can concurrent firmware writes to rpc_area bypass these bounds checks via
double-fetch?

fw->rpc is mapped read-write in the VPU MMU, and rpc_area->size is validated
against sizeof(rpc_area->params.debug_print.string) and then re-read from
live DMA memory as maxlen in strnlen().  If buggy or compromised firmware
increases rpc_area->size above 1012 bytes between the two reads, fortified
strnlen() triggers fortify_panic() and non-fortified builds read past the
RPC buffer.

The same double-fetch occurs in mali_vpu_rpc_mem_alloc() for p->mem_alloc.s=
ize
and p->mem_alloc.max_size, where mutating them to 0 (or wrapping 32-bit
DIV_ROUND_UP to 0) lets a 0-capacity mali_vpu_mmu_map_pages() succeed at an
already-occupied VA and insert a duplicate VA into fw->rpc_mem.  Copying the
RPC header and parameter payload into local variables once after dma_rmb()
avoids these TOCTOU reads.

> +
> +			/* Strip trailing characters */
> +			while (len && (s[len - 1] =3D=3D '\n' || s[len - 1] =3D=3D '\r'))
> +				len--;
> +
> +			dev_info(fw->dev,
> +				 "firmware DEBUG Print: %.*s\n", (int)len, s);
> +			break;
> +		}

[Severity: Low]
Should MVE_RPC_FUNCTION_DEBUG_PRINTF use dev_dbg() or a ratelimited logger
instead of unratelimited dev_info()?

Each debug RPC synchronously emits up to 1012 bytes at KERN_INFO before
MVE_RPC_STATE_RETURN lets the firmware resume, whereas other runtime firmwa=
re
diagnostics in this file use dev_dbg() or dev_warn_ratelimited().  Verbose
firmware output can flood dmesg and stall RPC handling on slow serial
consoles.

[ ... ]

> +		case MVE_RPC_FUNCTION_MEM_RESIZE: {
> +			rsp_size =3D sizeof(rsp);
> +			if (rpc_area->size !=3D sizeof(rpc_area->params.mem_resize)) {
> +				ret =3D -EPROTO;
> +				break;
> +			}
> +
> +			rsp =3D mali_vpu_rpc_mem_resize(fw, rpc_area);
> +			if (flush_mmu)
> +				*flush_mmu =3D true;
> +			break;
> +		}
> +		case MVE_RPC_FUNCTION_MEM_FREE: {
> +			if (rpc_area->size !=3D sizeof(rpc_area->params.mem_free)) {
> +				ret =3D -EPROTO;
> +				break;
> +			}
> +
> +			mali_vpu_rpc_mem_free(fw, rpc_area);
> +			if (flush_mmu)
> +				*flush_mmu =3D true;
> +			break;
> +		}

[Severity: High]
Does freeing backing pages and returning MVE_RPC_STATE_RETURN before flushi=
ng
the VPU MMU TLB allow a DMA use-after-free?

Both mali_vpu_rpc_mem_free() -> mali_vpu_mmu_free_pages() and a shrinking
mali_vpu_rpc_mem_resize() -> mali_vpu_mmu_resize_pages() ->
mali_vpu_mmu_shrink_pages() immediately call dma_unmap_page() and
__free_page() after updating the in-memory PTEs, while
mali_vpu_fw_handle_rpc() only sets *flush_mmu =3D true for the caller to fl=
ush
later.

In addition, mali_vpu_fw_handle_rpc() writes MVE_RPC_STATE_RETURN and syncs
rpc_area to the device before returning *flush_mmu =3D true.  On multi-core
sessions sharing fw->mmu, or if firmware resumes before the caller
invalidates the TLB, cached VPU TLB entries can still access pages already
returned to the kernel page allocator.

The sequence needs to update PTEs, flush the VPU hardware MMU TLB, and only
afterwards DMA-unmap and free the removed pages and publish
MVE_RPC_STATE_RETURN.

[ ... ]

> +		/*
> +		 * Make sure the whole RPC message body has been written before
> +		 * the RPC message area is returned to the firmware.
> +		 */
> +		dma_wmb();
> +		WRITE_ONCE(rpc_area->state, MVE_RPC_STATE_RETURN);

[Severity: Medium]
Should this barrier be dma_mb() instead of dma_wmb()?

rpc_area is a bidirectional shared buffer: mali_vpu_fw_handle_rpc() reads t=
he
request fields before unconditionally releasing ownership with
WRITE_ONCE(rpc_area->state, MVE_RPC_STATE_RETURN).  On weakly ordered
coherent ARM64 systems, dma_wmb() (dmb oshst) only orders stores and does n=
ot
prevent prior loads from rpc_area->params from being reordered past the sta=
te
store, unlike mali_vpu_fw_read_msg() which uses dma_mb().

> +
> +		dma_sync_single_for_device(fw->dev, fw->rpc.dma,
> +					   sizeof(*rpc_area), DMA_TO_DEVICE);
> +
> +		/* Log RPC response. */
> +		mali_vpu_fw_dbg_rpc(fw, "host->fw", rpc_area);

[Severity: Low]
Does calling mali_vpu_fw_dbg_rpc() after dma_sync_single_for_device() viola=
te
streaming DMA buffer ownership?

mali_vpu_fw_dbg_rpc() reads rpc_area->state, rpc_area->call_id, and
rpc_area->size from the CPU after ownership has been handed back to the
device.  When dev_dbg() is enabled on non-coherent systems, those loads can
pull device-owned cache lines back into the CPU cache; logging before
dma_sync_single_for_device() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D14
