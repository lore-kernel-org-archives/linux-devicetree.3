Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727235;
	b=QTQRcUb2HBVg+uU3VkxLaXJdX8rf2aRqtEgKmkmhOMbgnNwCOv0L8G0Zzh8YM8MCz6MB
	 C2T6MqXgwWYEzzvpnz/ZynnuYISicRp4tOEVThTyKzLCT2GnL8xRc3E0ImXD0M1oA6tjK
	 u08bAsiIYkdslIZdp7EyYCDwMydrZUiY4r754/GJjoVNnggBJoDjCeN+n6n4kg+tOkYGe
	 9WoqfLdT+5UmHr7BJbCT/G1NTMQ4OFl393luYXAm5yC6rEh8vuW0vwrpllhWRFffq8/EG
	 DnQjvQTGhl0MrQhyDWXByU1tLKIySKhG0zqWcw/ujOSMvBJ1trjPc/QF5BPUI7Pi3xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WWgujF1F/1rzK9QRk4DD+wY/BQQBMFKgTv/xQL7EdV0=;
	b=sV/I0RI01NyDunj36ec1lQegZmUcmUenPWSwwJDif2rnWNWdykGEdMOFjklYGzqlVQOd
	 BRktk0TUT4wXE/J+6pIobB/bI/0r4YXwyun7/Ifk3APnZJIjHcIKaLz4AJhyGcJQ1nS3R
	 idAHrXeUcY+MIM+NBBmGyU42qVN+xXjL7R4xO4HL5GfCeRMDk/KmIMeBqfKZYklLOHQcy
	 AnQkx1KU987eUBl3HSi5nxx1UX/XG5ZwAV7B2UdvUVLHF1tbSIRRe7SK4fvOX2oO0xYCB
	 628oEmc/o6HvqpcPHTC3WWH9QK0bJAzupIHqptkIP93sTvt8/XSEeJb37abaaqi8uRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eO64tiul;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D1D606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eO64tiul
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A4E21F000DB;
	Thu, 31 Dec 2026 14:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798727235;
	bh=WWgujF1F/1rzK9QRk4DD+wY/BQQBMFKgTv/xQL7EdV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eO64tiul3BV4QB//SgorN609OIfCHvp2uwVEgR7aZMA+YWWTuPFrw/w6Rjt5tuWQR
	 oIznU6HEzrKQCbKH6mVGxe8y5bGycXy+Eb+9IJ8FDxnFLv73iwBg0qopDjTUx+phrS
	 sDybmlHAYyn+pyUKImB1sbVBBuWMQ7TeVhowTcd+ri7vq3TVksFOKeeaGjxkWv8Yfs
	 CjJAtQ1gjCvUL3cfjfjPd73RiUGDnyWl0phDKDDTbaWlA1iED9uAYF7VtgR9VqARLK
	 tADVqwazoElnJ8RyOxA4pL5H49rF4MUdQWlfxkRGKXTmzAGK3xTsmrY8/egK2broOK
	 LmyWIklgzSG0g==
Message-ID: <sashiko-outbox-294010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ARM: dts: aspeed: baliisland: add Facebook
 Baliisland BMC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Yin" <peteryin.openbmc@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231141254.3381544-3-peteryin.openbmc@gmail.com>
References: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
 <20261231141254.3381544-3-peteryin.openbmc@gmail.com>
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
Date: Thu, 31 Dec 2026 14:27:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ARM: dts: aspeed: baliisland: i2c-mux-idle-disconnect breaks
  MCTP on i2c4
- [Medium] ARM: dts: aspeed: baliisland: mac0 uses rgmii-rxid for U-Boot
  SCU340 delay
--

commit 7c948161900ae478de0b2e5aa701ef00570e81ec
Author: Peter Yin <peteryin.openbmc@gmail.com>

ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC

This commit adds the initial device tree for the Facebook Baliisland
AST2600 BMC, describing its network interface, I2C topology, GPIO
expanders, MCTP over I2C channels, and FRU/sensor devices.

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts =
b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts
> new file mode 100644
> index 0000000000000..a8ce201c67b22
> --- /dev/null
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts
> @@ -0,0 +1,1245 @@

