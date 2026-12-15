Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331306;
	b=HUndizUeuP6OelEIUoafw22TdLLjGMbTkENkXPujtdLJzd8AhA8sZ9/0cAY6c/ekoZmD
	 o6oSzSHc6+yNxYHP8L0resz+2pav9fWt9lw17ZdL1i3IyrAQN7uxrM9a2wqo4k7REIrWG
	 lL73tP2kwT7KAJwi1ctRlNfKjNHF+eEgg4/SwxkUpOsRSs8LdlfwHHufJoqXE8jLeHhik
	 GOp2Dzfhe7afOyl5cDzO9w2/vLbfgVbV0r6wu8YyJBGRflgeAnNg0S8/mDzD8XxkfT95v
	 C6jXRU+5ugRhEATxp3yxh51r96PTHhTbzhnFkmlK+Dkd6pDvDmj5saHqoAxVjHXb9xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331306;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t9Yw2AakZVulqcWNTFdCloKDLzVJ+0jYYCw/k+9dQkI=;
	b=VNzPa2o5JlEU1px8PD3/l4jvestThF5RhitOKdV5LCj3NmJIarolDnYeQZLtLwLKhXEq
	 J8pkI6o6mGahWMNJ1FuRRy0GSi30QdyYfwpu+re91t92Vu8EFr3lfzsAka5YkeGAUC74E
	 GncRJkvAD8v1qLAeH/2TLaRBqOlxZstrs46OwQxgVBPM2hgMiZ/rpoBL3CpD2pBZ5ANLU
	 rPUQzjDVPMJqWmdJVwcEIVS/BRwbaNAz4M+jAQijMc5J644GhovZRo+kX4RiC+kxhGCa7
	 1/cnW6j8uIRKz/w/ljpOkC9Mc59iBKXp/r+zqQZ+33pe2yaun+aWdkqizQaShiR8yLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A1F0MtAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765B9606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A1F0MtAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32CE1F00936;
	Tue, 15 Dec 2026 10:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331306;
	bh=t9Yw2AakZVulqcWNTFdCloKDLzVJ+0jYYCw/k+9dQkI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A1F0MtAGvDOHZewk1eWA6+TT2g5VLZ80dozp3qBo0lNTgWog2ZZlddzsOUpOGQVCJ
	 U2Mee7zPzoOYppX2Kyn5Zv4lsbU661g92pvnWK0Ah40wOlYI2ieiN2hTM4til00Tqo
	 KHnkZx79LOFzAU9KpHyYYAW4RG0cP9xSKrrBnfzCjOpQS1Sj4YDjrI428Rv5+cgrae
	 dTdrOcB8i38k5ogdX/RQ+JKRTLdnetDjF+RsKQM8FwRBvQTxdxidrhLC5EzCr/9mlb
	 3npTBHFUKv5UpXHUa9RK1NBCTbyks+Kxu+oChxqq48LPiOtJ9xyIfo+7E9KqfGsTnZ
	 CHf+qStQNb0ww==
Message-ID: <sashiko-outbox-270401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] dts: riscv: microchip: add initial DT for Motor
 Control Kit
Reply-To: sashiko-reviews@lists.linux.dev
To: "shravan kumar" <shravan.chippa@microchip.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215103242.1039298-3-shravan.chippa@microchip.com>
References: <20261215103242.1039298-1-shravan.chippa@microchip.com>
 <20261215103242.1039298-3-shravan.chippa@microchip.com>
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
Date: Tue, 15 Dec 2026 10:41:45 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] riscv: dts: microchip: deprecated LED label causes color to
  be ignored
- [Low] riscv: dts: microchip: deprecated #address-cells/#size-cells on
  flash@0
- [Low] riscv: dts: microchip: redundant status okay and mpfs.dtsi
  properties
- [Low] riscv: dts: microchip: mpfs-motor-control-kit.dtb unsorted in
  Makefile
- [Low] riscv: dts: microchip: DTS override/property ordering and EOF
  blank lines
--

commit 58a113c7c84eb7625fb97a8531fce14e60369df9
Author: Shravan Chippa <shravan.chippa@microchip.com>

dts: riscv: microchip: add initial DT for Motor Control Kit

This commit adds devicetree files for the Microchip PolarFire SoC Motor
Control Kit and its MPFS095 SoM, and wires the new DTB into the Microchip
Makefile.

