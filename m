Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118200;
	b=WQKaWmSV3/UpjyI+BGdzVKEXS8qnkfj18TeJXHMZbZaCEUpRJtnF60uFwDWBlz3k1ulj
	 6jwpbyg3huFs40sMqjMqzkekggPDi/u54qjtpVXkN9L2nvX8+nEVXzdWHDZXvRuV0kG3m
	 7dPajkA2uqvr+X/3RbpeC9nnsGyro/F2puAsLlsJki30l0IqVRZsbXiFC7BUAhO6ZIakp
	 xxbVdZLAoE0o/6QkoxZw6JnkVQ7Xwv+1mjMEIUiPM8rkMXQ38srAIyZvyoHIXZB1Uv3hr
	 U9/vFH2QqfVPo7VUzjswh0kSkewMoCtWhka1Tn49P4hhYOyyb+b5o07BImtubLw4qBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118200;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w29En+Dnt6WGt6aV3Ra9acWNClgi7ER3tvXkHDdjd70=;
	b=H7DfHsy1u9CmZlZ/bSO7b4nRg3xoxGSEXFR5lFCdLYWT6CnZYYqV5ktyPmBn9lgg7NjM
	 osFW6IQ+KPFWHfNJRCDLrTM4mWgEta2T+My8PV22KZNR4HhF37EDLI043BW4YxXw3zz6u
	 oao0G3iaKy5g/Flxmp7xegRyb+R7+xmDdslHfDI0cojiZcY5WiSgntqPBMD7YG7/VibHo
	 WoDTnIuJB6OcTkWS5o6+NqIiu27qfJC4bwdB+WtxhwwYxEf1J4QiGxouaonhgHgug+IC4
	 iQydwhnDiGyepgueAHt82dCFVBkz9B4f/XC6Yc2EQxNByfZq+EH4V9Hrh5LpZ1yURiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyiZNsbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD00606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyiZNsbd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0534B1F000D9;
	Thu, 24 Dec 2026 13:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118200;
	bh=w29En+Dnt6WGt6aV3Ra9acWNClgi7ER3tvXkHDdjd70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cyiZNsbdK0p6Am3PmEukRzndjTiPjwP7h6xPMRfTSD+fcOrNbuVc72fbIqNWZ2A7t
	 TK3pnnIL9PK9UBOK2Omwb85GkY9CTSQCQjXbqdlwZBJWgdVOaCs2sOIOTiAycRzBRS
	 h/FRN7TgZe/lQzAfl5gU1+bDPuEF7rPgm6GcG6yc0N+KpTqlU/PxgHjyRDRV4SIzkC
	 xAJjYmV/fMR8Yz+XBAf+uAu6ey5uMiIIEaYreYRKD/lShf1YVVrs53oyV1qioOVZrE
	 YQpDsUFDLJW8GfLPQqfFxUsLnomrsi58CEJVeghpEG9Ds9B4gpPk5W4kwnz+xtUTI6
	 +x/4cq9o8zyzA==
Message-ID: <sashiko-outbox-287358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] arm64: dts: renesas: rz-smarc: Add CAN transceiver
 node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224130422.481754-2-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
 <20261224130422.481754-2-claudiu.beznea@kernel.org>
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
Date: Thu, 24 Dec 2026 13:16:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: renesas: pin conflict in
  r9a07g043-smarc-pmod.dtso on P2_2/P2_3
- [Low] arm64: dts: renesas: RZ/G2L Port 42 standby-gpios leaked into
  other SoC DTBs
--

commit 9c8d03ea1dae05248f1f59ef77b8d4fce9e6a062
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

arm64: dts: renesas: rz-smarc: Add CAN transceiver node

This commit replaces the CAN standby GPIO hogs on the RZ SMARC boards with
a dual CAN transceiver PHY node and hooks both CANFD channels up to it.

