Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930049;
	b=a18vt6FIzk3rwt16akpff/7rA3q3/j6umNG26KtwrDOn4xQF8zzvVUcDMICUKBMOuSfN
	 FMLaJSFuENPI1onblNROQwGNNt7bRNdN9FoTwReX0Tfvig21h/i1Eje4Pe3pqrzAl9EZf
	 bQ7ayL+6+nkb/cKJWI9LS+9gkFJQob431E/Opb77I78eTdGwXSSzn3+LAVVzAkr7uKWyJ
	 ah6g7Ku1pMkWzY332U5fZYeywOs6B9FZCEvqJ6bY2fB5DILuc46Eeier/b3oBlwmN8tS6
	 DZecRstEcgPOh5w3uJmnA/1yKIjZz0Mf7Bz6OvL2+GKVr8wXFRSpLT+cADg+maunMGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0wiYFtfZHVtOkqtuH4Amo9gbN9VQhJER0bsu4ZfDuHs=;
	b=WdzKRvg6xtjCoumnYuVdh4Ve4Og0ePK/KcDgBolJ43SqNnaWMF8FHvM89XmBvdKU0t3d
	 m3O3r83/DqUNgzJ9+VH7ylcPFUmc2JiL4zibGEI1aOCAnMPvWH3saCucEev7SKGT6Wnx4
	 ZhKJYFY/rSdT6FZ522zUXcf+HNfnlFG4sZlTz0t4VPPIHx9IvFI+Zp8T90Ltb8PA2Ized
	 f1YEJ7d7hG81O5K3BFBjCxc5uahfsD9GzbPNP0NVpLpej9vRz9++RhydWSNylSPuFWAP6
	 mKFRa6Is8BtJXWCoCADdvELJez4e6PKAE+eFgNcELcMb8+PbJCErW4cyHwE9TkmXq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKYSmJkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF32C606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKYSmJkX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 323811F0092B;
	Thu, 10 Dec 2026 19:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930049;
	bh=0wiYFtfZHVtOkqtuH4Amo9gbN9VQhJER0bsu4ZfDuHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QKYSmJkX497grZhiBjg32zQkn+NUcGWosPKJWd2HjnzDau4p776F082GdnWwuoJyv
	 UewQQq4qjmxrFEpfiYhvYps4J7RrKtdYW+hscc1C1LPxZU/iQgYjorqzY1HbRLWmyO
	 flsdFZVeO5WDcCjGu83kos+WuT46zme9aTdGf+lc2kdF7iuFak4gQhRNTn04KryjU7
	 dlmIRqfu9nw0ZrtyLCVOPyYSyZu5NaJN0nZ59SEWDkpxXEp6ArZxHc6W22bHsIYmYZ
	 YV0hmNeBm/2MO1wGxInmkZunJ4EShUnfjZ93lqCvTv0vCqcXiKWltsSA1LBui9nMQV
	 IvjvSZ0J5crTg==
Message-ID: <sashiko-outbox-261899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: qcom: eliza: Add LPASS RX and TX macro
 with SoundWire support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-eliza-mtp-audio-v1-1-6e7cea6ce035@oss.qualcomm.com>
References: <20261211-eliza-mtp-audio-v1-0-6e7cea6ce035@oss.qualcomm.com>
 <20261211-eliza-mtp-audio-v1-1-6e7cea6ce035@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 19:14:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: eliza: swr2 wakeup IRQ bypasses PDC pin 40
- [Low] arm64: dts: qcom: deprecated din/dout-ports properties on eliza
  swr1 and swr2
- [Low] arm64: dts: qcom: commit message omits swr0 change and misstates
  LPI node
--

commit aca84745fe641506e161bd93787cdbb42aee6625
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

> arm64: dts: qcom: eliza: Add LPASS RX and TX macro with SoundWire support
>
> Add SoC-level LPASS RX and TX macro with SoundWire controller and LPASS
> LPI pin controller nodes. The hardware is similar to the SM8750 platform.
>
> The SoundWire controller is kept disabled so board DTS files can
> selectively enable and configure it.
>
> Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

[Severity: Low]
Should the commit message mention the pinctrl addition to swr0 and clarify
what is being added to lpass_tlmm?

The diff adds pinctrl-0 and pinctrl-names to the existing swr0 node,
which is unmentioned here and duplicates the same properties already in
arch/arm64/boot/dts/qcom/eliza-evk.dtsi.

Also, lpass_tlmm was already added in commit b9f1f97846bc ("arm64: dts:
qcom: eliza: Add LPASS macro and SoundWire support"); this change only
adds the tx_swr_active and rx_swr_active pin state subnodes.

> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qc=
om/eliza.dtsi
> index 4a125ef386c02..48bb1144e99c3 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
> @@ -2546,6 +2546,93 @@ q6prmcc: clock-controller {

[ ... ]

> +		swr1: soundwire@6ad0000 {

[ ... ]

> +			qcom,din-ports =3D <1>;
> +			qcom,dout-ports =3D <11>;

[Severity: Low]
Can qcom,din-ports and qcom,dout-ports be dropped from swr1 (and swr2
below)?

Both are marked deprecated in
Documentation/devicetree/bindings/soundwire/qcom,soundwire.yaml because
qcom_swrm_get_port_config() reads the port counts from SWRM_COMP_PARAMS.
Specifying them overrides the hardware values and logs an error on mismatch.

[ ... ]

> @@ -2631,6 +2721,38 @@ lpass_lpicx_noc: interconnect@7420000 {
>  			#interconnect-cells =3D <2>;
>  		};
> =20
> +		swr2: soundwire@7630000 {
> +			compatible =3D "qcom,soundwire-v2.1.0", "qcom,soundwire-v2.0.0";
> +			reg =3D <0x0 0x07630000 0x0 0x10000>;
> +			interrupts =3D <GIC_SPI 721 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 520 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names =3D "core", "wakeup";

[Severity: Medium]
Should the wakeup interrupt on swr2 route through &pdc instead of
directly to GIC_SPI 520?

In eliza.dtsi, the root interrupt-parent is &intc, while pdc maps pin 40
to GIC SPI 520 in qcom,pdc-ranges.  pdc_setup_pin_mapping() disables all
mapped PDC pins at boot, and qcom_pdc_gic_enable() only enables a pin
when the IRQ is routed through &pdc.

When swrm_runtime_suspend() stops the SoundWire clock and calls
enable_irq() on the wakeup IRQ, PDC pin 40 stays disabled.  During deep
idle (cluster_sleep_1 / GIC power collapse), PDC will not monitor the
line and slave wakeup events like headset jack interrupts will be missed.

Using interrupts-extended with <&intc GIC_SPI 721 IRQ_TYPE_LEVEL_HIGH>,
<&pdc 40 IRQ_TYPE_LEVEL_HIGH> would route the wakeup IRQ through PDC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-eliza-mtp-=
audio-v1-0-6e7cea6ce035@oss.qualcomm.com?part=3D1
