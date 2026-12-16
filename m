Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410792;
	b=Ixy1wCUF6com8c/4Fstc2fqoKjxHRJLoult4BRatH5PDnsyHn5YGG9QkYLzqVoS1Ru0U
	 gD24gXMZXOSO+mkfo1LfNg/fli0wnd6hvTTkOWS5xAEndVHTeiu2GYoELx4kTdiXtYKWN
	 GudclHOM6BIuoDqwhz0mWgaalAy8kSeHhyBUQwzUgQlCU6RHCRVyGzcAaMRp/SXhek41+
	 nMLFtprTw3460LqLeleVG011CNlOrKx7tb0FzggUMrDfEeOgB2a7DM3o63oh/qh22ceYx
	 122XzTdabUMknwW39EIlBizaF27UMKG5ZsFJqOrUtLnVGMn0pTATidF9QIluo13XZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1wzAPfSRYCKG62Q50tI7cb0xuuYc1P10bxaKAvWqFM0=;
	b=hTEiveVVJFicw0ufaqbbVYLUN5VVd2XG4SQsbHCxa5kbDaUfpSqd6UDb8SOn5wxJA0Xo
	 6YCXOprN/dMS1NS7WiUog+x35QFFnOmNzjeaRa9R18pmI1QJWAqVraZ6w8uplY2+7n7ye
	 fttyiNABUs9DFgbMBmovGdvocCo6Qd1Q0lAr0XXvF5O7pCX9zcBsH8mUFJI7h9rqI942r
	 LRfsufpYN6/BRyvAdtDQix0FW9V5cVGILFvZ/gOuRMBSpueWJJ3peUKzvx48sIykE9Phc
	 dTxkILm16iAzKCJli1s2nBDAwzz5JMdkBlC8R7xGmQ6UregSu2WjC38X9OpYcDKSsPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUO6rjtR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E87606A32F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUO6rjtR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CB091F01566;
	Wed, 16 Dec 2026 08:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410792;
	bh=1wzAPfSRYCKG62Q50tI7cb0xuuYc1P10bxaKAvWqFM0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DUO6rjtR8LXnca4Ov2a24f/izH8hHN63GBM3xGGXkPJTGHYgiylNXQqR5H9miauLE
	 KlY1tD15rfUfgLqo9VylbK9utVxloGMSzroBNItiJoOlt7BJf1K/t23e0pPi7BZuVB
	 zB6D/WtsX7NcnLmUNvOViuWj036mTMT8jUKhZH1Sy9wMw57hWT315XyLpG4a5PAq6G
	 mVsfCduX3PPNKpvK3Qn08ipFq++wLnwSVb62WiRfbY0doK2k2C2G/Bez10Lh3qsvW7
	 7FXxv9cm29IUxOaEgLY6blD8dJMNI6aJIt00I3Q7pdu0A6keCgB9tbS2iY83kjSUfH
	 w5FD9En7jG8Iw==
Message-ID: <sashiko-outbox-272560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB
 on 32-bit NPU SoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216081143.2332759-13-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
 <20261216081143.2332759-13-midgy971@gmail.com>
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
Date: Wed, 16 Dec 2026 08:46:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/rocket: unconditional GFP_DMA32 panics or truncates DMA
  if !ZONE_DMA32
--

commit 66316cb6430b83630dba1dd12aa5fa2ff1b3b6d5
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs

This commit constrains the shmem mapping GFP mask to GFP_DMA32 in
rocket_ioctl_create_bo() when the SoC's dma_bits is at most 32, keeping
backing pages below 4 GiB before drm_gem_shmem_get_pages_sgt() faults
them in.

> diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/roc=
ket_gem.c
> index 8f802df3e0f14..5debe675523b5 100644
> --- a/drivers/accel/rocket/rocket_gem.c
> +++ b/drivers/accel/rocket/rocket_gem.c

[ ... ]

> @@ -72,6 +74,27 @@ int rocket_ioctl_create_bo(struct drm_device *dev, voi=
d *data, struct drm_file *
>  	if (IS_ERR(shmem_obj))
>  		return PTR_ERR(shmem_obj);
> =20
> +	/*
> +	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <=3D 32), the
> +	 * physical pages backing a GEM buffer must stay below 4 GiB:
> +	 * the NPU fetches them through the IOMMU and truncates addresses
> +	 * above 4 GiB.  Constrain the shmem allocation before the pages
> +	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
> +	 * soc_data cached in the DRM device (refcounted, alive while any
> +	 * fd is open) rather than the devm-allocated cores array, which is
> +	 * freed on unbind.  Note that on kernels without ZONE_DMA32 the
> +	 * GFP_DMA32 flag is dropped by the page allocator; arm64 always
> +	 * provides ZONE_DMA32, so this is safe there.
> +	 */
> +	if (to_rocket_device(dev)->soc_data->dma_bits <=3D 32) {
> +		struct address_space *mapping =3D shmem_obj->base.filp->f_mapping;
> +
> +		gfp_t mask =3D mapping_gfp_mask(mapping);
> +
> +		mask =3D (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA=
32;
> +		mapping_set_gfp_mask(mapping, mask);
> +	}

[Severity: Medium]
Can setting GFP_DMA32 unconditionally on shmem_obj->base.filp->f_mapping
panic the kernel when CONFIG_ZONE_DMA32 is disabled?

Contrary to the comment, arm64 allows disabling CONFIG_ZONE_DMA32 under
CONFIG_EXPERT, and DRM_ACCEL_ROCKET does not depend on or select it.
Without CONFIG_ZONE_DMA32, OPT_ZONE_DMA32 maps to ZONE_NORMAL, so shmem
can allocate pages >=3D 4 GiB while __GFP_DMA32 stays in mapping->gfp_mask.

On 4 KiB-page kernels, the subsequent drm_gem_shmem_get_pages_sgt() ->
drm_gem_get_pages() call then hits a BUG_ON() panic:

drivers/gpu/drm/drm_gem.c:drm_gem_get_pages() {
    ...
		BUG_ON(mapping_gfp_constraint(mapping, __GFP_DMA32) &&
				(folio_pfn(folio) >=3D 0x00100000UL));
    ...
}

On 16 KiB or 64 KiB page kernels, PFNs above 4 GiB can stay below
0x00100000UL and bypass that check, silently mapping high physical pages
that the 32-bit NPU AXI master truncates.

Depending on or selecting ZONE_DMA32 in DRM_ACCEL_ROCKET (or falling
back to GFP_DMA when CONFIG_ZONE_DMA is enabled and failing otherwise)
would avoid both outcomes and allow updating the comment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081143.2332=
759-1-midgy971@gmail.com?part=3D11
