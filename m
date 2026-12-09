Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842778;
	b=KVgwpdXItFXQLzXhRvfpGA93IO7B6VDP3Ici5aaaN4SiJtPtWrGmt3yrkT0HkHjdwaYh
	 yctNaucbOfYc0/m51QfSAz+2nWuV/bUBMOId1Y3T7bad4dE8FBBiLVqZs9z1k9RCki1Ar
	 WdqqQyNgmwYpMDiZpBTxr42uYe3LyPG+6Gtp7fP01+ntU2YnfsIQCLdx8grDfzaXP3U49
	 udSHl+THVzHhY3XG9sJ6tMuAGxlyY6QnNK/dtnfAvie/JE7fhEKdGHAcAPSppVBwCLdwh
	 6b12GkhFjObAnX/Y2tp1WpPd2+He+2dnObda9+gILQ+oGGicI2RK/GRiDKUxQwk94sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=527fjrsMg+ZcvCNn628x6+l/ZFnWaAMOWev/ZpuwelM=;
	b=kXb2UK21/hOa7VYxF4YTRoIlt56VDDjwBlTkcOR5kwOIfcpbTbBG5F7cDfIJ2cPck3vg
	 RaJgoq4FDM5wGD1tcA1sfhIz0lVOAmA46E6b5kBWeYMQXi9hJyKQ+vimswCOl50jBlJpj
	 rmGhVOQ5ADr19WJFgt9oGt19t3/HZtM4iRxzNmiaoNjjry4XriZSLu56J2LkH2GoEjGI+
	 TqajaGKRpzFhwQTdbabc+6L1VRU9jFKume7kOGBbl2Z5NF3z4+8OGATN17HGFMAgFf1Vy
	 vLJCk1rH1MUOn6En3y1Pb5fXE/HbSi7C0UGQyrUoLswiTXbohhEfbULrO86UfWzhEug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iY4F1jTK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5FC5606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 18:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iY4F1jTK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3911F0092B;
	Wed,  9 Dec 2026 18:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842778;
	bh=527fjrsMg+ZcvCNn628x6+l/ZFnWaAMOWev/ZpuwelM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iY4F1jTKmwrVVhBRl1tkYc9Fr3z4+NlwLl+9ee0dwoE9oRD/QfI/p1DTiOqQ2iXCF
	 PHuKu26sWPSmpEvtn4jBZmOcnjJPektl2qD0Nq7UwVLgO2uRgUgMhpPjO0HnZ/Ob8A
	 C21xlZ4woBuwpXm3XVW9zVEZjItp3MnpdMdGoNDzC68PYkfG3o14SQ2sC5G/EMRTkp
	 brNzU1ToDPCAkvuE4vRGHqDypwthiZjtf/3B3VmlgULVP/YdcR1YMMJn0U1DWcpkVL
	 XmHvfSPykeSGj2bt6BiSPwL97RSBiVUpjb/WggdOqNbtzuHEjWFUUzJ9N73k8lov1+
	 mv6wB+Hcs+Gcg==
Message-ID: <sashiko-outbox-259409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 11/12] arm64: dts: ti: k3-am62p-j722s-common-main:
 Add support for DSS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-beagley-ai-display-v6-11-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
 <20261209-beagley-ai-display-v6-11-191e4892223a@ideasonboard.com>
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
Date: Wed, 09 Dec 2026 18:59:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: ti: missing required ports nodes on DSS, OLDI,
  and DSI nodes
- [Low] arm64: dts: ti: non-generic node name oldi-io-controller@8600
  for syscon
- [Low] arm64: dts: ti: duplicate dss0_vp1_clk and dss1_vp1_clk across
  SoC dtsis
--

commit 90ab0f07b6729cf188fc4fe68049b88c9ec6764a
Author: Jayesh Choudhary <j-choudhary@ti.com>

arm64: dts: ti: k3-am62p-j722s-common-main: Add support for DSS

This commit adds the Display Subsystem (DSS0 and DSS1), OLDI transmitter,
DPHY, DSI, and OLDI clock divider nodes for AM62P and J722S SoCs.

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
> +

[Severity: Low]
Should this node use the generic name syscon@8600 instead of
oldi-io-controller@8600?  The node matches syscon.yaml and other syscon
nodes in this SoC family (such as in k3-am62p-j722s-common-wakeup.dtsi)
use syscon@<offset>.

[ ... ]

> +	dss0: dss@30200000 {
> +		compatible =3D "ti,am62p-dss";

[ ... ]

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

[ ... ]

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
Should dss0, dss1, their OLDI child nodes, and dsi0 define skeleton ports
subnodes here?

ti,am65x-dss.yaml requires ports on DSS nodes and validates oldi@0 and
oldi@1 against ti,am625-oldi.yaml, which requires ports with port@0 and
port@1.  Because the OLDI nodes have no compatible string, dtbs_check
validates them whenever their parent DSS is enabled, even if disabled.

Enabling dss1 for DPI or DSI without populating dss1_oldi1 fails
dtbs_check, and cdns,dsi.yaml requires ports with port@1 on dsi0.
Adding skeleton ports subnodes with labels (as in k3-am62-main.dtsi and
k3-j721e-main.dtsi) fixes validation and lets overlays attach endpoints.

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
Can dss0_vp1_clk and dss1_vp1_clk be defined once in a root node in
k3-am62p-j722s-common-main.dtsi instead of duplicating them in both
k3-am62p.dtsi and k3-j722s.dtsi?  Those two SoC dtsi files are the only
includers of k3-am62p-j722s-common-main.dtsi, which is the sole user.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-beagley-ai=
-display-v6-0-191e4892223a@ideasonboard.com?part=3D11
