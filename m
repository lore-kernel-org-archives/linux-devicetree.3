Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967900;
	b=LUiAbsoZO35Y/AhgB18Spv+HONeero4qDm6W8hQy7aJWCL7T7IhH6Hp7uodKGCLuBr+b
	 mTyEXJgH+noMBQPMgSG0DtFmFJstpnkBnLw+cB9kcqXYdJG9wK6k0XOpsROnr1riQbKa9
	 dQe0od/XDIdXPFjOM4MgK2x+Ca70bC1n79FDUy6EZgC9vW2ZlyN93ubJHr4cEPKMzH7/B
	 Hlac22dRRZfHa1QjM5AWtfYes/kZJejc9Ti8Y89aw7/YsyIn5BjtrNGnjLii6x5EbaCmE
	 /4cElhD/tT1IyvMHSVgo1hc0AD+p5g7IWwBkP2wyIkamnfLB//c6pw3AGt2xA4sfoGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kbKuQ3ND0m905Vck5p9HzW4669iebP82F3/5xlAPsn0=;
	b=yxNBAtSvPqEwODqV2ek9MQsGjgS608I/R1vtsal2fAbdfc11kccfdzs0YSmvTCEKdJEx
	 6ffzPnTEVz4u15EBwaYo+S15Vz1VZ8SThfiGio4Jw0FqalzKRto9gHQKBxlzd6E3+8dCc
	 GZZ2Tk41rJiiaALQWRfC+P1nyaoBtOwKHV4HxRvmOwtmlqxCboT1fLw5NFPqAupuHmHp4
	 3y1HdenmKeegV5DU06+tw6+5F3u4kn6TR0P4nJ4iBMrAK8T2k0vT4P8K+defKvjJ4EQly
	 cchO1RUE4bUXnL1oHvq07VImlGYk9FAcnajCKwHe9Swb+8yuiYJKN70SIwCG+19wDkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBTdA2rM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCC4606A31A;
	Tue, 22 Dec 2026 19:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBTdA2rM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF61A1F000D9;
	Tue, 22 Dec 2026 19:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967900;
	bh=kbKuQ3ND0m905Vck5p9HzW4669iebP82F3/5xlAPsn0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mBTdA2rMbdIufm5PiTDY6mWqghZqw+eJE6hWyeeevsdA7F+fbTTLvIOZSfMJEBloP
	 lTt25DQJIKn8boSPgDMg03fOtWoX0uSdy9plcV0+dqd81BdlB8ZlbXLNNbBMsRBFic
	 5oJKEgxF71m7vjFLBbHUEN5+dTY3bPfMaEy1U5+9JyuoPzfRfiwXqhEK2GNyGnLxY1
	 W7lUGyK9lyFQurMYrfe6lpRY7syqMLqvoGann57j8JCaUiDRxcEfgT9ZY4uaBcgeJS
	 3ryLDxZdr6HTpkIUycQlBc3fHEt2aXVQxZtikNfh6fWFjfkpKcKfYjGrZR0BJ0MOGN
	 IW+E2lesBM5lQ==
Message-ID: <sashiko-outbox-284883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] arm64: dts: qcom: ipq8074: add APSS CPRv4 and
 OPPs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222191825.1086039-7-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
 <20261222191825.1086039-7-robimarko@gmail.com>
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
Date: Tue, 22 Dec 2026 19:31:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: ipq8074: hardcode external PMIC &s3 supply in
  SoC dtsi
--

commit 3dd2ee20168c5ca1835ab7de966706254e7b5bc3
Author: Robert Marko <robimarko@gmail.com>

arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

This commit adds the APSS CPRv4 power controller node, CPR and CPU OPP
tables, and connects the four Cortex-A53 CPUs to the APSS clock and CPR
power domain in ipq8074.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/=
qcom/ipq8074.dtsi
> index d3ac8a6e34935..e240a223b3dcf 100644
> --- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi

[ ... ]

> @@ -848,6 +946,44 @@ watchdog: watchdog@b017000 {
>  			timeout-sec =3D <30>;
>  		};
> =20
> +		apc_cpr: power-controller@b018000 {
> +			compatible =3D "qcom,ipq8074-cpr4";
> +			reg =3D <0x0b018000 0x4000>;
> +			interrupts =3D <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
> +			clocks =3D <&xo>;
> +			vdd-supply =3D <&s3>;

[Severity: Low]
Should the SoC-level ipq8074.dtsi reference &s3 directly?

The s3 label is only defined in pmp8074.dtsi under &spmi_bus, which itself
depends on ipq8074.dtsi.  Any board DTS that includes ipq8074.dtsi without
pmp8074.dtsi will fail dtc compilation with an unresolved &s3 phandle, and
a board defining its own s3 label would silently misbind the CPU supply.

Leaving apc_cpr disabled without vdd-supply in ipq8074.dtsi and wiring
vdd-supply =3D <&s3> in pmp8074.dtsi or the board DTS files (as done in
ipq8074-hk01.dts and ipq6018-mp5496.dtsi) would keep ipq8074.dtsi
self-contained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222191825.1086=
039-1-robimarko@gmail.com?part=3D6
