Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178625;
	b=hUuHbaIuaZNWhqrpqMT0/LArjkbd0I2rOwILG/Tn59xSd7bShQQ2yxE7NA4CH6mLbRmg
	 GB+6G2WGq6YdHHvelonOkbMtrbyU1i4xGXLV4YovP/54XSoWqspsUhhnxdwjJGs+cYddp
	 VQnejq/G/krdrd8sij7oMi5LtNLejlhc4skIsf2ZZpQnptRhpKSFHnlCRQc9+xAQVYoF+
	 36ZM0qh+eNB2kEF2Ire8rGyQXNZWOuCqblw60FfvmCAJyZSJLoARjkjmaQQmkyrjp8V4d
	 T1N/NklNc2bvYfZPgXq8l6H8ntXJx0fiwc8lhulZLuwJJt+1eEIvEbi/tqQ96+B3o6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VHkx+u2F45kfcrRwHuNUEGl2+yp6f/RsPL8rAwsr57g=;
	b=ko+PM4QhFlgGfVYEOJNNrrjojTtZfiFokqWFyg49W0AtrycDzhIwN0+s68p1NI0lxivo
	 ZAAO/+f6JWGFkTaAFIZjXmaeb/SR2l6uN+zYwLWgi0Y0heL7JpOWK6FDuM1pru835tTgu
	 fYR0COtCqrdJZNGB1FWIFe0HuPaWOlitnjf8ZqOiC2D4zSt9FC8Tm5JKbFi+yF4p1QEi3
	 CAYxHSTB2q88Ow0/j5XgwoM0hsSpO7qZ9K+Zf2GcK8YIL3ksH5DD5K0qrx6z7v1JMuYQF
	 H1H1ucHFCwZ5YNYc5Y8l6s4W2GyS4R8Gv1u6RLmU28KV1r7reABJ3RGlilwQJcCXCdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ew99zz9o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F795606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 16:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ew99zz9o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D09361F00936;
	Sun, 13 Dec 2026 16:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178625;
	bh=VHkx+u2F45kfcrRwHuNUEGl2+yp6f/RsPL8rAwsr57g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ew99zz9ooxp3Px2B8vVkPRXv05mODzFVJffbiPgWpKZeb8NstF23VLIO1qQQrlJs/
	 NibBvTt0bpb/kPrlZpaLN7SZS+aJAxP8wFg0w98ptU/R63aDwMTifJZWIfD3Kf9axP
	 8gB/CpyfX5IuG33nBFPUIlyenvExvxgjtsjWvl4IgbiU037S4Bhmi5T+N7mp1+byaC
	 m0o3DxSTuJv1pX8J/kgMX0Ce9PA78aO3H3nC/PxCSagz4+k5eWdSQxVOawaBcS9wN1
	 1GlGTSh01JQDQRliHJuL3uiwql05a1a4/aMrPihcdgrgiy0toXWxnT77zheFZovgwI
	 W+GbQdaJmAK7Q==
Message-ID: <sashiko-outbox-266936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] ARM: dts: aspeed: Add NVIDIA VR-NVL BMC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacky Huang" <jackyhuang@nvidia.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213160505.441064-3-jackyhuang@nvidia.com>
References: <20261213160505.441064-1-jackyhuang@nvidia.com>
 <20261213160505.441064-3-jackyhuang@nvidia.com>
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
Date: Sun, 13 Dec 2026 16:17:04 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ARM: dts: aspeed: i2c0..i2c15 use clock-frequency instead of
  bus-frequency
- [Low] ARM: dts: aspeed: leds use deprecated label and unused
  leds/common.h header
- [Low] ARM: dts: aspeed: unreferenced 16 MiB framebuffer
  shared-dma-pool node
- [Low] dt-bindings: missing schemas for usb955,cf11, usbif955,cf11, and
  usb424,2422
- [Low] ARM: dts: aspeed: redundant status okay on fmc flash@0 node
--

commit 1172a5e9946cf514fa9f9d2eeb3180eb85d4f205
Author: Jacky Huang <jackyhuang@nvidia.com>

