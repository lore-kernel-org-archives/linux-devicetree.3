Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736400;
	b=xcxS/R1m0czmsX0ihA5jdEtGDnYbMepEbrc0b0/PDskhZWi3w3AD3XojAWv96Z1znIcs
	 FPjmknn7MxA+b3VxkD/P6/qjI+rHN9UQPmumevVyIRsY2yQq2XImHWBiXOecp0BN8KM8k
	 dV0TMwJvGRv3hhHq9v2DzRKwI3wyhaVReWBPZcAz8lJVGWd7sfA2fqJvl6NQuwcMooFqI
	 /Tloyf6TqZMc8FAJx8ccxy4HjpS3oN8B2mJl5jr8Ux6+wBU0arSw/FUeNprzWDVpYNzyJ
	 vXgfTR5YnlP9g6SLP+b/16QfSbPrakTDRxNCmO9yS1HSc1+DbC9EIzTZSW7YcG6fqhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HNP3n3hC+8UsnUzdvB8Gs7HBnQK9UU2flpBsnyrHWf8=;
	b=I/BfXAcLJYAdNIt+ppzFtq5iWlhCw5/Fe6VCLA5w/ivD1g1RJYKLvRzK59pQvX+N7qV8
	 2RS5x9PXdrCjwDi988pQBn555n9ksKFB0l7/EP0ruLXf3UQYRIiE79+RCu++lq5i75cho
	 dFFdnsdMHFHqNKjLHEUTsm0+QobeBpR1TrQZAmWxph9bxlOR2U7mLPf38y/v4DDBRyjOR
	 O/8W9PYXkNbmLhLfTWwIjwxuiES6uzK7ef92EHV1dVghXNeuCeaRZy+8ZB5Uon07/mphf
	 4gNesuEfyGMdzxXFcvVH1flbJEQ3/fIOOU4DmbZB89Wxk5HzIfPs3g0yd4ca3B6LWvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9HefzKs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267EF606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9HefzKs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10AB81F0092B;
	Tue,  8 Dec 2026 13:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796736399;
	bh=HNP3n3hC+8UsnUzdvB8Gs7HBnQK9UU2flpBsnyrHWf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T9HefzKsw+8zOO7IAi+0htW8HieWo1fbIV3qgyWd5LTPK/n2Zr0HiOg4uJ0jFUItm
	 L0qLyAGUibPhx6sUbYnMqPjvquDlnH4P4OmrbGiebgeAOBKUGn0U9HrNVscldcedor
	 nAmKXqZtUHiAZY+q4dptPoPLYbI7gFXGiNUoiAZ2YNJ2/gHhaf5IZ23qdS/d1rLmJ0
	 yGLtOjI2y1KUbcDfYGLUpzW/RCrKBr0o9ZeV+La1QDdZql+asI0fbj52XKLfTxKFXj
	 Lq09kZEhzF9LY/ImchJo2ZC7RbSNP2XB01B68PYpFRVCXxEGd9rxSYzoUStww2A+5D
	 2dlvmFtNcuUzw==
Message-ID: <sashiko-outbox-256624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: ti: Add support for K3-am625
 byteENGINE on byteDEVKIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank Obergfell" <frank.obergfell@bytesatwork.ch>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208130757.559408-3-frank.obergfell@bytesatwork.ch>
References: <20261208130757.559408-1-frank.obergfell@bytesatwork.ch>
 <20261208130757.559408-3-frank.obergfell@bytesatwork.ch>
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
Date: Tue, 08 Dec 2026 13:26:38 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] arm64: dts: ti: undocumented panel compatible
  youritech,et050wv05 on display0
- [Medium] arm64: dts: ti: missing interrupts property on goodix
  touchscreen@5d
- [Medium] arm64: dts: ti: lpm_ctx_ddr omits no-map in
  k3-am625-byteengine.dtsi
- [Low] arm64: dts: ti: non-generic reserved-memory node names in
  byteengine dtsi
- [Low] arm64: dts: ti: disable-wp set on eMMC sdhci0 node in byteengine
  dtsi
--

commit 51da796a539320499d2f6064b3f79b8b70aef1bb
Author: Frank Obergfell <frank.obergfell@bytesatwork.ch>

arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

This commit adds devicetree files for the bytesatwork K3-am625 byteENGINE
SoC module and the byteDEVKIT carrier board, and registers the board DTB
in the TI Makefile.

> diff --git a/arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts b/arch/arm64/=
boot/dts/ti/k3-am625-bytedevkit.dts
> new file mode 100644
> index 0000000000000..09fe2efa2cf9b
> --- /dev/null
> +++ b/arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts

