Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833579;
	b=Sak+RCaYTo209pZWlSrzIfp4+IlcQIIDRwQ5qyUSL9KkvMdRGFj9XTQvF9K5PvTp0nb7
	 BSDtV12f4ybuJr/qHqEuD+Nh7UWaxskAE4xDDWRIF2WHEJeCarqMMd1/gfSLrTCtmqQgN
	 /2E9+t9hFAt5lJKgPEFNrgMTGsigMn1XdgX6k0Z6fyxYhksdpJHlJNEKI1w7ziD0IF3YP
	 cCnKGgODLU5tmk9ES5+MtQDL1wraWI6pPJ4byBtccR4unaHqcH70RgDnK/KfxrHZXxz61
	 pjbNrXVHe7iFXMxpdImJa8e3dr1kZa7ivDZCHBa7vBe4PiHVcAjl0UUYx7mcTnksMDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833579;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L4LNKTvmKPA0dI21G60PYLqf7RS1SarbO0nwMiyO7MQ=;
	b=UP42Mc+cbPlb/SpjHmHY0ZCdx2Os+kOzK8oMJUDXk2RcVphqfzmjNglKabVj11ydrwrF
	 Mo9k/bB3ETFhI4dnkJaL+67L6RvDjtw+wb8TO6mNalxvKVD4eVZyMR/35uhu2+XjH1tZ8
	 F5lxCaNum3TfEfVqqnpLsKUdv7Kvt/pNmSElasIya3eKLxiNFYDvJJ4ahmiEY63hOKSg/
	 Y/2jCyv6CGuj1Jf01/Vg1iZd2YREjvJfcWq0TzrR+wnuivDnjlJoUPBodrSicw70UAwtR
	 WhQjSC5sy37brqzmjYhVRwyu2Yrq+YkktK8AYYaxQou1ndK6wnMZSSANtylu35gkAdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoQ6Z+XD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455DA606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoQ6Z+XD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABD9F1F000DA;
	Mon, 21 Dec 2026 06:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833578;
	bh=L4LNKTvmKPA0dI21G60PYLqf7RS1SarbO0nwMiyO7MQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZoQ6Z+XDOXfiF/aCIlhh+Qr2xUI/0lNCrfRQgUPNY8z1zvwWxBNnknnOxqewVbx8g
	 2PmQHEzxq9OVxeS/Ku7exmT057QbF2fDS4M+X8vhxTUfhlKFR7/BEBycH6JaRzRMaK
	 aAv7W6i9Ybr4Q3lznzKGQizreIsKW8MuoOGLEWgm52d/EA923hrRuWWFyO/9tsT4L3
	 oMxxR4ucifsz1s7t9sxH2sNi8Tw8J2FooatfkP0Y+fjATEPtS6BzrQtaIUgqS1NZAC
	 0Xx5BZ6dh7BcehVEmI0mqExcv5TY45FICSbxKYiw0qjNahd3XMf9y+t3k0JYX1jFyd
	 l3SXq6CnOQwhw==
Message-ID: <sashiko-outbox-281010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] dts: riscv: microchip: add initial DT for Motor
 Control Kit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shravan Chippa" <shravan.chippa@microchip.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221060409.1448973-3-shravan.chippa@microchip.com>
References: <20261221060409.1448973-1-shravan.chippa@microchip.com>
 <20261221060409.1448973-3-shravan.chippa@microchip.com>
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
Date: Mon, 21 Dec 2026 06:12:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] riscv: dts: microchip: syscontroller references flash under
  disabled QSPI
- [Low] riscv: dts: microchip: redundant status okay and root
  address/size cells
- [Low] riscv: dts: microchip: out-of-order phandle override and node
  properties
--

commit 4f34eeaa780cbc981e57ea62dc98b77ceb08a03d
Author: Shravan Chippa <shravan.chippa@microchip.com>

dts: riscv: microchip: add initial DT for Motor Control Kit

This commit adds initial Devicetree sources for the Microchip PolarFire
SoC Motor Control Kit (mpfs-motor-control-kit.dts) and its MPFS095 SoM
(mpfs095-som.dtsi), and wires the new DTB into the microchip Makefile.

> diff --git a/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts b/a=
rch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
> new file mode 100644
> index 0000000000000..239cf7b1d36e8
> --- /dev/null
> +++ b/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
> @@ -0,0 +1,65 @@

[ ... ]

> +/ {
> +	#address-cells =3D <2>;
> +	#size-cells =3D <2>;

[Severity: Low]
Are #address-cells and #size-cells redundant here since mpfs.dtsi already
sets both to <2> on the root node?  The new eeprom@51 node in
mpfs095-som.dtsi also sets status =3D "okay", which can be omitted because
status defaults to "okay" per dts-coding-style.rst.

[ ... ]

> diff --git a/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi b/arch/riscv/=
boot/dts/microchip/mpfs095-som.dtsi
> new file mode 100644
> index 0000000000000..25066561b5402
> --- /dev/null
> +++ b/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi
> @@ -0,0 +1,112 @@

[ ... ]

> +&usb {
> +	status =3D "okay";
> +	dr_mode =3D "otg";
> +};
> +
> +&rtc {
> +	status =3D "okay";
> +};

[Severity: Low]
Should &usb be moved after &rtc, &syscontroller, and &syscontroller_qspi?
Its current placement matches neither alphabetical order nor mpfs.dtsi
order, where rtc precedes usb.

In addition, status =3D "okay" precedes dr_mode here and clock-frequency in
&i2c0 instead of appearing last before child nodes, and sys_ctrl_flash
below places reg =3D <0> after the spi-* properties instead of right after
compatible, contrary to dts-coding-style.rst.

> +&syscontroller {
> +	microchip,bitstream-flash =3D <&sys_ctrl_flash>;
> +};
> +
> +&syscontroller_qspi {
> +	status =3D "disabled";
> +
> +	sys_ctrl_flash: flash@0 { // W25Q64JWSSIQ
> +		compatible =3D "jedec,spi-nor";
> +		spi-max-frequency =3D <20000000>;
> +		spi-rx-bus-width =3D <1>;
> +		reg =3D <0>;
> +	};
> +};

[Severity: High]
Does pointing microchip,bitstream-flash at sys_ctrl_flash while
&syscontroller_qspi is disabled break mpfs-sys-controller probing on this
board?

syscontroller is enabled by default in mpfs.dtsi and
mpfs-motor-control-kit.dts leaves &syscontroller_qspi disabled, so no MTD
device is ever registered for sys_ctrl_flash.

During boot, mpfs_sys_controller_probe() calls of_get_mtd_device_by_node()
on that phandle, which always returns -EPROBE_DEFER with no registered MTD
device.  This permanently defers probe before mailbox setup and prevents
mpfs-rng, mpfs-generic-service, and mpfs-auto-update from registering.

Either &syscontroller_qspi needs status =3D "okay" if the flash is
accessible (as in mpfs-icicle-kit-prod.dts), or microchip,bitstream-flash
should be omitted while &syscontroller_qspi stays disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221060409.1448=
973-1-shravan.chippa@microchip.com?part=3D2
