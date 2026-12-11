Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011926;
	b=s69AARRLkck0r1WbEDgfzBpbkpeCJcElqlbEOriwXio3LR+kpHC3+T9IOSAybpBTo5ki
	 NEbb8lZcG2ACq35zIJR1HY6JUVzJwpWN0c+CZ/m0Z60Lm3fhXBTdujs7dMV5YeJCLsuMh
	 aEEocS81SsyRV8AOvjUC4kZPkPr9TFXAmj3rsgFTXIvnhq3Y8clxhCh5y0lE9ZL364tXh
	 JSFZ4HCgAH+SV4zw6dI0WYeW6pigUs/WqOusctR2Tj1ccPkblQiVh074tOINIFp1EcI11
	 oNmrR6EFs9v0oWroJtfzO7M73tCJkdsKvU59iOHquBE7EJJzT6J0+uwz2ogifDYD+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dvPvftac+YocATlpJwA8KIO5MGqp4+8vZX6GJfyfyYI=;
	b=hLDtJOV4ofKMMuulbRIBFqtqX4P9HqkYmd+ioiLi//3yfVt9DGKgI7Pau3hGSkV+qPmF
	 gCj4XwOmDzt+i95M8IK2zv9IzZOs33V3ohSYHFNHgsuuT1Q2MPbf11/dOPPZ+448FGBwR
	 jzl6xHHLNKknVoKdbKyQRPnygQI4d4bLSdFKkb6DsV0DuDfmsM/fCu9U2H7kKlypWdwDb
	 mtVo/ca3Yq3uxwX4WAeua2cyYwG+ZLHfQoiep2KXt8trdlwflBFON1kUQ0Eyj4GuGEZc6
	 l8uHvDA03BsihAJZ75RYGtPo3Pa8Mb5J2NFjPsiQfIO2ap18OM2wRe6nj19NH7uwOfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWRml0j4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BCA606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 17:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWRml0j4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CD71F01563;
	Fri, 11 Dec 2026 17:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011926;
	bh=dvPvftac+YocATlpJwA8KIO5MGqp4+8vZX6GJfyfyYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nWRml0j44giFt92FJN9n9MsfOnjDTLSf31PcLm4GksiYy1kFJvQ0aw4NB6egUTN8z
	 GTD012/vIHaTRMUfEwPoNQ1X+k+qtyz3vaGJWbj1n6f+7l/TDd0X0Blp3o4xvwpUUg
	 z5urBd4Kgf0cRHLjv4Q1zTitcG7zEUfiC4SQFCnFB/hx+kF1ry07dGfIt1iZX4xgNo
	 B3Pfzw2JRIBN0g8lWmNHnFF6GrNy6DE6npyAIvQQUrUzlQauI0kOamDwXb1iw27Q3K
	 XE+9rqyPUM6mQk6fcwx0FUfn5bhcIhj07jPbpHOnVjs8vWkJ42LOPxUTKUNsvMicpn
	 6IGP2mMXKvdvQ==
Message-ID: <sashiko-outbox-264194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/9] dma-mapping: Introduce lendable-dma-pool
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-mm@kvack.org, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org
In-Reply-To: <20261210175209.224169-6-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-6-vdonnefort@google.com>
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
Date: Fri, 11 Dec 2026 17:58:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dma-mapping: lendable-dma-pool bypassed in
  dma_alloc_contiguous()
--

commit 56ced20f64b32bde77c0cbf7dc8c4a91026fb2a9
Author: Vincent Donnefort <vdonnefort@google.com>

dma-mapping: Introduce lendable-dma-pool

This commit adds the "lendable-dma-pool" reserved-memory CMA pool, which
marks its memory range with MEMBLOCK_PTEMAP and delegates pool setup and
device attachment to rmem_cma_ops.

> diff --git a/kernel/dma/lendable.c b/kernel/dma/lendable.c
> new file mode 100644
> index 0000000000000..2e93a0b673c1b
> --- /dev/null
> +++ b/kernel/dma/lendable.c
> @@ -0,0 +1,78 @@

[ ... ]

> +static const struct reserved_mem_ops rmem_lendable_ops =3D {
> +	.node_validate	=3D rmem_lendable_validate,
> +	.node_fixup	=3D rmem_lendable_fixup,
> +	.node_init	=3D rmem_lendable_setup,
> +	.device_init	=3D rmem_lendable_device_init,
> +	.device_release	=3D rmem_lendable_device_release,
> +};
> +
> +RESERVEDMEM_OF_DECLARE(cma_lendable, "lendable-dma-pool", &rmem_lendable=
_ops);

[Severity: Medium]
Does delegating "linux,cma-default" lendable-dma-pool directly to
rmem_cma_ops cause dma_alloc_contiguous() to bypass the MEMBLOCK_PTEMAP
pool?

When configured with "linux,cma-default", rmem_cma_setup() sets
dma_contiguous_default_area while dev->cma_area stays NULL for devices
without "memory-region" (such as OP-TEE's teedev->dev).  Allocations via
dma_alloc_pages() then bypass the default pool in dma_alloc_contiguous():

kernel/dma/contiguous.c:dma_alloc_contiguous() {
	...
	if (dev->cma_area)
		return cma_alloc_aligned(dev->cma_area, size, gfp);
	if (size <=3D PAGE_SIZE)
		return NULL;

#ifdef CONFIG_DMA_NUMA_CMA
	if (nid !=3D NUMA_NO_NODE && !(gfp & (GFP_DMA | GFP_DMA32))) {
		struct cma *cma =3D dma_contiguous_numa_area[nid];
		...
	}
#endif
	if (!dma_contiguous_default_area)
		return NULL;

	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp);
}

Any single-page allocation returns NULL and falls back to normal buddy
memory outside MEMBLOCK_PTEMAP.  With CONFIG_DMA_NUMA_CMA on multi-node
systems, dma_numa_cma_reserve() also creates non-PTEMAP per-node pools
that take precedence over dma_contiguous_default_area.

When can_set_direct_map() is false on arm64, zap_direct_map() rejects
these non-PTEMAP pages with -EFAULT, breaking dynamic memory lending even
when the lendable-dma-pool has free space.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175209.2241=
69-1-vdonnefort@google.com?part=3D5
