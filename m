Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575983;
	b=PhnGlET3qZSuIU9W8bXdWgv2p9YsbJfEDrrCdmBfqTVcAbIEquJ2B/KKdW8S+TdjD7IC
	 KJ34MrWVcGB7a4PoWOGW0YSGC5IbfOhl+U0VBTkCRTvWEa/MUJujWVxlt2rvSpAzgs9yQ
	 p6IyzlJfEQOcF3MMxQVYPP2NSl/A1D18+/JvMnNvaSzUlH/usLN0xJOJIJETyvhdzrFpt
	 FM94VAV8pLDhTN00PJ2IPzKorYxfwm1mk2EHQ62ShlT/kQI0LDpaVZ/eeVugYpKYQZ1Np
	 qUQpdhL3ORUCmnq6qpQ80926YtcOx4Vd9maUYUazmCVIvkiE+/QejJfMNSQEwbqkzAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fDOohiYWzibE99OiFCT9FXIYNkRgIOt6ek06BY4TUew=;
	b=BZvXFuxtjzGiXmkOBMaxK3ohzpT+9V/IT2TgKfIbbVmNAUrTKl91ZSVinp7HoGC767LA
	 4BNp8phgPbCCVj1uvtT65GOfVGc9bDJwzi4+bPx15zMDS/Jvfw0FqKYCJndwbtVtYD2L9
	 ygZ4xkrYplHViOI+FVFQCVvoWKtsMBLf+nFof3DltX0ygdIMitMOVbZwk58CBeAcYiiqh
	 LVY5wz1MeZwAb3RZQxDbEhDFn9NJfLWD26hgNoff0wkMwAU6GqbVx5oPRVkbVRxOBjGme
	 p8AGu1rcf/6Cxcb/DP6K8tXRx6zInFj+YvGYnxLJZk5q0qjuzwdJpT+B3Dwrwlyu1Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exHJqYF2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B50606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exHJqYF2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1435A1F0093B;
	Sun,  6 Dec 2026 16:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575983;
	bh=fDOohiYWzibE99OiFCT9FXIYNkRgIOt6ek06BY4TUew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=exHJqYF2XG3Te1eoj6+OqF+tfTc0aU14feYqEikSbhmBO8uxPZqOO06BThisQlbII
	 IAQvu2K8F/yW0fhAIPuYERu2Vm//IGy+Pfqr+AOBPlelZS3rcqTCIfN2IweuMU5cAM
	 kB4h1ZTYy0dE/5phoOjEpH2P2e2zOMi9PcomvL6XgScccMgrbZebreAD7HmBLVMFAY
	 kPSaa1xaWCD9uzdTfrEYw7ms0CUIKWKxOKDmBiyNrr/SmgCSn9Pf+iJCwPUUavnXAf
	 a7Vc1o89meuhG22eL6s3RGLtsl7VXett3vcbIC9CPYVoV3W94yiEm7Y0WGiZOJgVte
	 oCzxuFlgk+aIw==
Message-ID: <sashiko-outbox-252569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH fixes] riscv: dts: thead: meles: run the eMMC at HS400
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-meles-emmc-fix-v1-1-1d532de0fc82@iscas.ac.cn>
References: <20261207-meles-emmc-fix-v1-1-1d532de0fc82@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:53:02 +0000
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
- [Medium] riscv: dts: thead: removing mmc-ddr-1_8v drops
  MMC_CAP_1_8V_DDR on Meles
--

commit ab9930fa00422a503d5fa7c1ad58325dde106895
Author: Han Gao <gaohan@iscas.ac.cn>

riscv: dts: thead: meles: run the eMMC at HS400

This commit increases the Milk-V Meles eMMC max-frequency to 198 MHz and
replaces cap-mmc-highspeed and mmc-ddr-1_8v with mmc-hs400-1_8v.

> diff --git a/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts b/arch/risc=
v/boot/dts/thead/th1520-milkv-meles.dts
> index 1c9de6b37a3e6..f23a22c5d08c8 100644
> --- a/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
> +++ b/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
> @@ -100,9 +100,8 @@ &dpu {
> =20
>  &emmc {
>  	bus-width =3D <8>;
> -	max-frequency =3D <52000000>;
> -	cap-mmc-highspeed;
> -	mmc-ddr-1_8v;
> +	max-frequency =3D <198000000>;
> +	mmc-hs400-1_8v;

[Severity: Medium]
Does removing mmc-ddr-1_8v drop MMC_CAP_1_8V_DDR for this eMMC host?

In drivers/mmc/core/host.c:mmc_of_parse(), mmc-hs400-1_8v only sets
MMC_CAP2_HS400_1_8V and MMC_CAP2_HS200_1_8V_SDR, and neither sdhci nor
sdhci-of-dwcmshc sets MMC_CAP_1_8V_DDR.  Without it, mmc_select_card_type()
omits EXT_CSD_CARD_TYPE_DDR_1_8V from card->mmc_avail_type.

As a result, mmc_select_hs_ddr() returns early and leaves DDR52-only eMMC
modules (or HS200 fallbacks) in 52 MHz SDR instead of DDR52.  Even in HS400
mode, mmc_select_powerclass() checks EXT_CSD_CARD_TYPE_DDR_52 and selects t=
he
SDR power class instead of EXT_CSD_DDR_BUS_WIDTH_8.

Keeping mmc-ddr-1_8v alongside mmc-hs400-1_8v preserves both DDR52 support
and DDR power-class selection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-meles-emmc=
-fix-v1-1-1d532de0fc82@iscas.ac.cn?part=3D1
