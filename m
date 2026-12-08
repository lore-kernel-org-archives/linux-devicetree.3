Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740873;
	b=dqUBmqYpnFJ+keu5u74t6nZ7+ppwodpK6IfnrjP7Kbu/25uouCAHGXyidiOPBuDsSz3O
	 xvQ1G8lT33dD0y2mNSsnOjBFase27az/ubbPlskKKpxUlAp9FZoxA2TEzdOg+geeyiGJB
	 YTkmAQeHcEWOVuCGorkcvTowyNzeX5WsNRDdEvI7Ko9jcTRPoUAF99H+GRqOXo0az8KRl
	 +7AaqHtRRTxEf7yPvd+NtdQ4CYKaNPZ9IJVfG7N7Xml57p64to66jTQTZmZ087ph4laP+
	 pQBGqm+WMj95sYFL6fA3RR80Y3yggpGu3OusdKrYDMHH+psj7tZvHPPuxvV8wNKHPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740873;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D3U0QhriQU0cU98wFbm1ASaewbry3ts47U32lFh/In4=;
	b=d4N11bCkC67v+5blmR5MVSntaXgza7pNM17+GkbCXwbPGPjQ4mjKBkiIs81YsT+wAIDr
	 YoPJcLqjIuOAV+LONXAnloLQdcWnacRCxka/6vMM08eytPq0xgWDUKXDfxxBImP4t3BpO
	 Asvq8ss/ziSqUGKTtYnr5eI9vHELZNF5KfI0++l6M4on5vQEQHbXouNcxHdh4xOPRD+/z
	 80TtrIKuNklnxbnSgZhywPrQ+BPHKtfIC4cuQ9tB7nQtfTWnNCaBxw7cOmsdc3nczLix/
	 lHVR7Iu5HmbT+uAmZX8cTPEQ0Hf/2Mdd+U9vrIK1l1rinPxIBbFVhZ8zg3JVMtenZzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Cx/MVVZb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D325606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx/MVVZb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E63A61F0092B;
	Tue,  8 Dec 2026 14:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740873;
	bh=D3U0QhriQU0cU98wFbm1ASaewbry3ts47U32lFh/In4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cx/MVVZb++SXani9Ei6l8HAgDUyoRR6OadqOvaCzhwntbmLYE6YpOMSgApaQV3zRM
	 U+rpGI+VwR/Dcvltm8bJkvDDt7bqCaj4IC04kp1CN23DUsFMPePSGIYY2embXsdYzb
	 4CwC/xdl1qcNHIf0ZcF1GoCM0N18tGgDhl71ExJRVxIrjHLT4GKESm/Qkys5/nCiNL
	 AwqbDjchlPk+Si1Qh/27ZOD64i55dOz3z3+p0PQF6vtS5tZLc1uQfjh0ASD05VC0HV
	 KDi2A4ik8ci3BYXYFgh7oruZNhrJs/eekR9iKMd/m+yp0ioRMsjPa7F5QfTH+ANQFY
	 9ykazV4bpolpw==
Message-ID: <sashiko-outbox-256772@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm8250: make the ADSP remote heap
 no-map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
References: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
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
Date: Tue, 08 Dec 2026 14:41:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: sm8250: no-map remote heap breaks DT ABI
  and binding
- [Low] arm64: dts: qcom: sm8250: Fixes tag cites 531ce288b6dd instead
  of 9e47ad9c562e
--

commit 49c1e3fb01f040ed9dc73a736087d25c49a041ae
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

> arm64: dts: qcom: sm8250: make the ADSP remote heap no-map
>
> The ADSP FastRPC remote heap is described as a reusable shared-dma-pool,
> but fastrpc_rpmsg_probe() hands the whole region to the DSP VMs
> (qcom,vmids =3D LPASS, ADSP_HEAP) with qcom_scm_assign_mem() right at
> probe, without allocating it from the pool first. The CMA pages stay
> available to the page allocator for movable allocations after the
> hypervisor has already revoked HLOS access to them.
>
> Once memory pressure makes the allocator dip into the pool, the first
> CPU access to such a page (e.g. folio_zero_user() on an anonymous
> fault) stalls the core for good: it stops taking interrupts, including
> pseudo-NMI, and the other cores pile up behind it (RCU stalls, "SMP:
> failed to stop secondary CPUs"). Nothing reaches pstore.
>
> On a Xiaomi Pad 6 (sm8250) this reproduced in 1-3 minutes with a few
> browser windows open. Bisecting by disabling DT nodes: all DSPs off ->
> stable; ADSP only -> hangs; ADSP with its fastrpc node disabled ->
> stable. With this change the same load ran for 2+ hours, including a
> stress-ng vm/mmap/madvise/fault/futex run at load ~55 with CmaFree
> down to ~2 MiB, without a single hang.
>
> Make the region no-map so it is carved out of the linear map and never
> reaches the page allocator.
>
> Fixes: 531ce288b6dd ("arm64: dts: qcom: sm8250: Add memory-region for aud=
io PD")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

[Severity: Low]
Should the Fixes tag cite 9e47ad9c562e ("misc: fastrpc: Allocate entire
reserved memory for Audio PD in probe") instead of 531ce288b6dd ("arm64:
dts: qcom: sm8250: Add memory-region for audio PD")?

When the memory-region was added, fastrpc attached the shared-dma-pool via
of_reserved_mem_device_init_by_idx() and allocated CMA pages via
dma_alloc_coherent() before calling qcom_scm_assign_mem().  Revoking HLOS
access to the whole region at probe came later in the fastrpc commit.

Citing the earlier DTS commit with Cc: stable@vger.kernel.org risks
backporting this change to stable kernels without the driver change, where
dropping shared-dma-pool breaks reserved-pool allocation for Audio PD.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/q=
com/sm8250.dtsi
> index f975c2183269a..9b4180377c706 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
> @@ -865,9 +865,8 @@ cdsp_secure_heap: memory@8bf00000 {
>  		};
> =20
>  		adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap {
> -			compatible =3D "shared-dma-pool";
>  			alloc-ranges =3D <0x0 0x80000000 0x0 0x80000000>;
> -			reusable;
> +			no-map;
>  			alignment =3D <0x0 0x400000>;
>  			size =3D <0x0 0x800000>;
>  		};

[Severity: Medium]
Does dropping compatible =3D "shared-dma-pool" and reusable break DT
backwards compatibility with kernels predating 9e47ad9c562e ("misc:
fastrpc: Allocate entire reserved memory for Audio PD in probe")?

On older kernels, of_reserved_mem_device_init_by_idx() returns -EINVAL
when rmem->ops is NULL.  That wastes the 8 MiB no-map carveout while
fastrpc_remote_heap_alloc() falls back to default DMA memory without
honoring alloc-ranges or the 4 MiB alignment.

This also contradicts the binding in
Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml, which defines
memory-region as a remote heap CMA pool, and leaves existing deployed
SM8250 DTBs broken on newer kernels.

Fixing drivers/misc/fastrpc.c to allocate reusable CMA regions before
calling qcom_scm_assign_mem(), or rejecting reusable regions alongside a
binding update, would avoid breaking the DT ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6b18147a.0b417f4e.2=
cb6bc.e17f@mx.google.com?part=3D1
