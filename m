Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550051;
	b=PLe/5drn5Wt/ePQQJpo2Ku2QX+0y7gRN5GKA3bmN3uKnHiXWWq1SGei9JXSguh+GBLfe
	 yt2FwCLP4RqS1wfTlGeCybqgp4UcJDI2gv2w/7tLYbnvyoSyc8Kv/sK24GaDR2cH1/CkH
	 6HBUwNhDmK+8bFAZKcT0SRM8/1vOVqYB2MKUROJThpudeY9eBB8NOwblTI1QhOQnvq7oF
	 IFva9ndCD8R0qoq/tIukx+aDuhPpLxlwxfKCTfVN+QU7JEL46K6UZ4Q2rLPnApBMyJDJu
	 TjHadqv1tJKFrB9/g35f1ZCCgDxOh/igu2vxs5iUYArdn0E01AAYO8jvK7kOo/+qHNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xm7+zCdpSL+V3h+kuVTx1x6pWjdY1yg+QEE1c7KHCFo=;
	b=HLJRQVOxq1e6gH73uexuCvcP0P+nYJOG1ZgZaX5Ephu22K43Ety5f7saEr7m+7rVjplI
	 HZib9jZY9quRGmJ90//J/ycWaAcVkoO+DvYJx2L+YscUJRrKPAgbE1s72e+ZfCVm7LFWA
	 rFrJAVlKa/J0rbjKbL/rXAJauICiyfZsziYPRN6NyvEL1FHFrukzNFYzQN16Vfc4DpCME
	 GONaZvV+s6JwJZquyNJbRnI+oN2D3gX1Ew4XkJlQ2j6JzjlfhK+bD11+BjZkwq7nZ+Ii5
	 6tf9kh6Mw+uzCq5Whpxr7NFv9BmQ2rcjG+g+d+5R5Sg12UKPiEQOkjySrUjx2WAtdlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/eLmxs2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFA3606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/eLmxs2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35231F000D9;
	Tue, 29 Dec 2026 13:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798550051;
	bh=xm7+zCdpSL+V3h+kuVTx1x6pWjdY1yg+QEE1c7KHCFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G/eLmxs2jwH6oSyiCJP5YNIOpSJiYJ43beQE3+4s2MG/1Cch+CDki4jy0Z36bA5eF
	 a3cIGfqyjgvOXspLsRQxNEyTtaG/hh9iPD8Cru9YH+JgPaitcj43diM2gbgWPm+RmW
	 T6E+dtG9ktEQzKUQdhtRFjbotTvI+UYMGPMyvsqfLQE1b9rx55xCT7vyta+v6yM583
	 37+997kveLQFdCOyNE1aVCHCMTTUR2Zw1MOdRQHMXBiefcXwQfaYjhE5bexWXq74Qq
	 Z+uwaCD9cFivkFrZ637Q3c35tV9slpeeQCEKDaQDh0g+TYjg8fsABkEPTKI0doXgGr
	 rGrlhh9hIEqfw==
Message-ID: <sashiko-outbox-291584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC
 nodes to SP7021 DTSI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Gaylard" <ag@ffroot.co.za>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229130311.189856-4-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
 <20261229130311.189856-4-ag@ffroot.co.za>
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
Date: Tue, 29 Dec 2026 13:14:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: sunplus: renaming Demo V3 LED breaks userspace
  sysfs ABI
--

commit 1761cc7f9f1bdfce7d01fa60e0ea904d9e94a92d
Author: Andrew Gaylard <ag@ffroot.co.za>

ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI

This commit adds PWM, watchdog, and eMMC nodes to the SP7021 DTSI, moves
the memory node into the DTSI, removes unused board-specific pinmux
nodes, and moves the gpio-leds node to the Demo V3 board DTS while
replacing its label property with color and function.

> diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts b/arch/=
arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
> index d5c5ffc205657..a6331087458c8 100644
> --- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
> +++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts

[ ... ]

> @@ -23,8 +24,23 @@ chosen {
>  		stdout-path =3D "serial0:115200n8";
>  	};
> =20
> -	memory@0 {
> -		device_type =3D "memory";
> -		reg =3D <0x00000000 0x20000000>;
> +	leds {
> +		compatible =3D "gpio-leds";
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&leds_pins>;
> +
> +		led-0 {
> +			color =3D <LED_COLOR_ID_RED>;
> +			function =3D LED_FUNCTION_HEARTBEAT;
> +			gpios =3D <&pctl 0 GPIO_ACTIVE_HIGH>;
> +			default-state =3D "off";
> +			linux,default-trigger =3D "heartbeat";
> +		};
> +	};
> +};

[Severity: Medium]
Does dropping label =3D "system-led" from this LED node break the userspace
sysfs ABI on the Demo V3 board?

Since commit f6639994a6dd ("ARM: dts: Add Sunplus SP7021-Demo-V3 board
device tree"), this LED has been exposed as /sys/class/leds/system-led.
With label removed, led_compose_name() uses /sys/class/leds/red:heartbeat
instead, so existing userspace referencing the old path will fail with
ENOENT.

Keeping label =3D "system-led" alongside color and function (while still
renaming the node to led-0) preserves the existing sysfs name because
led_compose_name() gives label precedence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229130311.1898=
56-1-ag@ffroot.co.za?part=3D3
