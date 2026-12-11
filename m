Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987175;
	b=UnHsNZHXvfgxjH+lTTm7xa9ED/Q9vBxMH//ct3KzobTOaXcCVASkfGpwkv1pKiwE3/qO
	 djUwWQcpNiYdnewpl5yyysoqcCWYw24VRHyiiotNsuGSwtPG17QABpTe2/qP+4nuM+SQV
	 6p94Iuy7T8BQejaYMne4qJLrLB6bO2ChL1JFAemaycA90WVnayrmzRLbVLnj1bKQxJxpC
	 5OElfKW1simWyKIsiLRIWK/m9XVs2Zx0xL6cvNLLPY7Q15/VhltPgoJQmN3b/rXEM8B1r
	 oOzWVKz7H0b7OmRPvG+ZTJgjC8J21sq3xpJAtl9Idr8ASrRPrPEXTRK8ypXClSEzQzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RrL2QvfgatpCrEtEU5jEkRrW/2s4l/5cjThnxWhGalg=;
	b=tIBv2I9z7jvBVoiSYhbtztJaZAS0VfCtnbozKxUDwer7NZd1WjjvjGRp9O7xiWhTKGLX
	 BtqS40Gb3pZmDhkhV5VsYjMpym0dZ5ecsiYzNQ2vcSBnRix3BLEj4aZTSJhwHNDoVfT7K
	 3FyAR5SloHVvb9afaiZ5skwVv0OY1Te4nx2UceyH+QYKZU4D2KIsn07VzBCycEvHO7XSt
	 8fZ1iqWAtVCKr0lcnhndaGKr05c2BbPfFC0FSIIL0sw1rw+9iRYcI47TX8+fxHMwvOQuc
	 sT8cFiXO674n6vG4KJoCjDNjyz5HleTUg2GM/xZ7/37JtJHcWKisUfMufsuPYvratCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCJOEIjq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8A5606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCJOEIjq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7401F0093B;
	Fri, 11 Dec 2026 11:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987175;
	bh=RrL2QvfgatpCrEtEU5jEkRrW/2s4l/5cjThnxWhGalg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aCJOEIjqcbEjGxYyBTtXKqzksdbta5SU/Z2v1xOmBELG4KzyY0QFozzexBJUxCGF2
	 1nJgRKquEMXpalhCXBS/ZAn0TyfhpK7o3mnlVyqf0Qtl9uEVlyZPNjDrQWQmHuqP4+
	 KXQj3LZFpI62s/M16HQfU1YYtMQMbDY7jEkBRa9di+Ajfh0m917977+eDcjJj+5HO5
	 LBiU6et4jONYP0H+cLwL7wZBShLe56O9TwSf8dJS98cM3201CaTc0iX13HkpgryLy8
	 mKMZX8MMN5umcAjxZH4GkEbSlkmL8/PqaeCR97/KIsMqYrM9FXSq0jt1vj5mxnjDRc
	 QVO4jsepSiBgw==
Message-ID: <sashiko-outbox-263220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: add TSC2004 touchscreen support to
 DLC panel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Phani Sahasra Akkinepally" <phani.akkinepally@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-rtp_touch_enablement-v1-1-4359f3e4dace@oss.qualcomm.com>
References: <20261211-rtp_touch_enablement-v1-1-4359f3e4dace@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 11:06:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: ti,tsc2005 schema rejects new touchscreen
  properties
- [Medium] arm64: dts: qcom: missing #address-cells/#size-cells in &i2c4
  overlay
- [Medium] arm64: dts: qcom: missing TLMM pinctrl states for touchscreen
  IRQ and reset
--

commit 970755ace7d99b2f34b62adffca2610c8faba727
Author: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>

arm64: dts: qcom: add TSC2004 touchscreen support to DLC panel

This commit adds the TI TSC2004 resistive touchscreen controller on i2c4
and its fixed 3.3V I/O regulator to the Shikra IQS EVK DLC panel
devicetree overlay.

> diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso b/arc=
h/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
> index 2542abe59d340..c254af0f4e7ef 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
> +++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso

[ ... ]

> +&i2c4 {
> +	status =3D "okay";
> +
> +	touch: touchscreen@48 {
> +		compatible =3D "ti,tsc2004";
> +		reg =3D <0x48>;

[Severity: Medium]
Does this &i2c4 overlay fragment need #address-cells =3D <1> and
#size-cells =3D <0>?

Because this file is a /plugin/ overlay compiled standalone into a .dtbo
by dtc, omitting them causes make dtbs to emit reg_format and
avoid_default_addr_size warnings on the 1-cell reg =3D <0x48> property.

> +		interrupts-extended =3D <&tlmm 85 IRQ_TYPE_EDGE_FALLING>;
> +		reset-gpios =3D <&tlmm 76 GPIO_ACTIVE_LOW>;
> +		vio-supply =3D <&touch_panel_extavdd>;

[Severity: Medium]
Should this node also configure pinctrl states for gpio85 and gpio76?

In drivers/pinctrl/qcom/pinctrl-msm.c, the GPIO and IRQ request paths
only set pinmux and direction, leaving TLMM pull bias and drive strength
at power-on or bootloader defaults unless pinctrl-0 and pinctrl-names
are bound.

Leaving them unconfigured can cause pull contention on the active-low
reset line or missed/spurious touch interrupts.  For reference,
shikra-cqm-cqs-evk-hdmi.dtso defines explicit TLMM pinctrl states for
these same gpio76 and gpio85 pins.

> +		ti,esd-recovery-timeout-ms =3D <1000>;
> +		touchscreen-min-x =3D <263>;
> +		touchscreen-size-x =3D <3724>;
> +		touchscreen-min-y =3D <124>;
> +		touchscreen-size-y =3D <3917>;
> +		touchscreen-inverted-y;

[Severity: Medium]
Will make dtbs_check reject touchscreen-min-x, touchscreen-min-y, and
touchscreen-inverted-y here?

Documentation/devicetree/bindings/input/touchscreen/ti,tsc2005.yaml
references touchscreen.yaml# under allOf, but closes the schema with
additionalProperties: false instead of unevaluatedProperties: false, so
dt-validate rejects properties not explicitly listed in ti,tsc2005.yaml.

Updating that binding to unevaluatedProperties: false would allow these
properties to pass validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-rtp_touch_=
enablement-v1-1-4359f3e4dace@oss.qualcomm.com?part=3D1
