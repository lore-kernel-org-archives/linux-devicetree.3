Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582631;
	b=wYgDbHAhnodPh+1MGDHKIxpt0+lLLNvhPP5bkWYL1vB/t+rIoekKqdMfliRzNVGhjcSU
	 EVR9oqqMaVsyswYXOLaJKaMJMjLQCo4jrdBjRaUw0pBZHWdHRGOUQ5XVrSJxoVvOKx8Zm
	 1SCVrPiUvNemCdD49WmYCaHyxi9Ivba7CJCviVUvEsCaYjl6m+QNiQcsif5RAGLI+wX3e
	 g8GAERYuU9Y8nhCjcyIu79mDKHyHjEmeeEzgAjJ6hmsV2k0qO6L+S7VhKv/WIyySCszIB
	 y6ny+SRfqTbbY0Pubg98TflZUW8X+/8aHN0E2IVccFBCs1CbetsfSsk357Puc54MQXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SREGlXeU5jCboslI5n65cL9ijkSGrS+lwcdxuNDZ46I=;
	b=jOLfeoc1xbDBQshhZMuHpGRfUHuvQgTlw0BRgQsaAgaLsvRyQZn+MHA7ApzV1tl9Htgw
	 cHPCbyiUzyqijXZNVe23tlexr8RvMalpGpiA2O5RueEVVl2tiM49h5wuZDso1B145dNSU
	 BHYkl6X+eMwtZumGxtXgZt9SpLPvKqt4Qh2K/LDWZjc6/2/DcoXJ7/K3esfZu9WH8bye8
	 NiFUvwnjYq7HUYOee3dNiVPnb08pyOt5SicDBtpe+p/lBLt2h42etjkfmSTZ6ajpSHcsP
	 3IA0z9P21Y+NAwhhI+Tbi/b/7P8xqFaB5AWdgxmWv02foyMT1pw+3RjquKGgVpuXysg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uvk1071H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28B3606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 18:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uvk1071H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40F9A1F00A07;
	Sun,  6 Dec 2026 18:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582631;
	bh=SREGlXeU5jCboslI5n65cL9ijkSGrS+lwcdxuNDZ46I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uvk1071HWh9w4GAUdCI4dnitSrHtmuJLohPRHWGeL//DisNsndsrADnrNST51DISa
	 CQ2Xqa8v0fgWfUSqUSGHRJAbd0WoJReksG3w5Ac6C87NIjKWuP7KRVZlTO3e1cKvlr
	 exwF9YLm2u882UEKD7+jyz/0Ua7mvS6fl2+N+IwMrVkTBOY2L0HQbhtA71jPCHrQS4
	 8NpTBzyCb5iPsostfgb/IbCJEuLsloX6IIr0NomfhzW9dn+pE37ALQQkGVNS51Lx9P
	 h+bpCZ8VjZ7GCLjtA+FdI1gCfgwexSIUGGxeN2K0DOA1nzfZSi7M676IBPXlFouMD7
	 Qnd/K2yFEBR5Q==
Message-ID: <sashiko-outbox-252718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 2/6] ARM: dts: aspeed: Add ASRock Rack B650D4U
 BMC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanth Kumar Padarthi" <prasanth.padarthi10@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206182304.105150-3-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-3-prasanth.padarthi10@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:43:50 +0000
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
- [Medium] ARM: dts: aspeed: duplicate serial alias for uart5 on b650d4u
- [Medium] ARM: dts: aspeed: b650d4u omits pinctrl_fwqspi_default on
  quad-SPI fmc
--

commit 3eeb26b7e6a782ebfad44f5e3d579f4351b5fcda
Author: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>

ARM: dts: aspeed: Add ASRock Rack B650D4U BMC

This commit adds the AST2600-based device tree for the ASRock Rack
B650D4U BMC and enables it in the Aspeed DTS Makefile.

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts b/arc=
h/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
> new file mode 100644
> index 0000000000000..a4e384588a549
> --- /dev/null
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
> @@ -0,0 +1,135 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/dts-v1/;
> +
> +#include "aspeed-g6.dtsi"
> +
> +/ {
> +	compatible =3D "asrock,b650d4u-bmc", "aspeed,ast2600";
> +	model =3D "ASRock Rack B650D4U BMC";
> +
> +	aliases {
> +		serial0 =3D &uart5;
> +	};
> +
> +	chosen {
> +		stdout-path =3D "serial0:115200n8";
> +	};

[Severity: Medium]
Does overriding serial0 =3D &uart5 create duplicate serial aliases for
&uart5?

aspeed-g6.dtsi already defines serial0 =3D &uart1 through serial4 =3D &uart=
5,
so merging leaves both serial0 and serial4 pointing to &uart5.
of_alias_get_id() picks the first match (serial0) and binds &uart5 to
ttyS0 instead of ttyS4.

If the bootloader passes the standard AST2600 console=3DttyS4,115200n8
parameter, of_console_check() ignores stdout-path and the BMC console
fails to attach.  Dropping the /aliases override and using
stdout-path =3D "serial4:115200n8" would avoid the conflict.

[ ... ]

> +&fmc {
> +	status =3D "okay";
> +
> +	flash@0 {
> +		compatible =3D "jedec,spi-nor";
> +		reg =3D <0>;
> +		label =3D "bmc";
> +		spi-max-frequency =3D <50000000>;
> +		spi-rx-bus-width =3D <4>;
> +		m25p,fast-read;
> +
> +		status =3D "okay";
> +
> +#include "openbmc-flash-layout-64.dtsi"
> +	};
> +};

[Severity: Medium]
Does &fmc need pinctrl-0 =3D <&pinctrl_fwqspi_default> and
pinctrl-names =3D "default" for quad-SPI mode?

On AST2600, FWSPIQ2 (AE12) and FWSPIQ3 (AF12) are muxed via SCU438 bits 4
and 5 and shared with GPIOY4 and GPIOY5.  Without pinctrl_fwqspi_default,
Linux neither muxes nor claims those pins.

If the bootloader leaves SCU438 bits 4 and 5 cleared, 4-bit reads and
calibration on flash@0 fail or return corrupted data; even if firmware
sets them, a GPIO request on GPIOY4 or GPIOY5 clears those bits in
aspeed_gpio_request_enable() and breaks active BMC flash access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182304.1051=
50-1-prasanth.padarthi10@gmail.com?part=3D2
