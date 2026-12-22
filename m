Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928304;
	b=ftSHV0XZS4nUan0zFDEe6eGLLBTL1rSjkqFkL7DVRBP1EKahvsja8I0ZZWou6g0+BczM
	 cajutquK5xjCGOiaWmDs1zuWBjUL+oTWr90ptagTvwBt/r315C4dNCyvKeMUmED6hFB5q
	 rZOM28BkRnqK6GkV2GpHdAxyriFzenRhIRSVdjgsbDe7RIIiaokRBzNs/Pc8gVGHZlYDp
	 f74aQVUwLYEAEpxayI3d9KaD7qZQAaBvypoElOhKrYe3TNQVAEWYtHZGFeMTtMSJDGujA
	 sgUMPfHiXB+Nsmq8sPUwbRvqsAMsGC95gJIewvrB6XmvHx+i8DrQf42+/tZPlJJymqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928304;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f0wFpnnKvLT0G7VEbiWGXgTpLlLRRf4O8VJCtqzdsFU=;
	b=WwBdQaQtJyMn+6DyJ4YqVMOYYn4skfA/kuT+UVaGzZf73qfZKlLm4nORJeqs3y/lGFv7
	 IKBN4ZAlY+aApcDbdrtHy38QSmap1p8juZtK1LpNG58TH77CH2cd44lLar1nL2WFMCZTL
	 Ea9DBll0BVa/PU2wDkbsYE7yYPCSbqPdnR5mlvQrjAmz5U9RUGULhdWGEiEN+A0W/cXPC
	 1hkTrud6kZkfVinOl5wSDMWh05zUHJvYIpwxnHkzr39IzcS0CxvJRTfFebWFpwEEzW5gK
	 K1Lp6vHWUEhqpqs1409vyIWvG4SqcZCPKK049qe3qJ4gKBGuzyKYMBJq4pvs2abuG2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmJNb5fI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4647E606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmJNb5fI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F1491F000DE;
	Tue, 22 Dec 2026 08:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928303;
	bh=f0wFpnnKvLT0G7VEbiWGXgTpLlLRRf4O8VJCtqzdsFU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SmJNb5fIIDDM6El7CTCMgJ0qjL0eXARDxt7yMAlUin1ZUaMaK8aNxaga9Bq4L4pqH
	 aPcqA+bJA98iV+x5ABpyJfYlwWAr+XUfflJ9Ew4ufY/IdxSxG1sc5wtMl9hOJxpZNv
	 48evRT1CPcXxeOU5KMAbXe2dYSL9a08hUmzgwh/wq4YSs6W8SdzemR+6Rux/LVtq83
	 YTgOKCyKXYTGLdpLe35fxy7f2VboZ2CAeY5SgvphLGZByj8C4eg3L23ByAMRXCMGau
	 dDjjNpcr6ZtrRbCzUWxMiFR+Bi+u5OTouZqjaHUlEyPOQyTieaqhsm11UGPPL2QtAS
	 CWtroyF9kyHOA==
Message-ID: <sashiko-outbox-283995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/11] arm64: dts: ti: k3-am62p-j722s-common-main:
 Add support for DSS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-beagley-ai-display-v8-10-fabb678aefee@ideasonboard.com>
References: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
 <20261222-beagley-ai-display-v8-10-fabb678aefee@ideasonboard.com>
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
Date: Tue, 22 Dec 2026 08:31:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: ti: missing required ports subnodes on DSS, OLDI,
  and DSI
- [Low] arm64: dts: ti: non-generic node name oldi-io-controller@8600
  for syscon
- [Low] arm64: dts: ti: duplicate dss0_vp1_clk and dss1_vp1_clk across
  SoC dtsis
--

commit 03c8913d463d1f4994e1c28780417e0d4e398681
Author: Jayesh Choudhary <j-choudhary@ti.com>

arm64: dts: ti: k3-am62p-j722s-common-main: Add support for DSS

This commit adds device tree nodes for the two display subsystems (DSS0
and DSS1), their OLDI transmitters, DPHY-TX, DSI, and supporting clock
and bus ranges shared by TI AM62P and J722S SoCs.

> diff --git a/arch/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi b/arc=
h/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi
> index e93f4ddbb2ddc..378459164a91e 100644
> --- a/arch/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi
> +++ b/arch/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi
> @@ -64,6 +64,11 @@ audio_refclk1: clock-controller@82e4 {
>  			#clock-cells =3D <0>;
>  		};
> =20
> +		dss_oldi_io_ctrl: oldi-io-controller@8600 {
> +			compatible =3D "ti,am625-dss-oldi-io-ctrl", "syscon";
> +			reg =3D <0x8600 0x200>;
> +		};

