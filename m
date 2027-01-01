Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798683;
	b=jESigD5cA5AOSLFamKIoCEmQARrmR3PpUFX1lE6LUB9/wWakW3LLyVPEgaW4LFz+wz2m
	 E7yD0A5mEstFebn+8tnGW8YS9h93B9tVliBN+xo+WQ0qmZAhUcARhn4BV1u9p+JUu9Otz
	 xF5njITfzEU/NyW6+hVbYfQBi7L9qgWftZI7371l5SJ882DvmfXV+HLC5gxsJ7a2Z6mZj
	 XysU/dpXJMJo2rp15p9BrSPCkqdBOtS0pBPSChYZTzMT+cRZfKTZ6B+xRwWnbpyPYBtvb
	 /W+71dcH6Ep51brpDV4Ynp3tihU8XbYWikFJSooRMwlYahwdAg97Q0tEUKVj3y9WE7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798683;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=lDSnSmGGKOPha8JtdQ3BX0QBFx4xzWPIc9E3+G1l1yI=;
	b=UC29jOHce3Ozq20hfTw/aoVaRNSEGB4DVVFhOg6dpXUz5VSaiZaOQiW2RNSZJPcTgvhE
	 i3HQ5dI7BDTih2bNBptyaiXtMw7wdHz2ImGanLz4F9VOCo5/BgMX2/C2FZc8JpY5nifFu
	 Iwhv4dMaUn4k988x+Cl2uc242/F/82NaknKaNBeI6OC0yn7W3YDu7a7tqR7BqKbV6r4hP
	 4gtmkmdwhWntjX7ooav8NryV5LqbFhtUxMJlJe7xMt2UNVLhkRKo6EM/ATBwhnZGSvuDt
	 oAujvTbBTmbflZUU5z6UF95AJsr0NuUb7xBfOk5ApD+54A6F7bCH9CocaI/d/TyE3xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="Lb/6mYOJ";
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8F8606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 10:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Lb/6mYOJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798798680; x=1799057880;
	bh=lDSnSmGGKOPha8JtdQ3BX0QBFx4xzWPIc9E3+G1l1yI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Lb/6mYOJ9nebvsHG2Jj23UtbtY5j1x1hVAZdlPdnfRhcYk+n2f5lJcZmiHgBuY6rD
	 HpXynFpGWnZEh/1xm39JIawwqzWVBNxiqyjBj8wgBZG1g4UAZKYigPwYvJ1PQld7yC
	 mAy4yT9+iOXBEVILJxNrAgZo157cG26+G/1GhH+r3xl9y2z1WDza7C1D08DRghGn6g
	 NKpIeK9/tb0yOYBHy+KtYkXz6oUnHTfQ1ZZaQXLXVE61M8KhyuABaRm9r3RO/TP31e
	 FPzARS2fZGAZNoaO1sd0Wd7CxbJIZ6/xPXSlWgm7SwV1XuDyOifM4JLWK42eZHcLNe
	 WcoM4vq2dpYbw==
Date: Fri, 01 Jan 2027 10:17:54 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 2/2] arm64: dts: mediatek: Add Volla Phone 22
Message-ID: <70v3F-BLpDWzhqkzbR4MsD_73M4t6tH15bQ0-3KNvZDOxR4Ea-07k8BAp8sWfnp1tHTyOvXYxVePNRAeCt-ho9nUWPQHhbbgJqtYndHhFTw=@protonmail.com>
In-Reply-To: <20261231-mt6768-initial-v1-2-fa7d7b7e6a12@erikinkinen.fi>
References: <20261231-mt6768-initial-v1-0-fa7d7b7e6a12@erikinkinen.fi> <20261231-mt6768-initial-v1-2-fa7d7b7e6a12@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 8ad94473f8fd462ea8699efb46f352e6481615e4
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

On Friday, January 1st, 2027 at 2:51 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> Use the MT6768 description for the MT6769Z-based Volla Phone 22. Enable
> UART0 for the serial console.
>=20
> Reserve 384 KiB for Arm Trusted Firmware. The bootloader supplies
> the RAM banks and the remaining reservations, which depend on the
> firmware version.
>=20
> The stock firmware stalls when Linux enters the shared PSCI CPU sleep
> state. Disable that state on this board and retain architectural idle.
>=20
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  arch/arm64/boot/dts/mediatek/Makefile         |  1 +
>  .../dts/mediatek/mt6769-volla-mimameid.dts    | 43 +++++++++++++++++++
>  2 files changed, 44 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dt=
s
>=20
> diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/=
mediatek/Makefile
> index 4fe50c95321f..713b403d55a4 100644
> --- a/arch/arm64/boot/dts/mediatek/Makefile
> +++ b/arch/arm64/boot/dts/mediatek/Makefile
> @@ -2,6 +2,7 @@
>  dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt2712-evb.dtb
>  dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt6755-evb.dtb
>  dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt6768-xiaomi-merlin.dtb
> +dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt6769-volla-mimameid.dtb
>  dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt6779-evb.dtb
>  dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt6795-evb.dtb
>  dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt6795-sony-xperia-m5.dtb
> diff --git a/arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts b/arc=
h/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts
> new file mode 100644
> index 000000000000..a44f74752045
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts
> @@ -0,0 +1,43 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
> +
> +/dts-v1/;
> +
> +#include "mt6768.dtsi"
> +
> +/ {
> +=09model =3D "Volla Phone 22";
> +=09compatible =3D "volla,mimameid", "gigaset,gs5",
> +=09=09     "mediatek,mt6769", "mediatek,mt6768";
> +=09chassis-type =3D "handset";
> +
> +=09aliases {
> +=09=09serial0 =3D &uart0;
> +=09};
> +
> +=09memory@40000000 {
> +=09=09device_type =3D "memory";
> +=09=09reg =3D <0 0x40000000 0 0>;
> +=09};
> +
> +=09reserved-memory {
> +=09=09ranges;
> +=09=09#address-cells =3D <2>;
> +=09=09#size-cells =3D <2>;
> +
> +=09=09/* 384 KiB for Arm Trusted Firmware. */
> +=09=09secmon@4ce00000 {
> +=09=09=09reg =3D <0 0x4ce00000 0 0x60000>;
> +=09=09=09no-map;
> +=09=09};
> +=09};
> +};
> +
> +&cpu_sleep {
> +=09/* The firmware stalls when entering this state through PSCI alone. *=
/

Why not use firmware from the mt6768 series cover letter? There's no
benefit keeping stock, since you can't even power down the device
without cooking it.

Best regards,
Roman
