Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911969;
	b=Lfmu2x3LhqysWT6PAO0bTir0PA4wjgaLx4FrWslK1HJIJK6EzDbFcLykLVmxRKQ/lkfu
	 F8z1ho8XxOh12Yb82yjsv9LWw5G0yWYufNWXXTWc/nPa7lJ6GgwXfiuzYSeYbMCkcwiNR
	 pZC5sZ35HKeNaJctM786G9QjQdT3n9mVzewFrTNfln3dnP0cPx5mMvqL/znF2ddzCQNf/
	 Cl5zG5++JA1kw3mt7p9V7S2ICXuus2URIb+lTVzuGiuvlfnjbo4vvtM8HL5n1Qk+t/1OF
	 h0wzq9zLRcVoPh/+qem39qeZ5clfITkGCttL1Jc1TTm9/P0b40QFH847l0Nl+sg/P2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911969;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l31BzS5GDGniFgRoBbxz795c1zaBjb2ZN7Baj0ll2Mw=;
	b=IiqI0PCtxALvSpGb6VcsTzMieWPjNRFK0wYv+fdtc9PaKP/Id+Vg9NFpdp0U2NB4yBBq
	 HxDgHQyCP+iohTNz6Xj+i/9A953Ep/IpdMZDCNCdb3aeVEQWL3SezvOys5DDdzV9hBzWP
	 Glup0accB9Bbmi0OiKNgcMC1YvUmTPNBlRwBUKaowmwc1/sEoO02CS0eMeDaSz2xcc7G9
	 6sTPYH5dVtfN8UwowpgWV/ZAJtoX5hV5UDHuDi4T6n7mwWNu/WXUQOOZzXQ0+FncFtCj4
	 7HsYq0scw6E4DLqTR2x26QGPXPwzJKvd0PGqXOpRndc+F0ob0ZPFXL7i5FG0w0LgXvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8Ner5Nk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3793D606A31F;
	Sat,  2 Jan 2027 17:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8Ner5Nk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D34001F000C4;
	Sat,  2 Jan 2027 17:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798911969;
	bh=l31BzS5GDGniFgRoBbxz795c1zaBjb2ZN7Baj0ll2Mw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L8Ner5NkFN2LnX5eHVu5W6EI/JsZcXaOfW27C61ju44syPnsb5y2iiiDZ8e0yx9K9
	 mms2LhXbMvUbXtVsUCubSoQbGBAJxZ3gwBBFlVVTw3f0jmenE71J2CrOr04ZZ6/0s+
	 U5NHA9AHuJ5VG0QkxjQSs6bLN31aYwsqMzS3lWqR8bzv15NrYR2ntjcqgNIZNMVOQq
	 1DpqC7M1U6mnNP+n4LZn/Vl50zqaTq/nVZh0fhRP5SPmvNMahnMA9N9TKiI0LNQfMV
	 lT7U7ZqyEUhc9XzVq1a902qJsMZJ+R6P8CCBlYeikXKeHkgJB1SY7hbncz3xGus7Q5
	 qW5Q7AzIVY0YQ==
Message-ID: <sashiko-outbox-295678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: sm7125-samsung: add extra memory
 regions
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWlyb3NsYXYgTXLDoXo=?= <mraz.miro@seznam.cz>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270102173957.3891445-1-mraz.miro@seznam.cz>
References: <20270102173957.3891445-1-mraz.miro@seznam.cz>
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
Date: Sat, 02 Jan 2027 17:46:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: non-generic underscored reserved-memory node
  names
--

commit 7d1cb33f309ff28be64c51a13a5b9c7762bb76fe
Author: Erikas Bitovtas <erikas99876@gmail.com>

arm64: dts: qcom: sm7125-samsung: add extra memory regions

This commit adds nine no-map reserved-memory regions from the vendor kernel
to sm7125-samsung-common.dtsi to prevent the kernel from writing into
hypervisor-protected memory and crashing.

> diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/a=
rm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> index 8ad5d3947f592..14615d0f573f0 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> @@ -158,11 +158,41 @@ cont_splash_mem: memory@9c000000 {
>  			no-map;
>  		};
> =20
> +		dfps_data_region@9d700000 {
> +			reg =3D <0x0 0x9d700000 0x0 0x100000>;
> +			no-map;
> +		};

[Severity: Low]
Should this and the other eight new reserved-memory nodes use generic
memory@<unit-address> node names (with optional labels, matching the
surrounding nodes) instead of vendor names with underscores?

Devicetree node names should be generic and must not use underscores.
Building with W=3D2 triggers "Character '_' not recommended in node name"
warnings from dtc for all nine newly added nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102173957.3891=
445-1-mraz.miro@seznam.cz?part=3D1