[ ... ]

> +&mac0 {
> +	status =3D "okay";
> +	pinctrl-names =3D "default";
> +	/*
> +	 * AST2600 MAC1 TX clock delay is configured in SCU340 by U-Boot
> +	 * and left untouched by ftgmac100, so enable only the RX internal
> +	 * delay on the RTL8211F PHY to avoid double TX delay.
> +	 */
> +	phy-mode =3D "rgmii-rxid";
> +	phy-handle =3D <&ethphy0>;
> +	pinctrl-0 =3D <&pinctrl_rgmii1_default>;
> +};

[Severity: Medium]
As reported by Andrew Lunn on v1 [1], should mac0 use phy-mode =3D "rgmii-i=
d"
instead of "rgmii-rxid"?

Per Documentation/devicetree/bindings/net/ethernet-controller.yaml, phy-mode
describes PCB trace delays: "rgmii-rxid" means the PCB adds the TX delay,
while "rgmii-id" applies when the PCB adds neither, regardless of whether t=
he
MAC or PHY inserts the delay.

Because rtl8211f_config_rgmii_delay() disables the PHY TX internal delay for
"rgmii-rxid", Ethernet TX will break if U-Boot stops programming SCU340 or =
if
ftgmac100 starts managing AST2600 clock delays.  Using "rgmii-id" here and
clearing the U-Boot SCU340 TX delay avoids encoding bootloader state in DT.

[ ... ]

> +/* I2C5, MCIO Buses */
> +&i2c4 {
> +	status =3D "okay";
> +	bus-frequency =3D <400000>;
> +	multi-master;
> +
> +	mctp@10 {
> +		compatible =3D "mctp-i2c-controller";
> +		reg =3D <(0x10 | I2C_OWN_SLAVE_ADDRESS)>;
> +	};
> +
> +	i2c-mux@70 {
> +		compatible =3D "nxp,pca9548";
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +		reg =3D <0x70>;
> +		vdd-supply =3D <&standby_power_regulator>;
> +		i2c-mux-idle-disconnect;

[ ... ]

> +		/* i2c41 */
> +		i2c_mcio_c0_south1: i2c@1 {
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +			reg =3D <1>;
> +			mctp-controller;
> +
> +			/* CX8_0 Board FRU */
> +			eeprom@50 {
> +				compatible =3D "atmel,24c128";
> +				reg =3D <0x50>;
> +			};
> +		};

[ ... ]

> +	i2c-mux@75 {
> +		compatible =3D "nxp,pca9548";
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +		reg =3D <0x75>;
> +		vdd-supply =3D <&standby_power_regulator>;
> +		i2c-mux-idle-disconnect;
> +
> +		/* i2c50 */
> +		i2c_mcio_c1_south0: i2c@0 {
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +			reg =3D <0>;
> +			mctp-controller;
> +
> +			/* CX8_2 Board FRU */
> +			eeprom@50 {
> +				compatible =3D "atmel,24c128";
> +				reg =3D <0x50>;
> +			};
> +		};

[Severity: High]
Does i2c-mux-idle-disconnect on i2c-mux@70 and i2c-mux@75 break MCTP over I=
2C
on i2c4?

When mctp_i2c_xmit() starts a flow, it keeps the I2C segment locked so the
mux stays selected for the endpoint's response to mctp@10.  However,
__i2c_mux_master_xfer() calls muxc->deselect() as soon as __i2c_transfer()
returns, causing pca954x_deselect_mux() to disconnect all channels.

This isolates all four mctp-controller channels (i2c_mcio_c0_south1,
i2c_mcio_c0_south7, i2c_mcio_c1_south0, and i2c_mcio_c1_south6) before the
CX8 endpoints can reply, so MCTP transactions time out.

Note that simply dropping i2c-mux-idle-disconnect on both sibling muxes
without addressing channel isolation can leave channels connected on both
muxes at once and cause 0x50 address collisions between their eeprom@50
devices.

[1] https://lore.kernel.org/r/546834d9-25dc-4ed6-a0ae-2d679e5fa050@lunn.ch

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231141254.3381=
544-1-peteryin.openbmc@gmail.com?part=3D2