ARM: dts: aspeed: Add NVIDIA VR-NVL BMC

This commit adds the AST2600 BMC device tree for the NVIDIA Vera Rubin NVL72
compute tray and registers it in the Aspeed DTS Makefile.

Link: https://www.nvidia.com/en-us/data-center/dgx-vera-rubin-nvl72/

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts b/=
arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts
> new file mode 100644
> index 0000000000000..bead6601f2c76
> --- /dev/null
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts
> @@ -0,0 +1,1655 @@

[ ... ]

> +#include <dt-bindings/leds/common.h>

[ ... ]

> +	leds {
> +		compatible =3D "gpio-leds";
> +
> +		led-0 {
> +			gpios =3D <&exp4 10 GPIO_ACTIVE_LOW>;
> +			label =3D "uid_led";
> +		};
> +
> +		led-1 {
> +			gpios =3D <&exp4 12 GPIO_ACTIVE_LOW>;
> +			label =3D "fault_led";
> +		};
> +
> +		led-2 {
> +			gpios =3D <&exp4 8 GPIO_ACTIVE_LOW>;
> +			label =3D "power_led";
> +		};
> +	};

[Severity: Low]
Should these LED nodes use function and color instead of the deprecated
label property?

Documentation/devicetree/bindings/leds/common.yaml deprecates label in
favor of function and color.  The file already includes
dt-bindings/leds/common.h, though none of its constants are used yet.

[ ... ]

> +		framebuffer {
> +			compatible =3D "shared-dma-pool";
> +			alignment =3D <0x01000000>;
> +			reusable;
> +			size =3D <0x01000000>;
> +		};

[Severity: Low]
Is this framebuffer shared-dma-pool node used by anything?

It has no label or linux,cma-default, and &gfx remains disabled without a
memory-region property, so no driver can attach to it.  At boot
rmem_cma_setup() still creates a 16 MiB CMA region, taking a CMA area slot
and restricting that memory to movable allocations.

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

[ ... ]

> +		hub@2 {
> +			compatible =3D "usb424,2422";

[Severity: Low]
As reported by Rob Herring on v4 [1], are binding schemas missing for
usb955,cf11, usbif955,cf11.config1.1, and usb424,2422?

The seven SMA device and interface nodes declare gpio-controller,
interrupt-controller, and i2c child buses without an associated schema in
Documentation/devicetree/bindings/, and usb424,2422 is absent from
Documentation/devicetree/bindings/usb/microchip,usb2514.yaml.

[ ... ]

> +&fmc {
> +	status =3D "okay";
> +
> +	flash@0 {
> +		compatible =3D "jedec,spi-nor";
> +		reg =3D <0>;
> +		label =3D "bmc";
> +		spi-max-frequency =3D <50000000>;
> +		spi-rx-bus-width =3D <2>;
> +
> +		status =3D "okay";
> +#include "openbmc-flash-layout-64.dtsi"
> +	};
> +};

[Severity: Low]
As reported by Rob Herring on v4 [1], can status =3D "okay" be dropped from
flash@0?

Commit dc7000842137 ("ARM: dts: aspeed: g6: Remove board-level flash
stubs") removed the disabled flash@0 stub from aspeed-g6.dtsi, so okay is
already the default for this node.

[ ... ]

> +/* SSIF (CPU0 host IPMI) */
> +&i2c0 {
> +	clock-frequency =3D <400000>;
> +
> +	status =3D "okay";
> +};

[Severity: Medium]
Should &i2c0 through &i2c15 set bus-frequency instead of clock-frequency?

aspeed-g6.dtsi sets bus-frequency =3D <100000> on all 16 controllers, and
drivers/i2c/busses/i2c-aspeed.c:aspeed_i2c_probe_bus() only reads
bus-frequency and ignores clock-frequency.  As a result, all 16 I2C buses
remain clocked at 100 kHz instead of 400 kHz.

[1] https://lore.kernel.org/r/20260728143952.GA2121505-robh@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213160505.4410=
64-1-jackyhuang@nvidia.com?part=3D2
