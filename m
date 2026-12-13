Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153904;
	b=K4+nABskyhHAZWDa4cifRTQo4T+K9tGt2By82eXROYtg7obv5a+4IpLYaU8Ld9s8dEY6
	 P4gvAfvp1sf1oAGLzbvl39s+KE5lMP4/jwxzCebixJsf2+ByIaG7UfojI7O/v3VE6a9l7
	 a/BVQB6cMVDdKqaiM7/DmVX2pO3/L4gQCa+DH9+1zwn/7EdWDathBbQPpcysf0idG/ImS
	 pwbYU/k5/Bx3d6/RGYvNhlLnfpLazMDz73dmGhjT/nxCQShYG6FCzOecXxtjBUhumBdvS
	 UfvERP9rt/6Ai1Yxqef4rEM1JcN3QA+ErqYdYnhIH6xh4PfJrGeXno6oa7cdciKs31w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8jWljqK+R4fH9qdSigkr1JnGudrQVbtPl+zGJ1xRxxs=;
	b=MHt5sl/YcbP+TF32FPri9L1jjByYxKqkQWr9bss43eS1G23nVtQIzXRTaxktt1N63PGI
	 fOzSYGEYA5SkGyGK3LXmSXG0Ze/HqCCnPfH+a09ZMmMqXjYNFspDtwqa6PGtTPBmh9pE6
	 q6Xbb7Xhfbfj9c3QVievxvdma6kYNblDWyXnPEl9s6IlFFZSZvvd76pDJjYjanuaZSmko
	 QVg6/2uV20J1ydBQm8fE2TvkpP9eDRP6LIl7ZUDABHJxrffsDlrkb1/dQFI/2endYXNKR
	 FvKNi7W9Apy0RY8GNjWiNPTJM+QYTwJEN/MvkvzcBkVKNsThpNwIGMDbF76zK/SXR5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFPhOYGw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D73606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 09:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFPhOYGw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2241E1F00936;
	Sun, 13 Dec 2026 09:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153904;
	bh=8jWljqK+R4fH9qdSigkr1JnGudrQVbtPl+zGJ1xRxxs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fFPhOYGwfaNH8BYx7cej6RTfrE5U++GSL7AETEwxzwbtStrL3i5IHShXg+43ifyht
	 4WBB8fzvF/hdocsKaiVs6+mSHRX4EjxrZdk7KW1D7MeFBcnuI4UHwy8WR/KbbCPhEY
	 npdvRukW6Vx7+uuJteWW3RCeXjImNbzvqYFhLOyC1micacnn4S1SZCn6hynMuxWzsM
	 f/ZggDQpPVeY4n2vn9Qj5PIu/tq5Xd+uwxsQNymbPgeJWIn6H7Ey+VCFEBx5ZRwJYZ
	 MMvVjtnlMB4LFr7NdcTxVDb8YHOlwzOW4W/YFcd/C5Bz7XSJRk0bkm4eIA1g1QG98A
	 OKRkbvR80dTfA==
Message-ID: <sashiko-outbox-266553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] iommu/mediatek: Add MT6983 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-iommu-v1-4-707362ad3b10@yahoo.com>
References: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com>
 <20261213-aries-iommu-v1-4-707362ad3b10@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:25:03 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] iommu/mediatek: mtk_iommu_register_vcp_apertures() uses host
  PAGE_SHIFT
- [Medium] iommu/mediatek: mt6983_mm_iova_regions overflows 32-bit
  dma_addr_t
- [Medium] iommu/mediatek: mtk_iommu_runtime_resume() omits secure bank
  4 re-init
- [Medium] iommu/mediatek: mtk_iommu_flush_iotlb_all() skips MT6983
  firmware sync
- [Medium] iommu/mediatek: mtk_iommu_hw_init() skips
  TF_PROT_TO_PROGRAM_ADDR on MT6983
- [Medium] iommu/mediatek: unreferenced smicomm_dev passed as supplier
  in VCP links
- [Medium] iommu/mediatek: unlocked pcommdev->dev.driver check races
  with SMI probe
- [Low] iommu/mediatek: mt6983_data_disp larbid_remap omits other ports
  and LARB 5
--

commit efe8ca9a0290e803385382539967c9b889417593
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

iommu/mediatek: Add MT6983 support

This commit adds support for the display and MDP IOMMUs on MediaTek MT6983,
including firmware calls for the secure bank, hypervisor-mirrored page
tables, VCP apertures, and synchronous full TLB invalidations.

