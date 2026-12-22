Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947925;
	b=SAwQ5yfCiptFn25ixU7yjVOzFW87AGhz8s+yOue8kUsTRpwOQi5OIz8Vw4KzBna6jSo9
	 6H6k4U8cd+3OCSW/ToENUPnIltDwxWcgxjWDjffzbAy9mMmwHyyd9q377a9965hSVOxJD
	 c98Evwv86TMvuYfkCacJg1L7j1Omhjp5mpGyRAxvXU6Q7vhVxQkwBavq7RA0eqd8N4nuQ
	 zccG9yJWAt9OfjyyA/7ODCAEU1SAral0v3BzgKaMbo+dx/i5GgJHTmusF5LDofsvss0oy
	 biyEsUUxb8EXePRt1yQ5UdCVMjFbqDx8+0TaVvowMvmJ6YcIiYwGuWnJUVC3SwCw0Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m19YsDlMuD6klS8aqu7U+YOjK8VgKPLW0db0ParpckI=;
	b=T1QfAV4zDYKrxB7yYEa4LWmQx/FnTVVkwLRTlBs2JRR6QorRyK2Pz9UGW/vKhQqR9KDl
	 /ZQMpykblTNVXOsSIOjeWN01m14co1TwWpARgaHpToCOBovYFoUdOidhQScjbP9lf6R4c
	 JsvjZnypVnqzHE8BABryb2unaq26PKnPtWn9SVoV/+/HgZleiyRZgKZLyLAvNP5MXgvvK
	 nx22EwDJAJ3IBHx1sM1zjTBdJIkAQtJcdWPgR497/KTkMoQf8PUyZs6iFiMtECwK97Bo4
	 wrBhK/+DQRUeyBPrqoTwtGpebtfi2usBQ0Nw7BXy3OkXTeQUt75D8MxjF+VZMl3kxpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUaomgyf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C957D606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUaomgyf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D6421F000DA;
	Tue, 22 Dec 2026 13:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797947925;
	bh=m19YsDlMuD6klS8aqu7U+YOjK8VgKPLW0db0ParpckI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SUaomgyf8tBaT5xSkvimePc/1mx6dxVXTuVa84pZSn4zUSgUHDufyAZmwzjOllueZ
	 7BY/9d5ua17Irqa7h6/+OkCOlpFSDfZDaJKq2J5bHjjL6LCVoF7r0MeamNmfYuoG9l
	 DoKfTSLDGixn3RBL5f/NqFBr+diNb7CbWk5CsDn4B3NusJV3k7wLiIMSjKipAQErPb
	 c+BQYlSDk4ZYvg5JI5/+/Up/Ex0zNAI6KyV90r6TngSSaGvC7XYEokMk3gmQjtafRI
	 NFwg6GhPmJxxmxuVK+OBV5GMzxxT7ku01oC+k9d2nEO/BclX/arlNvyjQAqXfvE1z5
	 sy3QRKyGxeLTg==
Message-ID: <sashiko-outbox-284433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 02/05] arm64: dts: rockchip: rk356x: Add the NPU and
 its IOMMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222134443.120120-3-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
 <20261222134443.120120-3-midgy971@gmail.com>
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
Date: Tue, 22 Dec 2026 13:58:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: rockchip: v1 IOMMU rk_mk_pte() truncates >4 GiB
  addresses on RK3568
- [Medium] arm64: dts: rockchip: assigning CLK_NPU clobbers PVTPLL mux
  on probe
- [Low] arm64: dts: rockchip: commit message contradicts rknn_core_0
  assigned-clocks
--

commit 84490395b10989aa7d1f5398329b183b6f59dc35
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU

This commit adds the RK3568 NPU and IOMMU device tree nodes to
rk3568.dtsi and defines the NPU power domain under the PMU
power-controller in rk356x-base.dtsi.

> Besides the SCMI compute clock, assign the CRU CLK_NPU to 200 MHz so the
> NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
> default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).  CLK_NPU
> is listed BEFORE SCMI_CLK_NPU on purpose: __set_clk_rates() applies
> assigned-clock-rates in order, and CLK_NPU is a writable mux, so
> writing it after the SCMI clock could reparent it away from its
> PVTPLL parent and clobber the firmware's clock configuration.

[Severity: Low]
Does this paragraph still match the patch?  rknn_core_0 only lists
CLK_NPU in assigned-clocks and omits SCMI_CLK_NPU, and the inline
comment above assigned-clocks explains that the rocket driver sets the
SCMI clock in its runtime resume callback instead.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3568.dtsi
> index 2f42bf26fd9bf..1855952505c79 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -8,6 +8,51 @@

[ ... ]

> +	rknn_core_0: npu@fde40000 {

[ ... ]

> +		assigned-clocks =3D <&cru CLK_NPU>;
> +		assigned-clock-rates =3D <200000000>;

[Severity: Medium]
Does assigning CLK_NPU here clobber the firmware-configured PVTPLL mux
during probe?

In clk-rk3568.c, CLK_NPU is a writable mux on RK3568_CLKSEL_CON(7) bit 15
whose npu_pvtpll_out parent is unregistered.  When firmware has selected
PVTPLL, CLK_NPU starts as an orphan with rate 0, so of_clk_set_defaults()
-> clk_mux_determine_rate_flags() clears bit 15 and reparents onto
clk_npu_pre_ndft.

A later clk_set_rate() on SCMI_CLK_NPU for 200 MHz during runtime resume
does not restore bit 15 if SCMI_CLK_NPU already has a cached rate of
200 MHz, because clk_core_set_rate_nolock() returns early without
calling scmi_clk_set_rate().  The NPU then stays clocked from the CRU
divider instead of PVTPLL until a different frequency is requested.

Assigning <&cru CLK_NPU_SRC> instead would program the upstream CRU mux
and divider to 200 MHz without touching RK3568_CLKSEL_CON(7) bit 15.

[ ... ]

> +	rknn_mmu_0: iommu@fde4b000 {
> +		compatible =3D "rockchip,iommu";

[Severity: High]
Can binding rknn_mmu_0 to rockchip,iommu silently truncate physical
addresses above 4 GiB on RK3568?

rockchip,iommu selects iommu_data_ops_v1, where rk_mk_pte() masks the
physical address with RK_PTE_PAGE_ADDRESS_MASK (0xfffff000) without
checking that it fits in 32 bits.  The v1 .dma_bit_mask and .gfp_flags
only restrict the IOMMU's own page-table allocations, and neither
iommu_map_sg() nor rk_iommu_map() rejects >4 GiB target addresses.

On an 8 GiB RK3568 board, GEM shmem buffers allocated with GFP_HIGHUSER
and mapped via rocket_ioctl_create_bo() -> iommu_map_sgtable() can
reside above 4 GiB.  Any such page is silently aliased onto lower-4 GiB
physical memory (paddr & 0xfffff000) with read/write permissions,
breaking IOMMU DMA isolation and allowing DMA corruption of kernel or
other users' memory.

Later commit "arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU
compatible for the NPU MMU" keeps rockchip,iommu as a fallback, so this
remains exposed whenever the driver lacks the new compatible entry.
Using rockchip,iommu on >4 GiB RK3568 requires rejecting >32-bit
physical addresses in rk_iommu_map() for v1 ops or using dedicated
driver ops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222134443.1201=
20-1-midgy971@gmail.com?part=3D2
