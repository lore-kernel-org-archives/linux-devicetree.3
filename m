Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660860;
	b=gBidLSi3ZmqBTfo+UdsIfwM6/o5ywbMY/pDVTq+FsE2LIj3Wdm4R1XuzUbQVac6Q+1/O
	 ZNjnlWwwSExk/+lwGl+uvPgB25pI4JjUyZmMgbZoLhGh5C5qgAvn1DQFzgOUypgMjLyfr
	 Wxj48JpAVcv3xxco9MIYD+9cBD0Pw0YEa4RebSLPp40H3CSlYIfBq+uyn7D9VQUM5yr0X
	 w1RnjoiBeP/usF6WEOhLqJbd0rbHZM52S6tPM6FmUnbZIVKVea9HSlN0FGnx+mETygj+l
	 EzXu/VZbVxmoEADZTkVwxs9fPffrljgnkLN+cY3Kyy2S7/Q9smJ+MaPnvWe9GtEteMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660860;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bDoRXtOJ+hGSgCFLtILHtl+1Wn9s4FLmTadfuD54438=;
	b=by4uOGVHz/pgQUZMvp2IrZ7a5h4fv/HWSRsabX/iY9Mrgh+5QgAyKKiBxjnDOoWE2l7/
	 uMeOK1qhaayHJd+zsCmI67pdWtdZBVsT3f6qOGuNlrguE2uq1vrX3SDC1LJjTaGUSvKto
	 4aoEqvCSf7Dqh1jYIMLRkddED/hsagV4vRCfWRaUfmu3NtiVY3HHsSTPyh6zB4RGwexp8
	 bbnDV97vrYLllqVjUFSlpcITtg54lB9LfYRe9tU9y4jFTR53quuYswo4pbU8k7XSif0oY
	 ewTeufLusNKbsHQHioq6G/9pyW+CvqaGh+o4LTZR8rZaQjOtNtM8QbWD7Jc5WE8qrQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aWhlby/N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D506D606A31F;
	Wed, 30 Dec 2026 20:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWhlby/N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025901F000DB;
	Wed, 30 Dec 2026 20:00:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660860;
	bh=bDoRXtOJ+hGSgCFLtILHtl+1Wn9s4FLmTadfuD54438=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aWhlby/NKckfxu8L/Rol90b0Ibyjj8jhzOToYbJIoQz9Vqvjvvl9cpdeOrjILC441
	 2ZRzCwfEHMgmdG0HHxunvUnsIlRIaA8tbciyukOA02kGIbgOVtW++RDU0xFSEWwK1I
	 ICH1f6164W2PoXcWn8vovoBx1e0AhFiGybew87cyLW7R5w0JcLkgTkkC63ufNpzjTl
	 lpUaye1Kl31QkIKsruJof6MfDdExG0bY1ff9Rav553pqqo78hOWmdDByBjWfW65cFm
	 XYupwwUfqareeTYYVQ0Tpp+tFdUZ+JjCdrcm/Xbr7alhbRqnjhb97kHwqGF+nBX6D8
	 Ms/crfsuOt4+w==
Message-ID: <sashiko-outbox-293263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] arm64: dts: qcom: msm8996-oneplus: Add the display
 panel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladlen Grachev" <webholt@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-op3t-panel-v1-3-86800fa5ea80@gmail.com>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
 <20261230-op3t-panel-v1-3-86800fa5ea80@gmail.com>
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
Date: Wed, 30 Dec 2026 20:00:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: msm8996-oneplus: wrong vcca and missing
  vddio on mdss_dsi0
--

commit 6794f3f57d69c0332621961edb751adc3006d497
Author: Vladlen Grachev <webholt@gmail.com>

arm64: dts: qcom: msm8996-oneplus: Add the display panel

This commit adds the DSI display panel node to the OnePlus 3/3T common
devicetree, enables mdss_dsi0 and mdss_dsi0_phy, and sets the Samsung
panel compatible strings in the OnePlus 3 and OnePlus 3T board files.

Link: https://gitlab.com/msm8996-mainline/linux/-/commit/3f7e1778d22dfd098a=
85bea3df258289a0ee28b6

> diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi b/arch/=
arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
> index 546ca9fcd9aff..bc71e523f979b 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
> @@ -189,14 +189,37 @@ &mdss {
>  &mdss_dsi0 {
>  	vdda-supply =3D <&vreg_l2a_1p25>;
>  	vcca-supply =3D <&vreg_l22a_3p0>;
> +	status =3D "okay";

[Severity: Medium]
Should vcca-supply on mdss_dsi0 point to vreg_l28a_0p925 instead of
vreg_l22a_3p0, and is vddio-supply missing here?

The MSM8996 DSI host driver expects a 0.925 V vcca rail and a 1.8 V vddio
rail:

drivers/gpu/drm/msm/dsi/dsi_cfg.c:msm8996_dsi_regulators[] {
	{ .supply =3D "vdda", .init_load_uA =3D 18160 },	/* 1.25 V */
	{ .supply =3D "vcca", .init_load_uA =3D 17000 },	/* 0.925 V */
	{ .supply =3D "vddio", .init_load_uA =3D 100000 },	/* 1.8 V */
}

Now that mdss_dsi0 is enabled, msm_dsi_host_init() and
msm_dsi_host_power_on() will enable and hold the unrelated 3.0V-3.3V
touchscreen rail vreg_l22a_3p0 instead of voting on vreg_l28a_0p925, which
mdss_dsi0_phy already uses as its vcca-supply.

Because vddio-supply is omitted, devm_regulator_bulk_get_const() also falls
back to a dummy regulator instead of enabling and casting the 100 mA load
vote on the 1.8 V rail, which can leave the DSI I/O rail unpowered if no
other consumer holds it on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-op3t-panel=
-v1-0-86800fa5ea80@gmail.com?part=3D3
