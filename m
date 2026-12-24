Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139707;
	b=2cl24KogS71f0PGUFKKK7/Lg0Hg66qZjtCR60nQEOANm+d2JpVAdxTDDrtWOVluL1IxO
	 lqL01MYFvsB/0Lx/lO2/29NQw6R+8nvScSDvkvNf2NqlcDEr5Cv1yn3PqvmDlOElTI33J
	 oX/buyfXblZHfxhMxaU9AnHnAsrBvGDBisBCla4OzYypDFQ0laE3N7Q1vK+KSFksJXDh1
	 BBBPoBNcWg1fX7te4Hg3SzdRgOTj20qGdgiQO5io+HGv7pfvTJ9g0UYLDGVDXT539/2Zd
	 hMKmyTJctDlYR7/d4ljFW5gnhVu2hyszC1zprBgQPHnw4WvNhPvDZf6b5P40byyUBgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NaQiXSi+e90zCYW+56l68370s9gkjIJ7Xn/zoKOLnMw=;
	b=n55yC9TUsdoVXVxPjBNW2aSkhB0a5HMUAhLaTdrGSMMgrZpMpMvRRjCGAU+mmNY3+THJ
	 3Yl2BjCYb7/284VUmlMyHxiLxYVlzzktGaYHxlqlBFnMwFFNdrIYTw2Ga+xCTds/qlrKC
	 hxOWqZyZXzIuTZexUbEGD1WgnFvHwNOf+n8QQ7qvvYHn6kidHpDgSrimUTK3sl19kibPS
	 9s8A4tFiaxzi395xqpVZ2k6zqHil8aWmjAKUMnPfRUPJWCERy9dPUzhQ8fYvkBDmja3Nq
	 IniuTssdXLQDS391kabDSBSHRqNtWvmwWdJBZ50Jrym3mkHM9JehMEvd472xqrfafrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnyITBEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B04E606A322;
	Thu, 24 Dec 2026 19:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnyITBEM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A52591F000D9;
	Thu, 24 Dec 2026 19:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139706;
	bh=NaQiXSi+e90zCYW+56l68370s9gkjIJ7Xn/zoKOLnMw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PnyITBEMrPb7NhHR20ul1AwsKzxBjb5O9Eo464FjHoNMmAB2ZnyZR1DtHNW/eS0Ax
	 fvpnGfOHKf21r2VLgoXK1M2t2qxYxv3QurO8/xeJap1e+0lKFxYy2snslZTBZaqKCY
	 QKBej0fKMzIGGvTwkBwh5cSTTcpi+Y47S4LVsF1sXajSPuQTz/qb9yoQ8xK83GEAa1
	 pRrxOLcICZsTWYEBgAaVIuZAmNq2cGphkKDwCOCrobx48S0v1U+JSlzjFshYGdqnPb
	 GFQR3mWI277/yVLJY5X7Hd++5OhWbPvBM+Ge7mLEb3Q4dOv9DtRHjRjtGzHeKE+KI+
	 ZrXfg7duYuxgw==
Message-ID: <sashiko-outbox-287634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add OnePlus Nord CE 5G (ebba)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bhushan B" <sinofsovereignty@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224190336.1439-3-sinofsovereignty@gmail.com>
References: <20261224190336.1439-1-sinofsovereignty@gmail.com>
 <20261224190336.1439-3-sinofsovereignty@gmail.com>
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
Date: Thu, 24 Dec 2026 19:15:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: swapped vdda-phy and vdda-pll supplies on
  usb_1_qmpphy
- [Low] arm64: dts: qcom: deprecated non-generic node name
  vph-pwr-regulator
--

commit d3fd91ab1290c266c0b6df6879b8ccfeb14cc878
Author: Bhushan B <sinofsovereignty@gmail.com>

arm64: dts: qcom: Add OnePlus Nord CE 5G (ebba)

This commit adds initial Device Tree support for the OnePlus Nord CE 5G
(ebba) based on the Qualcomm SM7225 SoC, enabling RPMH regulators, UFS,
USB Type-C, RTC, Wi-Fi, and the modem remoteproc.

> diff --git a/arch/arm64/boot/dts/qcom/sm7225-oneplus-ebba.dts b/arch/arm6=
4/boot/dts/qcom/sm7225-oneplus-ebba.dts
> new file mode 100644
> index 0000000000000..6bbd6294c2a4d
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm7225-oneplus-ebba.dts
> @@ -0,0 +1,312 @@

[ ... ]

> +	vph_pwr: vph-pwr-regulator {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vph_pwr";
> +		regulator-min-microvolt =3D <3700000>;
> +		regulator-max-microvolt =3D <3700000>;
> +	};

[Severity: Low]
Should this node be named regulator-vph-pwr?

The fixed-regulator binding deprecates node names that do not start with
regulator, and generic node names are expected in DTS.  Sibling boards
such as sm7225-fairphone-fp4.dts use regulator-vph-pwr here.

[ ... ]

> +&usb_1_qmpphy {
> +	vdda-phy-supply =3D <&vreg_l22a>;
> +	vdda-pll-supply =3D <&vreg_l16a>;
> +	status =3D "okay";
> +};

[Severity: Medium]
Are vdda-phy-supply and vdda-pll-supply swapped here?

On sibling SM6350/SM7225 boards (sm7225-fairphone-fp4.dts and
sm6350-sony-xperia-lena-pdx213.dts), the 0.88 V rail (vreg_l16a) supplies
vdda-phy-supply and the 1.2 V rail (vreg_l22a) supplies vdda-pll-supply.

In phy-qcom-qmp-combo.c, qmp_phy_vreg_l lists vdda-phy (21800 uA) before
vdda-pll (36000 uA), so swapping them reverses the power-up and power-down
sequence in qmp_combo_com_init() and qmp_combo_com_exit() and pairs each
rail with the other's init_load_uA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224190336.1439=
-1-sinofsovereignty@gmail.com?part=3D2
