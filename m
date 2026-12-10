Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914706;
	b=ZmxtrdooPgDNnlvWKECR2sdh47VbU0Rg018gakaGHTYqsrg9prqqDay1pJFphUTxAbUf
	 F6+3CEScioVs81pmrLXl3QKQQ05ed/adeSBQ4xgHS6M/zVNXNbSzGkQDwcWtc+I/UvR7Q
	 yCyQ9GzFssiv8Dr+nBNUvXvVTbR0KW2DUQ4+4/ibt5IPULDU3adK3HyLUlc8bdb7dXXnf
	 Rhu2IhWZJDQaDks1zPwWpF6VPPynnSbcOclFWQFhE2+BNiRs7utV9nYjycQiQP4z3GvHl
	 01amRSy2XPOgaVo1zskUdijVHRm2xS1S8PZnU+KV+uQHQuMI1IUH9vhmytFCXGmXFdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914706;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QLl2gvT3XRbXYQjyYYicl0h5LseJF1KEtwFDUYeTyuc=;
	b=g5xh00CgHgU3kFSL7biTi63dXhcraOddDhavIhkvuansC6031iIaKjRRZ+DVzaqAjljm
	 pMNgLQDReMfN8AdRWMbIByMRY/T9MBdTwaDIIh4Jq9iW2Gd6pOF3g1+Ja0RRuwLC8rzHW
	 6U4X8c/h54snmRweiQiMtff2PstWGRI/qhrpe/En9WSyYL5HRFPc5fJrPpSM/CFWI9lq8
	 IGx3SDSVEvGshfeonyXSy++IKD2cOlIbgmhhgWZ5C0Z68Lhl8N7N7+hAcs/axodXrZ2CA
	 dRU+2H5aKoTshbaIIwbzpmSkA75PNWZxhb+C5KqrxUx6yUbro9BTkmfkP3rqqadItVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H05alCw/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4E9606A6B0
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H05alCw/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8031C1F00A12;
	Thu, 10 Dec 2026 14:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914706;
	bh=QLl2gvT3XRbXYQjyYYicl0h5LseJF1KEtwFDUYeTyuc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H05alCw/6bC47hBXtL3bAWuicNNJUqLzW3yBxJ/xvxr+brBb7hI8SY90igB22IB7X
	 h2q9k42lI6wz4MW2HF6YOqunP2xzNENv/dQjlLH0Fuh4avd9hmrtkWXie6r/XBVhDu
	 fgDUXt3dGN7wUlbSXLoMRit8u46ONP6jDz5GE5dVdGimI6F9QI8gnRFZd8VycSXH+D
	 6RnBW7d8he0NS5Sq+HwcrEiQEQe44TrFpixcRnFIyVU+HlihIf2yuoSR4IWZi8kswn
	 RRD7kPWFADNIzMQnJvS1+j/oEeFdzsezqp+VJLNgUb2WIujPh24GCKrIC8jO6IZUMF
	 OGedyhznQgYjQ==
Message-ID: <sashiko-outbox-261373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] arm64: zynqmp: dts: Wire gpio-delay driver for
 USB hub reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Simek" <michal.simek@amd.com>
Cc: =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJ?=
 =?utf-8?b?Q0UgVFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <c818712987dba8b01a517418acbc797f49e26bf1.1796913299.git.michal.simek@amd.com>
References: <cover.1796913299.git.michal.simek@amd.com>
 <c818712987dba8b01a517418acbc797f49e26bf1.1796913299.git.michal.simek@amd.com>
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
Date: Thu, 10 Dec 2026 14:58:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: zynqmp: misuse of gpio-delay for USB5744 reset
  breaks hub bringup
- [Medium] arm64: zynqmp: dts: 10 ms gpio-delay on KV260 triggers
  udelay() stall
--

commit 7855b629a53913ebbc79be39c215380ebec0d3cc
Author: Michal Simek <michal.simek@amd.com>

arm64: zynqmp: dts: Wire gpio-delay driver for USB hub reset

This commit adds gpio-delay nodes to five ZynqMP Kria carrier card
devicetree overlays and routes the USB5744 hub reset-gpios through them
with 10000 us delays, marking the USB 3.0 peer hub with
post-init-providers.

