Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534411;
	b=D4bLsmLthue4GmGbPzJun35RTzasIuUwrrpnns0uUV22N4Q8SPqyGf7B4QutxWsEGX7A
	 jzQitKtLHED5bTnH2uL9t8JlNifUYAtdn6hr1hD2b36qq1vEeNpSSEDP6BqE0yBD+crm9
	 2xzPYte0pnLGh812gq/zfou1H+M4N1Hu+h42m3SEwKM49teCEVoSNzUITu5UR3lOSxbUU
	 lDz9HZ/7aJGYbgyUUfnDdkpBDcbaTcZlbA5kocCbX+bhoO5rI4IN6XbWNs9NnDI0M3Yi4
	 3YYGRrWgV+CSmuXKP6C4k/l5EPRK/GEY+36je3andFK7j0RFjCWyztFU6/xPfTdgmEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=arXtlu+ifANQWFjyAAUkyRlz1ZENH+Y402eeho/X2qQ=;
	b=wsxMvRt7DxIMY8liLjBp+RZK1toE01akWRJXTuQoQzf50nRSu1eYC1FYg3IJj0iCFppw
	 O9gPWaYmvEXK7ssQeeyN3Vabi8a2mTwMyvRwMKMTD+DvP5JTYd1F/BI6FClMbNIneqUVk
	 EeYXOZGvoWScja8TDo82XoyxLSle1qv7fbktQ6eypU7ALhUY/G0Sg7r58zBUlilgPNH+i
	 Z8vIIdwiDHt4XgxFBR4WfU1yn2METYUqrJwDwvvUJuXyokQwSqqxNYDIclS5ML+5kSH2+
	 YTnT4FXboT5dWPeih4DG8TlfSZUaUceaFbhH/l52TDMvWmif6T/Fl8YRcO+F7RgiXqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmIvkhqs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA907606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmIvkhqs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 283C11F000DC;
	Thu, 17 Dec 2026 19:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534411;
	bh=arXtlu+ifANQWFjyAAUkyRlz1ZENH+Y402eeho/X2qQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LmIvkhqsspcRSBo9+R8F0XwPstijajz67ewd5Q4HeUdyF7+9NEijE2u/lE7w3Bp7/
	 tXrYCtjlvC+jrp94vqe1ndGf2dcqw21TgDEI2hd55j7fhDOaPInDyRz8YTpZljSMzY
	 KPbQ/Jn7cYv9rv/PTJ4vvJSIH2yvpB5UH0l/oD+f70zkkEbZqRo2nB8fqVy0j2VSK9
	 MaWAqf5TstZMgd3jA6cejSGvWKKIf+BAGkM2f2cberlVcbDLBlOWG5Fdc5vRDGbsYh
	 b0KJw0AGutmI3TYKXqwUqmBJjqTj0MzysuIA8SMpMhdoKgZXlOC2TMojLPnx8t7pMY
	 pL4JwsNBGz0xA==
Message-ID: <sashiko-outbox-275987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/36] media: qcom: av1e: Set up the firmware memory and
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-8-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-8-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:06:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: qcom: av1e: platform bus name collision in
  av1e_fw_dev_init()
--

commit 0d54dc7a28947d34858d4dd6bb02e039151896d1
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Set up the firmware memory and device

This commit adds TZ PAS firmware context setup, 32-bit DMA configuration,
and registration of the "video-firmware" child platform device with its own
IOMMU paging domain.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_firmware.c b/drivers/m=
edia/platform/qcom/av1e/av1e_firmware.c
> new file mode 100644
> index 0000000000000..7fec5f6ad1ac2
> --- /dev/null
> +++ b/drivers/media/platform/qcom/av1e/av1e_firmware.c
> @@ -0,0 +1,119 @@

[ ... ]

> +static int av1e_fw_dev_init(struct av1e_core *core)
> +{
> +	struct platform_device_info info =3D {};
> +	struct iommu_domain *domain;
> +	struct platform_device *pdev;
> +	struct device_node *np;
> +	int ret;
> +
> +	np =3D of_get_child_by_name(core->dev->of_node, "video-firmware");
> +	if (!np)
> +		return 0;
> +
> +	info.fwnode =3D of_fwnode_handle(np);
> +	info.parent =3D core->dev;
> +	info.name =3D np->name;
> +	info.dma_mask =3D DMA_BIT_MASK(32);
> +
> +	pdev =3D platform_device_register_full(&info);

[Severity: Low]
Can leaving info.id at 0 cause a platform bus name collision on
video-firmware.0?

Zero-initializing info leaves info.id at 0, so platform_device_add() names
the child video-firmware.0 in the flat global platform bus namespace.  If
another AV1E instance or another Qualcomm video driver registers a
video-firmware child with id 0, bus_add_device() fails with -EEXIST.

Setting info.id =3D PLATFORM_DEVID_AUTO allocates a unique device name and
avoids the collision.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D7