[Severity: Low]
Should this node use the generic name syscon@8600 instead of
oldi-io-controller@8600?  The Devicetree specification and syscon.yaml
expect syscon@ for syscon devices, matching the other syscon nodes in
k3-am62p-j722s-common-wakeup.dtsi.

[ ... ]

> +	dss0: dss@30200000 {
> +		compatible =3D "ti,am62p-dss";
> +		reg =3D <0x00 0x30200000 0x00 0x1000>, /* common */
> +		      <0x00 0x30202000 0x00 0x1000>, /* vidl1 */
> +		      <0x00 0x30206000 0x00 0x1000>, /* vid */
> +		      <0x00 0x30207000 0x00 0x1000>, /* ovr1 */
> +		      <0x00 0x30208000 0x00 0x1000>, /* ovr2 */
> +		      <0x00 0x3020a000 0x00 0x1000>, /* vp1: Used for OLDI */
> +		      <0x00 0x3020b000 0x00 0x1000>, /* vp2: Used as DPI */
> +		      <0x00 0x30201000 0x00 0x1000>; /* common1 */
> +		reg-names =3D "common", "vidl1", "vid",
> +			    "ovr1", "ovr2", "vp1", "vp2", "common1";
> +		power-domains =3D <&k3_pds 186 TI_SCI_PD_EXCLUSIVE>;	/* DSS0 */
> +		clocks =3D <&k3_clks 186 6>,
> +			 <&dss0_vp1_clk>,
> +			 <&k3_clks 186 2>;
> +		clock-names =3D "fck", "vp1", "vp2";
> +		interrupts =3D <GIC_SPI 84 IRQ_TYPE_LEVEL_HIGH>;
> +		status =3D "disabled";
> +
> +		oldi-transmitters {
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +
> +			dss0_oldi0: oldi@0 {
> +				reg =3D <0>;
> +				clocks =3D <&k3_clks 186 0>;
> +				clock-names =3D "serial";
> +				ti,oldi-io-ctrl =3D <&dss_oldi_io_ctrl>;
> +				power-domains =3D <&k3_pds 243 TI_SCI_PD_EXCLUSIVE>; /* OLDI0_VD */
> +				status =3D "disabled";
> +			};
> +
> +			dss0_oldi1: oldi@1 {
> +				reg =3D <1>;
> +				clocks =3D <&k3_clks 186 0>;
> +				clock-names =3D "serial";
> +				ti,oldi-io-ctrl =3D <&dss_oldi_io_ctrl>;
> +				power-domains =3D <&k3_pds 244 TI_SCI_PD_EXCLUSIVE>; /* OLDI1_VD */
> +				status =3D "disabled";
> +			};
> +		};
> +	};

[ ... ]

> +	dss1: dss@30220000 {
> +		compatible =3D "ti,am62p-dss";
> +		reg =3D <0x00 0x30220000 0x00 0x1000>, /* common */
> +		      <0x00 0x30222000 0x00 0x1000>, /* vidl1 */
> +		      <0x00 0x30226000 0x00 0x1000>, /* vid */
> +		      <0x00 0x30227000 0x00 0x1000>, /* ovr1 */
> +		      <0x00 0x30228000 0x00 0x1000>, /* ovr2 */
> +		      <0x00 0x3022a000 0x00 0x1000>, /* vp1: Used for DPI/OLDI */
> +		      <0x00 0x3022b000 0x00 0x1000>, /* vp2: Used for DPI/DSI */
> +		      <0x00 0x30221000 0x00 0x1000>; /* common1 */
> +		reg-names =3D "common", "vidl1", "vid",
> +			    "ovr1", "ovr2", "vp1", "vp2", "common1";
> +		power-domains =3D <&k3_pds 232 TI_SCI_PD_EXCLUSIVE>;	/* DSS1 */
> +		clocks =3D <&k3_clks 232 8>,
> +			 <&dss1_vp1_clk>,
> +			 <&k3_clks 232 4>;
> +		clock-names =3D "fck", "vp1", "vp2";
> +		interrupts =3D <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>;
> +		status =3D "disabled";
> +
> +		oldi-transmitters {
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +
> +			dss1_oldi1: oldi@1 {
> +				reg =3D <1>;
> +				clocks =3D <&k3_clks 232 0>;
> +				clock-names =3D "serial";
> +				ti,oldi-io-ctrl =3D <&dss_oldi_io_ctrl>;
> +				power-domains =3D <&k3_pds 244 TI_SCI_PD_EXCLUSIVE>; /* OLDI1_VD */
> +				status =3D "disabled";
> +			};
> +		};
> +	};
> +
> +	dsi0: dsi@30500000 {
> +		compatible =3D "ti,j721e-dsi";
> +		reg =3D <0x0 0x30500000 0x0 0x100000>, <0x0 0x30270000 0x0 0x100>;
> +		clocks =3D <&k3_clks 231 2>, <&k3_clks 231 5>;
> +		clock-names =3D "dsi_p_clk", "dsi_sys_clk";
> +		power-domains =3D <&k3_pds 231 TI_SCI_PD_EXCLUSIVE>;
> +		interrupt-parent =3D <&gic500>;
> +		interrupts =3D <GIC_SPI 86 IRQ_TYPE_LEVEL_HIGH>;
> +		phys =3D <&dphy_tx0>;
> +		phy-names =3D "dphy";
> +		status =3D "disabled";
> +	};

