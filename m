Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998443;
	b=x3BLNq+CjTFIB+wuiYSzMFp3A0ELIl7rY/Rs+hP0cu2VR0OIatB/3bcvfAtANe5TpZBY
	 TdH6zNW6OqOJaAbRcRdOj2J/X6jLejs4Z5lozwWUCxq2Jxa0+fb/h3/3WsNpFGhb+I4YT
	 scjjBn9Bss1tlebon1HNF/mJ1XHh2yTRfqMkTrLyo8WYAKz86LAk0HU9p1QqXjwb9op6m
	 1Dp55esAd+fFH85TJCUu5JoKxFDN4N/9lD1A8pSSUmSwAXjlgNCNME19Gv/KFAO4PywJP
	 JAVtotqXW2kPBdxsDa/gxtpwRwzmBuHB67SvYumqmpi+TWJScJfg+xFH4qzGAYVlrDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dP4WutXXisBcMlUocsUm+o2VkKhF2fwR+iHxYnltKy4=;
	b=oKGf/xLMQ+EIrdMqJOyWRwbir5pMscE800SCn8jmLeWk4MHkRUn2MPv3RtIO+rjuFnjG
	 GnvtJSREDBwt3haXjFTqQjWHy3h7xhT46nwbI/rjWguXdmGCQwnRwX2ON064a6oeOjcND
	 pRaE3HInuD6QnDKEkI2qhQKltZZ+HVMaoGaNTqzs+hqT/Pqs//WynAbRNNu1QkfNFffyG
	 3IcBwnRRO7IhOvyYOMHE1S0LE5di6He+vNilHWgxWnwWT4EeeZPtPz//70o4yGoSMzoN6
	 KcSvScO1KntM3NgC8xTlMPlVg4qOCb5yN46OTVtxDvi7+rh6Vy5mCmd5GFqC9RTRXog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgXj0fOa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F7C606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgXj0fOa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DCC61F0093B;
	Fri, 11 Dec 2026 14:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998443;
	bh=dP4WutXXisBcMlUocsUm+o2VkKhF2fwR+iHxYnltKy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QgXj0fOaddyV3Nuv9gRs44y7mcXJWOom/tp9O/HWaO8bVIxnRAmDteNMvG19RwsCo
	 uQBcbpAbJqvMPqCtQc5cAB9FpYiCYj8niwXdPKmW9clF/kBn9WQ2o0j3cn87xeM7Os
	 ohnnBmCn5EbyFbowyHec39p0fcQLlwE22NHPuEOr5VhUyLhom/t+MKyegHg9/qleJ3
	 mDkn6mS1mAb0MEgVA8/ieG7+XBhlWxm0LxGbtLRjoAE4ScaaWCEHOY5uzZ/qyfICQq
	 WS/jQld7X5b8gEr0nDS/jDOIATTetpEj8aEiUwuHvUQ2Gh+DXMuYRazhYS0z9q64+O
	 EYSdlkpnFwGcA==
Message-ID: <sashiko-outbox-263636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 2/6] remoteproc: core: Introduce rproc_pa_to_va
 helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaud Pouliquen" <arnaud.pouliquen@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-2-d447103b16aa@foss.st.com>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-2-d447103b16aa@foss.st.com>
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
Date: Fri, 11 Dec 2026 14:14:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] remoteproc: rproc_pa_to_va() compares phys_addr_t against
  carveout->dma
--

commit 5c239666c19115a2fab8fc721084dc6a5fa8aa0c
Author: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

remoteproc: core: Introduce rproc_pa_to_va helper

This commit adds and exports rproc_pa_to_va() to translate a remoteproc
physical address to a kernel virtual address by searching rproc->carveouts.

> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/re=
moteproc_core.c
> index 34214ad12c117..49ea577cae812 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -227,6 +227,56 @@ void *rproc_da_to_va(struct rproc *rproc, u64 da, si=
ze_t len, bool *is_iomem)
>  }
>  EXPORT_SYMBOL(rproc_da_to_va);
> =20
[ ... ]
> +void *rproc_pa_to_va(struct rproc *rproc, phys_addr_t pa, size_t len, bo=
ol *is_iomem)
> +{
> +	struct rproc_mem_entry *carveout;
> +	void *ptr =3D NULL;
> +	phys_addr_t offset;
> +
> +	list_for_each_entry(carveout, &rproc->carveouts, node) {
> +		/* Verify that carveout is allocated */
> +		if (!carveout->va)
> +			continue;
> +
> +		/* try next carveout if pa is too small */
> +		if (pa < carveout->dma)
> +			continue;
> +
> +		offset =3D pa - carveout->dma;

[Severity: Medium]
Is it safe to compare the CPU physical address pa against carveout->dma?

Dynamic carveouts and vrings from rproc_alloc_carveout() store the
dma_addr_t returned by dma_alloc_coherent() in mem->dma.  When
rproc->dev.parent has non-identity dma-ranges or an IOMMU-backed DMA API,
that value is a DMA bus address or IOVA rather than a CPU physical address.

Because rproc_pa_to_va() scans every allocated entry in rproc->carveouts, a
dynamic carveout whose DMA address or IOVA overlaps pa can falsely match and
cause callers such as rproc_start() to overwrite unrelated carveout or vring
memory.  A valid physical address in such a carveout can also return NULL.

Tracking the CPU physical address separately in struct rproc_mem_entry, or
skipping entries that do not hold one, would avoid conflating the two
address spaces.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-rproc_tee_=
v23-b4-v24-0-d447103b16aa@foss.st.com?part=3D2
