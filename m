Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410936;
	b=iL/C7nsP12HG6k5ibTxtP1zW8HTHt/dSw+3dw8iwZ9VRchAt34APtvWHp/rbGnOAaAUn
	 8D+Z5kkoSvw0NnSZGVXZla6hLb7gfgTbtuwwrMLRsDLhGY3JEXeKWGUR+lqRWjbSgBczW
	 ZU/Ll8mQTI0OGpDCS1/sZ18DjaAtwO2NszEqIcL/daggzmtFGSvbHMnqwwsbCbP/B5OUk
	 lONVYAWcxt/qMrVzKygTT6gmpPwEbm7eEROvooCi6QvnPrjVWWdxWSv3lgvN47AIMfR3T
	 O5BkRnXt11+JDgVa6bEixh95we8Yq3hfTKCcq557XNtCImDmQSC8dfSa5mJM+AWaMvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p1Ktxw6L1oSQLPyZ5ID4YqRrSsmHcmHUjs8Li5QeZ1M=;
	b=bvhhPBKji4foz+srsKn0Og+8xGLG2w2001W0MoiZMp1nl6AdJYiyIicl8OEIF3xSbEDR
	 NPbXxW2clncJqwHbn1T9uLYdpdoImav78uJ2MEiYC4vd5GxzT3z1lH/JoD39dxxVdGNr9
	 XqB/coVcJQ4HUbwFlx+QzBP6xXYMK7aqdetPmWI32GEPTK8wV7lzflRGLKRpScRPOST1E
	 jWVrtkATkW6BOQfYGvRcr8L28TtWALcxdNC9XIKS1h3iNorIYtYjMq/2tnKojMP20SyKB
	 q4rse6oJ0G9lX3F+nbUvvZyrV3e/16Zkxx9JipBZZL6oDGdbD9ycPW/WMQ8hxHgbSnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oebWnBV2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D181606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oebWnBV2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9A3C1F00936;
	Wed, 16 Dec 2026 08:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410936;
	bh=p1Ktxw6L1oSQLPyZ5ID4YqRrSsmHcmHUjs8Li5QeZ1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oebWnBV2CPYToGhtZo/JU4RYRjFSD0FmPnDzGn6Ps+YTx8pM8R0vEV5n4AJwWcrZ+
	 kmpUtWsruu2nxVhuzqfbO9jKh6CmHrChOK1D01KYrku1z0iZRgFjU6YuV6jk3fN2DU
	 sAEiCARwV/lR2rmArSdO0s4f+4Ok8lAGwYI7qgzrTFoevvo6Nvajqq0NYPShuDS7Gm
	 aEMvbm15bf4agq36gLW1r/VLYOtWo2gYrT4mIPVJiKwjJO6kAOYte9H7v5wb2F3fT5
	 NY6M1kwqzDH14S9igeElxI7ydRA45EXPbxj1f5Zzm4GAGD8DY3PVKOuMxkGVtZDcU/
	 k8oRXyDlDu3dw==
Message-ID: <sashiko-outbox-272566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables
 below 4 GiB
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216081143.2332759-15-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
 <20261216081143.2332759-15-midgy971@gmail.com>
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
Date: Wed, 16 Dec 2026 08:48:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommu/rockchip: rk_iommu_probe() check overrides
  RK3576/RK3588 to GFP_DMA32
- [Medium] iommu/rockchip: 40-bit dma_bit_mask in
  iommu_data_ops_v2_rk3568 for 32-bit bus
--

commit a11aabc112cfa160a284fb908e1de68c1b8b3c0b
Author: Midgy BALON <midgy971@gmail.com>

iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB

This commit adds an RK3568-specific rk_iommu_ops variant with GFP_DMA32
for page table allocations and switches to it in rk_iommu_probe() when
the IOMMU node matches "rockchip,rk3568-iommu".

> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iomm=
u.c
> index 45d78fca6758a..4e5a97bbd7d64 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c

[ ... ]

> @@ -1253,6 +1256,16 @@ static int rk_iommu_probe(struct platform_device *=
pdev)
>  	iommu->num_mmu =3D 0;
> =20
>  	iommu->rk_ops =3D of_device_get_match_data(dev);
> +
> +	/*
> +	 * RK3568: keep the page tables below 4 GiB for the 32-bit walker.
> +	 * Match on the IOMMU node's own compatible (not the machine) so
> +	 * RK3566 boards, which share the rk356x DT nodes, are covered too.
> +	 */
> +	if (iommu->rk_ops =3D=3D &iommu_data_ops_v2 &&
> +	    of_device_is_compatible(dev->of_node, "rockchip,rk3568-iommu"))
> +		iommu->rk_ops =3D &iommu_data_ops_v2_rk3568;
> +
>  	if (!iommu->rk_ops)
>  		return -ENOENT;

[Severity: Medium]
Does this override iommu_data_ops_v2 on RK3576 and RK3588 as well?

rk_iommu_dt_ids[] only maps "rockchip,rk3568-iommu" to iommu_data_ops_v2,
and RK3576/RK3588 device tree nodes list "rockchip,rk3568-iommu" as their
fallback compatible.  Since of_device_is_compatible() matches any entry in
the list, this check is always true, leaving iommu_data_ops_v2 unreachable.

As a result, RK3576 and RK3588 page tables are forced into GFP_DMA32 in
rk_iommu_domain_alloc_paging() and rk_dte_get_page_table(), regressing
commit 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available
memory for IOMMU v2") and risking ZONE_DMA32 exhaustion on >4 GiB systems.

Adding explicit "rockchip,rk3576-iommu" and "rockchip,rk3588-iommu"
entries for iommu_data_ops_v2 in rk_iommu_dt_ids[] and mapping
"rockchip,rk3568-iommu" directly to iommu_data_ops_v2_rk3568 would let
normal compatible matching handle this without the probe-time override.

> @@ -1390,6 +1403,19 @@ static struct rk_iommu_ops iommu_data_ops_v2 =3D {
>  	.gfp_flags =3D 0,
>  };
> =20
> +/*
> + * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
> + * bus, so the page tables must live below 4 GiB (GFP_DMA32).  The PTEs
> + * can still carry a 40-bit PA, so the DMA mask stays at 40 bits.
> + */
> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568 =3D {
> +	.pt_address =3D &rk_dte_pt_address_v2,
> +	.mk_dtentries =3D &rk_mk_dte_v2,
> +	.mk_ptentries =3D &rk_mk_pte_v2,
> +	.dma_bit_mask =3D DMA_BIT_MASK(40),
> +	.gfp_flags =3D GFP_DMA32,
> +};

[Severity: Medium]
Should dma_bit_mask be DMA_BIT_MASK(32) here instead of DMA_BIT_MASK(40)?

rk_iommu_probe() only passes dma_bit_mask to dma_set_mask_and_coherent()
on iommu->dev, which is used solely to DMA-map the directory and page
tables for the 32-bit page walker.  It does not constrain client DMA
masks or the 40-bit physical addresses written into PTEs by rk_mk_pte_v2().

With a 40-bit mask, dma_capable() in dma_direct_map_phys() will accept
table addresses above 4 GiB instead of failing the mapping if
CONFIG_ZONE_DMA32 is disabled or a DMA offset shifts the address,
allowing the hardware to fault on an unreachable page table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081143.2332=
759-1-midgy971@gmail.com?part=3D13
