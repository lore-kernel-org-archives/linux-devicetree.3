Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302672;
	b=47526nSDBkaaclUAgl7fQsiB0nq1sxzg74t5m8FA/Yz0vrkOODyGUZbCfmGqedRu5fFa
	 jpvnv2ghI/JKdswkNk5JZuxHmvhvhG247egUVYNqEZEFl7WOb7ml8VzC1kaPezUB1fsrz
	 aniIFZArF1AGdx9lvt897/u3Zu5cM7ovd5aYEq4bD+HiQDmxuXEzZIyNOQT2+vb4rCjVN
	 odEBiSSHqwYrTrBgXIQ6A/RavamXb3rL7PqJdWKD1dNIvW83RXDL3hYO4wbpegttaZgzV
	 J7tPNpOus3B/KPMWOwF2ZhH8FcVcpS05iVhmz5W2aKbx2J3vgL3jrKd5fF0qktctAzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302672;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O3ErbZAYGOWvMcteuZyIXWpNjZYTSGZmr3CfhNJ2H1Q=;
	b=ToWxGQWnDgy80JYYjB6BB1MIj75wg5R5VProTEi6qyA76ZFZgptqLNEswqjqZubdfxug
	 m/gayuMV0meybxuUmWt81peL+td03hp7NwEp+nCjj4bOrTuELPlb+A2SgWQQlnAIH8a9T
	 4XilpIPtGmen+a7H94E/Akf27yFv3fYj48qX1+5UmiO2lDbsNhz/Vng2HBx2QJkLuv2Ss
	 7ybGFxCdzI+wM+iNra5vquE5+zJ9cfUAaWLsC+ygDOtcHWzp8cNHTgZv2fwkPH9apKE9u
	 xOHkYVkp94ZN5WFPYRQdS3xMyhmEi7Os9GZFHdsvfMNIKIPVtbbjmnaamEH523W3S+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqJFtTJF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A60606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqJFtTJF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734531F00936;
	Tue, 15 Dec 2026 02:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302672;
	bh=O3ErbZAYGOWvMcteuZyIXWpNjZYTSGZmr3CfhNJ2H1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fqJFtTJFt9G03Rk68/GxK+02O8TUj5Xxet3FIn78hWttTu1C/tpkc5YcctXkyc/BO
	 HZvhYvn1obE+REiFbsl6C8dzps7uvT4ig0/J56ZVlMaDRF1eLnp8UvfgMPMonQUWTD
	 2bOH2Te0et6jPmYwRpXblkRj2Cl0Kf54JCSzPNz1BGCHANRKcpx2hrnl6y+SyN0+5o
	 9iyeEoOiiXg1DZ9F2l9FHysgEEl+9KM+6T1QhBLCySgip8YaxZBwDbiLGeDRHceB33
	 Mv/8WsrMFSwuumySUNgO2IW7mXpsuaMC0QIKZcJ/SoLZhNLB417j6090A7Xt5pmVAV
	 4iCwPJlmiGbEg==
Message-ID: <sashiko-outbox-269842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] arm64: dts: amlogic: c3: Add tempsensor
 controller node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261215-c3-thermal-v5-2-6f240546e666@amlogic.com>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
 <20261215-c3-thermal-v5-2-6f240546e666@amlogic.com>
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
Date: Tue, 15 Dec 2026 02:44:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: amlogic: c3: trip-point nodes use unit addresses
  without reg
- [Low] arm64: dts: amlogic: c3: cpu_tsensor reg size smaller than
  regmap max_register
--

commit 2267ee63b425a8fbb4329768f996fc4f5a486eb2
Author: Xianwei Zhao <xianwei.zhao@amlogic.com>

arm64: dts: amlogic: c3: Add tempsensor controller node

This commit adds the cpu_tsensor node using the amlogic,t7-thermal fallback
compatible and defines the soc_thermal thermal zone for Amlogic C3.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-c3.dtsi
> index 4e6757a57fb9a..74639f8046db5 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
> @@ -757,6 +757,19 @@ clkc_pll: clock-controller@8000 {
>  					      "fix";
>  			};
> =20
> +			cpu_tsensor: temperature-sensor@20000 {
> +				compatible =3D "amlogic,c3-cpu-thermal",
> +					     "amlogic,t7-thermal";
> +				reg =3D <0x0 0x20000 0x0 0x50>;

[Severity: Low]
Is the 0x50-byte reg size too small for the amlogic,t7-thermal driver?

amlogic_thermal_regmap_config_g12a sets max_register to TSENSOR_STAT9
(0x64), spanning 0x68 bytes.  Because devm_regmap_init_mmio() does not
bound accesses by the DT resource size, reading the regmap debugfs
registers file reads offsets 0x50..0x64 past the declared reg window.

Should the reg size cover through TSENSOR_STAT9 (at least 0x68) if those
registers belong to this block, or should the driver's max_register match?

[ ... ]

> +			trips {
> +				cpu_switch_on: trip-point@0 {
> +					temperature =3D <60000>;
> +					hysteresis =3D <2000>;
> +					type =3D "passive";
> +				};
> +
> +				cpu_control: trip-point@1 {
> +					temperature =3D <75000>;
> +					hysteresis =3D <2000>;
> +					type =3D "passive";
> +				};
> +
> +				cpu_critical: trip-point@2 {
> +					temperature =3D <105000>;
> +					hysteresis =3D <1000>;
> +					type =3D "critical";
> +				};
> +			};

[Severity: Low]
Will the @0/@1/@2 unit addresses on these trip-point nodes trigger dtc
unit_address_vs_reg warnings with W=3D1 and dtbs_check?

The trip nodes have no reg property, and thermal-zones.yaml disallows reg
on trips child nodes.  Dropping the @ suffixes (for example trip-point0/1/2
or descriptive names like cpu-switch-on) avoids the warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-c3-thermal=
-v5-0-6f240546e666@amlogic.com?part=3D2
