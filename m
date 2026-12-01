Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120176;
	b=qlysmJQDefLnbjW0qBqOd/XkwkKHKdEqoIVppVGr1NpCv5tFhOyJM5TIjynhE0zWDWTN
	 QwCS3L0nD8vMbRJHWdPU+qjIqW4kv49tR+F2bbc+lx6EI/5euS6JNxTKrC5YyOWAxjdgO
	 51j8bGSZkvgmMRNKosoh86ikSECbYdgIOqIFhThcfcYRfl5Qv0dnE3Hqf+1Bqu15mfzj9
	 8pUBPBhWjBdgPyjPGbtbcaohi5O9KGHO+gq4Q+YbsLH/I4gNVnxbdF0WybzSlxxB/0Cod
	 j4STpQuhrIgIHtfFMOIYfTuctwpdBiEmKK5gXPPJMbxW90V4tSEJKE8vmZ1vlOJXySg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=60YIqCdIQFTm+l9RE6eu6PcLR7StXgqJOFLs1jGxfS4=;
	b=Ke/3f45b9eDPaQ5P2IysqkqbhDRA1GNsSL/j1d1VurpAAInedrH2Vnz6WDOL2yCnRmG1
	 N2k2HJDSriwu4Wy3/hc776KWbpz+VFZFxDkktGaYvnZg/K4CHkr6ma1Sghzh5y2njMbpg
	 Jf+gbZBwnT7Mg9UkgbzrcS+ObX9qb3kq7j2Ekj8l3J5y5foFsR8E/Gs9t71KCApGNtpg3
	 hruokW+NG8TWfkNYlJBuct/kG3vk4Q0ctYlVqs4vuEmkDqwtSezcEuzisigR/O8gZykD5
	 XacHK13PgOoHKdBVpH5QLVZwc3CpLmSBoVKM1N2NaMpcmmt18tUi8Y4w4Ia4ehhOvag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+aekrxI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BFA606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+aekrxI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114D81F00897;
	Tue,  1 Dec 2026 10:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120175;
	bh=60YIqCdIQFTm+l9RE6eu6PcLR7StXgqJOFLs1jGxfS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W+aekrxIpxXKjMa9x1C+ctJzxfgpvxEFJtzgvCOKFgNKEMiTdqvDDDVdumaZjWlAd
	 ruuZAo+8K1kU5YiJ4e/4+eMPJS0VNysfq2oQjDL7Xs0hjtvNxTI50iEgRaTP5PVwuu
	 uzSu8VIK48mXpCgZIvL/XNhk010HpGLdD+ol0Px9L6akvBigbYBxGeCir9yY4FJxrg
	 8IuVARPQYJJvZ8Wp4OPWbffJaRUarb16kvfiy1UTQaa0k/Hy5171HrAqFhTV8aKy6b
	 9EnBrxy0Rd/D2lPqWgElpWi5KRtFTQ9UZoQU+JiCwGNhTPwNaSoisdYcCb/Ad/EaXP
	 qEU1N8MGqtPqg==
Message-ID: <sashiko-outbox-243060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 8/9] arm64: dts: qcom: sdm845-samsung-starqltechn:
 Update panel compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-crosshatch-panel-v5-8-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
 <20261201-crosshatch-panel-v5-8-fe5a8c0a7fb2@ixit.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 10:16:14 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: incompatible panel@0 compatible and
  reset-gpios change
--

commit cf4df853f9a0e361e87ee792bf0e3df7e07dd93b
Author: David Heidelberg <david@ixit.cz>

arm64: dts: qcom: sdm845-samsung-starqltechn: Update panel compatible

This commit replaces the panel@0 compatible string with
"samsung,s6e3ha8-amb577px01" and changes reset-gpios to GPIO_ACTIVE_LOW on
sdm845-samsung-starqltechn.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts b/ar=
ch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts
> index bd59f1dcd96dc..c156ed3733b4e 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts
> +++ b/arch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts
> @@ -267,13 +267,13 @@ &mdss_dsi0 {
>  	status =3D "okay";
> =20
>  	panel@0 {
> -		compatible =3D "samsung,s6e3ha8";
> +		compatible =3D "samsung,s6e3ha8-amb577px01";
>  		reg =3D <0>;
>  		vci-supply =3D <&s2dos05_ldo4>;
>  		vddr-supply =3D <&s2dos05_buck>;
>  		vdd3-supply =3D <&s2dos05_ldo1>;
>  		te-gpios =3D <&tlmm 10 GPIO_ACTIVE_HIGH>;
> -		reset-gpios =3D <&tlmm 6 GPIO_ACTIVE_HIGH>;
> +		reset-gpios =3D <&tlmm 6 GPIO_ACTIVE_LOW>;

[Severity: High]
As reported by Krzysztof Kozlowski on v2 [1], doesn't replacing the
"samsung,s6e3ha8" compatible string without a fallback and inverting
reset-gpios break DTB ABI compatibility?

Any existing kernel or separate subsystem tree (such as the qcom SoC tree
before the drm-misc driver changes are merged) only matches
"samsung,s6e3ha8" and expects GPIO_ACTIVE_HIGH as established in
70005c18c9f7 ("arm64: dts: qcom: sdm845-starqltechn: add graphics
support"), so the panel-samsung-s6e3ha8 driver and mdss_dsi0 display
pipeline will fail to bind when booted with this DTB.

[1] https://lore.kernel.org/r/20260929-spirited-umber-hedgehog-300ebd@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-crosshatch=
-panel-v5-0-fe5a8c0a7fb2@ixit.cz?part=3D8
