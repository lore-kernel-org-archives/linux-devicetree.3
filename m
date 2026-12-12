Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041032;
	b=PmmY3NiNBhcxic/bT02f0RmRj2qSTcq62cp2zTBT3r44xEnvZIDA61wzlsLLf/bx8cXd
	 WSsjKnH4MeT5NsIcONnGZf3poPNgdFI7uCTzYGSLlTix+6fR4I7kVgKH75eJI3VCqEzdO
	 71Q3lRCr0oQLjqpN7F2BD8KmXwoufbcPpIqU2QCbFkN52bgbkIE8TNCW1dH8Ob7p7EvKP
	 rNYDdTNVlvixkW4TYqVl1giJGWFd3fA3OGD6NEGYfZ5XTnRQl7kei1jYtaMtohQGCSmFA
	 EXXSpnNN38+fbhIdtDRRP62eZu+oUNX9N87mu0G2DJ1EKRKVReD40fMxSuMmnsAJ78Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6BzfjoswOg7vaEVyMTIg85d0u4RNaIQkIjRJ5N+erhE=;
	b=m5+OSjifXrSpJbno6WKLnrNtIPEXee3irRZZddJWKNNRF/wC86dmETO2m+ykKLFxkN6V
	 +KptAH8g/5QpKIFoCCt4AdeFVzDKI6wENe5eGq4En5n3SJ3Bz0Ga5u529hpIa71wOVgUT
	 IbaZXePxygmaL3tObIKneI4682hkFGKdZ4yWEArLv2t5mVA2jvfScfZWIG6cjjNDAZYNH
	 V0xyzxP3qU0n8Fq1IaFdKOB1ZL0Z8H+9fPjSdx6qZ40LQiZWjQ72t2L+rvQnotwi8s/eE
	 PlQNUuLkioWc87rIE/sV9YdHmB1yGWDMV3A0QCGT2oiTClQIJg0TkiApL4Tgw2JOAQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GpWYK/VD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211D3606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpWYK/VD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 820BB1F01562;
	Sat, 12 Dec 2026 02:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797041031;
	bh=6BzfjoswOg7vaEVyMTIg85d0u4RNaIQkIjRJ5N+erhE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GpWYK/VDBbrvlyRmWRl5UUYJI/UmaTGhTjezxu393O3hH/x9xNccRaLslRW4Bi5Hu
	 LsBJ4/O8RfIWyCJnAdchKw9Y9aQXAWVg4+XPAdVD866RuVMGIkY8MqiEBAz+Uo8fJ5
	 MnxTTgDdC9SrEUTzgMlXH3lkQGnsl5GbUaS2GwlwYQK6VkkC68s0FNe/JHoEkuOnyl
	 a7PH3DcP8cH0G/pzVgXF2c+GgGzUq0EakcNY6ImOiB4RLR6SykGb7tpMo6c4wP+PK9
	 gQZaY44deQpyHWwqq3P3jrDnfJGEOwV8W07O60FkB/qcTWgPA954xLPLCoIZSEOF9t
	 tctx252uwQ5dw==
Message-ID: <sashiko-outbox-264882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: exynos: add initial support for Samsung
 Galaxy A6
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?xYF1a2FzeiBMZWJpZWR6acWEc2tp?= <kernel@lvkasz.us>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-a6lte-dts-v1-2-66de281c2791@lvkasz.us>
References: <20261212-a6lte-dts-v1-0-66de281c2791@lvkasz.us>
 <20261212-a6lte-dts-v1-2-66de281c2791@lvkasz.us>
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
Date: Sat, 12 Dec 2026 02:03:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: exynos: vdd_ldo25 missing boot-on and always-on
  on a6lte
- [Low] arm64: dts: exynos: bluetooth node uses deprecated
  host-wakeup-gpios
- [Low] arm64: dts: exynos: unused pinctrl nodes and misconfigured
  wlan_hostwake
--

commit 000a3993fff028062a1deb7a533a42ceb1e7438e
Author: =C5=81ukasz Lebiedzi=C5=84ski <kernel@lvkasz.us>

arm64: dts: exynos: add initial support for Samsung Galaxy A6

This commit adds initial devicetree support for the Samsung Galaxy A6
(a6lte), an Exynos7870 device, and adds the new DTB to the Exynos Makefile.

> diff --git a/arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts b/arch/arm64=
/boot/dts/exynos/exynos7870-a6lte.dts
> new file mode 100644
> index 0000000000000..915b8d8187150
> --- /dev/null
> +++ b/arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts
> @@ -0,0 +1,558 @@

