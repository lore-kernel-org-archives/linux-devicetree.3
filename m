Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749742;
	b=NmOmOkN/aJsZJlvw2PNNM5E4Et3FHPzhVjUHTv5lhXYySSl0iBWxIJGhJHGl09+pAz5D
	 NmXlIvwS1cfodqR5bslq0HGhspd6rS8xanzZQ3zhsa0351JZam6uWC4Ld0x0qgFjTAde8
	 DUdMgSMX6WDZwoHxYVmcFi4LUUZ9nTPYN+PxhN3G7wuJP/UzBnfYzB0A71oJ3MOTWEV1h
	 W//kHI8hxNScuMCJCotiAuDP2iJVb+P6kPVUqbE/aFFGrSDUbjBWDr36ZRvSQ/IMQO5K5
	 hzTP30tj0taeWGRK39qy0cUSihB6kkEw2a4BnWCx39XxFdc7BJIF46qVgsCfVE+UIkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PghPa6Wl8qyQnuu1ZAd/GOsb6SgdtL11MmxVjv3u6Ug=;
	b=twUvi8uIJ8+MgNz5lJ2g6so62kmCx/vRnZa8/79xlHY581q5s3SYfQYygVnPFdPXrdPO
	 5718h0J+i1NPze8dsrBoQL1ZtM+miPqFNJPxaPYiqQaGPldaRUNj8rwg/LqRIL3yyIxPn
	 UkQ3lwibcaU4WOyP/VXYOIRgO3iFWRlXZ2TA3DYzLgKTCQbAjFpbLVg+ZlTN5jvcHQdW8
	 iYoajhjTuEi41lAaS3zTs7ow14EMS+hbzbf+dNVcPQbQxmVrx7WsZKWfwmrbwj57mBCbe
	 xxKhQPju1NkfKO/B6h1O/fT3Ax6IAjDTuoMtgBRBeko7feOW0y3cRC33BCjnRMpQaXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJU2vYj1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37756606A681
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 17:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJU2vYj1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9CD1F00936;
	Tue,  8 Dec 2026 17:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749742;
	bh=PghPa6Wl8qyQnuu1ZAd/GOsb6SgdtL11MmxVjv3u6Ug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RJU2vYj1w0MZiawIM1HppB3PZ2l50aOOb+CzRamRMjuikN+G5j6kF3/d1ym5TQPyR
	 zKzwlBPCplZMKuGqQhy0xQk/126OfD09U7T4KKbDZgh/sj40J6Cwuo2C0fDX1c0OOA
	 kceGw57dIA6n0GkhzRNEsFQTVULpBTXzqi+40EmRmW2f7hdzwRrqQQhfr0UPE108Nh
	 lg+q7m8PGNo0xa8UlvGqEYl7RdS6MlLpsVG7yRUpdjVd7tHGTKOx85rZ6ooKtJCKB+
	 /0Iw4s2EytdiZ1+Axh+DMMkDjeuDIxviGtqUhjAfKVck9kyTyL61HBKulY4J6qt1O4
	 wVvO7jZ8WhNrg==
Message-ID: <sashiko-outbox-257141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] ARM: dts: rockchip: Add support for RV1106 and
 RV1103
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weihong Guan" <weihong.guan@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208165948.1280063-3-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
 <20261208165948.1280063-3-weihong.guan@gmail.com>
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
Date: Tue, 08 Dec 2026 17:09:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: dts: rockchip: rv1106 saradc reg size 0x100 truncates v2
  registers
--

commit 1ded8b7bafc004f35b0676b382a319c31b7ddcd6
Author: Simon Glass <sjg@chromium.org>

ARM: dts: rockchip: Add support for RV1106 and RV1103

This commit adds the base devicetree files and pinctrl definitions for
the Rockchip RV1106 SoC and its RV1103 variant.

> diff --git a/arch/arm/boot/dts/rockchip/rv1106.dtsi b/arch/arm/boot/dts/r=
ockchip/rv1106.dtsi
> new file mode 100644
> index 0000000000000..5c164f1cf1fd7
> --- /dev/null
> +++ b/arch/arm/boot/dts/rockchip/rv1106.dtsi

[ ... ]

> +		saradc: adc@ff3c0000 {
> +			compatible =3D "rockchip,rv1106-saradc";
> +			reg =3D <0xff3c0000 0x100>;
> +			interrupts =3D <GIC_SPI 62 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&cru CLK_SARADC>, <&cru PCLK_SARADC>;
> +			clock-names =3D "saradc", "apb_pclk";
> +			#io-channel-cells =3D <1>;
> +			status =3D "disabled";
> +		};

[Severity: Low]
Is the 0x100-byte reg size for saradc too small for the v2 register
layout?

In drivers/iio/adc/rockchip_saradc.c, rv1106_saradc_data uses
rockchip_saradc_start_v2() and rockchip_saradc_read_v2().  On every
conversion, they access the v2 interrupt and data registers at offsets
0x104 through 0x127, past the 0x100-byte aperture declared here.

While bare-metal Linux currently masks this because ioremap rounds up to
a page, it leaves the driver accessing outside its claimed resource range
and breaks bounds-checked consumers.  Other Rockchip v2 saradc nodes use
a 0x1000 or 0x10000 register size instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208165948.1280=
063-1-weihong.guan@gmail.com?part=3D2