[ ... ]

> +	display0: display {
> +		compatible =3D "youritech,et050wv05";
> +		backlight =3D <&lcd_bl>;
> +		status =3D "okay";
> +
> +		ports {
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +
> +			port@0 {
> +				reg =3D <0>;
> +				lcd_in0: endpoint {
> +					remote-endpoint =3D <&oldi_0_out>;
> +				};
> +			};
> +		};
> +	};

[Severity: High]
Is "youritech,et050wv05" missing its devicetree binding and panel driver?

Neither the "youritech" vendor prefix nor this compatible string exists
in-tree, so dtbs_check fails schema validation.

At runtime, tidss_probe() calls tidss_oldi_init() ->
devm_drm_of_get_bridge() for the enabled oldi0 output wired to lcd_in0.
Because no panel or bridge driver binds to display0, it returns
-EPROBE_DEFER indefinitely and leaves the TI DSS subsystem unprobed.

[ ... ]

> +	touchscreen@5d {
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&touch_pins>;
> +		compatible =3D "goodix,gt911";
> +		reg =3D <0x5d>;
> +		irq-gpios =3D <&main_gpio1 23 GPIO_ACTIVE_HIGH>;
> +		reset-gpios =3D <&ioexpander 7 GPIO_ACTIVE_HIGH>;
> +	};

[Severity: Medium]
Should touchscreen@5d also specify interrupt-parent and interrupts for
main_gpio1 line 23?

i2c_device_probe() populates client->irq on OF systems only from DT
interrupt properties, and drivers/input/touchscreen/goodix.c uses
irq-gpios only for reset address selection and sleep/wake control.

Without an interrupts property, client->irq remains 0 and
goodix_configure_dev() falls back to 17ms I2C polling via
goodix_ts_work_i2c_poll(), generating continuous traffic on main_i2c1 and
periodic CPU wakeups instead of using the wired interrupt line.

[ ... ]

> diff --git a/arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi b/arch/arm64=
/boot/dts/ti/k3-am625-byteengine.dtsi
> new file mode 100644
> index 0000000000000..d5dbb747dbab4
> --- /dev/null
> +++ b/arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi

[ ... ]

> +		wkup_r5fss0_core0_dma_memory_region: r5f-dma-memory@9da00000 {
> +			compatible =3D "shared-dma-pool";
> +			reg =3D <0x00 0x9da00000 0x00 0x00100000>;
> +			no-map;
> +		};
> +
> +		wkup_r5fss0_core0_memory_region: r5f-memory@9db00000 {
> +			compatible =3D "shared-dma-pool";
> +			reg =3D <0x00 0x9db00000 0x00 0x00c00000>;
> +			no-map;
> +		};

[Severity: Low]
Can these reserved-memory nodes (and lpm-memory@9e700000 below) use the
generic memory@<addr> node name instead of r5f-dma-memory, r5f-memory, and
lpm-memory?  Devicetree conventions call for generic node names since the
label carries the specific role, matching k3-am62-ti-ipc-firmware.dtsi.

> +		lpm_ctx_ddr: lpm-memory@9e700000 {
> +			reg =3D <0x00 0x9e700000 0x00 0x80000>;
> +			alignment =3D <0x1000>;
> +		};

[Severity: Medium]
Does lpm_ctx_ddr need a no-map property like the sibling firmware and
secure carveouts?

Without no-map, early_init_dt_reserve_memory() calls memblock_reserve()
instead of memblock_mark_nomap(), and map_mem() only skips MEMBLOCK_NOMAP
regions.  That leaves 0x9e700000..0x9e780000 mapped as cacheable Normal
memory in the arm64 linear map even though Linux has no consumer for it.

If board firmware firewalls this range or accesses it non-coherently across
suspend/resume, Linux accesses or cache lines covering this region could
corrupt saved LPM context or trigger an external abort.

[ ... ]

> +&sdhci0 {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&main_mmc0_pins>;
> +	ti,driver-strength-ohm =3D <50>;
> +	disable-wp;
> +	no-1-8-v;
> +	non-removable;
> +	status =3D "okay";
> +};

[Severity: Low]
Why is disable-wp set on sdhci0?  This is a non-removable 8-bit eMMC
interface, and the MMC controller binding
(Documentation/devicetree/bindings/mmc/mmc-controller-common.yaml)
specifies that disable-wp is not used with eMMC or SDIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208130757.5594=
08-1-frank.obergfell@bytesatwork.ch?part=3D2
