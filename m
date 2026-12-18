Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598909;
	b=J8hHyscd621MdewfkJB46DLVshdhbDabwck9xaduWZjR+DbTiYg6pHqLrHQRPempJ0St
	 dY9IJjk2U285k8E9wa7sAYpfqu/Pvwjp78HBf09hqW2Gns8Hoy8cfwuuLLAqrvpdsatoq
	 cPpseW9rM+JAljzretafMhkt2Zi5ZXwjRhgSqyAYscIyFoDEkblbeQD9LixWbFvg8Af34
	 qWTpsljm+ErGXVY9zJJ5c6ph6lvzJOz/T28bWxhEUqx+3Dovl3IMDuPwHoCHqaf+0m4RF
	 MED0l77/WiT9XNDhbxusxnJkuYNDyBY+brrc0RtFu/t/8kAf+QEtPNP68es1ms1PoMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598909;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=n8ygoRAl2a3fjT5o4U0Z/o8XkMixQqw8IJ121hp4218=;
	b=isA2YDSXlaXblmwbMjaYMjVLAJZi8kVxVH+uoDQivbo7Er5bUaIxScRwjJwBfucc+9CK
	 A4uz1GiMbq6MM+ze8YpEMIIR243gsmqElTvmKlryfXFOvpI6dz2Q1a7hnk0QbI525e0XY
	 0Md51DppQtE+DzzFalIE8aZdCv1LNWv6nv35/UcRyWqOweg0gvyB1MbLGlE73EAvCkSIH
	 Wet073frHM9EdmxNk4RkyqMJckLZPoYRWqIdRId40JfrkeWji6tJjjxxEfhFPKQ72Kk3m
	 LyD9zUrV4KiXZCklpwUIFRIN0tGZGCXYuJ5C23RsULgzc77Ul7vt/FsSpf5r/fIvVCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zc2khXdZ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E21760A2600
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E21760A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zc2khXdZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 8AF79C072B8;
	Fri, 18 Dec 2026 13:01:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6AC7E6054E;
	Fri, 18 Dec 2026 13:01:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D73D9103C1A25;
	Fri, 18 Dec 2026 14:01:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797598888; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=n8ygoRAl2a3fjT5o4U0Z/o8XkMixQqw8IJ121hp4218=;
	b=Zc2khXdZhabteqljxKCYODRnH+1gFb052/h+m3R+XeGd4Hg/op1syP8b4zLl4AohtzpF8O
	bWi2qrJjgF5NM7OBmbHNa4vDjp0gzpTZQ4WUrLJAN1gW/kO81gRouUdFiMfrAygNwwr2eU
	mB7Njzg/ZJEQsrceAPWvevgoBHvXh6gSUo6BHJ5obRWzF2yMUm4ZJQg4Hrefh64aSI1f/3
	eJ35Py04BYh9wVbnzenP5XJKIQTPT+XbUlV3Hi3Q4llnvB6w8qTthyAtz/GpyCXLKiTDUq
	qhJnPG4uqEcEYgiH+pk+eNloHYrhhiu9dBL05cwWl3scQWJI0xbgZMKfnXejzw==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Rosen Penev <rosenp@gmail.com>, devicetree@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "moderated list:ARM/Marvell Dove/MV78xx0/Orion SOC
 support" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] ARM: dts: marvell: orion5x: describe the SPI controller
 clock
In-Reply-To: <20261212223955.127814-1-rosenp@gmail.com>
References: <20261212223955.127814-1-rosenp@gmail.com>
Date: Fri, 18 Dec 2026 14:01:24 +0100
Message-ID: <87pkuy215n.fsf@BLaptop.bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Rosen Penev <rosenp@gmail.com> writes:

> The marvell,orion-spi binding requires a clocks property, but the
> orion5x SPI node has none, unlike the kirkwood and dove ones. dtbs_check
> does not notice because the node is disabled in the dtsi, but a board
> that enables it gets:
>
>   spi@10600 (marvell,orion-spi): 'clocks' is a required property
>
> The controller runs from TCLK. Describe it, as the other orion5x nodes
> and dove.dtsi already do.
>
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied on mvebu/dt

Thanks,

Gregory
> ---
>  arch/arm/boot/dts/marvell/orion5x.dtsi | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm/boot/dts/marvell/orion5x.dtsi b/arch/arm/boot/dts/m=
arvell/orion5x.dtsi
> index 939259c57e05..0c3868a42cf7 100644
> --- a/arch/arm/boot/dts/marvell/orion5x.dtsi
> +++ b/arch/arm/boot/dts/marvell/orion5x.dtsi
> @@ -82,6 +82,7 @@ spi: spi@10600 {
>  				#size-cells =3D <0>;
>  				cell-index =3D <0>;
>  				reg =3D <0x10600 0x28>;
> +				clocks =3D <&core_clk 0>;
>  				status =3D "disabled";
>  			};
>=20=20
> --=20
> 2.56.1
>

--=20
Gr=C3=A9gory CLEMENT, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
