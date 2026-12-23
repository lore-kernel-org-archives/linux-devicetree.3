Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003757;
	b=DWEEro1KeLZg+4n3tqTkcsgWOG6Z4Z60G9ohXsvAvW6WNL24ru28cDvnF44Hnz+5mXVT
	 2noz+H2QIdg4o7Y7vCTPwKOsTnyWMNACWTKG8ChBZNopJIcVnEXT4LWUQBsX3YGSzJFrr
	 jcsisowzHHeP88z/kc92J8wRvfx/YV8nct3GU/wlw428ddwy3uYT3aZvt79YIwSy7ia+S
	 D3cDI5WO9MFWEMABF89jPECzZkW9mJ3AUpE70iPq7XPrpdUwgCvA7YKK+IfkJZ9oAGw5x
	 zhRsum18sEOabJFkLeGQZWegJ+Otv7BBZ65f3oBVEtstAeRnJ62fVtSnBelhEKY3U3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iRrN6WAuOwucc/HanUlsYlKZu26g+Bx1ZMEvescFnI0=;
	b=1La5fUlUlDdOlBINamHeBUTB8lmWSgOofWMXcIxpa1ovvs3GeL6CuWGL/D/hyIszgiOm
	 toM7ekm5vHFiHk7UDWiCNOab6rZi76svUiRqoA1pGEboohYif++Dl4FDMNlV8p+o9wT5z
	 wLf2noRFnbKcoIYLmKp5hYuTR+SMLRY6BJLlNDCKDEnyb7Hb5cYC5eGnVpJH5FWxaSIeH
	 uKR2qeY3xc5FLgs1tFC7HrtyExFIf44t1NBgCTPE+MpujXflvGBBvqO80Rg6dEet+2ZH8
	 j1Te26EC/dsXsvAf+6phQrr4dtJFGIHWuUEyEnfNuw7HhS2y2A9L4y+G3uMYwkdtbRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MY8gKMcS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CEA606A33C
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MY8gKMcS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0811F000D9;
	Wed, 23 Dec 2026 05:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798003756;
	bh=iRrN6WAuOwucc/HanUlsYlKZu26g+Bx1ZMEvescFnI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MY8gKMcSd5Rjo7E0CWcUaOVfoel0CqDObk7m7s3OdLwt/C/20ytzGWBjitgBPEJqe
	 9stwokUrRkW/tggNNTqTEeQ22tKpOC6hEHy0txzpLRpYW1+K/PU8CnE4WDhHWR1GW2
	 CsuHv9VhT2+xeGgoSceKxKRFr6eOnn99+Ryw3pzFyBWB+BbKxZXKQz0BVDJmK8tWO6
	 QvhY8J93282cD8yvwDt/wumg9ClmW36evavpNiodwNxjEwjpE7jHB5gcDSnYn1VYpV
	 4rpzYIq2JBNCrjKFME9OvCSBB1mu1Kyrx66yeEt0JlVGHGguQKJy5PXzbEjhk8bApR
	 bxWa58GgeeCHQ==
Message-ID: <sashiko-outbox-285573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2 3/5] arm64: dts: socfpga: agilex5: enable SD
 card on SoCDK modular
Reply-To: sashiko-reviews@lists.linux.dev
To: tze.yee.ng@altera.com, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223052150.441213-4-tze.yee.ng@altera.com>
References: <20261223052150.441213-1-tze.yee.ng@altera.com>
 <20261223052150.441213-4-tze.yee.ng@altera.com>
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
Date: Wed, 23 Dec 2026 05:29:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: socfpga: missing gpios-states on vqmmc_io_reg
  defaults to 1.8V
--

commit b3d24daa4ea20cae5163906a7e5839a205fc2a94
Author: Tze Yee Ng <tze.yee.ng@altera.com>

arm64: dts: socfpga: agilex5: enable SD card on SoCDK modular

This commit enables the micro-SD slot on the Agilex5 SoCDK modular board
by adding the card and I/O power regulators, describing the I2C3 PCA9535
GPIO expander, and configuring the sdmmc node.

> diff --git a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_modular.dts=
 b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_modular.dts
> index a2b707ae6e9e4..067599f331919 100644
> --- a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_modular.dts
> +++ b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_modular.dts
> @@ -34,6 +34,24 @@ memory@80000000 {
>  		/* We expect the bootloader to fill in the reg */
>  		reg =3D <0x0 0x80000000 0x0 0x0>;
>  	};
> +
> +	vqmmc_io_reg: regulator-1p8v {
> +		compatible =3D "regulator-gpio";
> +		regulator-name =3D "sd-bus-io-power";
> +		regulator-min-microvolt =3D <1800000>;
> +		regulator-max-microvolt =3D <3300000>;
> +		gpios =3D <&expander1 1 GPIO_ACTIVE_HIGH>;
> +		states =3D <1800000 0x1>,
> +			 <3300000 0x0>;
> +	};

[Severity: Medium]
Should vqmmc_io_reg specify gpios-states =3D <0>?

When gpios-states is omitted, of_get_gpio_regulator_config() defaults the
GPIO to GPIOD_OUT_HIGH.  Because state 0x1 selects 1.8V here, probing
vqmmc_io_reg switches the SD bus I/O rail to 1.8V while card power is at
3.3V.

This causes an unintended 3.3V -> 1.8V -> 3.3V signaling voltage glitch
before sdmmc probes, or leaves the I/O rail at 1.8V if sdmmc is deferred
or fails to probe.  The sibling socfpga_agilex5_socdk.dts sets
gpios-states =3D <0> with the same state mapping to start at 3.3V.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223052150.4412=
13-1-tze.yee.ng@altera.com?part=3D3