[ ... ]

> +			vdd_ldo25: ldo25 {
> +				regulator-name =3D "vdd_ldo25";
> +				regulator-min-microvolt =3D <800000>;
> +				regulator-max-microvolt =3D <2375000>;
> +				regulator-ramp-delay =3D <12000>;
> +			};

[Severity: Medium]
Should vdd_ldo25 set regulator-boot-on and regulator-always-on?

Without a consumer or regulator-always-on, regulator_late_cleanup() will
disable ldo25 at late init if the bootloader left it on.  All other
Exynos7870 boards mark ldo25 boot-on and always-on; if it supplies an
unmanaged SoC rail on a6lte too, turning it off can hang the system.

[ ... ]

> +&pinctrl_alive {
> +	accel_irq: accel-irq-pins {
> +		samsung,pins =3D "gpa2-3";
> +		samsung,pin-function =3D <EXYNOS_PIN_FUNC_EINT>;
> +		samsung,pin-pud =3D <EXYNOS_PIN_PULL_NONE>;
> +		samsung,pin-drv =3D <EXYNOS5433_PIN_DRV_FAST_SR1>;
> +	};

[ ... ]

> +	hall_irq: hall-irq-pins {
> +		samsung,pins =3D "gpa1-3";
> +		samsung,pin-function =3D <EXYNOS_PIN_FUNC_EINT>;
> +		samsung,pin-pud =3D <EXYNOS_PIN_PULL_NONE>;
> +		samsung,pin-drv =3D <EXYNOS5433_PIN_DRV_FAST_SR1>;
> +	};

[ ... ]

> +	wlan_hostwake: wlan-hostwake-pins {
> +		samsung,pins =3D "gpa2-2";
> +		samsung,pin-function =3D <EXYNOS_PIN_FUNC_OUTPUT>;
> +		samsung,pin-pud =3D <EXYNOS_PIN_PULL_UP>;
> +	};
> +};
> +
> +&pinctrl_top {

[ ... ]

> +	wlan_enable: wlan-enable-pins {
> +		samsung,pins =3D "gpd3-6";
> +		samsung,pin-function =3D <EXYNOS_PIN_FUNC_OUTPUT>;
> +		samsung,pin-con-pdn =3D <EXYNOS_PIN_PDN_PREV>;
> +		samsung,pin-pud-pdn =3D <EXYNOS_PIN_PULL_NONE>;
> +		samsung,pin-pud =3D <EXYNOS_PIN_PULL_NONE>;
> +		samsung,pin-drv =3D <EXYNOS5433_PIN_DRV_FAST_SR4>;
> +		samsung,pin-val =3D <0>;
> +	};
> +};

[Severity: Low]
Are accel_irq, hall_irq, wlan_hostwake, and wlan_enable meant to be left
unreferenced?  None of them appear in any pinctrl-0 property, so their
pull, drive-strength, and power-down settings are never applied.

In addition, wlan_hostwake sets gpa2-2 to EXYNOS_PIN_FUNC_OUTPUT even
though mmc1's wifi@1 node uses gpa2 pin 2 as an active-low host-wake
interrupt input.  If wired up, that would need EXYNOS_PIN_FUNC_EINT;
accel_irq and hall_irq have no sensor nodes yet and can be dropped.

[ ... ]

> +&serial1 {
> +	status =3D "okay";
> +
> +	bluetooth {
> +		compatible =3D "brcm,bcm4345c5";
> +
> +		pinctrl-0 =3D <&bt_btwake &bt_hostwake &bt_enable>;
> +		pinctrl-names =3D "default";
> +
> +		device-wakeup-gpios =3D <&gpa1 2 GPIO_ACTIVE_HIGH>;
> +		host-wakeup-gpios =3D <&gpa1 6 GPIO_ACTIVE_HIGH>;
> +		shutdown-gpios =3D <&gpd4 0 GPIO_ACTIVE_HIGH>;

[Severity: Low]
Can this use interrupts and interrupt-names =3D "host-wakeup" instead of
host-wakeup-gpios?

Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml marks
host-wakeup-gpios as deprecated.  In bcm_of_probe(), trigger-type parsing
only runs for the named "host-wakeup" interrupt, and gpa1 is already an
interrupt controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-a6lte-dts-=
v1-1-66de281c2791@lvkasz.us?part=3D2
