Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986663;
	b=o2krRCyjs2R6Om1S32Oj+2Dh+LWSvOxAYiGSy84ujdjgFmBwwXtKK4htcOmee2rvCOaN
	 cWPRHPLpbyvS3+Tm1VAzDCxFUQIpo5YD6xOyVw4SQ+V2pALjR33m/GAX3YOfGo9KG+q2j
	 XMY1OWVjy7IG73rgopE5TnXAGIz69bYOwrS/kB8siT+D8zzN6JH5Exjo2B35oWFb/IuwV
	 hsa5aPRkofNXzD1GLq79n6nYFkTb696XoOGt63jfUtqXRmptsrfFaZU0dep6x0kB5XHNA
	 FiqcQkiGN3mpUJ03QYT0BaF1Qvv4Rrb3CyiI/uiuXVhk6la9snFOCsJhFHKmQgmBixg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qITgPs0k45hLyghGCgxg45dQg12Hz+ABIA9oaD+9fHI=;
	b=Tptv9n6NvmutPE0GuQbWUy9/6bM1aiQOc2svDVlUJMeBzLMD6cVEQvtX7W/23vXuT4d2
	 qwNjnFiKVHvxjtLMtxVHKQ3xLJaek4AvAKZaeoKfjFnSebb+5O25x/zY/zyKfJaoMH2F5
	 546mFy/Yv2nNiyXytL9LEIKOjEGIa/VhEajGAEhMo9eLU7rjfu/I+GpWKRm49spsIZ6o4
	 8bAD6sVUcA36Nl0SboXun6f7LOuLyoF0mG66ANlWB1X1WY0aspg07F+eeoZH5XACdF+f+
	 76EzwUUugf4O3LCRzQbHlWxV/7zWT0+OFnoFp1xwWy/Ygekhx7N0J8jYhz8uS7fPfxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8KEZqth;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2834606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8KEZqth
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27AB11F0092B;
	Fri, 11 Dec 2026 10:57:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986663;
	bh=qITgPs0k45hLyghGCgxg45dQg12Hz+ABIA9oaD+9fHI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k8KEZqthVTn6aZq3Z53cEG/GT36sml5zUE0slAIIiSNXPP7CXk5NC/BR4XoppkKZi
	 WIDMZowjtAAeEmhuDNOhdg0NsSl3sgVwSXii8w6fa9anSakJYirMP76Mn9YozMFtUw
	 itQp7bzPrl0qg0/gIDOzfVAov3eQ+cyigMa/CUZuBrqITx6hgtOl4EhlCPdtjfzejO
	 u3gEAzpwLX0hCBj3aSZN2xR9RB7pZuLxvhV3UhUX2j4yAfYk/qwuQ+WSkNHJqYoz26
	 wK27sdWh4z6BoWioCXIiPz+1f3sx4Q8MoMfiY53zkPzlsohNhaQFsomiddI5bbfCQQ
	 6WHFSksyo80FA==
Message-ID: <sashiko-outbox-263188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ARM: dts: aspeed: baliisland: add Facebook
 Baliisland BMC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Yin" <peteryin.openbmc@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211102821.1874867-3-peteryin.openbmc@gmail.com>
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
 <20261211102821.1874867-3-peteryin.openbmc@gmail.com>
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
Date: Fri, 11 Dec 2026 10:57:42 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ARM: dts: aspeed: i2c1..i2c15 use clock-frequency instead of
  bus-frequency
- [Medium] ARM: dts: aspeed: i2c4 mctp@18 lacks mctp-controller on bus
  or muxes
- [Medium] ARM: dts: aspeed: mac2 rmii3 pinmux conflicts with GPIOC0 and
  GPIOD3
- [Low] ARM: dts: aspeed: standby-power-regulator uses deprecated
  non-generic name
--

commit 43ccfd439058afd4ef61093ce0d6639ce2f1393a
Author: Peter Yin <peteryin.openbmc@gmail.com>

ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC

This commit adds the AST2600-based device tree for the Facebook Baliisland
BMC and registers it in the Aspeed DTS Makefile.

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts =
b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts
> new file mode 100644
> index 0000000000000..98a21271e3f73
> --- /dev/null
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts
> @@ -0,0 +1,1232 @@

[ ... ]

> +	standby_power_regulator: standby-power-regulator {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "standby_power";

[Severity: Low]
Should this node use a generic regulator-* name such as
regulator-1v8-standby instead of standby-power-regulator?

Documentation/devicetree/bindings/regulator/fixed-regulator.yaml marks
non-generic node names as deprecated in favor of the regulator-* pattern.

[ ... ]

> +&mac2 {
> +	status =3D "okay";
> +	phy-mode =3D "rmii";
> +	use-ncsi;
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pinctrl_rmii3_default>;
> +};

[ ... ]

> +	/*C0-C7*/
> +		"SGPIO_I2C_MUX_SEL-O",
> +		"", "", "", "", "", "", "",
> +
> +	/*D0-D7*/
> +		"", "", "",
> +		"UART1_MUX_SEL-O",

[Severity: Medium]
Does pinctrl_rmii3_default conflict with GPIOC0 and GPIOD3 on &gpio0?

In drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c, the RMII3 group claims H24
(GPIOC0) and E26 (GPIOD3), and aspeed_g6_pinmux_ops sets .strict =3D true.
Once &mac2 probes, any GPIO request for SGPIO_I2C_MUX_SEL-O or
UART1_MUX_SEL-O fails with -EINVAL in pin_request().

Switching &mac2 to pinctrl_ncsi3_default avoids claiming H24 for NC-SI,
and the E26/GPIOD3 conflict with RMII3RXER also needs to be resolved to
match the board wiring.

[ ... ]

> +/* I2C2 */
> +&i2c1 {
> +	status =3D "okay";
> +	clock-frequency =3D <400000>;
> +	multi-master;

[Severity: Medium]
Should &i2c1 through &i2c15 set bus-frequency instead of clock-frequency?

aspeed_i2c_probe_bus() in drivers/i2c/busses/i2c-aspeed.c only reads
bus-frequency and ignores clock-frequency, so all 15 buses remain at the
100 kHz bus-frequency inherited from aspeed-g6.dtsi instead of running at
400 kHz.

[ ... ]

> +/* I2C5, MCIO Buses */
> +&i2c4 {
> +	status =3D "okay";
> +	clock-frequency =3D <400000>;
> +	multi-master;
> +
> +	mctp@18 {
> +		compatible =3D "mctp-i2c-controller";
> +		reg =3D <(0x18 | I2C_OWN_SLAVE_ADDRESS)>;
> +	};

[Severity: Medium]
Is mctp-controller missing from &i2c4 or its subordinate mux buses?

In drivers/net/mctp/mctp-i2c.c, mctp_i2c_adapter_match() requires the
mctp-controller property on each OF-backed I2C adapter before
mctp_i2c_add_netdev() attaches a netdev.  Without it on &i2c4 or any of
its mux child buses, no mctpi2c network devices are created for mctp@18.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211102821.1874=
867-1-peteryin.openbmc@gmail.com?part=3D2
