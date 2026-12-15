Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337102;
	b=dDTSKOKnjWBuoNnHDA/U8Da29e993nHiFZ+sqZVeSDmfIKK6J2fLZ84mzIaSgZ21M2J1
	 4qhI0Mu1VGDYOhLmaUEWjTSreoD62KHk6oAAUcws8B1Ei/Mtk9LkgM/I3vCT1YyUoY+yF
	 dyWVLpa0tCipS5hz+fH385dK0/iTb46udGcF5+8f+nAjpAAtpwFz79G1WmdTSS0Hejccg
	 u8UIkuTayGlf4gG56VI2RuLtQHwyM6nyo8iPfZKuVwI6WDmicQTWsfi/+2wsj72E5znXm
	 vjFs/tAnmhaY+d9qLEdHCpOE5WERkleEKKE019TGrHiT7YcGNgWI4iTho8hUJupX+tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pg+PpRNd9CGR0iDLaWn5xOzKV22qTQdefC5Qn+SJpBs=;
	b=PrcJh5eNiPJis1WrHSGbl3AFufWFE1A4d83EqjJvrW/KWyOhmK5TS5Wbo6lO4tVVA1Gs
	 wRslU5u8BtCJxMYRVe3DCGgVBRdVx32dEtEPhrUQMl3iBQ8BUu/5X4sFAGXahCfekWqPF
	 VbNevNrfA1Uu5aJQfCLFrhfPrbAPXAbAnrXw53v/5uriSFvv9BiA4chMP2+s+2t1seMwf
	 g7VrRhoqdyfVneivY0Mca/6FEqAEUz8djL6nS35uBVWcKB9w5kHRNpesxc01J4LU/ixW3
	 AvoWUZ2sM6aMgxJshpYRAmf/d0aInElwL9abUuEBoi6sDEuzR85f4Utt+KjYndXNFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXzVjlZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C49606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXzVjlZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38B5A1F00936;
	Tue, 15 Dec 2026 12:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337102;
	bh=pg+PpRNd9CGR0iDLaWn5xOzKV22qTQdefC5Qn+SJpBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DXzVjlZDe7NOlfYrNd78k8KBEQ4yaS/T/kCsPcHJg3kRCk7lgt37fmh0pz5BDFReZ
	 4usqg1Y5Fndu1898bw05E+3uiKKdYvLFe5uwDjRZiqv2Ani+GfMI5ZOuL8RjKIWWps
	 pH8a2hLwMKoIdjpTwnv8avJnASn1xU6vviDLFobSPDG4ZQY19F1foUT+mbk2JZrnVc
	 rQRw8cDByANOa/490w61pZfH76xXrFE4cxyq3jscxpTjE/cXMDPsPASKBrwXGYejDJ
	 9MRxqwB110QAC4RNEj+iceIBdKwlFz+6PDlNfXlwxSo1jWmvOt16UDnoHo1qQgJpYp
	 28gw3QFtg0Muw==
Message-ID: <sashiko-outbox-270571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 12:18:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: hawi-mtp: missing vddm-supply on
  samsung,s5kjn5 sensor
- [Low] arm64: dts: qcom: hawi-mtp: commit message contradicts bus and
  pinctrl diff
--

commit 970140ac007de75102491053893cd6c9b301b5a7
Author: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

arm64: dts: qcom: hawi-mtp: Enable camera subsystem for Hawi MTP

This commit enables the camera subsystem, CCI0, CSIPHY2, and the S5KJN5
camera sensor on the Hawi MTP board, and adds the sensor reset pin
configuration under TLMM.

> Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
> connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and
> sensor reset pin states on the TLMM GPIOs.

[Severity: Low]
Does the commit message match the diff on the bus wiring and pinctrl
changes?

The diff attaches camera@10 under &cci0_i2c1 (CCI0 I2C1) rather than
I2C0 CCI1.  It also only adds cam2_reset under &tlmm; cam2_default was
already added to hawi.dtsi in commit "arm64: dts: qcom: hawi: Add camera
MCLK pinctrl for Hawi".

> diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/=
qcom/hawi-mtp.dts
> index c38e5fab7a2cb..af41044aa9cb2 100644
> --- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts

[ ... ]

> @@ -780,6 +781,71 @@ vreg_l7n_3p3: ldo7 {

[ ... ]

> +&cci0_i2c1 {
> +	camera@10 {
> +		compatible =3D "samsung,s5kjn5";
> +		reg =3D <0x10>;
> +
> +		reset-gpios =3D <&tlmm 3 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 =3D <&cam2_default &cam2_reset>;
> +		pinctrl-names =3D "default";
> +
> +		clocks =3D <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clocks =3D <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clock-rates =3D <19200000>;
> +
> +		afvdd-supply =3D <&vreg_l5m_2p8>;
> +		vdda-supply =3D <&vreg_l7m_2p2>;
> +		vddd-supply =3D <&vreg_l1m_1p0>;
> +		vddio-supply =3D <&vreg_l4n_1p8>;
> +		vddio1p2-supply =3D <&vreg_l2n_1p2>;

[Severity: Medium]
Should camera@10 also specify vddm-supply?

s5kjn5_probe() in drivers/media/i2c/s5kjn5.c requests vddm via
non-optional devm_regulator_bulk_get().  Without vddm-supply in DT,
probe logs a dummy-regulator warning and never enables the 1.0V MIPI
rail in s5kjn5_power_on(), breaking streaming if it is switched separately.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-maili=
-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com?part=3D4
