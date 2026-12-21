Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846094;
	b=yI/z+hHIetC7b7dfBaPg152P+0sAtkkzamomqQmw0ELM4QPpwx+114p8+ThtvwDtVJ1J
	 QmRu/KVWbWr0dAV1Iw/xIMHE+x+MDP1620Mi5GvwHeQwqgnO+awJ+6HiTgvp45GGj7yUv
	 qUkz7K+gJATTEn9zLEedQ8Be+af4b0OLtHyY8PUsvHkPcZhZPj5lz9mtxlC2ad7zD46IH
	 9+GUGXCDZnrh13TIJTw9ca2C24nQaSnmKF1gx5TFl2kTA/IlcYGcX1xB0fBoRU8S3tGnh
	 1cP3GcovecthmMOoknMp81DhnpXUn5wcl4ZGsQHukTPmoFG8K2QAreMXcfZopH38JAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846094;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EO8HahlxhOtnoiomECPSlQf3RtTtCncx7pOYISY+VLU=;
	b=szi8Epv38H0k3aFk8ed0yWx0n1QBZnuKv+LKEK8FjZxRa8oBGIPdAzy1TqKGN5i5p1cn
	 E+R8gIvzf7jGtYl0ju1p2hGtFK8/RrfhmFKuJ8Ul5AFewphHS6UorcbN+mYmorRsqgBVv
	 c29XwGKMzTPu/PEZGLQq+f4uAGA+7roeSMQt6oapBb1A1nm5mTmM/UdcprenRYgRI21IE
	 X8pn8+98Cp/SAS5/MP9RiowDB9Izl38Qqt7+oDTbYSEIxJ5Nglqh8tRiGTHW5MZZrZ2YM
	 KWcGTIWJio3hWxmKqDz0BSK+FCK/IpYex11jT/pDm9T0AGOt3qeoVBHK/J+ivS9fFRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GegIkA8c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A57606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GegIkA8c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568DB1F000D9;
	Mon, 21 Dec 2026 09:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846093;
	bh=EO8HahlxhOtnoiomECPSlQf3RtTtCncx7pOYISY+VLU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GegIkA8cO6gE5wXPRgZNfexbueSgb23CLzXW9428WMhLllG3ttQFzNtDqikn11WXj
	 m2BXouBHAmDkRlYwMmCqno6a+CxVrLcPCvSfYEhUsjWShrhyz8QxaMfb+7R8Ut0fps
	 cWiyLOrmdhbvX1J7FDCK/p5cwk5Gf896R5IoyEAk/1GQbyiyuroIJPo4QcgA7yr7at
	 84sse9BWxqOwRXTET4mELeLDp3EmYXRx4gOg2oYx3ymc4XbG+DaxTNIeS+Iairctxz
	 gwXumNvGohSsZoKBiqZB+HsXHucfjxYlyxhLyMh7/EScf++IfYdic5v9sq3iHTMMN5
	 iP4fRuuoc83CQ==
Message-ID: <sashiko-outbox-281354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 2/6] remoteproc: core: Introduce rproc_pa_to_va
 helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaud Pouliquen" <arnaud.pouliquen@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-rproc_tee_v23-b4-v25-2-4d6ee8c549af@foss.st.com>
References: <20261221-rproc_tee_v23-b4-v25-0-4d6ee8c549af@foss.st.com>
 <20261221-rproc_tee_v23-b4-v25-2-4d6ee8c549af@foss.st.com>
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
Date: Mon, 21 Dec 2026 09:41:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] remoteproc: rproc_pa_to_va() compares phys_addr_t against
  carveout->dma
--

commit 89e2ea7c11e7915e62c89e47be27d9c716f29d9e
Author: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

remoteproc: core: Introduce rproc_pa_to_va helper

This commit adds and exports rproc_pa_to_va() to translate a remoteproc
physical address to a kernel virtual address by searching the registered
carveouts.

> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/re=
moteproc_core.c
> index 34214ad12c117..49ea577cae812 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -227,6 +227,56 @@ void *rproc_da_to_va(struct rproc *rproc, u64 da, si=
ze_t len, bool *is_iomem)
>  }
>  EXPORT_SYMBOL(rproc_da_to_va);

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
Can rproc_pa_to_va() safely compare a CPU physical address against
carveout->dma for every entry in rproc->carveouts?

While reserved-memory carveouts store a CPU physical address in
carveout->dma, dynamic carveouts and vrings from rproc_alloc_carveout()
store the dma_addr_t returned by dma_alloc_coherent().

On platforms with non-identity dma-ranges (such as stm32mp151 mlahb, where
DMA 0x00000000 maps to physical 0x38000000) or an IOMMU-backed DMA API,
carveout->dma is a bus address or IOVA.  rproc_alloc_registered_carveouts()
and rproc_add_virtio_dev() already use rproc_va_to_pa() instead of dma.

Comparing pa against carveout->dma can return NULL for a valid dynamic
carveout or match an unrelated one whose DMA address overlaps pa, letting
callers like rproc_start() overwrite the wrong region.  Tracking a
phys_addr_t in struct rproc_mem_entry would avoid mixing address spaces.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-rproc_tee_=
v23-b4-v25-0-4d6ee8c549af@foss.st.com?part=3D2
