Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841751;
	b=Eln5nb9VSorDY+Cj8666RbMdS3Ii5ljw9NxJVfr01aN2uvnzcCYdFyPG/KaONRmm8cVf
	 xym0PjiiMbKsD7FonzWDdWNTQFdCI3H+jn0CLkrebdYikbozonxfj8NZLs3dNX/zFqgv4
	 7jCTFmm7a6YFXgg2DsvEVomUDjwasidety6jsmTUiUGd+2/FayayfF6T55hA7gmtxz8ye
	 PxhR+6i20WTy/y7vRCBrUIo2p+Zbyjr8A8ESy9n0av7So3XSmu8BVH2uqN9achHhRatIy
	 Gmgno/Skbp1NvF8T/Y6Gvm3hReUpQKuopwNciUi8qnqB6jlyACQ3SKUj8uCXIzkqT4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qR/p2noWqYJvUyryy2nruIuGx2nHBUO1Cmi4LCzRo3s=;
	b=0I9P3sE4oEC//BsV1QvJYzomuYZD/DKlzDjG3Z3uvBoSqsKdLhD1zh18ch+0bXrxL/CV
	 YBQOkKfSQqamymPl4r7E8ejo2WdxTMeISMqtRiLTyyIgiWUIT/UZN102r+TL8wP9UI6Uq
	 2Z/YjXQoc8mtPY0GI1Gn2A+A4E7gsAYTH46i2fMbQwhznsUhFVd/kdYql7yKR+DxZCt6o
	 yrwBqSfWMcHqKidolMiVCkdyRA5CQwUo1A8g8EpuUJV02BxJKSwCT3BvueeFAHcRWI2fs
	 7guUdzYe5vxnzrUT3qKyB0aeeNeF6MQRLiJXukpbbNdmNYmxlcdP5nWa6F4O2+Z6h5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knvvyy9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D33606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knvvyy9x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D60971F000D9;
	Mon, 21 Dec 2026 08:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841751;
	bh=qR/p2noWqYJvUyryy2nruIuGx2nHBUO1Cmi4LCzRo3s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=knvvyy9xHezqbZ1pQiSXs7v3Dg/pyj34P8/OZxu13gzSQ7HifDdjNLxz4cNL6Il50
	 Lure4dHfk3V7+33uGUN4xQsyWRKtbByfAGX5+wqveTeCB3N3RhcYDGfajpPTdjAYQz
	 FNmMbj/zKwODabgB0zLlHzWvI7JCOpfAVF34ftIrsroWLyrfGHktNkX9Ezbk8ZbYPv
	 pqkphDKo5CDRiVRi1luYpJJWwTT98Ca3gsCWc4dKOVcL0ZJ8fDX17tgAwKAJ8MSjaN
	 H/s5Feg67UUB+L6RH3XoSApjZHUWPRTFpHfAAbYHnrGcdm3OLpe41FbV5fTfT9gz6n
	 K2dCwBrbuUwSg==
Message-ID: <sashiko-outbox-281211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] arm64: dts: qcom: sm8750-lenovo-elden: enable iris
 video codec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221081350.822168-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261221081350.822168-1-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Mon, 21 Dec 2026 08:29:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: sm8750-lenovo-elden: iris omits board
  firmware-name
- [Low] arm64: dts: qcom: sm8750-lenovo-elden: unrelated GMU paragraph
  in commit log
--

commit 87e70be8d2077b0a50a333d2be3db96e59c84b7e
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

arm64: dts: qcom: sm8750-lenovo-elden: enable iris video codec

This commit enables the iris video codec node in the Lenovo Legion Y700
Gen4 devicetree.

> The GMU keeps the sm8750.dtsi form (gmu@3d6c000, reg 0x03d6c000/0x32000)
> with no board override: the a6xx gmu driver derives its mmio offset from
> the GPU base, so both the vendor 0x3d37000/0x68000 and the upstream
> mappings are functional, and the upstream one is kept.

[Severity: Low]
Should this paragraph be dropped from the commit message?  The diff only
enables &iris, and neither &gpu nor &gmu is touched or enabled in
sm8750-lenovo-elden.dts.

> diff --git a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts b/arch/arm6=
4/boot/dts/qcom/sm8750-lenovo-elden.dts
> index 73f4452f46120..c462ec82a76c5 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
> @@ -61,6 +61,10 @@ &gpi_dma2 {
>  	status =3D "okay";
>  };
> =20
> +&iris {
> +	status =3D "okay";
> +};
> +
>  &qupv3_2 {
>  	status =3D "okay";
>  };

[Severity: Medium]
Does &iris need a board-specific firmware-name property here?

Without firmware-name, iris_load_firmware() falls back to the shared
default qcom/vpu/vpu35_p4.mbn used by sm8750-mtp.dts and sm8750-qrd.dts.

If this tablet requires Lenovo-signed firmware, sharing that path either
fails authentication in qcom_pas_auth_and_reset() against generic
linux-firmware or collides with Qualcomm reference boards on multi-board
images.

Unless this hardware authenticates Qualcomm's generic vpu35_p4.mbn
unchanged, &iris should set a board-scoped firmware-name such as
qcom/sm8750/lenovo/elden/vpu35_p4.mbn, matching other Lenovo boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221081350.8221=
68-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
