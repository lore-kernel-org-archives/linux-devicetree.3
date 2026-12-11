Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963057;
	b=RwS+5xvahoNy2aq94SiAZlhRzm5X8+oeuF8RjBbx9GAN5piV6Llie6z+DKKbcmRqxkPm
	 uiFk0xU6mbGdzbSGYm4W/krZ++47FvjlUTDzDibnBF4GM/gA5IeLm2Ca9m4c7zZNzoSjd
	 xw+DOzv9V93a05389jlYltGulk/TIV1MvV95gy3nAvExkXdWY6HWCwjbnJ1zGLDYhsrHh
	 gx1Ikd8TO9uOXawL9ArBCgkyrBsHtimRXYgffUrgGDLtZySAb1yeHQaOJQi3icN5JwYYs
	 ZJLHk0IhdwKgqz9MnvW8AG8ByWeenFsO5htPJuMOU6t9atbvNsqh8faDoGccmpZ2exg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8JAJk0W2hkrVPb6y7JvT058j4W1Vn0w+pcb5o5gL4vY=;
	b=WsKAzcNpaDM6DYos/6LIvd92N9MyKMaSgvOFLsG+43UCUAlumS1RgJzulS3U6fcngNBU
	 BMyDiVIdsL3ieIMGNjQ9g5Y8UKQzCoEu8JoiCF0XZiiDhw/+vJuq0Y4J3MELYtMor69Oc
	 8KQci2D1KIZRhNP/rLo+XLsWG+k2UT/DH46lNh1mItkKUvy6wvSzlXS/3PFFAhoMZ5y63
	 bbU6xPz40oRSvALaKT5t3e5hYBVWusTl/DuaNarMZQCVChCSpvAgr3TQVsgCO0p4V5PKR
	 AhCJ3DX9vX4CZvAxS6Rx20F6tInJwMQX2t8rvS9JjSirwu6OpctuInauV1p6GyRblpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IpTNhq/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B96F606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpTNhq/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2D21F0092B;
	Fri, 11 Dec 2026 04:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796963056;
	bh=8JAJk0W2hkrVPb6y7JvT058j4W1Vn0w+pcb5o5gL4vY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IpTNhq/HhptBkV+esIpCceco70b9pF1n97M7kQaR3dP0jn2FTvD0CTGT3mZx5gGeC
	 6sDIfc1lN/3CSLncCNQQ8ALJtLh7BrFqpFnT5ioF12d+O2zW9f2yePPrTzp9R8/0lL
	 7lnOCxxoFVXtV/SgFM+wKA+wZRv4v87BSLj5WJ+S+eG4dtVJtIu9YRrgr7LtbrsBdH
	 HlMF/H12PPU70METsskiJ6EIh5HHnspCuD0qZACR/skA02H5cCUNZVTDykbgECzx1w
	 Db9OIYw+gPPWnuEEcvAOumYG0LwVa+PJs2iTN6wE1c+PkBJCK/hBQ/3TLgv0tJwXdP
	 PKzJ60mS3QSmQ==
Message-ID: <sashiko-outbox-262570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] arm64: dts: qcom: nord: add CoreSight debug
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211041204.948381-3-shengchao.guo@oss.qualcomm.com>
References: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
 <20261211041204.948381-3-shengchao.guo@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 04:24:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: nord: undefined aoss_qmp phandle breaks DTB
  build
- [Low] arm64: dts: qcom: nord: arm,primecell-periphid on tn@115bc000
  fails schema
--

commit 581d507a2984ec56ce76584e28d4f328a575e89c
Author: Jie Gan <jie.gan@oss.qualcomm.com>

arm64: dts: qcom: nord: add CoreSight debug nodes

This commit adds the CoreSight trace topology for the Qualcomm Nord SoC
to nord.dtsi, including CTCU, STM, TPDM/TPDA, funnels, replicators, TMC
ETR/ETF sinks, TNoC/ITNoC nodes, and subsystem CTIs.

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index fdbe290350ddd..3e54274d665e7 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[ ... ]

> @@ -1654,239 +1680,3170 @@ tlmm: pinctrl@f100000 {

[ ... ]

> +		ctcu@10001000 {
> +			compatible =3D "qcom,nord-ctcu", "qcom,sa8775p-ctcu";
> +			reg =3D <0x0 0x10001000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb";

[Severity: High]
Where is the aoss_qmp phandle defined?

All 104 newly added memory-mapped CoreSight nodes in nord.dtsi reference
clocks =3D <&aoss_qmp>, which is not defined anywhere in the Nord DTS/DTSI
files.  Both nord-ride.dtb and nord-rrd.dtb include nord.dtsi under
CONFIG_ARCH_QCOM, so dtc fails to build both targets.

Since nord.dtsi is shared between nord-embedded.dtsi and nord-gearvm.dtsi
(which uses SCMI-managed resources rather than direct hardware clock
controllers), should aoss_qmp be defined where valid or should these clock
references be scoped to the appropriate variant?

[ ... ]

> +		tn_ag: tn@115bc000 {
> +			compatible =3D "qcom,coresight-tnoc", "arm,primecell";
> +			reg =3D <0x0 0x115bc000 0x0 0x3c00>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +
> +			arm,primecell-periphid =3D <0x000f0c00>;

[Severity: Low]
Does arm,primecell-periphid here fail dtbs_check against
qcom,coresight-tnoc.yaml?

Documentation/devicetree/bindings/arm/qcom,coresight-tnoc.yaml enforces
additionalProperties: false without referencing /schemas/arm/primecell.yaml#
or listing arm,primecell-periphid, so schema validation rejects this node.

If Nord requires overriding the peripheral ID, the binding needs to
reference primecell.yaml (with unevaluatedProperties: false); otherwise
this property should be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211041204.9483=
81-1-shengchao.guo@oss.qualcomm.com?part=3D2