> diff --git a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso b/arch/=
arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso
> index ffc14b1f871fe..d20b6ea2ad0b1 100644
> --- a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso
> +++ b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso

[ ... ]

> @@ -43,6 +43,13 @@ clk_25_1: clock5 { /* u92/u91 - GEM3 */
>  		#clock-cells =3D <0>;
>  		clock-frequency =3D <25000000>;
>  	};
> +
> +	slg_delay: enable-delay {
> +		compatible =3D "gpio-delay";
> +		#gpio-cells =3D <3>;
> +		gpio-controller;
> +		gpios =3D <&slg7xl45106 3 GPIO_ACTIVE_LOW>;
> +	};
>  };
> =20
>  &can0 {
> @@ -115,7 +122,7 @@ hub_2_0: hub@1 {
>  		reg =3D <1>;
>  		peer-hub =3D <&hub_3_0>;
>  		i2c-bus =3D <&hub>;
> -		reset-gpios =3D <&slg7xl45106 3 GPIO_ACTIVE_LOW>;
> +		reset-gpios =3D <&slg_delay 0 10000 10000>;
>  	};

[Severity: Medium]
Does routing reset-gpios through gpio-delay across these five carrier
card overlays break USB5744 hub bringup when CONFIG_GPIO_AGGREGATOR is
not built in or loaded?

Neither ARCH_ZYNQMP nor USB_ONBOARD_DEV_USB5744 selects
CONFIG_GPIO_AGGREGATOR, and arm64 defconfig builds it as a module.  When
the driver is absent (e.g. an older kernel with a new DTB),
of_get_named_gpiod_flags() returns -EPROBE_DEFER for the unbound node.

devm_gpiod_get_optional() in onboard_dev_probe() propagates
-EPROBE_DEFER, so hub_2_0 defers indefinitely and never powers on or
runs onboard_dev_5744_i2c_init().  On KR260, that leaves the USB-SD
converter for the root filesystem inaccessible.

Also, Documentation/devicetree/bindings/gpio/gpio-delay.yaml is for
external electrical ramp delays such as an RC circuit, not hub reset
recovery times.  microchip_usb5744_data in onboard_usb_dev.h already
provides reset_us and power_on_delay_us (10000 us) in the driver.

[ ... ]

> diff --git a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso b/arch/=
arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso
> index af897c3cd1680..629ef148d6690 100644
> --- a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso
> +++ b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso

[ ... ]

> @@ -78,6 +78,13 @@ dpcon_in: endpoint {
>  			};
>  		};
>  	};
> +
> +	slg_delay: enable-delay {
> +		compatible =3D "gpio-delay";
> +		#gpio-cells =3D <3>;
> +		gpio-controller;
> +		gpios =3D <&gpio 44 GPIO_ACTIVE_LOW>;
> +	};
>  };
> =20
>  &i2c1 { /* I2C_SCK C23/C24 - MIO from SOM */
> @@ -159,7 +166,7 @@ hub_2_0: hub@1 {
>  		compatible =3D "usb424,2744";
>  		reg =3D <1>;
>  		peer-hub =3D <&hub_3_0>;
> -		reset-gpios =3D <&gpio 44 GPIO_ACTIVE_LOW>;
> +		reset-gpios =3D <&slg_delay 0 10000 10000>;
>  	};

[Severity: Medium]
Does wrapping &gpio 44 with a 10000 us gpio-delay on KV260 revA and revB
cause a 10 ms udelay() busy-wait on every hub reset?

Unlike &slg7xl45106 on KD240 and KR260, gpio-zynq.c leaves chip->can_sleep
false for &gpio, and gpiochip_fwd_setup_delay_line() in gpio-aggregator.c
does not set it.  When onboard_dev_power_on() or onboard_dev_power_off()
toggles reset-gpios, gpio_fwd_delay() calls udelay(10000), not fsleep().

That stalls a CPU for 10 ms (twice MAX_UDELAY_MS) during KV260 boot and
revA suspend/resume.  Supporting sleepable delays in gpio-aggregator.c
(such as marking gpio-delay chips can_sleep or sleeping on long delays)
would avoid busy-waiting when wiring 10 ms delays onto MMIO GPIOs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796913299.gi=
t.michal.simek@amd.com?part=3D2
