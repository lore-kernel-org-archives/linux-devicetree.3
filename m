Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798606;
	b=Oqkoyik73GEGvvRrmsHS/57nbe0Upo1/UqPYZhrpmeC++nQSZjzECqwsesnmW4LLPFTt
	 ewGcLObBoMHvPXrIpUM3LlpaIMs6pcMMjNFtIR30Oq+7NY7hatdU6mzuGbqyvdvzKn3SJ
	 uROHGf0Jo7zT7XwDRnoYj46mYzdJk0ZyG17AUqJipII12dE/HyWmKUu/s5xw5MbcfjXBa
	 snamAxYpOEfXqr99YucJdWXSpN+zt9baMpnHbV+nLqyrw/WTgA0gVw9iK/WVWlnNMqLVC
	 hom1gtzwfyjcwR5Ke+PBMZTdyOzIJNRNRvZk813ojsH/GPJiWgXDNgrrysaQ81mYZYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Aq4IGmwqraNDu1Ta+X/3ravfPe/3AGWIQuSyoruHlz4=;
	b=QX7YXOROIjuA5mN0Tw0OOb1uYvL0v6BvJ04scgWuXBuOBt1f9De4j9WOE8xE8tSLZK+z
	 jJRrt2krne6tdCm0Ed7HClvUT8MDIOhPXDnT7uygv8jGd0TspGmrPinBH8GNwyiFipEKS
	 VnW7SRsScdJfKs3TPr0lSJZhmMe2IYRMz0gRsXB88T4m2Y6GOjM1ZhFqisyQ5oqHfA8oA
	 vtqG8/q2pLbLsGu3fXMd40EfYOyHio/ui6bseZVngHf9vCJ40Ra07tI8Iv0n+NX464VvJ
	 nHyb/MHTs0PawSbuk66RUu4aHYqHHee2+cIXti9zdyD5rRyysiiK1l7X1UZx1kPs3Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foupevCQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA430606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foupevCQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B36F1F00936;
	Wed,  9 Dec 2026 06:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798606;
	bh=Aq4IGmwqraNDu1Ta+X/3ravfPe/3AGWIQuSyoruHlz4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=foupevCQxySTB2Y8tsMqapzcWwfZkPV680jswpi6OxChi6Z6oCFoHlJHxi2HM2Q4q
	 JwIjCwqREvyGwf8dFbBWfYiLIXFcpd4M3DtB3orAnRRZ5r+qgJQde+u3oyiAuT3+Rw
	 EvV1Q6iDDOpTOlt37cI8NDLZUmm6YE0fdmmXpXFnOTyV0TfVOXEkLfC1oTinpx8Kj2
	 m/8Ls7Z55mjit0zwDeTUU/DL7jHIVW1Q32LWj6ZQazR0ujYv02MIRIuMFdDIz678/N
	 y014FuCFgt5zBt1AnpEP/MO39zpcBakLfA49rpRgoXY1reGgDZ/dWkcSZtUcIYo5xw
	 KkvkcJGMbsxhg==
Message-ID: <sashiko-outbox-258153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] thermal: amlogic: Support C3 thermal controller
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261209-c3-thermal-v3-2-cbf64958257c@amlogic.com>
References: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
 <20261209-c3-thermal-v3-2-cbf64958257c@amlogic.com>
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
Date: Wed, 09 Dec 2026 06:43:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] thermal: amlogic: c3 binding forbids CLKID_SYS_TS_PLL bus clock
- [Medium] thermal: amlogic: c3-cpu-thermal binding requires
  secure-monitor not ao-secure
--

commit 1a2b036fcbbc1a3ede9546c2fc370f7b7ea093be
Author: Xianwei Zhao <xianwei.zhao@amlogic.com>

thermal: amlogic: Support C3 thermal controller driver

This commit adds platform data and an OF match entry for the Amlogic C3
CPU thermal controller in amlogic_thermal.c.

> diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_=
thermal.c
> index 60728de6968ac..a01ad3c54be0f 100644
> --- a/drivers/thermal/amlogic_thermal.c
> +++ b/drivers/thermal/amlogic_thermal.c
> @@ -279,6 +279,12 @@ static const struct amlogic_thermal_data amlogic_the=
rmal_t7_param =3D {
>  	.regmap_config		=3D &amlogic_thermal_regmap_config_g12a,
>  };
> =20
> +static const struct amlogic_thermal_data amlogic_thermal_c3_cpu_param =
=3D {
> +	.u_efuse_off =3D 0x108,
> +	.calibration_parameters =3D &amlogic_thermal_g12a,
> +	.regmap_config =3D &amlogic_thermal_regmap_config_g12a,
> +};

[Severity: Medium]
Does amlogic_thermal_c3_cpu_param match the DT binding for
amlogic,c3-cpu-thermal?

Leaving use_sm false sends probe through amlogic_thermal_probe_syscon(),
which looks up amlogic,ao-secure and fails with -ENODEV if it is absent.

In Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml, only
amlogic,a1-cpu-thermal and amlogic,g12a-thermal require amlogic,ao-secure,
so amlogic,c3-cpu-thermal falls into the else branch requiring
amlogic,secure-monitor.

A binding-compliant C3 DT node therefore fails to probe, while a node
supplying amlogic,ao-secure fails dtbs_check.  Should amlogic,c3-cpu-thermal
be added to the amlogic,ao-secure branch in amlogic,thermal.yaml, or
should use_sm be set to true if C3 uses secure monitor readout?

[ ... ]

> @@ -296,6 +302,10 @@ static const struct of_device_id of_amlogic_thermal_=
match[] =3D {
>  		.compatible =3D "amlogic,t7-thermal",
>  		.data =3D &amlogic_thermal_t7_param,
>  	},
> +	{
> +		.compatible =3D "amlogic,c3-cpu-thermal",
> +		.data =3D &amlogic_thermal_c3_cpu_param,
> +	},

[Severity: High]
Can the C3 thermal sensor keep working after clk_disable_unused() when
the binding only allows one clock?

In drivers/clk/meson/c3-peripherals.c, C3 has both the functional clock
CLKID_TS and the APB bus gate CLKID_SYS_TS_PLL (c3_sys_ts_pll), and
c3_sys_ts_pll is registered with flags 0 (neither CLK_IGNORE_UNUSED nor
CLK_IS_CRITICAL).

Although amlogic_thermal.c already uses devm_clk_bulk_get_all(),
Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml restricts
amlogic,c3-cpu-thermal to a single clock (clocks: maxItems: 1 and
clock-names: false), leaving CLKID_SYS_TS_PLL unclaimed.

Once clk_disable_unused() gates off CLKID_SYS_TS_PLL during late boot,
register access to the thermal sensor is cut off, breaking
amlogic_thermal_get_temp().  Should amlogic,c3-cpu-thermal be added to
the two-clock branch in amlogic,thermal.yaml alongside amlogic,t7-thermal?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-c3-thermal=
-v3-0-cbf64958257c@amlogic.com?part=3D2
