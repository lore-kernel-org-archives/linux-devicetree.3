Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287984;
	b=TsXGipL8KogqLApem8cmX93XDSwB9elt6ya1ZVtlf1QSY8bRudGL54afvje/JpnmWezp
	 FNSBCORKdyzE0umCZtr7n29ngpCxC6HWcq0P67gnVLawy+3UByIlfzeqyAQv4b6y4kH+H
	 o589cBWIyQrKIIEiuy67QfMlcf5+mvqiUlV4mmegqrRtOgUhJOTbizc0JkZtTQFqFcY8s
	 5TVYepwNlKO/kLwFMscEGRFl1nZQG8iKtJzaFNgrKae9vDD228iDQIJmj/CnF9//RyoMZ
	 xHf5/AA754UJur+oB7CQmMAdlJe6HnhWtYZZEum4yKUt5r9BwkPl4S4RLDDriK7YFpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ImCv3ieFfuKTWlkX0frMHQ9EOSkjsnP4BDlW+v+lI/E=;
	b=Py6rnM8mK2KAn665p/QVWCS3RCWHlTG+y8IlxmLot6dn2wjs4uhQZiKcODLzhD7KCJDC
	 Ik/vd5R2wL+ZXQRuiAOWuiamKIKjL3nWXO54St1sE5cn8clUiHl8RrahFxFFj3oTrt8sV
	 NEIREJYEuGZPPVkN41lqz/BdWZA+oNnRes9nf4I608xk7b38dXVIc6BFHGa0tdNf3zlMc
	 9d8p1DVDUqhvQTnC1Mml8WdRFWiFFjQXEbpV+1khEKOi/Z+Uqwy26K1NH6cBvmW0gmdIY
	 ji2oBLKpH+13h39quh8Q3xpORx38fk8avIsizh7TuUnDufiJF+84gQl/lauvnnjJL5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8ptMJmF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3223606A31F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 22:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8ptMJmF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559EA1F00936;
	Mon, 14 Dec 2026 22:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287984;
	bh=ImCv3ieFfuKTWlkX0frMHQ9EOSkjsnP4BDlW+v+lI/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D8ptMJmFwmyPMGM/iN4e2OPIKppW13UFoOjvg6wtRKfI/heFrMXVb6gTTh+GYQkeA
	 98t35G7rkcWVy9SeOSxKfOAXd0l8+8dO7I7nx2IS75ClIfeNXSBuMbjrEErxAC5oM0
	 Qhdn7vSW4W57EEx7CgrEm5pXoeeStGFkRGqIiNVRkWpv3kC54VwpLp+OkuM3ht3RpS
	 tEhv0guYT5J3DT5XvuSSXergvzSmHSh4ZSAnZgKzF9lzBEi2ARfJ32+lKrSuqi/I9g
	 8QovjNDU2qnmKkZpoCD5waWLy95ecTJXZhNNTnJk8rAemWXtbHCXeB5VoMKSEX5POW
	 UfD+biFhiI28w==
Message-ID: <sashiko-outbox-269562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] arm64: dts: qcom: hawi: add LPASS audio
 subsystem nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasad Kumpatla" <prasad.kumpatla@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214222601.1920473-2-prasad.kumpatla@oss.qualcomm.com>
References: <20261214222601.1920473-1-prasad.kumpatla@oss.qualcomm.com>
 <20261214222601.1920473-2-prasad.kumpatla@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 22:39:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] arm64: dts: qcom: hawi: swr2 wakeup IRQ bypasses PDC
  interrupt controller
- [Low] arm64: dts: qcom: hawi: use generic clock-controller name for
  lpass_va_csr
- [Low] arm64: dts: qcom: hawi: keep soc@0 LPASS nodes sorted by unit
  address
- [Low] arm64: dts: qcom: hawi: drop deprecated din/dout-ports on swr1
  and swr2
--

commit d821962a11fd29176b6d28e38843a0cdc54dabc5
Author: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

arm64: dts: qcom: hawi: add LPASS audio subsystem nodes

This commit adds the LPASS audio subsystem device tree nodes for Hawi,
including GPR (q6apm and q6prm), RX/TX/VA macro codecs, SoundWire
controllers, VA CSR clock provider, and LPI TLMM pinctrl.

> diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qco=
m/hawi.dtsi
> index 77d704fa6cf74..d70d8dc0c8a0b 100644
> --- a/arch/arm64/boot/dts/qcom/hawi.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hawi.dtsi

[ ... ]

> @@ -3850,6 +3852,316 @@ compute-cb@8 {

[ ... ]

> +		swr1: soundwire@72d0000 {

[ ... ]

> +			qcom,din-ports =3D <1>;
> +			qcom,dout-ports =3D <11>;

[Severity: Low]
Can qcom,din-ports and qcom,dout-ports be dropped from swr1 and swr2?

Both properties are marked deprecated in
Documentation/devicetree/bindings/soundwire/qcom,soundwire.yaml, and
qcom_swrm_get_port_config() already reads the port counts from
SWRM_COMP_PARAMS.

[ ... ]

> +		swr2: soundwire@7e90000 {

[Severity: Low]
Should swr2 (soundwire@7e90000) through lpass_tlmm (pinctrl@7f60000) be
placed after lpass_lpicx_noc (interconnect@7c20000)?

The other soc@0 child nodes in hawi.dtsi are sorted in ascending order by
unit address, and these four nodes currently sit before the lower-addressed
lpass_lpiaon_noc (0x7c00000) and lpass_lpicx_noc (0x7c20000) nodes.

> +			compatible =3D "qcom,soundwire-v3.1.0";
> +			reg =3D <0x0 0x7e90000 0x0 0x10000>;
> +			interrupts =3D <GIC_SPI 272 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 296 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names =3D "core", "wakeup";

[Severity: Medium]
Should the swr2 wakeup interrupt be routed through &pdc instead of directly
to &intc?

In hawi.dtsi, pdc maps pins 0..195 to GIC_SPI 256..451 via qcom,pdc-ranges,
putting GIC_SPI 296 on PDC pin 40.  During boot, pdc_setup_pin_mapping()
disables every pin in qcom,pdc-ranges, so bypassing &pdc leaves PDC pin 40
disabled.

When swr2 autosuspends in swrm_runtime_suspend(), enable_irq(ctrl->wake_irq)
would arm PDC pin 40 via qcom_pdc_gic_enable().  Without it, in-band
SoundWire wakeups cannot wake the APSS once it enters deep domain idle
(domain_ss3) and the GIC is off.

Switching to interrupts-extended with <&intc GIC_SPI 272 IRQ_TYPE_LEVEL_HIG=
H>
and <&pdc 40 IRQ_TYPE_LEVEL_HIGH> would route the wakeup IRQ through PDC.

[ ... ]

> +		lpass_va_csr: va-csr@7ee0000 {
> +			compatible =3D "qcom,hawi-lpass-va-csr";
> +			reg =3D <0x0 0x07ee0000 0x0 0xe000>;
> +			clocks =3D <&q6prmcc LPASS_HW_LPR_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
> +			clock-names =3D "lpr",
> +				      "audio";
> +			#clock-cells =3D <0>;
> +		};

[Severity: Low]
Should this node use the generic name clock-controller@7ee0000 instead of
va-csr@7ee0000?

Devicetree conventions expect generic node names for clock providers, which
also matches the example in
Documentation/devicetree/bindings/clock/qcom,hawi-lpass-va-csr.yaml and the
other clock-controller nodes in hawi.dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214222601.1920=
473-1-prasad.kumpatla@oss.qualcomm.com?part=3D1
