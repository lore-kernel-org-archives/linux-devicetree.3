Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019496;
	b=mEYbhDy2DEsW5bsugMouuefUDSJBDp9iJpI+sOXViR/gtvkyV2WerA7x255MO/bKggIz
	 k/QqEsTX3jxiXhsCSsDgvvNmwD0j+aRhAXZgxZsYfXa3QwGMoNL3FQllmRpMZHb0sSg4+
	 HOaAWPgHpCP0Nyk3dhrRiOwwLoW0Gg3Sw6m469RMbtMkGomkSQabHEnm/95Um3IiFrpHe
	 /0HUKpE1KgdEQG+xQaLXdYJh7XEH74Cn56viT+CRJ8j7nvQU7GmfZ3rXH+v948vDx1uxf
	 Im80rNJ1KDqf4R7+EHnhuzwkdSO329vK/QPf7nbiY1DWSfNCzKs6YWrYjZ7i2024P7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1gnDPFGrsDuTt3vJXvqowUj5JnTcFXKZYPXuNyhPHMw=;
	b=yqJHz+lNcgcc4HjmLCsAdXylH4E+X5JbzDQyoTVNu+i6nlLZaG+krZNefAbqGy1A+yZn
	 GDAbWs8Um18UquNzWIZ029u+/0k3S1WizKKAT0elXsVMxbXV7uqaW5odYZaFU3Olap2zm
	 qv+npoHiL50GV+GuxtQRTtsgWZUDbboUKQXYeElRjQmj+9hwuumsLxTnpQfKgtu5UxeBk
	 KRekJb9UHOq5zUOyXtDfJjNZ1mhtBEE76jPdTx44Q4EipIpS7F4nC+O3PBc9h5fLaQaT0
	 X5dt+BWS/UYVcVfub0njY2nmXgT8MpszQY5b3cmT011HJn5z3nytnm12IBV5d4HjHkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lws8lSUr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2ED606A31A;
	Wed, 23 Dec 2026 09:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lws8lSUr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C44371F000D9;
	Wed, 23 Dec 2026 09:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798019496;
	bh=1gnDPFGrsDuTt3vJXvqowUj5JnTcFXKZYPXuNyhPHMw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lws8lSUrTqu9heF6QKSUFiFzPt4ALyAnphjpaLak1BTKcWBfMQyDKiODhhXH/zzEq
	 ShOGx+nVLpJbGDaWsw/zzqlMdBGCKzQ613DEwX+cGpYJBuN53iem3Uyuu6fB9tW+v3
	 mcyI9hJKBAgyL6SeygbBBZAzKwu03GJ6pl/Qx63tIUQ1+neIzUYytISKCRw/GrLa+n
	 rTNa0Vd+e5W9SFZUEUqgCRx/sd+JovAO5GvhTvOA0Fuq7pFyWLlYIJim/pZ9sLhSBp
	 Mp7Q4L/JDXbxQ228HXulMMjvnbYZp2tayhKPsF0/Utxf4/Xv20/Ft5vD3gMKjH4tk2
	 ZN2dhwDKRJLOA==
Message-ID: <sashiko-outbox-285880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 1/3] arm64: dts: qcom: nord: Add Ethernet support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223093742.1029267-2-shengchao.guo@oss.qualcomm.com>
References: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
 <20261223093742.1029267-2-shengchao.guo@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 09:51:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: missing reset-names causes stmmac to ignore
  EMAC resets
- [Medium] arm64: dts: qcom: undocumented Nord Ethernet compatibles and
  schema mismatches
- [Low] arm64: dts: qcom: non-generic xpcs node names instead of
  ethernet-pcs
--

commit 64d976a36b442fc9ebc02b47106448a560d660ed
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

arm64: dts: qcom: nord: Add Ethernet support

This commit adds device tree nodes for both 10-Gbps Ethernet controllers
on the Qualcomm Nord SoC, including their XPCS and SerDes blocks, clocks,
resets, power domains, interconnects, SMMU streams, and DMA queues.

> diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boo=
t/dts/qcom/nord-embedded.dtsi
> index bedbdac1dbde6..429c4af3afac7 100644
> --- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> @@ -76,6 +76,50 @@ &crypto {
>  	status =3D "okay";
>  };
> =20
> +&ethernet0 {
> +	clocks =3D <&segcc SE_GCC_EMAC0_AXI_CLK>,
> +		 <&segcc SE_GCC_EMAC0_CNOC_APB_CLK>,
> +		 <&segcc SE_GCC_EMAC0_PTP_CLK>,
> +		 <&segcc SE_GCC_EMAC0_PHY_AUX_CLK>;
> +	clock-names =3D "stmmaceth",
> +		      "pclk",
> +		      "ptp_ref",
> +		      "phyaux";
> +
> +	resets =3D <&segcc SE_GCC_EMAC0_BCR>;

[Severity: Medium]
Will stmmac silently ignore the EMAC0 and EMAC1 BCR resets without a
reset-names property?

stmmac_probe_config_dt() requests the reset by name ("stmmaceth") via
devm_reset_control_get_optional(), and __fwnode_reset_control_get()
returns NULL rather than falling back to index 0 when reset-names is
absent.

This leaves plat->stmmac_rst NULL so the block resets never take effect on
ethernet0 or ethernet1.  Adding reset-names =3D "stmmaceth"; to both nodes
matches snps,dwmac.yaml.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index ed6ef7bdc4961..ccce8a02b61de 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -1877,6 +1877,290 @@ rng: rng@10c3000 {
>  			reg =3D <0x0 0x010c3000 0x0 0x1000>;
>  		};
> =20
> +		ethernet0: ethernet@1a00000 {
> +			compatible =3D "qcom,nord-ethqos";

[Severity: Medium]
Are the new compatible strings qcom,nord-ethqos, qcom,nord-dw-xpcs, and
qcom,nord-dwmac-sgmii-phy missing DT bindings and driver support?

None of these three compatibles exist in Documentation/devicetree/bindings/
or drivers/, so all six nodes fail dtbs_check and cannot bind at runtime.

Several properties also diverge from the existing schemas: ethernet0 and
ethernet1 pass 10 iommus entries and snps,tso, while qcom,ethqos.yaml caps
iommus at maxItems: 1 and snps,dwmac.yaml restricts snps,tso to an
allowlist.

Likewise, xpcs0 and xpcs1 add clock-names =3D "csr", "eee" and power-domains
in nord-embedded.dtsi while omitting reg-names; snps,dw-xpcs.yaml disallows
eee and power-domains, and xpcs_plat_init_res() fails with -EINVAL without
a "direct" or "indirect" reg-names entry.

[ ... ]

> +		xpcs0: xpcs@1a14000 {
> +			compatible =3D "qcom,nord-dw-xpcs";

[Severity: Low]
Should xpcs@1a14000 and xpcs@1a94000 use the generic node name
ethernet-pcs@<addr> instead?

Devicetree convention calls for generic node names rather than IP-specific
ones, and snps,dw-xpcs.yaml as well as existing arm64 DTS files use
ethernet-pcs@.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223093742.1029=
267-1-shengchao.guo@oss.qualcomm.com?part=3D1
