Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270454;
	b=eoYrgs8pYe2PWiLubPJcYH954s65NB3/v5YX8jSWxWqrj+a4PLFmmeFx4+BKOwXmA64f
	 PRYzJYPIDpO0lmB8ExZJqRHVkbXMz/GLcrNOd5StMu9bbkO09CG3HMokyXgJfYjhRHwJ1
	 RrE1cQmAk49lCIwleZ+EvOOIiBimgQi8i9GFPLz3BU/rxahJLh5ntgbtvTt7LPPZ8TcuG
	 PFwKcpwupejqBQr9QYLQr4QihfDHQA6X3DgNwk+1qxc0xK3XgV1QBWEYNwRwlvZ/wvSEA
	 03E1ByPxJ8OZU/KBWZqfUywaZm5PaKvGXL6QecOZSl0nPeTnaPxq6MANOW3WnmyxGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qiCJnlfWTY9XFdKRG5iEfk6wSr3JEIN9mqQ1gtCDOu4=;
	b=cH8DtZZdDMXhknAdBL5xJ7zs2QaHBpZoD1JYa+jXBm+mhVQOJ+rk1mtp6mWwneBCv9ue
	 LPrutZTXlJU/Zl2yjkWs6LI3gmIprIFKkMOXFSGOS1SXOeLnCNSnWOOleGSmKUiq9EfUE
	 /CRiCVeOLumnlhuOas9DlzCl7wVKc68ONJcG860YJEx5eCzplFPXi0+VSIHF0Gk5yecBK
	 pDDOQnfm39q3qm+g0CRFkM7rZsg3J67uAB2ncuKZRiPBStvhifdhnAuNnfhhdvxci4oTn
	 TX/ytp3ZTVReq72TQGb0/HayJ072r4bHxWkchVcyCg80bySpnD67dPXFC8fub99oJGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxpN8d1r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4169606A324
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxpN8d1r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 910291F00936;
	Mon, 14 Dec 2026 17:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270453;
	bh=qiCJnlfWTY9XFdKRG5iEfk6wSr3JEIN9mqQ1gtCDOu4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FxpN8d1rq/bmbVdX7JiKybgy+B7DkiL1F63NlZpR6IFxOY9lIFAMvNYg8oqLFA/iN
	 9QMxMrOeKWA8waTEynADEnIuDY8C+zGV0lrJNHvMukteyerQpJGsZl/JqdWvE5jO5c
	 l7JRE2bvCPUQGFJuXeFLZyX2nK7Kqo0eCw7GrC1ivfzNyOjk7EmwbDuZfrmVZ4KgMF
	 JcjPrEKLlyR2jMoeH7k7sUZKcAciDMCI2voXvlgfvD5Ky1M5yceNwKspsyYqCgxO7d
	 31k03iB0R1dr8EO4TsyB63Ww7xyV5cSCad9Au5Fytv6OXfOnunhtzjQE4blLnV06rn
	 OfdEl7b4HyHUg==
Message-ID: <sashiko-outbox-269191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: msm8937: add interconnect nodes and
 wire MDP5 bandwidth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-msm8937-interconnect-v1-1-dddef293b601@proton.me>
References: <20261214-msm8937-interconnect-v1-1-dddef293b601@proton.me>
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
Date: Mon, 14 Dec 2026 17:47:33 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: msm8937: incomplete icc wiring drops bus
  clocks at boot
- [Medium] arm64: dts: qcom: msm8937: interconnect nodes use deprecated
  1-cell ABI
- [Medium] arm64: dts: qcom: msm8937: mdp0-mem on mdp hides path from
  msm_mdss_enable()
- [Low] arm64: dts: qcom: msm8937: NoC reg sizes mismatch driver
  max_register
--

commit 253bdc6449df31c1f3c8c28491f9d18050604e50
Author: Devon Openheim <devopenm@proton.me>

arm64: dts: qcom: msm8937: add interconnect nodes and wire MDP5 bandwidth

This commit adds the BIMC, PCNOC, SNOC, and SNOC-MM interconnect
provider nodes to msm8937.dtsi and wires the mdp0-mem interconnect path
on the MDP5 display controller node.

> diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/=
qcom/msm8937.dtsi
> index 7de6447de48fe..7d8339d4a30a3 100644
> --- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi

[ ... ]

