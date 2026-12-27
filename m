Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355070;
	b=IbyEYekKyhgu/FwnaUANuYI9WIq4zK6+LrisPdLefFj9zJc+RiYJ9LQV2xBpewQQ60Fc
	 YWvXYpNWQED5rmUqaMltdvmPcyieH18HxsgxHWydzaJXofeDEhQZDhWMt2fy/IwV7v/zJ
	 vjpUcQS/LzvacrS9Zr0lWND1cObpnqvhbgzzIi4uMXkhLSRDyWvB8ITIxKHdw3IlMwUAo
	 opjQj2KDv+HP2zKVdqJKnpgYt9z24xiIocjLMENND/G+q/ZvajHomdJFeO/JTsIIfyZ4w
	 bykkUV04i2SJ+yMEl88m0WOfLB2YaS+bRQuKGz5bgHi4jlCgalK8nQq7I5jEjhVQ6sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qVNP5qxDiMQ4iUlM3vkU8GEL/eOA6iThnsXoQ+TZZZo=;
	b=j3ptj1PTtSP9cKo5B59Il3mCshO7MXHoYvhh7Hso53/lP7StJq45WyHpptn9tN6no4Sa
	 XM1G7sFd/jrT3W9nTGoE8Z95x5kvVYz+l9CPvGd0PzCOMDoFWtQaXCDwh4jwrbQKjnhY5
	 wD3TV5bbMBCFNWT/DvFBzsqmZzOM1+x1b5lbU7cOR4eV9/8yfg/RjeLZYA+xTzx7lXGgT
	 cnnNSS+aAc7YxlltU2plhCGhhuyJhC6TU+PoJ4i1Bo3rGl668VqXPKGnK+L+VUxdlKLa/
	 /tGvbVsgCajI4stx/nI3eVslZsElKHajV3pQU6XW8grsq/O1eJkY8gD8oaA5XFxfraA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMLG8ntO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3D7606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 07:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMLG8ntO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8F111F000D9;
	Sun, 27 Dec 2026 07:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355069;
	bh=qVNP5qxDiMQ4iUlM3vkU8GEL/eOA6iThnsXoQ+TZZZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SMLG8ntOKP8Zt2pc59IrwstuighW6W2CpOPZf/hPeIFq0hBVbXy4lJiL+JW03ZiOJ
	 RCZxEFJZVxQ57fK+glzOH2Hyglo6r1c1qeujNmyOqmqn4Y33JeO+nLxiff1KC2OBAy
	 +HWqGcmfNRe8r+R8CVgfVRujaAVh9CComV8+c6reb8TzKMCS9MaBfjLGNjmoU7Smps
	 uqAyi7eHl5ASJ8fZ5lXAVcmh2H1eAAUmaY50UH5BBzXQDSesDWdauD/GFz3f8ScPvv
	 aG9r/XViPG8z7yiC/V0cC/BhpPxl6rHTqP87S5FKdkRBJc3ka/RYBZnBA0cQXPQWvC
	 768nJO3AF3o+g==
Message-ID: <sashiko-outbox-289448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: rockchip: rk3399pro-vmarc-som: add the
 core regulators
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rudi Heitbaum" <rudi@heitbaum.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227065525.1579-2-rudi@heitbaum.com>
References: <20261227065525.1579-1-rudi@heitbaum.com>
 <20261227065525.1579-2-rudi@heitbaum.com>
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
Date: Sun, 27 Dec 2026 07:04:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: rockchip: undisclosed audio-supply change in
  io_domains
- [Low] arm64: dts: rockchip: vdd_gpu ramp-delay below TCS4526 minimum
--

commit 58859b1bdfc70b58e7d2803f56ecd552a413f95d
Author: Rudi Heitbaum <rudi@heitbaum.com>

arm64: dts: rockchip: rk3399pro-vmarc-som: add the core regulators

This commit adds the TCS4526 regulators for the A72 cluster and GPU on
i2c0, wires up the CPU, GPU, HDMI PHY, and audio IO-domain supplies, and
enables the GPU node.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi b/arch=
/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi
> index 074f09c6d11c8..46ef524ed368d 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi

[ ... ]

> @@ -286,6 +301,46 @@ regulator-state-mem {
>  			};
>  		};
>  	};
> +
> +	vdd_gpu: regulator@10 {
> +		compatible =3D "tcs,tcs4526";
> +		reg =3D <0x10>;
> +		fcs,suspend-voltage-selector =3D <1>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&vsel2_gpio>;
> +		regulator-name =3D "vdd_gpu";
> +		regulator-always-on;
> +		regulator-boot-on;
> +		regulator-min-microvolt =3D <735000>;
> +		regulator-max-microvolt =3D <1400000>;
> +		regulator-ramp-delay =3D <1000>;

[Severity: Low]
Should regulator-ramp-delay on vdd_gpu be 2300 instead of 1000, matching
vdd_cpu_b?

TCS4526 only supports slew rates down to 2300 uV/us (tcs_slew_rates[] in
drivers/regulator/fan53555.c).  regulator_set_ramp_delay_regmap() programs
2300 uV/us without updating rdev->constraints->ramp_delay, so
_regulator_set_voltage_time() sleeps ~2.3x longer than needed on GPU DVFS.

[ ... ]

> @@ -320,6 +375,7 @@ &i2c3 {
> =20
>  &io_domains {
>  	status =3D "okay";
> +	audio-supply =3D <&vcca_1v8>;
>  	bt656-supply =3D <&vcca_1v8>;
>  	gpio1830-supply =3D <&vccio_3v0>;
>  	sdmmc-supply =3D <&vccio_sd>;

[Severity: Low]
Should adding audio-supply to &io_domains be mentioned in the commit
message or split into a separate commit?

With audio-supply set, rockchip_iodomain_probe() now programs GRF 0xe640
bit 1 (APIO5_VDD) to 1.8V mode and registers a voltage notifier on
vcca_1v8, instead of skipping it on -ENODEV.  The commit message only
describes the CPU, GPU, and HDMI PHY supplies.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227065525.1579=
-1-rudi@heitbaum.com?part=3D1
