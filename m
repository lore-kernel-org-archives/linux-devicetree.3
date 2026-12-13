Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185005;
	b=AUWMf8UY8XJ7tkTw6CGUT7Yat1VMNC3sT+nieby1QwDIn8EctXNpjT9MB473P0Sr+ftB
	 15SzP0BPQiP4quaW7hDRMhArMjebWSamWA/OtixjnRny+X4q6JFIl3NmEB6JVspNj/YEz
	 swM7PlU6EJMMh+Ihbef4Gg9VZn8LBe67zUzvI9boOWO8jgTpAQCP/llXDLhypN/jRRrmb
	 zdy/dBAFZf2wCe+pgMgdgboOFPBcdkfMStkS+hcgImfy1UnfVbRyPcgZyLrUnhys+794w
	 6yMQCLOBnhVgSnsB4DqgPNl02A4Zi23wiv7aXnEG4rvfA8zyUiK3XfRbckY3N92NbnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185005;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yhG00w6LLLGGr6ny7SbMGpeZhUQDSkZ0NlzLaq5Lqo8=;
	b=fUc2aSLYZW3qTMx436Ch3OfQHIlB/FX+BzpfGSr/6eum8BynNBHg7U3sFmV7aeqV6uTy
	 3YAOn6NB2HBecEhtUQXh3UpnwA/PgG0luaomecPfPfiMkE1W94VAmhqvJ5HAueryx7JCA
	 fk5QDuWJtzzodZRMnTCMv6UHGWtq1x836ijlKQO2wyVaah9Y6jO0tX/NZO7r6+vX2MY3c
	 cbz33TG9wCmR14CvDBhIme8Z4bVBpCNW/1KFB31pepKcPldJQuNW2ftS7T/JvsYazlhGI
	 i3mHYSfO8Za5i6cWLHok4KO04Ro1pBYk8JSqcKoSJrpZGrdqeNBa4GOx1n9EXTBcNSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvHRY9yC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2A4606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 18:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvHRY9yC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23E821F00936;
	Sun, 13 Dec 2026 18:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185005;
	bh=yhG00w6LLLGGr6ny7SbMGpeZhUQDSkZ0NlzLaq5Lqo8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SvHRY9yC+1I/ESd01Etv4QayRNM52e58m3ltvuomHdi5g5N152P7tV0h8tntbPIiG
	 ki9yUnmF75VtqSgwv1C2p7VabTNVCgH+fD6gwCNO/lQ36+Ar8RctfgRJFsU+apCf0K
	 05wsmBOi6nut9NfxzupsZ8WHDPJtTUOPu0yy3MdAyNIFzlBSJZgUtsQatJcuK1fDHY
	 Cek6f3MLorFFOqrxJr2p3LAZDJlcou9T+VoolNTpg5eim7Jv8K8tJNPUrFZNxq9k5E
	 XBKf2DmbiP1piJJZt4ZOlGvQ98Rq92XsBOWNEOzi9/qBgXorLQKw5B26D0mWldJ4TX
	 HJSiU12iB9wzg==
Message-ID: <sashiko-outbox-267138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] ARM: dts: aspeed: Add NVIDIA VR-NVL BMC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacky Huang" <jackyhuang@nvidia.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213175224.479259-3-jackyhuang@nvidia.com>
References: <20261213175224.479259-1-jackyhuang@nvidia.com>
 <20261213175224.479259-3-jackyhuang@nvidia.com>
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
Date: Sun, 13 Dec 2026 18:03:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: missing schemas for usb955,cf11, usbif955,cf11, and
  usb424,2422
--

commit 4cc2a83fee2066d5cabcab821e17028a710bfe94
Author: Jacky Huang <jackyhuang@nvidia.com>

ARM: dts: aspeed: Add NVIDIA VR-NVL BMC

This commit adds the ASPEED AST2600 BMC device tree for the NVIDIA Vera
Rubin NVL72 compute tray and registers it in the Aspeed DTS Makefile.

Link: https://www.nvidia.com/en-us/data-center/dgx-vera-rubin-nvl72/

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts b/=
arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts
> new file mode 100644
> index 0000000000000..71df6c393603c
> --- /dev/null
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts

[ ... ]

> +				/* BF4 SMA */
> +				device@1 {
> +					compatible =3D "usb955,cf11";
> +					reg =3D <1>;
> +					#address-cells =3D <2>;
> +					#size-cells =3D <0>;
> +
> +					bf4_sma: interface@1 {
> +						compatible =3D "usbif955,cf11.config1.1";
> +						reg =3D <1 1>;
> +						#address-cells =3D <0>;
> +						#gpio-cells =3D <2>;
> +						gpio-controller;
> +						#interrupt-cells =3D <2>;
> +						interrupt-controller;
> +
> +						i2c77: i2c {

[ ... ]

> +		hub@2 {
> +			compatible =3D "usb424,2422";
> +			reg =3D <2>;

[Severity: Low]
As reported by Rob Herring on v4 [1], are devicetree binding schemas
missing for usb955,cf11, usbif955,cf11.config1.1, and usb424,2422?

For the seven SMA nodes under ehci1, silabs,cp2112.yaml only allows
usb10c4,ea90, and usb-device.yaml neither matches usbif* compatibles or
interface@1 nor describes gpio-controller, interrupt-controller, or i2c
child buses.

For hub@2, microchip,usb2514.yaml does not list usb424,2422.  Without
binding schemas covering these compatibles and properties, dtbs_check
validation will fail on this board DTS.

[1] https://lore.kernel.org/r/20260728143952.GA2121505-robh@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213175224.4792=
59-1-jackyhuang@nvidia.com?part=3D2
