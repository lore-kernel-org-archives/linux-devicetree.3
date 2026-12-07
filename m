Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636404;
	b=lQyAVL0xMd38uUx4rj5hbMYPRIO9VVAityo//HmslfJVXSTYpCz/+yrgAJwezaKkBHHA
	 QT2SGuf0HWQ4oEKRFXJH8ae1aCSW2BsoGWFQkwdhhlXeq7YTYfsJqrihfDnRnOCvjE2WF
	 iC0/Lw9+JfgUOBUK2ozFV49LZOk3NDFayxWdIIHLSrvjWjiPG0xZXL8hh6ho8cHwSaE7k
	 9vH4qkbsDDizjv6tM2O5WHtoNo4a22ZWpPdj5XtpUeqCxtjnfe5/yUszN+U87tyOE6Yxf
	 mFnEZ7ZHt7WQFS2aCsLPDvl0FeRRcSFKof8Z2SQzYT0Wys8t8AM/0ToXffy2UorS6sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/GfsG+hK90zKBVmAJaEVSIoKHfmcXmMgMBVKdEAkfSk=;
	b=U9boibbYqxMSn+gmpoaW+91UHRqtBL1JscxLe3gLMEf4/e8WTKV2FcGJYYpgbikXpKnf
	 UuivWH0r2Kkc/3SM8zCUiNwauc9TrrhOlGxf5ApVx2b8X801Y0mF4QTdKzeQ3nbLRldpA
	 qsrs/61aXnnaKiaSuvTdYrNsE1aWHh9N+LeVkZU8rAI7uBLDn+DRS1UxaPGDBbEy/sBpX
	 iHDyPuoW/aKPj+sXFYznjKsWUaHQQtRedf8nseGFLmXf9B09LiKCPxI2FpXyFIjlqblsr
	 puQSeMp1uAC7OM6v+q20IQD10EEvB4vaJyTiKEXM8Gu/G0CB0BDzZJcIvQVq+iadp1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeWJ+g32;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1F7606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeWJ+g32
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05C601F00936;
	Mon,  7 Dec 2026 09:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636404;
	bh=/GfsG+hK90zKBVmAJaEVSIoKHfmcXmMgMBVKdEAkfSk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VeWJ+g32af0JABgLamU8bZ7W/8Gwho71tdPghZRUh2+2pAwIH2Gm8qPt2plY4pmcg
	 XWcVLjcootZTsTN9+oIY2igU1N7iexzzNb0uenzFS7OJv0iUi2CR165FXjcSY7JN6X
	 bAFe2WN1zbti3rjoyrcDbJRBwRJzRiBHkb6NgIRYEtJdec07Aj9ViFD2lSdnNORYN2
	 lPpdCUJvPnGmV1qc6UiOvJpAyKZmhtNyMw1W0eC6LpPNd9bhDDuwMYK6YAg1DkCMhU
	 i1cVUD0oyi3eE7FX9k1otlryW7yf9EBMpZhDH524yIHxr+9xEDAaXG0fXSUtTc2Ej+
	 4rC3nMDsEIZzA==
Message-ID: <sashiko-outbox-253715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gopikrishna Garmidi" <gopikrishna.garmidi@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-mahua-surface-laptop-v5-1-352393efb125@oss.qualcomm.com>
References: <20261207-mahua-surface-laptop-v5-1-352393efb125@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:40:03 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: uart22 omits CTS and RTS pinmux for Surface
  SAM
- [Low] arm64: dts: qcom: mahua firmware-name uses SoC name instead of
  board name
--

commit c6662bdf0e7ccb9c248f11159173865c1b78f957
Author: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

arm64: dts: qcom: Add Microsoft Surface Laptop 8th Edition

This commit adds the Devicetree source and Makefile entry for the
Microsoft Surface Laptop 13.8" 8th Edition based on the Qualcomm Mahua
SoC.

> diff --git a/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13=
p8.dts b/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts
> new file mode 100644
> index 0000000000000..35e43c3a88de6
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts

[ ... ]

> +&remoteproc_adsp {
> +	firmware-name =3D "qcom/glymur/microsoft/mahua/qcadsp8480.mbn",
> +			"qcom/glymur/microsoft/mahua/adsp_dtbs.elf";
> +
> +	status =3D "okay";
> +};
> +
> +&remoteproc_cdsp {
> +	firmware-name =3D "qcom/glymur/microsoft/mahua/qccdsp8480.mbn",
> +			"qcom/glymur/microsoft/mahua/cdsp_dtbs.elf";
> +
> +	status =3D "okay";
> +};

[Severity: Low]
Should firmware-name use a board- or product-specific directory instead of
the SoC name mahua?

Because firmware-name paths are a kernel-to-userspace ABI, using the SoC
name risks collisions if Microsoft ships another Mahua-based device with
different adsp_dtbs.elf or cdsp_dtbs.elf blobs, and renaming it later
breaks existing setups.

Other Glymur/Mahua OEM boards and existing Microsoft Surface DTS files all
use a board- or product-specific directory under the vendor name.

[ ... ]

> +&uart22 {
> +	status =3D "okay";
> +
> +	embedded-controller {
> +		compatible =3D "microsoft,surface-sam";
> +
> +		interrupts-extended =3D <&tlmm 71 IRQ_TYPE_EDGE_RISING>;
> +
> +		current-speed =3D <4000000>;
> +
> +		pinctrl-0 =3D <&ssam_state>;
> +		pinctrl-names =3D "default";
> +	};
> +};

[Severity: Medium]
Does uart22 need a 4-wire pinctrl state that also configures CTS (gpio88)
and RTS (gpio89)?

Without a pinctrl-0 override, uart22 inherits qup_uart22_default from
glymur.dtsi, which only muxes TX (gpio90) and RX (gpio91) to qup2_se6.
Yet ssam_serdev_setup() unconditionally enables hardware flow control via
serdev_device_set_flow_control(serdev, true).

Leaving gpio88 and gpio89 unconfigured makes SAM communication rely on
boot firmware preserving the pinmux, risks TX stalls or RX overflows, and
leaves both pins unclaimed in pinctrl.  Overriding pinctrl-0 on uart22 to
also mux gpio88 and gpio89 to qup2_se6 would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-mahua-surf=
ace-laptop-v5-1-352393efb125@oss.qualcomm.com?part=3D1