> diff --git a/arch/riscv/boot/dts/microchip/Makefile b/arch/riscv/boot/dts=
/microchip/Makefile
> index 43f91cbf338bb..63905a9bdc765 100644
> --- a/arch/riscv/boot/dts/microchip/Makefile
> +++ b/arch/riscv/boot/dts/microchip/Makefile
> @@ -8,3 +8,4 @@ dtb-$(CONFIG_ARCH_MICROCHIP) +=3D mpfs-polarberry.dtb
>  dtb-$(CONFIG_ARCH_MICROCHIP) +=3D mpfs-sev-kit.dtb
>  dtb-$(CONFIG_ARCH_MICROCHIP) +=3D mpfs-tysom-m.dtb
>  dtb-$(CONFIG_ARCH_MICROCHIP) +=3D pic64gx-curiosity-kit.dtb
> +dtb-$(CONFIG_ARCH_MICROCHIP) +=3D mpfs-motor-control-kit.dtb

[Severity: Low]
Should mpfs-motor-control-kit.dtb be inserted alphabetically between
mpfs-m100pfsevp.dtb and mpfs-polarberry.dtb instead of appended at the
end?  The rest of the list is sorted alphabetically, and appending to the
end increases merge conflicts when other boards are added.

> diff --git a/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts b/a=
rch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
> new file mode 100644
> index 0000000000000..5d76b167d19e2
> --- /dev/null
> +++ b/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts

[ ... ]

> +	leds {
> +		compatible =3D "gpio-leds";
> +
> +		led-1 {
> +			gpios =3D <&gpio2 0 GPIO_ACTIVE_LOW>;
> +			color =3D <LED_COLOR_ID_GREEN>;
> +			label =3D "led1";
> +		};
> +
> +		led-2 {
> +			gpios =3D <&gpio2 1 GPIO_ACTIVE_LOW>;
> +			color =3D <LED_COLOR_ID_GREEN>;
> +			linux,default-trigger =3D "heartbeat";
> +			label =3D "heartbeat";
> +			default-state =3D "off";
> +		};
> +	};

[Severity: Medium]
Do led-1 and led-2 lose their color property at runtime because of the
deprecated label property?

In led_parse_fwnode_props(), when label is present the LED core returns
immediately before parsing color.  That leaves color =3D <LED_COLOR_ID_GREE=
N>
unused and exposes legacy sysfs names (led1 and heartbeat) instead of
standard color:function naming on a new board.  Replacing label with
function (such as LED_FUNCTION_STATUS and LED_FUNCTION_HEARTBEAT) avoids
locking in the deprecated sysfs naming.

[ ... ]

> +&mmuart1 {
> +	status =3D "okay";
> +};
> +
> +&can1 {
> +	status =3D "okay";
> +};
> +

[Severity: Low]
Should &can1 be moved before &gpio2 to keep the phandle overrides in
alphabetical order, and the trailing blank line at the end of the file
removed?

The same coding-style issues appear in mpfs095-som.dtsi: &usb, &rtc, and
&mbox are out of both alphabetical and mpfs.dtsi order, &i2c0 and &usb
place status before other properties, flash@0 places reg after the spi-*
properties, and the file ends with an extra trailing blank line.

> diff --git a/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi b/arch/riscv/=
boot/dts/microchip/mpfs095-som.dtsi
> new file mode 100644
> index 0000000000000..e1c4d24fb788c
> --- /dev/null
> +++ b/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi

[ ... ]

> +&syscontroller {
> +	microchip,bitstream-flash =3D <&sys_ctrl_flash>;
> +	status =3D "okay";
> +};

[Severity: Low]
Can status =3D "okay" be dropped from &syscontroller?  syscontroller is
never disabled in mpfs.dtsi, and commit 3869417f8996 ("riscv: dts:
microchip: remove redudant enabling of syscontroller") removed it across
the other Microchip boards.

There are a few similar redundancies in these files: newly created child
nodes eeprom@51 and flash@0 do not need status =3D "okay", cpus
timebase-frequency =3D <RTCCLK_FREQ> duplicates the 1000000 value already
in mpfs.dtsi, and #address-cells/#size-cells on the root node of
mpfs-motor-control-kit.dts are already inherited from mpfs.dtsi.

> +
> +&syscontroller_qspi {
> +	status =3D "okay";
> +
> +	sys_ctrl_flash: flash@0 { // W25Q64JWSSIQ
> +		compatible =3D "jedec,spi-nor";
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;
> +		spi-max-frequency =3D <20000000>;
> +		spi-rx-bus-width =3D <1>;
> +		reg =3D <0>;
> +		status =3D "okay";
> +	};
> +};

[Severity: Low]
Should #address-cells and #size-cells be removed from flash@0?  The node
has no children, and the MTD binding (mtd.yaml, referenced by
jedec,spi-nor.yaml) marks both properties as deprecated on flash nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215103242.1039=
298-1-shravan.chippa@microchip.com?part=3D2