> @@ -659,6 +660,12 @@ rng@e3000 {
>  			clock-names =3D "core";
>  		};
> =20
> +		bimc: interconnect@400000 {
> +			compatible =3D "qcom,msm8937-bimc";
> +			reg =3D <0x00400000 0x62000>;

[Severity: Low]
Should these NoC register windows match the max_register values in
drivers/interconnect/qcom/msm8937.c?

The driver defines max_register as 0x5a000 for bimc, 0x13080 for pcnoc,
and 0x16080 for snoc, so bimc over-maps 32 KB past 0x5a000 while pcnoc
and snoc round up to 0x14000 and 0x17000.  Sibling DTSIs such as
msm8953.dtsi use the driver's max_register sizes directly.

> +			#interconnect-cells =3D <1>;
> +		};

[Severity: Medium]
Can bimc, pcnoc, snoc, and snoc_mm start with #interconnect-cells =3D <2>
instead of the deprecated 1-cell format?

Documentation/devicetree/bindings/interconnect/qcom,rpm-common.yaml
deprecates #interconnect-cells =3D <1> in favor of 2 cells.  With 1-cell
specifiers, qcom_icc_xlate_extended() leaves ndata->tag at 0 and
qcom_icc_bw_aggregate() defaults every vote to RPM_ALWAYS_TAG.

That prevents consumers from passing RPM_ACTIVE_TAG so buses can scale
down in RPM sleep state, and locks in a deprecated DT ABI that cannot be
changed later without breaking DTB compatibility.

[ ... ]

> @@ -700,6 +707,23 @@ restart@4ab000 {
>  			reg =3D <0x004ab000 0x4>;
>  		};
> =20
> +		pcnoc: interconnect@500000 {
> +			compatible =3D "qcom,msm8937-pcnoc";
> +			reg =3D <0x00500000 0x14000>;
> +			#interconnect-cells =3D <1>;
> +		};
> +
> +		snoc: interconnect@580000 {
> +			compatible =3D "qcom,msm8937-snoc";
> +			reg =3D <0x00580000 0x17000>;
> +			#interconnect-cells =3D <1>;
> +
> +			snoc_mm: interconnect-snoc {
> +				compatible =3D "qcom,msm8937-snoc-mm";
> +				#interconnect-cells =3D <1>;
> +			};
> +		};

[Severity: High]
Will enabling bimc, pcnoc, snoc, and snoc_mm without wiring active
consumers drop the bus clocks at boot?

Before this patch, rpm_smd_clk_probe() kept all four fabrics clocked via
clk_smd_rpm_handoff().  Now msm8937_noc_driver registers
.sync_state =3D icc_sync_state, and bimc, snoc, and snoc_mm all have
keep_alive =3D false.

Because mdp sits under disabled mdss and CPUs, eMMC/SD, GPU, USB, WCNSS,
and simple-framebuffer have no interconnect properties, icc_sync_state()
fires at late_initcall on msm8937-xiaomi-land.dts and commits 0 kHz RPM
votes for BIMC, SNOC, and SNOC-MM (and 19.2 MHz for PCNOC).

That drops bus clocks out from under active simple-framebuffer scanout
and collapses DDR and bus bandwidth for the unwired system masters.

[ ... ]

> @@ -1074,6 +1098,9 @@ mdp: display-controller@1a01000 {
> =20
>  				iommus =3D <&apps_iommu 0x15>;
> =20
> +				interconnects =3D <&snoc_mm MAS_MDP &bimc SLV_EBI>;
> +				interconnect-names =3D "mdp0-mem";

[Severity: Medium]
Does putting mdp0-mem on the child mdp node instead of the parent mdss
node (and omitting cpu-cfg) hide both paths from msm_mdss_enable()?

msm_mdss_parse_data_bus_icc_path() only looks up mdp0-mem and cpu-cfg on
the mdss node, so msm_mdss->num_mdp_paths stays 0 and reg_bus_path stays
NULL.  msm_mdss_enable() then enables GCC_MDSS_AXI_CLK and
GCC_MDSS_AHB_CLK without voting MIN_IB_BW or reg_bus_bw first.

On DPU1 runtime resume after dpu_runtime_suspend() drops mdp0-mem to 0,
this can cause AXI clock unhalt failures or bus hangs on register access.
Moving mdp0-mem and cpu-cfg onto the parent mdss node serves msm_mdss,
mdp5, and dpu1 because msm_icc_get() falls back to dev->parent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-msm8937-in=
terconnect-v1-1-dddef293b601@proton.me?part=3D1
