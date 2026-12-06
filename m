Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566787;
	b=3jTsUkGz+G6J6ymGUdCo+85+YBrz6FbtHef6BxEkqc+GFwWo8RrgxYkVfS4VopcfMUCN
	 KkmFFLJxbQSWesF6rpp0K9SK0KTnSSM8eguwRaQxO50WlwFXj+99atLISRh+U+gf5LVUT
	 WlHhOWjo//2mz4Y+lfyBZ4TrLYm+8VoeQW2u/ckjsCbA+gvyYUfmZjZI+v0MRBc3dl7Va
	 QRlo8p4S2Ekihqyn1VCFybRrIisxVKyJJChhDDtiQdLA5Ih5jljLClmoibARzm73naGTe
	 cabecrJgCOZtxcOZsfFEQKqSbagQgSJWP0fTe21NPZ68h4ysH4gH8tVwV4Lg6mfFF/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QRGc+0PMaEBKDM+VE0fF9lZKRuVLKZ/ujaUllYsvhBY=;
	b=BWl79qz4HH0PhV6GHkL+2rtXHvXnQBJPTE26dZ5Ukd/4NiqOE/LE3g5TCjQ5rkRGSCRD
	 EhIDY1OaqOd/W8841HzTwgLrCOxgAK+yM4LgME4IdDDewgBt2Y1c82fEX3qVlR1GGvE8k
	 BdoTAK05I7prhEM7dCP50T0hBkO7qdS84jepGgiykmx5gri3Bm18Bc8l43LxvQwPuF/me
	 yb+s93qqzZMa0TGzW+6/ms8prH0GSKbuVr+BFgLSIYsD6N6YKUJx95sUtCbQOHrYCZBd0
	 ZWKljd+KtSxNptOuMtdHFhBg8rr43NloHd+PPxPBNBZN7SHaaR57r28Bpk3Oj4hvkmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCgVzVO0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A080F606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 14:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCgVzVO0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6861F1F0093B;
	Sun,  6 Dec 2026 14:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796566786;
	bh=QRGc+0PMaEBKDM+VE0fF9lZKRuVLKZ/ujaUllYsvhBY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FCgVzVO0pLT3hq1tfTfqN+Q1q+HSpnFpVlRd4zOVsrEXByJFrJWbBkVt6IeiLmC9G
	 Tv/Sf7hb3tIH+oPRDaXb3qqdDTFFcbl6dx8IzCD6m+GcSepxb+K9MXAF67SxEbQDhG
	 szEn3h0mmEUL9TXqaI83OlZ92HHw1P6swL2t3uWwsZqXE0XOh+ufEdF8HUrDPABgsd
	 Ikjl5cetAUu7Wc51nhZ3zT2vKpLwaCOPaDnFodIzBToJGWoLqZej4MBMsGij3xOMBz
	 Vds7VUdHg3TWjATkEHH2RroCOIEqvEYvfc71Bc6FiMCu7U/vZWIHOsMcxHanLq1F/u
	 2se0Pmfoos5uA==
Message-ID: <sashiko-outbox-252478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] arm64: dts: qcom: sm8750-lenovo-elden: describe
 camera PMIC inputs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206140441.3420706-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261206140441.3420706-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261206140441.3420706-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:19:43 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: fabricated always-on supply wiring on
  pmic@2f
- [Low] arm64: dts: qcom: missing Fixes trailer for commit ca0eb21c2777
- [Low] arm64: dts: qcom: stray patch-series revision note in commit
  message
--

commit 14af3a5d9f89ca6f05580233be783a341301b579
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

> arm64: dts: qcom: sm8750-lenovo-elden: describe camera PMIC inputs
>
> Commit ca0eb21c2777 ("arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo
> Legion Y700 Gen4") added the WL2868C camera PMIC with only its VSYS input
> described.  The binding keeps vin12/vin34/vin5/vin7-supply optional, but
> only because a board need not describe an input whose outputs it does not
> use; this board uses LDO1, LDO2, LDO3, LDO4, LDO5 and LDO7, so VIN12,
> VIN34, VIN5 and VIN7 are now declared.  They all point at the always-on
> system rail that vsys-supply already used, since the SPMI PMICs that
> generate it are not described yet.  The comment on that regulator now says
> which pins it feeds.  VIN6 is left out together with LDO6, which is not
> wired out on this board.
>
> Reported against v9 2/2: "missing vin*-supply properties on pmic@2f for
> active LDOs".

[Severity: Low]
Should this patch-series revision note be moved below the --- tear-off
line or dropped?  References like "v9 2/2" lose context once committed
to git history.

> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

[Severity: Low]
This fixes missing supply declarations introduced by ca0eb21c2777
("arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo Legion Y700 Gen4").
Should this include:

  Fixes: ca0eb21c2777 ("arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo L=
egion Y700 Gen4")

> diff --git a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts b/arch/arm6=
4/boot/dts/qcom/sm8750-lenovo-elden.dts
> index 73f4452f46120..5fb094dd7efc5 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
> @@ -46,9 +46,12 @@ bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
>  	};
> =20
>  	/*
> -	 * VSYS of the camera PMIC is the always-on system rail of the tablet.
> -	 * The SPMI PMICs that generate it are not described yet, so it is
> -	 * modelled as a fixed regulator without a voltage constraint.
> +	 * Always-on input rail of the camera PMIC: VSYS (control logic and
> +	 * I2C) and the four LDO inputs.  The SPMI PMICs that generate it are
> +	 * not described yet, so it is modelled as one fixed regulator without
> +	 * a voltage constraint, standing in for those rails; the board's
> +	 * actual input wiring is not documented in the sources this file
> +	 * derives from.
>  	 */
>  	wl2868c_vsys: regulator-vsys {
>  		compatible =3D "regulator-fixed";
> @@ -74,6 +77,10 @@ pmic@2f {
>  		reset-gpios =3D <&tlmm 126 GPIO_ACTIVE_LOW>;
>  		pinctrl-names =3D "default";
>  		pinctrl-0 =3D <&camera_pmic_default>;
> +		vin12-supply =3D <&wl2868c_vsys>;
> +		vin34-supply =3D <&wl2868c_vsys>;
> +		vin5-supply =3D <&wl2868c_vsys>;
> +		vin7-supply =3D <&wl2868c_vsys>;
>  		vsys-supply =3D <&wl2868c_vsys>;
> =20
>  		regulators {

[Severity: Medium]
Should vin12-supply, vin34-supply, vin5-supply, and vin7-supply on
pmic@2f be wired to the placeholder wl2868c_vsys regulator when the
actual board wiring is unknown?

When the SM8750 SPMI PMICs and camera consumers are added later, binding
these LDO inputs to an always-on placeholder suppresses dummy-regulator
warnings and omits real parent-child supply links, risking upstream
SMPS/BOB rails not being enabled on demand or being turned off unused.

The commit message also contradicts the wl2868c_vsys comment by stating
that all four inputs point at the always-on system rail generated by the
SPMI PMICs, without disclosing that the physical wiring is unknown and
that wl2868c_vsys stands in for multiple undocumented rails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206140441.3420=
706-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
