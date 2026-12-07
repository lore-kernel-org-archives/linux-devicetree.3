Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678330;
	b=V6NcJeeViixrpEkOJvTvl7ZeadmJk5trF25qvkDsA2EtrgsnZ6nllb1Z4P/DDc0dLUhq
	 0SfA9a8OGHHavKcKrqBlpwSUkO6nKaeksC2rXX4GLftjazjaI2AI1Fmj0Hfz6QmcylnD0
	 crP9I6iQjSm2YbrYO0Cm7LFo69Lp+hESFvPFvVWGe12I8Vq5K+Li6ms6d7ruLErWMkBlw
	 Ez9E211HLzTFJKWZvTAmwXvDopCrq8MqMqkrIkfy6XkBSdNC0DVHckYK71TXsODiFt4KK
	 fcjJP0aS5FXtv34TRBmbw1gAyh+eMe2EtTWIyBgUoWvNzlSXmC4vY5E15/hXbMOh+fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678330;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1sS3805Q+ZmE0W9ieyXRViCsR9RIGYkHiyloSzuOdt4=;
	b=cfz8q1mjxfb+zQsrcIGrKT2CASIB1x8cZFH6XnuLKe9VyMX1Ltqufy4ZcHBsTwS9PEt7
	 N7sqOVfv5Nv9e0H09xTMeZcPY+vkQGS2AfRC7thntgfhSQ+v+Pn0NKy+Rj1BYeCzbY7Uv
	 Dozks60NAbjbxFeGd6KvBTVqKOtFAYHSUwFf9JAPHudIMXWcgh2ers2iHMeubXlyLVCSC
	 20z5hZnmORYN/N31OKHTcdooP6SM7xj1ZpS0m/oiVMeeT12I4rUINoFHY41mZrhmeDv5s
	 sBQf1VlErY2FQz1raBU/FHJFE3Wze7JR9X5CwmMXmpXkQ28lniNjC/jRmCuW3Gka1TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDg26JdS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C12606A33E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 21:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDg26JdS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 242541F00936;
	Mon,  7 Dec 2026 21:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678330;
	bh=1sS3805Q+ZmE0W9ieyXRViCsR9RIGYkHiyloSzuOdt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aDg26JdSGni7WVqR/AIEAApsf9EhrJwx2dgTEo9V74h8iW+7G9Q4E9iBW1hkaHhm3
	 v2mxrpHBHm7ZB4AYiye/5UjhE17IVfJSUtSREBX0gaA5FIbdhvy+lq26j3C0dYeBkO
	 1HKHOwx9kV/BQK/JgW0k6Gjl/+f/Ajuqsu7fRJe3JYmJh40FlaIPTaRgeo+FDqRxpJ
	 cH3Q6x/b+2K/aOLqRWX7ISfVPlg/lEQI78uoUpfR9pXryHIwrTBOwlKeO6/6LOFZ39
	 wMQOPqLd3N9bZE8Uwvpps79GqlEVgc8pawyNnW63OHf20cOQp1xlbwpE24ULMxNExU
	 JgxjUlPPzbi3Q==
Message-ID: <sashiko-outbox-255147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/3] ARM: dts: BCM5301X: drop label = "cpu" from CPU
 ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207210426.70691-2-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com>
 <20261207210426.70691-2-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:18:49 +0000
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
- [Low] ARM: dts: BCM5301X: leftover blank lines and unrelated
  whitespace edits
--

commit de503127d1253a6a8c50eeafa04d06629f922838
Author: Rosen Penev <rosenp@gmail.com>

ARM: dts: BCM5301X: drop label =3D "cpu" from CPU ports

This commit removes the unused "cpu" label from DSA CPU ports across
Broadcom Northstar devicetree files, along with port nodes that only
existed to set that label.

> diff --git a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi b/ar=
ch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi
> index 2d2e7e5812914..0f563a3950d6a 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi
> @@ -152,17 +152,8 @@ port@4 {
>  			nvmem-cell-names =3D "mac-address";
>  		};
> =20
> -		port@5 {
> -			label =3D "cpu";
> -		};
> =20
> -		port@7 {
> -			label =3D "cpu";
> -		};
> =20
> -		port@8 {
> -			label =3D "cpu";
> -		};
>  	};
>  };

[Severity: Low]
Deleting port@5, port@7, and port@8 here leaves three consecutive blank
lines before the closing brace of the ports node.

Deleting port@5 also leaves two consecutive blank lines in:
bcm4708-buffalo-wzr-1166dhp-common.dtsi, bcm4708-buffalo-wzr-1750dhp.dts,
bcm47081-buffalo-wzr-600dhp2.dts, bcm47081-buffalo-wzr-900dhp.dts,
bcm47081-tplink-archer-c5-v2.dts, and bcm4709-buffalo-wxr-1900dhp.dts.

[ ... ]

> diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts b/arc=
h/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts
> index 393a3994c3f31..7ceb53582eb28 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts
> @@ -47,7 +47,6 @@ led-usb3 {
>  				<&xhci_port1>;
>  			linux,default-trigger =3D "usbport";
>  		};
> -
>  	};
> =20
>  	gpio-keys {

[Severity: Low]
This removes an unrelated blank line inside the leds node, and the same
unrelated hunk appears in bcm47094-luxul-xbr-4500.dts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207210426.7069=
1-1-rosenp@gmail.com?part=3D1
