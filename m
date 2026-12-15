Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332613;
	b=vld4Z32Ub5RT+uYMLeb61xb/pAz074awjUmIqbYqSRMcRqxECWE9I9eQkiS/JGIHxISC
	 TVsSpP3GZle/5JJEccTasNhVxsR+QVFy0++jX2Nqim7UHKa4iwdenAbfFKbyxbv2fehIH
	 N3xI1w8g49N1Y4IB+XMYfks2lhfN9fif2kJ5tLlQHTzZ48FMsod1EzeStqNAxGmm3MnMP
	 niezsDE+19ENYOGotuLrfGqtPlx5LP/uEx102ACLchXauqOpPLdbgVhDOzo7iY1J9hQUk
	 Po/JrAVj0Djn5ZSbWXhfa6MJXg1661uwHzx1ZgFE0KGYprYtOEeMoPoyNYYHQfBmNvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p4CGfts9pWHDAcC/8YEoPiudl/vE5Q0mQbyo++ERfXw=;
	b=OL/yAeJU2dhTPQ2s3EPVqIqdbmPRIY1U2rb+d+2I276WFlXb6UjdSXDp4sO3ipP/ytVz
	 dtxFMRZym10Efe2NGWXdsdNoExnZDSfCHDqwJTJWHMTF1iUiC5DMAulTr0RL5FyKIR3hY
	 HdOJN39VXDxzQHTb/kCz9tTO4PrcjpNqlAj7jQ+XhGYcTZtjUhvcbY609WPUutK3te4bl
	 93YN9CmAKASdPo9HLSwT/taz79tTuu2Fez18iYoEWAhVw8c8Vct5C6G7X7D0mgI84nMn9
	 kFh1A8liOv0FyLaQx7GRE86y06Lk24C3JC7MPyO/aRS43KIL9zXdG4RqIg/5q0Rc4VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6aXZG1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC95E606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6aXZG1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111421F00936;
	Tue, 15 Dec 2026 11:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332613;
	bh=p4CGfts9pWHDAcC/8YEoPiudl/vE5Q0mQbyo++ERfXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D6aXZG1hc9jS2z7G+zETe/aJGfj2USt+y20mmNBbf7gxre8UMsAHbtm0iAO/ht0tR
	 8RlCYPHkzukVAnJLHB6ASnYfVomL+Bix+/UMntpblTkAre6m/EW5X3+xyt6SdCHQ4i
	 hcMv4effZ1RWXbMGh2b1e5uoMRUW+HLr3LrJkLd4jr25lQdSmp8HdiDqmpomzc0hJ1
	 nhzOLEMXDFDZUXqm80L234oibgA6ABiGsnfG5pXnLPFXvHcPOwzw6rMUMMlvci6qOB
	 m2PONvym1zqOyqifbyyRbb0727LZT9ZVpAtGA3tZG1wdxlmFVz8M/NgwDnYnFE6RBK
	 f1QpJb8D77jgg==
Message-ID: <sashiko-outbox-270448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/15] arm64: dts: rockchip: rk3568-rock-3b: Enable the
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-9-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-9-midgy971@gmail.com>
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
Date: Tue, 15 Dec 2026 11:03:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: rockchip: undisclosed vdd_npu boot-on and min-uV
  changes
- [Medium] arm64: dts: rockchip: missing vdd_npu enable ramp delay for
  pd_npu
- [Low] arm64: dts: rockchip: commit subject line split across a blank
  line
--

commit 5f2016e7c9dfc5ec833025334cb61a033c5dab8a
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk3568-rock-3b: Enable the

This patch enables the NPU and its IOMMU on the Radxa ROCK 3B, wires
vdd_npu as the NPU power domain supply, and updates the vdd_npu
regulator properties.

> arm64: dts: rockchip: rk3568-rock-3b: Enable the
>
>  NPU

[Severity: Low]
An accidental blank line splits the commit subject in half, leaving
"NPU" as an indented paragraph in the commit body.  It should be
rejoined onto one line as "arm64: dts: rockchip: rk3568-rock-3b: Enable
the NPU".

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64=
/boot/dts/rockchip/rk3568-rock-3b.dts
> index b9f09087b1766..fe5350f2fc255 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
> @@ -383,8 +383,9 @@ regulator-state-mem {
> =20
>  			vdd_npu: DCDC_REG4 {
>  				regulator-name =3D "vdd_npu";
> +				regulator-boot-on;
>  				regulator-initial-mode =3D <0x2>;
> -				regulator-min-microvolt =3D <500000>;
> +				regulator-min-microvolt =3D <825000>;
>  				regulator-max-microvolt =3D <1350000>;
>  				regulator-ramp-delay =3D <6001>;

[Severity: Medium]
Are the regulator-boot-on addition and the regulator-min-microvolt bump
on vdd_npu intentional?  Neither change is mentioned in the commit
message.

Per Documentation/devicetree/bindings/regulator/regulator.yaml,
regulator-boot-on is only for regulators whose enable state software
cannot read back, whereas RK809 DCDC_REG4 supports readback via
rk8xx_is_enabled_wmsk_regmap().

Setting it makes set_machine_constraints() enable vdd_npu at PMIC probe
even when pd_npu is off or the NPU driver is not loaded, which works
against genpd managing the rail via domain-supply.

Raising regulator-min-microvolt to 825000 also causes
machine_constraints_voltage() to actively raise DCDC_REG4 to 825 mV at
probe if it started lower, and blocks future OPP tables from using
voltages between 500 mV and 825 mV.

> @@ -852,3 +853,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
>  		remote-endpoint =3D <&hdmi_in_vp0>;
>  	};
>  };
> +
> +&pd_npu {
> +	domain-supply =3D <&vdd_npu>;
> +};

[Severity: Medium]
Does vdd_npu need regulator-enable-ramp-delay now that pd_npu power
cycles it dynamically?

In drivers/regulator/rk808-regulator.c, rk809_reg for DCDC_REG4 has no
.enable_time and rk817_buck_ops_range provides no .enable_time callback.
Because vdd_npu only sets regulator-ramp-delay (used for voltage
changes, not enabling from off), _regulator_get_enable_time() returns 0.

As a result, _regulator_do_enable() calls fsleep(0) and
rockchip_pd_power_on() runs rockchip_pd_power(pd, true) right after the
I2C enable write, risking a power-domain timeout or unstable NPU
bring-up if DCDC_REG4 has not finished ramping from 0 V.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D8
