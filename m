Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882924;
	b=Od4y3M2iEz6xEEaLQxS90A7Yc5MuIRqwgBB8dtLng/1zfU15i5MO/iA3tAy7wrS2gMF7
	 nx/ioTaosdvnoqNCEuNVFQkN31zXlzQN4nV8T+i8oQJCpKL/BEg/Ib3n8C3UBHgaLJ5sp
	 ok0z0i/SB3oQl3TTCCRlT4c9ShEmIV/Z0/KleJ7zD8MYo2nEvamQ8k0UccUIOr4mGHyOw
	 yULY8xeBG4HRgvJK/PZQiNR+HNI+2CFq4KIWZkonLzopQcCfiwoYoTBAnFDpeFD5avrEE
	 D6Ni8rWP8Bh+5imKEGJF88wbFc0xs0RLJQsv5/eNVAEarmXPnSpgQaUbmz7IrbhUU3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882924;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t5zi/tKCBBUGx5nc6KrBYSDZ4D87yMMjypiccTNjEhs=;
	b=VT/b4+HVg2TAT+KtnAmmPC1PlOm6b9aJfsUAhBfpFg+4OcufUok3ZM2PBRQ8WnAGfHtT
	 nBx3a8Q05HJeU2ULubam+JrSgv0YvaBfmNz34jKUaHO0PHcj3WizifYlKikd9Qno+R99y
	 YqMPIulah+MePokPFw8xBgFk9hcYF8cccFXo4Bo8uTFpwNc9n/71poN50GQgx2O7to4Va
	 BUYKHRJ2KeZ0fcTfm1XK0RSRjd/j42ECrO5g5UPQi9SqUeLEgIyqJVRI4Ukx/Qfj8Yrek
	 nssF6tB1INGHWcpyP1F3RE8PRPZ8SN7tKt9zfLWXM7FemT4SCJBJJbqgUQLemPFYemA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LN7c5OFl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB37606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LN7c5OFl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F24C1F00936;
	Thu, 10 Dec 2026 06:08:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796882923;
	bh=t5zi/tKCBBUGx5nc6KrBYSDZ4D87yMMjypiccTNjEhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LN7c5OFlwwBj+29Smk9/IBQFCLaHftT9rfoF2kci573wb0kDQpQ+bFfijNcP4Q2tu
	 20ZcapvOTwQ32DddY6ko0jBdkFtTUSgYzO6nuLrn/ai22Mkuhyo2QHdmD1dKweWmrJ
	 Kou4DKhRIwWp4CFE3110Sg7HMcTq+pKwDHIur+oNGBDsz9S1kN8MZj7xwWVNuxLn3X
	 T9YQN56j9anv7jkp5TScIiXYeGj2mgxGAecD2BmHjtW+pFVfBufBVN3wTLgDuiRNSs
	 k3rF5M7RYl9+trhLXIekrdNs6muc5QO3I8K2yk05oJFVmjDSTcW27HvYuFVrMxKpvj
	 NtZvL/GSd501w==
Message-ID: <sashiko-outbox-260298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] arm64: dts: amlogic: c3: Add tempsensor
 controller node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-c3-thermal-v4-2-ed58dd074bd0@amlogic.com>
References: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
 <20261210-c3-thermal-v4-2-ed58dd074bd0@amlogic.com>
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
Date: Thu, 10 Dec 2026 06:08:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: amlogic: c3: thermal sensor lacks thermal-zones and
  phandle label
--

commit 18b89a15491a466dbc970deba40b94d4756b4e64
Author: Xianwei Zhao <xianwei.zhao@amlogic.com>

arm64: dts: amlogic: c3: Add tempsensor controller node

This commit adds the CPU temperature sensor node to the Amlogic C3 SoC
device tree using the amlogic,t7-thermal fallback compatible.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-c3.dtsi
> index 4e6757a57fb9a..7535c7dd4aa90 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
> @@ -757,6 +757,19 @@ clkc_pll: clock-controller@8000 {
>  					      "fix";
>  			};
> =20
> +			temperature-sensor@20000 {
> +				compatible =3D "amlogic,c3-cpu-thermal",
> +					     "amlogic,t7-thermal";
> +				reg =3D <0x0 0x20000 0x0 0x50>;
> +				interrupts =3D <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>;
> +				clocks =3D <&clkc_periphs CLKID_SYS_TS_PLL>, <&clkc_periphs CLKID_TS=
>;
> +				clock-names =3D "bus", "core";
> +				assigned-clocks =3D <&clkc_periphs CLKID_TS>;
> +				assigned-clock-rates =3D <500000>;
> +				amlogic,secure-monitor =3D <&sm 1>;
> +				#thermal-sensor-cells =3D <0>;
> +			};

[Severity: High]
Will amlogic_thermal_probe() always fail with -ENODEV for
temperature-sensor@20000?

The node is enabled by default, but neither amlogic-c3.dtsi nor the C3
board device trees define a thermal-zones node.  amlogic_thermal_probe()
calls devm_thermal_of_zone_register() -> of_thermal_zone_find(), which
returns -ENODEV and aborts probe before enabling the sensor.

The node also has no phandle label, preventing amlogic-c3.dtsi or board
device trees from referencing it via thermal-sensors.  Adding a phandle
label and a thermal-zones node (or disabling the node until boards define
one) would allow the sensor to probe cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-c3-thermal=
-v4-0-ed58dd074bd0@amlogic.com?part=3D2
