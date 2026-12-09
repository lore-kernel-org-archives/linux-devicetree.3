Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798554;
	b=bAwformHw8cBF+L5HFVKfXobELxioMWh2pkYRBn6pdEgDmhSFMHsUsWu923/cEzfEDMZ
	 Hvs4RCV2BbOfE7XQNDZk+T1yZY1t9zyB2r+7eZYTDoTn34PiuBB0CtMC3zNSlk407tEvv
	 4u/wV9b+VJ5WZX4L/FZyYxuLV4YX94N335hjebOI6/XeoBnc5FyPPFwtlJkwqn8M2zenZ
	 knOQpB/95b8urBhESP+pUz39ku1XZns/3jQkkqtxIdC1U7NFrFmuy5BLkSo8JF5rAGfqo
	 5M9ltLLFNmjwtfI03P9SuJNoFVnrURKfyEdnBgpPZiIRHr+QoRezmOUwN0Ddp/9CGGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798554;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yCmv3YubDvudtGtyBlxVgFmQYMPxfClckUnh/QnW5Ss=;
	b=vcPy4HHk4w+uQkT7KEjQ/NVzIxihXZndFKUOGcJfo3Lkmz43XvgxSPgc9M5vbhjamFBJ
	 CMZUL9JVHevHa2mylX7i4AziMaqNWaUwKcS/mmdUMu5c97+O9f755J8OAiSrjRyPaSeBF
	 Q0om04whOu5Jcu5Xhc033ErdWCSpaxE134wTBjIJ48vuN+4/7DsNVzm/7pjORZo0mwMUw
	 SDw/sBOQbDtcLsi/Xm5919a4yeFDKS93tkdEg9V2rfR1zZE5Xsbq/zIm/Q4wVpH7jhsQY
	 +CWVJf/jgDQUe2uBhUi7t2v+6IPwgg0ZCa03sq7i3Q6wzmIWi7WyDmz+5ZyuO9mBM6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EUU3V/BT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D0D606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUU3V/BT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58A541F0092B;
	Wed,  9 Dec 2026 06:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798554;
	bh=yCmv3YubDvudtGtyBlxVgFmQYMPxfClckUnh/QnW5Ss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EUU3V/BTfF341Msnh91KQTlQ7iXqxx4Rpvogx0/vMkNPJALEG/67/oHvyGYESZFum
	 6ohG9I+Ro0MTK/40KUPmyw5uBRh6Abk4Q7fnRNrnuieEK5Hs4J7xcjdgh/XFQ3GOyr
	 zeo8WgveciqUEWRHpp+5wcrsB+bLHtEEYkSIiVlONgtu8//YUUwaqHP/lhUe+kkp8M
	 +yBSOlLtE+/Uz40Ri6hM+aJgRJCHvk9FdnuaA0anvnO9GanPDvlMocGFvAX1jfIWI9
	 93RUJDAI3/PxRGYW1rxaq9qlKVLZzgthAV1wae+mRVpVzKEE5Pqx/K4zdjDnR4Vc6b
	 FzMWr5R0kAWvw==
Message-ID: <sashiko-outbox-258150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] arm64: dts: amlogic: c3: Add tempsensor
 controller node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261209-c3-thermal-v3-3-cbf64958257c@amlogic.com>
References: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
 <20261209-c3-thermal-v3-3-cbf64958257c@amlogic.com>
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
Date: Wed, 09 Dec 2026 06:42:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: amlogic: c3: thermal node lacks thermal-zones and
  label
- [Medium] arm64: dts: amlogic: c3: thermal node fails
  amlogic,thermal.yaml check
- [Medium] arm64: dts: amlogic: c3: thermal node omits CLKID_SYS_TS_PLL
  bus clock
--

commit 309327c7d96d45b585811ea492f4d80494e11d4e
Author: Xianwei Zhao <xianwei.zhao@amlogic.com>

arm64: dts: amlogic: c3: Add tempsensor controller node

This commit adds the temperature-sensor@20000 node for the Amlogic C3
SoC family in amlogic-c3.dtsi.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-c3.dtsi
> index 4e6757a57fb9a..0a57d4716e31e 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
> @@ -757,6 +757,17 @@ clkc_pll: clock-controller@8000 {
>  					      "fix";
>  			};
> =20
> +			temperature-sensor@20000 {
> +				compatible =3D "amlogic,c3-cpu-thermal";

[Severity: High]
Will amlogic_thermal_probe() always fail with -ENODEV on C3 boards?

This node is enabled by default, but neither amlogic-c3.dtsi nor any C3
board DTS defines a thermal-zones node.  devm_thermal_of_zone_register()
-> of_thermal_zone_find() returns -ENODEV when no thermal-zones node
exists, so probe aborts before enabling the sensor.

The node also lacks a phandle label for a thermal-zones entry to
reference via thermal-sensors.  Adding a label and a matching
thermal-zones node, or keeping the sensor disabled until boards define
one, would avoid the probe failure.

> +				reg =3D <0x0 0x20000 0x0 0x50>;
> +				interrupts =3D <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>;
> +				clocks =3D <&clkc_periphs CLKID_TS>;

[Severity: Medium]
Does this node also need the CLKID_SYS_TS_PLL bus gate clock?

drivers/clk/meson/c3-peripherals.c registers c3_sys_ts_pll with flags 0
(SYS_CLK_EN0_REG0 bit 6), and nothing in amlogic-c3.dtsi claims it.
If it gates register access like the corresponding gate on A1 and T7,
clk_disable_unused() will disable it and break later sensor accesses.

Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml also
restricts two-clock descriptions to amlogic,t7-thermal, so it would
need to allow bus and core clocks for amlogic,c3-cpu-thermal as well
(amlogic_thermal.c already uses devm_clk_bulk_get_all()).

> +				assigned-clocks =3D <&clkc_periphs CLKID_TS>;
> +				assigned-clock-rates =3D <500000>;
> +				amlogic,ao-secure =3D <&sec_ao>;

[Severity: Medium]
Does dtbs_check fail on this node against amlogic,thermal.yaml?

Commit "dt-bindings: thermal: amlogic: Add compatible string for C3"
added amlogic,c3-cpu-thermal to compatible, but not to the allOf enum
alongside amlogic,a1-cpu-thermal and amlogic,g12a-thermal.

Schema validation therefore takes the else branch and requires
amlogic,secure-monitor instead of amlogic,ao-secure, even though
amlogic_thermal_c3_cpu_param uses syscon.  Adding
amlogic,c3-cpu-thermal to that allOf enum would fix the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-c3-thermal=
-v3-0-cbf64958257c@amlogic.com?part=3D3