> diff --git a/arch/arm64/boot/dts/renesas/rz-smarc-common.dtsi b/arch/arm6=
4/boot/dts/renesas/rz-smarc-common.dtsi
> index 63fa5cf1061b3..0fa4ddbb1b102 100644
> --- a/arch/arm64/boot/dts/renesas/rz-smarc-common.dtsi
> +++ b/arch/arm64/boot/dts/renesas/rz-smarc-common.dtsi
> @@ -32,6 +32,23 @@ chosen {
>  		stdout-path =3D "serial0:115200n8";
>  	};
> =20
> +	can_transceiver: can-phy {
> +		compatible =3D "ti,tcan1046", "nxp,tja1048";
> +		#phy-cells =3D <1>;
> +		max-bitrate =3D <8000000>;
> +		standby-gpios =3D
> +#if GPIO8_CAN0_STB =3D=3D 0
> +				<&pinctrl RZG2L_GPIO(42, 2) GPIO_ACTIVE_HIGH>,
> +#else
> +				<0>,
> +#endif
> +#if GPIO9_CAN1_STB =3D=3D 0
> +				<&pinctrl RZG2L_GPIO(42, 3) GPIO_ACTIVE_HIGH>;
> +#else
> +				<0>;
> +#endif
> +	};
> +
>  	snd_rzg2l: sound {
>  		compatible =3D "simple-audio-card";

[Severity: Low]
Does putting Port 42 standby-gpios in rz-smarc-common.dtsi leak invalid
GPIO specifiers into other SoC DTBs when CAN is disabled?

When CAN is disabled in rzg2ul-smarc.dtsi or rzg2lc-smarc.dtsi,
&can_transceiver only sets status =3D "disabled" without deleting
standby-gpios.  On RZ/G2UL and RZ/Five Port 42 does not exist, and on
RZ/G2LC P42_3 is RIIC2_SDA while GPIO8_CAN0_STB is undefined.

Moving the RZ/G2L/V2L standby-gpios property into rzg2l-smarc.dtsi, as
done for vccq_sdhi1, would avoid this.

[ ... ]

> diff --git a/arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi b/arch/arm64/b=
oot/dts/renesas/rzg2ul-smarc.dtsi
> index 433860987f738..68cff1181bb21 100644
> --- a/arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi
> +++ b/arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi
> @@ -10,11 +10,29 @@
>  #include "rz-smarc-common.dtsi"
> =20
>  #if (!SW_ET0_EN_N)
> +&can_transceiver {
> +	status =3D "disabled";
> +};
> +
>  &canfd {
>  	/delete-property/ pinctrl-0;
>  	/delete-property/ pinctrl-names;
>  	status =3D "disabled";
>  };
> +#else
> +&can_transceiver {
> +	standby-gpios =3D
> +#if GPIO8_CAN0_STB =3D=3D 0
> +			<&pinctrl RZG2L_GPIO(2, 2) GPIO_ACTIVE_HIGH>,
> +#else
> +			<0>,
> +#endif
> +#if GPIO9_CAN1_STB =3D=3D 0
> +			<&pinctrl RZG2L_GPIO(2, 3) GPIO_ACTIVE_HIGH>;
> +#else
> +			<0>;
> +#endif
> +};
>  #endif

[Severity: Medium]
Does moving P2_2 and P2_3 from the deleted GPIO hogs into &can_transceiver
cause a pin conflict with r9a07g043-smarc-pmod.dtso?

That overlay muxes P2_2 and P2_3 for &sci0 via sci0_pins and only disables
the now-removed can0-stb-hog and can1-stb-hog nodes under &pinctrl, leaving
&can_transceiver claiming the same pins as standby-gpios.  Because
rzg2l_pinctrl_pmxops sets .strict =3D true, when sci0 probes first (the
default with CONFIG_PHY_CAN_TRANSCEIVER=3Dm), pin_request() rejects the GPIO
requests with -EINVAL, failing phy-can-transceiver probe and leaving
rcar_canfd permanently deferred.

Updating r9a07g043-smarc-pmod.dtso to drop the stale hog overrides and
override &can_transceiver standby-gpios to <0>, <0> should fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224130422.4817=
54-1-claudiu.beznea@kernel.org?part=3D1
