Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288845;
	b=o6FeikGwAUawU2KpvxxtGIE8vP2iBrPvAvwg0G9/4HltOPNpCgTawf2pysR3jZ7z/03Q
	 3nsPQ/8ed4jFo2nP1qR4gyOzD7y7IHghUuwNRuABE3B9ut9lU6+1cqofrsF4rrH5R1zSm
	 CqQRiHhudnlE62KIFy64IGmWoRokFNRbb5l8kfzCuOVCZBev17sgr+ZzTDE3KeViim0mA
	 UM+U0LajCJd78o8lLMde63TUvwyumHdsR3g1Uxnuh9J1TqXs2MTkyA+AoesD/QKLNzw1R
	 BQRCfOJ/rlcxyzoewi36d/vRIq3GgCJyMC22tuCQxc13t5Hpg7cGw/WGqYfktP0huPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bnUE3X2i3791VGtO8HC/BcZjpOUpr3EvuizEUVSH9+o=;
	b=WbCZTcD8vIbeJonFwQzmBV6KLNm4ea0mMLfvIwul5E9JE/+1/67RYxFwW+AIcFQYYHxH
	 hRaj3ShKoIAiTMdv5J80WfLBgnGBDQtMhYqZQGdURvgKl3sAap4FicgRj5EaUWbEjQYrn
	 s9hFESB3JhIcY2GcN7U4MzCF9L8YSdmFlSilg2NTDdtdvyDF8mPbklTdoof0cwvzsI/yZ
	 BfdV/m0rDPtf6XuSw4Wla7g9CV0zjvIZeWeONaJy9XdWZfAszlb8GJzeM7wPVqwFBrWxk
	 eJijLQbxQ+ZH50lOq0xvoNPUDNnq4hvos4Ceegmt6pdNFURo3dQTgC1khi2R36Nj+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL8vvLnK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5172606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL8vvLnK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC481F00893;
	Thu,  3 Dec 2026 09:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796288844;
	bh=bnUE3X2i3791VGtO8HC/BcZjpOUpr3EvuizEUVSH9+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mL8vvLnKDC1dtqtpTeDQPOhjUYiOOO1qb4zC+hOni5HkKUjh/wMG+LsrA7gEk5GBm
	 uLx0qhXr4F9jHsJw/XU9R/cCIgAIklfzWaU1JzEW1C6+6pZnlc2P+yKcSddW/m0pjW
	 74KmarfAnA6lnWyRZw9dCHmUOECyuhUHWDKij+YcEaz7N2470YNQGrjXpZ8jTB83AC
	 5an7jBu4upPDslIVwEchaUf0msInB3KgDs+AKyOnD61p0A0IAwE61Jd8vtfzy7N0Y1
	 49px4uX2rtrayseTvckGMtPpIsg2sJTbNpFfE9DwfBGXWoh6CP6k//3VsGuQcfVx30
	 y7gWvq69i81/A==
Message-ID: <sashiko-outbox-247418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: rockchip: Add CD GPIO to Orange Pi
 5/5B/5Pro
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dang Huynh" <dang.huynh@mainlining.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-orange-pi-5-sdcard-v2-1-f72b4310cbc5@mainlining.org>
References: <20261203-orange-pi-5-sdcard-v2-1-f72b4310cbc5@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 09:07:23 +0000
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
- [Low] arm64: dts: rockchip: missing Fixes trailer for Orange Pi 5 SD
  hotplug fix
- [Low] arm64: dts: rockchip: inaccurate root cause and omitted pinmux
  change in log
--

commit 247553dea34b4f12c4a563e270c7ccc7aae4d099
Author: Dang Huynh <dang.huynh@mainlining.org>

> arm64: dts: rockchip: Add CD GPIO to Orange Pi 5/5B/5Pro
>
> CD GPIO is currently not defined in Orange Pi 5, this breaks
> SD card hotplugging.

[Severity: Low]
As reported by Quentin Schulz on v1 [1], is this root-cause description
accurate?  rk3588-base.dtsi already configures sdmmc with native sdmmc_det
on GPIO0_A4 and RK3588_PD_SDMMC; hotplugging breaks because native
SDMMC_DET stops working when runtime suspend powers off the controller.

The commit message also does not mention that GPIO0_A4 is now re-muxed
from native sdmmc_det to GPIO via sdmmc_det_gpio and a new pinctrl-0
override on &sdmmc.

>
> The SDMMC_DET_L pin is connected to GPIO0_A4 on both OPi 5[0],
> OPi 5B[1] and OPi 5 Pro[2].
>
> [0]: https://drive.google.com/file/d/1Wsp-Q7IyG0Ky_W-z1n5oXcFG4oqIbtOb/vi=
ew?usp=3Dsharing
> [1]: https://drive.google.com/file/d/19iPdpAXhA1vFkVOgG5Sz7L6cV8BB6004/vi=
ew?usp=3Dsharing
> [2]: https://drive.google.com/file/d/1qs1DratHuh7C6J6MEtQIwUsiSrg8qgTi/vi=
ew?usp=3Dsharing
>
> Signed-off-by: Dang Huynh <dang.huynh@mainlining.org>

[Severity: Low]
This fixes broken SD card hotplugging on the Orange Pi 5 family.  Should
this include:

  Fixes: b6bc755d806e ("arm64: dts: rockchip: Add Orange Pi 5")

[1] https://lore.kernel.org/r/c6930807-24de-49c2-adcb-5dbbc3da0c45@cherry.de

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-orange-pi-=
5-sdcard-v2-1-f72b4310cbc5@mainlining.org?part=3D1
