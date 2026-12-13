Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168468;
	b=MtmX2ANIw4kaz9WA1WKJpIcBEBeJw88ltkccIXvySuv4MYmNIl7lsLBR6HT4i2rE0YYx
	 1sprbHLefh+LGE2HB1B4HGwMjSDqPNrvx6jrfiOCgdqAfMOY2GtgKq5KTwxu4WmiQel2r
	 sS5mXUAoblkkeKHqxd58/BaF2MVvzcIXwm79KveLTOQGqcZO5I1ak0hbCmXveCGSrY880
	 2CnUzrVA8GIaJlTtzxw3YX3MiByjYdmm2jXl3t9QOc8jQi/Cloipi67u/c1LXKLRVflvQ
	 LO8aCf02g39Cj1tnAkVPYe1CnqYJxAUoOxDVFoJhzLOCDyN4Mgqm0fm89z6d9UzdRsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168468;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mLdvhZ2TdP10J8JXQtrJorXNdOXgFMl6lYMLs1ZctJU=;
	b=nqTWrRGCTWyd5/uYcVk0vViq/7WuIQ5d/MY7+YcFXuag103nX0EhAri2sKvkkk4ti+9m
	 259QXawF0OmecSWzfB8ZNbSoDIUiPqB+hV991ZA0g34dVSZnEN3Npl4GX4sGmb10vbC4v
	 wL8ZmL4T+H1+A0aPUu0t0kkFTZcN0FPQRcrRE9/KGLWk/2//aWvkCHd8Wb5+8dCAS7/5B
	 H+PS9Ori8feYoBo73eL1y1DSns3GBm4oSlNueOJ826kvfwEudlDXQPBveyXYwsxf+ScCx
	 0ohugM3CcyhkjK3Rcd1VPbhHTctBSX5kVZIMNzA1fSzRDbBodl5cDu4xEVXIizKG4CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRHz5d3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF389606A32F
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 13:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRHz5d3t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B1A1F00936;
	Sun, 13 Dec 2026 13:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168467;
	bh=mLdvhZ2TdP10J8JXQtrJorXNdOXgFMl6lYMLs1ZctJU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dRHz5d3tsseqwnmrT26+z1XNySQHZBy7wvNCL5sG1FayG8TJrckdKfrE+/1IBrS3i
	 72ETIOeGEtxfY7xj8y3DNwyyPtjAz7YdPPLZCZ3s8eNSet+CrQMSadYGLe++0gnvQZ
	 TAr7KxTVtA7xUKXS7xkDH7Sxhco0/wKaAEYyT8ZHsgENbBiNzkLu3NoeLL8XqCRUQ5
	 zAhTOaEYinnQXxuTFJWLeyWsd4VUnEpzv5KVNf3X/5bmc15sr4MlRc18/OBwuUliqE
	 VGiOGbPzSEeRcqtp92myBHyPGiYdyhQt2Ay0YMDIuIxxLIxK8V9WScomDvKrr7xLGO
	 m+Xok2/ORLmYw==
Message-ID: <sashiko-outbox-266813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] arm64: defconfig: Add modules for Qualcomm
 charger and RRADC
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-oneplus-link-bq-fg-v2-2-971328fc8f8e@ixit.cz>
References: <20261213-oneplus-link-bq-fg-v2-0-971328fc8f8e@ixit.cz>
 <20261213-oneplus-link-bq-fg-v2-2-971328fc8f8e@ixit.cz>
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
Date: Sun, 13 Dec 2026 13:27:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: defconfig: CONFIG_QCOM_SPMI_RRADC=3Dm placed outside IIO
  ADC section
--

commit 4b09d54c74f2754865e6f32821c7081eb7d27402
Author: David Heidelberg <david@ixit.cz>

arm64: defconfig: Add modules for Qualcomm charger and RRADC

This commit enables the Qualcomm SMB2 charger and SPMI RRADC drivers as
modules in the arm64 defconfig.

> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index 0807f3df3d4d2..8710f49d6696d 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig

[ ... ]

> @@ -813,6 +814,7 @@ CONFIG_GENERIC_ADC_THERMAL=3Dm
>  CONFIG_QCOM_TSENS=3Dy
>  CONFIG_QCOM_SPMI_ADC_TM5=3Dm
>  CONFIG_QCOM_SPMI_ADC_TM5_GEN3=3Dm
> +CONFIG_QCOM_SPMI_RRADC=3Dm
>  CONFIG_QCOM_SPMI_TEMP_ALARM=3Dm
>  CONFIG_QCOM_LMH=3Dm
>  CONFIG_UNIPHIER_THERMAL=3Dy

[Severity: Low]
Should CONFIG_QCOM_SPMI_RRADC=3Dm be placed in the IIO ADC section instead
of the Qualcomm thermal drivers block?

QCOM_SPMI_RRADC is defined in drivers/iio/adc/Kconfig ahead of
QCOM_SPMI_VADC, so placing it between CONFIG_MEDIATEK_MT6577_AUXADC=3Dm and
CONFIG_QCOM_SPMI_VADC=3Dm matches make savedefconfig ordering and avoids
churn on later defconfig refreshes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-oneplus-li=
nk-bq-fg-v2-0-971328fc8f8e@ixit.cz?part=3D2