[Severity: Medium]
Should dss0, dss1, their OLDI child nodes, and dsi0 include skeleton
ports subnodes?

The bindings ti,am65x-dss.yaml, ti,am625-oldi.yaml, and cdns,dsi.yaml
require a ports subnode (with port@0 and port@1 on each oldi@ node, and
port@1 on dsi0).

Because oldi@0 and oldi@1 have no compatible string, they are validated
inline under the parent DSS node even with status =3D "disabled".
Enabling dss1 for DPI while leaving dss1_oldi1 disabled will therefore
fail make dtbs_check unless unused OLDI nodes are also populated.

Adding skeleton ports subnodes with phandle labels, as in
k3-am62-main.dtsi and k3-j721e-main.dtsi, keeps disabled OLDI children
schema-compliant and lets board DTS files attach endpoints by phandle.

> diff --git a/arch/arm64/boot/dts/ti/k3-am62p.dtsi b/arch/arm64/boot/dts/t=
i/k3-am62p.dtsi
> index 9d6266d6ddb82..08541e615fb6e 100644
> --- a/arch/arm64/boot/dts/ti/k3-am62p.dtsi
> +++ b/arch/arm64/boot/dts/ti/k3-am62p.dtsi

[ ... ]

> @@ -144,6 +148,22 @@ cbass_wakeup: bus@b00000 {
>  		};
>  	};
> =20
> +	dss0_vp1_clk: clock-divider-oldi-dss0 {
> +		compatible =3D "fixed-factor-clock";
> +		clocks =3D <&k3_clks 186 0>;
> +		#clock-cells =3D <0>;
> +		clock-div =3D <7>;
> +		clock-mult =3D <1>;
> +	};
> +
> +	dss1_vp1_clk: clock-divider-oldi-dss1 {
> +		compatible =3D "fixed-factor-clock";
> +		clocks =3D <&k3_clks 232 0>;
> +		#clock-cells =3D <0>;
> +		clock-div =3D <7>;
> +		clock-mult =3D <1>;
> +	};
> +
>  	#include "k3-am62p-j722s-common-thermal.dtsi"
>  };
> =20
> diff --git a/arch/arm64/boot/dts/ti/k3-j722s.dtsi b/arch/arm64/boot/dts/t=
i/k3-j722s.dtsi
> index ca10c6904b69f..dd04accfc5189 100644
> --- a/arch/arm64/boot/dts/ti/k3-j722s.dtsi
> +++ b/arch/arm64/boot/dts/ti/k3-j722s.dtsi
> @@ -228,6 +228,22 @@ cbass_wakeup: bus@b00000 {
>  		};
>  	};
> =20
> +	dss0_vp1_clk: clock-divider-oldi-dss0 {
> +		compatible =3D "fixed-factor-clock";
> +		clocks =3D <&k3_clks 186 0>;
> +		#clock-cells =3D <0>;
> +		clock-div =3D <7>;
> +		clock-mult =3D <1>;
> +	};
> +
> +	dss1_vp1_clk: clock-divider-oldi-dss1 {
> +		compatible =3D "fixed-factor-clock";
> +		clocks =3D <&k3_clks 232 0>;
> +		#clock-cells =3D <0>;
> +		clock-div =3D <7>;
> +		clock-mult =3D <1>;
> +	};
> +
>  	#include "k3-am62p-j722s-common-thermal.dtsi"
>  };

[Severity: Low]
Can dss0_vp1_clk and dss1_vp1_clk be defined once in a root block inside
k3-am62p-j722s-common-main.dtsi instead of duplicating them in both
k3-am62p.dtsi and k3-j722s.dtsi?

Both SoC dtsi files are the only includers of
k3-am62p-j722s-common-main.dtsi, which is the sole consumer of these
clocks.  Other K3 main dtsi files such as k3-j722s-main.dtsi already use
a top-level root block for shared clock nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-beagley-ai=
-display-v8-0-fabb678aefee@ideasonboard.com?part=3D10