> diff --git a/drivers/iommu/mtk_iommu.c b/drivers/iommu/mtk_iommu.c
> index 0e039593e5208..0b66579d9cf83 100644
> --- a/drivers/iommu/mtk_iommu.c
> +++ b/drivers/iommu/mtk_iommu.c

[ ... ]

> @@ -651,12 +705,35 @@ static int mtk_iommu_config(struct mtk_iommu_data *=
data, struct device *dev,
>  	return ret;
>  }
> =20
> +static int mtk_iommu_register_vcp_apertures(struct mtk_iommu_data *data)
> +{
> +	const struct mtk_iommu_plat_data *plat =3D data->plat_data;
> +	struct arm_smccc_res res;
> +	unsigned int i;
> +
> +	/* The four VCP ports use apertures 1 through 4. */
> +	for (i =3D 1; i < MT6983_VDEC_REGION; i++) {
> +		const struct mtk_iommu_iova_region *region =3D &plat->iova_region[i];
> +
> +		arm_smccc_smc(MTK_HYP_MMU_TYPE2_REGISTER,
> +			      region->iova_base >> PAGE_SHIFT, region->size >> PAGE_SHIFT,
> +			      MTK_HYP_MMU_MM_TABLE, 0, 0, 0, 0, &res);

[Severity: High]
Should these shifts use a fixed 12-bit (4 KiB) shift instead of PAGE_SHIFT?

The M4U hardware and MTK_HYP_MMU_TYPE2_SYNC (via MTK_IOMMU_TLB_ADDR) use a
fixed 4 KiB page granule.  On arm64 kernels built with 16 KiB or 64 KiB base
pages, shifting by PAGE_SHIFT passes PFNs and page counts that are 4x or 16x
too small to EL2, which either fails domain finalization or registers the V=
CP
apertures at addresses overlapping normal Region 0 while leaving the real V=
CP
apertures unregistered.

[ ... ]

> @@ -835,9 +920,71 @@ static size_t mtk_iommu_unmap(struct iommu_domain *d=
omain,
>  static void mtk_iommu_flush_iotlb_all(struct iommu_domain *domain)
>  {
>  	struct mtk_iommu_domain *dom =3D to_mtk_domain(domain);
> +	struct mtk_iommu_data *data;
> +	bool check_pm_status;
> +
> +	if (!dom->bank)
> +		return;
> +
> +	data =3D dom->bank->parent_data;
> +	check_pm_status =3D MTK_IOMMU_HAS_FLAG(data->plat_data, TLB_SYNC_EN);
> +	if (check_pm_status && pm_runtime_get_if_in_use(data->dev) <=3D 0)
> +		return;
> +
> +	mtk_iommu_tlb_flush_all(data);
> +	if (check_pm_status)
> +		pm_runtime_put(data->dev);
> +}

[Severity: Medium]
Does mtk_iommu_flush_iotlb_all() also need to synchronize with the MT6983
firmware?

When a group is switched to IOMMU_DOMAIN_DMA_FQ via
/sys/kernel/iommu_groups/<N>/type (iommu_group_store_type() ->
iommu_dma_init_fq()), unmaps bypass mtk_iommu_iotlb_sync() and rely solely =
on
fq_flush_iotlb() -> flush_iotlb_all() before freeing queued IOVAs and backi=
ng
pages.  Without a firmware sync here, EL2 mirrored page tables retain stale
translations to freed pages (DMA use-after-free), and VCP IOVAs are never
unshared via MTK_HYP_MMU_UNSHARE_IOVA before reuse.

[ ... ]

> @@ -885,6 +1041,15 @@ static struct iommu_device *mtk_iommu_probe_device(=
struct device *dev)
>  	if (!MTK_IOMMU_IS_TYPE(data->plat_data, MTK_IOMMU_TYPE_MM))
>  		return &data->iommu;
> =20
> +	if (mtk_iommu_is_mt6983_vcp_port(data->plat_data, fwspec->ids[0])) {
> +		if (fwspec->num_ids !=3D 1)
> +			return ERR_PTR(-EINVAL);
> +
> +		link =3D device_link_add(dev, data->smicomm_dev,
> +				       DL_FLAG_PM_RUNTIME | DL_FLAG_STATELESS);
> +		return link ? &data->iommu : ERR_PTR(-ENODEV);
> +	}

[Severity: Medium]
Can data->smicomm_dev be a dangling pointer here and in
mtk_iommu_release_device()?

mtk_iommu_mm_dts_parse() drops its only reference to pcommdev with
platform_device_put() right after adding the stateless link.  If the SMI
common platform device is later deleted, device_links_purge() removes that
link and frees it, leaving data->smicomm_dev dangling and causing a
use-after-free when device_link_add() or device_link_remove() dereferences
it.  Keeping the reference on data->smicomm_dev until mtk_iommu_remove() (as
is done for larb_imu[].dev) would avoid this.

[ ... ]

> @@ -1090,7 +1262,10 @@ static int mtk_iommu_hw_init(const struct mtk_iomm=
u_data *data, unsigned int ban
>  			 F_MMU_TF_PROT_TO_PROGRAM_ADDR_MT8173;
>  	} else {
>  		regval =3D readl_relaxed(bank0->base + REG_MMU_CTRL_REG);
> -		regval |=3D F_MMU_TF_PROT_TO_PROGRAM_ADDR;
> +		if (MTK_IOMMU_HAS_FLAG(data->plat_data, TLB_SYNC_EN))
> +			regval |=3D F_MMU_SYNC_INVLDT_EN;
> +		else
> +			regval |=3D F_MMU_TF_PROT_TO_PROGRAM_ADDR;
>  	}
>  	writel_relaxed(regval, bank0->base + REG_MMU_CTRL_REG);

[Severity: Medium]
Should F_MMU_TF_PROT_TO_PROGRAM_ADDR still be set when TLB_SYNC_EN is
enabled?

F_MMU_SYNC_INVLDT_EN (BIT(3)) and F_MMU_TF_PROT_TO_PROGRAM_ADDR (2 << 4) are
disjoint bitfields, and MT6983 still allocates data->protect_base and
programs REG_MMU_IVRP_PADDR.  Putting F_MMU_TF_PROT_TO_PROGRAM_ADDR in the
else branch leaves fault redirection unconfigured on MT6983 if the reset or
bootloader state of REG_MMU_CTRL_REG does not already select mode 2.

[ ... ]

> @@ -1152,6 +1327,21 @@ static int mtk_iommu_hw_init(const struct mtk_iomm=
u_data *data, unsigned int ban
>  			 upper_32_bits(data->protect_base);
>  	writel_relaxed(regval, bankx->base + REG_MMU_IVRP_PADDR);
> =20
> +	if (mtk_iommu_is_mt6983(data->plat_data)) {
> +		struct arm_smccc_res res;
> +		unsigned long cmd =3D MTK_IOMMU_ATF_INIT_BANK4;
> +
> +		if (data->plat_data->m4u_plat =3D=3D M4U_MT6983_MDP)
> +			cmd |=3D MTK_IOMMU_ATF_MDP_ID;
> +
> +		/* The VCP bootloader uses the firmware-managed multimedia bank. */
> +		arm_smccc_smc(MTK_SIP_KERNEL_IOMMU_CONTROL, cmd,
> +			      0, 0, 0, 0, 0, 0, &res);
> +		if (res.a0)
> +			return dev_err_probe(data->dev, -EIO,
> +					     "initializing secure bank: %#lx\n", res.a0);
> +	}

[Severity: Medium]
Does secure bank 4 need to be re-initialized in mtk_iommu_runtime_resume()?

mtk_iommu_hw_init() runs only once on first attach, after which
mtk_iommu_attach_device() immediately drops its runtime PM reference.  Once
the IOMMU runtime-suspends or system-suspends and powers down,
mtk_iommu_runtime_resume() restores only bank 0 registers, so volatile bank=
 4
state set up by MTK_IOMMU_ATF_INIT_BANK4 would be lost and break VCP firmwa=
re
loading.

[ ... ]

> @@ -1270,6 +1465,11 @@ static int mtk_iommu_mm_dts_parse(struct device *d=
ev, struct component_match **m
>  		ret =3D -ENODEV;
>  		goto err_larbdev_put;
>  	}
> +	if (data->plat_data->m4u_plat =3D=3D M4U_MT6983_MDP && !pcommdev->dev.d=
river) {
> +		platform_device_put(pcommdev);
> +		ret =3D -EPROBE_DEFER;
> +		goto err_larbdev_put;
> +	}

[Severity: Medium]
Can this unlocked !pcommdev->dev.driver check race with
mtk_smi_common_probe()?

really_probe() assigns dev->driver before calling mtk_smi_common_probe(), a=
nd
mtk_smi_common_probe() enables runtime PM before calling
platform_set_drvdata():

CPU0                                  CPU1
really_probe(pcommdev)
  device_set_driver(dev, drv)
  mtk_smi_common_probe()
                                      mtk_iommu_mm_dts_parse()
                                        pcommdev->dev.driver !=3D NULL
                                        device_link_add(smicomm_dev, ...)
                                        iommu_device_register()
    pm_runtime_enable(dev)
                                      pm_runtime_resume_and_get(vcp_dev)
                                        mtk_smi_common_resume()
                                          common->plat->init  <-- NULL deref
    platform_set_drvdata(pdev, ...)

If mtk_smi_common_probe() instead defers or fails after CPU1's check, runti=
me
PM stays disabled on smicomm_dev and rpm_get_suppliers() ignores -EACCES,
leaving smicomm_dev and the MDP IOMMU unpowered.  Checking
device_is_bound(&pcommdev->dev) under device_lock(&pcommdev->dev) would
prevent observing a half-probed or deferring SMI common device.

[ ... ]

> @@ -1856,6 +2068,51 @@ static const unsigned int mt8195_larb_region_msk[M=
T8192_MULTI_REGION_NR_MAX][MTK
>  	[5] =3D {[18] =3D BIT(2) | BIT(3)},       /* Only larb18 port2/3 */
>  };
> =20
> +static const struct mtk_iommu_iova_region mt6983_mm_iova_regions[] =3D {
> +	{ .iova_base =3D 0, .size =3D MTK_IOMMU_IOVA_SZ_4G },
> +	{ .iova_base =3D 0x110000000ULL, .size =3D SZ_512M },
> +	{ .iova_base =3D 0x130000000ULL, .size =3D SZ_512M },
> +	{ .iova_base =3D 0x150000000ULL, .size =3D SZ_256M },
> +	{ .iova_base =3D 0x160000000ULL, .size =3D SZ_256M },
> +	[MT6983_VDEC_REGION] =3D { .iova_base =3D 0x20000000, .size =3D 0x12c00=
000 },
> +};

[Severity: Medium]
Does mt6983_mm_iova_regions overflow 32-bit dma_addr_t when
CONFIG_ARCH_DMA_ADDR_T_64BIT is disabled?

MTK_IOMMU depends on ARCH_MEDIATEK || COMPILE_TEST without requiring 64-bit
dma_addr_t, and struct mtk_iommu_iova_region stores iova_base as dma_addr_t.
On 32-bit builds without LPAE, the four 0x1*0000000ULL entries fail to build
with -Woverflow under CONFIG_WERROR=3Dy and otherwise truncate bit 32 so th=
ey
overlap region 0 and MT6983_VDEC_REGION.  Unlike mt8192_multi_dom, MT6983
indexes regions 1..5 directly, so either iova_base needs to be widened to u=
64
or the >4 GiB entries and their indexing need a CONFIG_ARCH_DMA_ADDR_T_64BIT
guard.

> +static const struct mtk_iommu_plat_data mt6983_data_disp =3D {
> +	.m4u_plat	=3D M4U_MT6983,
> +	.flags		=3D HAS_BCLK | HAS_SUB_COMM_3BITS | OUT_ORDER_WR_EN |
> +			  IOVA_34_EN | MTK_IOMMU_TYPE_MM | HAS_HYP_MMU_TYPE2 |
> +			  TLB_SYNC_EN | SHARE_PGTABLE,
> +	.hw_list	=3D &m4ulist,
> +	.inv_sel_reg	=3D REG_MMU_INV_SEL_GEN2,
> +	.banks_num	=3D 1,
> +	.banks_enable	=3D { true },
> +	.iova_region	=3D mt6983_mm_iova_regions,
> +	.iova_region_nr	=3D ARRAY_SIZE(mt6983_mm_iova_regions),
> +	.larbid_remap	=3D { [6] =3D { 13, 25, 27, 29 } },
> +};

[Severity: Low]
Is mt6983_data_disp.larbid_remap missing the other display SMI common ports?

mtk_smi_common_mt6983_disp in drivers/memory/mtk-smi.c enables ports 1, 2, =
3,
and 5, and mtk_iommu_get_iova_region_id() handles LARB 5, yet only slot 6 is
populated here (and LARB 5 is absent from both MT6983 remap tables).
Translation faults on the unpopulated ports will be misreported as larb=3D0=
 in
mtk_iommu_isr().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-iomm=
u-v1-0-707362ad3b10@yahoo.com?part=3D4
