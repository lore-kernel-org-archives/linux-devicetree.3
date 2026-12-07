Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647792;
	b=5FT2PrgBAfWamXKOCTs3KcJGrGIih6ltShf45ADBfN4lqTu0IyEBM+rQHC4IdW5R8CJj
	 /bu7Wc4DY8e8eWKPNvAbQik+1K/9r2aTCfCQeLGhYGXEFK+/29WCN4aOF0G/j3JaYBjUF
	 2xGk5fJ5UCU0Q3iPuVqvlKVfmMv3Tgd/sDROctSB6CddHIjKnwea8jG89UHfYTSflQ0EB
	 Q3Cr6cqtZBwjn+K6ZYJt1zr5Hl5NMg2weSxzxnZ4RnkkPrvHL//N8uexwNItxthI9sNGU
	 z11In0GwG2c4JinPv9HgQLJFwCft1p5jUL3DxlWonDv0voS/YCigZz9y4rC3p9KhV9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=o+IzeZuzd02yUsGxff81bbuoGDdWmgIQ2q7k+7hKoW0=;
	b=fyU3QVfMrKbyU2aEurnmJso1BvKKVS31S7TpUtBqodm8f+omF/ZvUoP0utvmo1cjAv+Z
	 usDCLsm6OsaDQzSFGqOj3jDMhcKhVono/IB09xfuzeSAh0D4t9VcnErEm83WYfXhBdbdP
	 1qSeIOBQeFQo26QsHY7mM391Fbxei5kZUU1SlQ5aiEUJOiogU4Qq/dLytC6BjHKNFMOXT
	 JxRiG3VrZxU5AjDiMXYfSonPJjPZ3EKggV2ZRwgvOmZtRT3eeKvTwkiMgq564GwJTh0JN
	 VLeRio4viPddcDTWdZo66tzKkuR/UrwEfDdjshe6nv14FGlVLm6JJ1wfbpWmGK/CW2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c28TWD/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0EA606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c28TWD/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99371F00936;
	Mon,  7 Dec 2026 12:49:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647791;
	bh=o+IzeZuzd02yUsGxff81bbuoGDdWmgIQ2q7k+7hKoW0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c28TWD/8G8teWla5LzoyNZACkD5hi2yHHXcs6+mA4XGHHvYXaL/mgBkbAsnqzvlgG
	 w/9vFE3GarAUnin2lfRFd2uEOGSkxotl3iIa9pKD2rHk+8UHeWWyvDZK73Ju0jLLQD
	 z8jBzMnuYsrfS41DQ5sK1RfcJ6f6HmBmERegJ2fxMsNzxd9WLmefYRR2XlaUkEJ28f
	 Qr/mjFGKjb64+eysIflTS1QyiOl4EDhkCCjkX49Wmgr7F3Jiu4gx1VubcmuGpZumj3
	 1qGQP9dRmVX0F5jTUSJyxgqyNDffxQ+qxsUNCEc8IcdvUA//4C1y0dklr3Z4hmgkx7
	 5MG4vnOw/zYXQ==
Message-ID: <sashiko-outbox-254052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v6 3/3] arm64: dts: qcom: oneplus-kebab: new
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frieder Hannenheim" <git@fhannenheim.net>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-kebab_dts-v6-3-94aecc0b5bc5@fhannenheim.net>
References: <20261207-kebab_dts-v6-0-94aecc0b5bc5@fhannenheim.net>
 <20261207-kebab_dts-v6-3-94aecc0b5bc5@fhannenheim.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:49:51 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: battery design energy computed from max
  voltage
- [Medium] arm64: dts: qcom: pm8008 ldo1/ldo2 max voltage exceeds
  vreg_s8c_1p3 supply
- [Low] arm64: dts: qcom: misspelled contributor surname in commit
  trailers
--

commit 542b1a9f3220a13ac1ee2fefadce49c876a7be3f
Author: Frieder Hannenheim <git@fhannenheim.net>

arm64: dts: qcom: oneplus-kebab: new device

This commit adds the initial devicetree for the OnePlus 8T (kebab) based
on sm8250-oneplus-common.dtsi and adds it to the qcom devicetree Makefile.

> Co-developed-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Casey Connonly <casey.connolly@linaro.org>

[Severity: Low]
Casey Connolly's surname is misspelled as "Connonly" in both trailers
(matching neither the email address nor .mailmap).

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-oneplus-kebab.dts b/arch/arm=
64/boot/dts/qcom/sm8250-oneplus-kebab.dts
> new file mode 100644
> index 0000000000000..72ee7b5452307
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm8250-oneplus-kebab.dts

[ ... ]

> +&battery {
> +	charge-full-design-microamp-hours =3D <4500000>;
> +	energy-full-design-microwatt-hours =3D <19575000>;
> +	voltage-max-design-microvolt =3D <4350000>;
> +};

[Severity: Medium]
Should energy-full-design-microwatt-hours be computed from the battery's
nominal voltage rather than voltage-max-design-microvolt?

19575000 uWh is 4500000 uAh * 4.35 V exactly, which overstates the design
energy because cell voltage drops below the maximum across discharge.

Since bq28z610_props in bq27xxx_battery.c does not provide
POWER_SUPPLY_PROP_ENERGY_FULL_DESIGN, power_supply_core exposes this value
directly via sysfs, skewing userspace battery health and capacity
calculations.

[ ... ]

> +&i2c2 {
> +	status =3D "okay";
> +
> +	pm8008: pmic@8 {
> +		compatible =3D "qcom,pm8008";
> +		reg =3D <0x8>;

[ ... ]

> +		vdd-l1-l2-supply =3D <&vreg_s8c_1p3>;

[ ... ]

> +		regulators {
> +			ldo1 {
> +				regulator-name =3D "vreg_l1p";
> +				regulator-min-microvolt =3D <528000>;
> +				regulator-max-microvolt =3D <1504000>;
> +			};
> +
> +			ldo2 {
> +				regulator-name =3D "vreg_l2p";
> +				regulator-min-microvolt =3D <528000>;
> +				regulator-max-microvolt =3D <1300000>;
> +			};

[Severity: Medium]
Do the regulator-max-microvolt limits on ldo1 and ldo2 exceed what
vreg_s8c_1p3 can supply?

vreg_s8c_1p3 is fixed at 1.352 V in sm8250-oneplus-common.dtsi, while
qcom-pm8008-regulator.c defines ldo1 and ldo2 as step-down NLDOs with a
225 mV dropout.  ldo1 allows up to 1.504 V (above the input rail) and both
exceed the 1.127 V regulated ceiling (ldo2 allows up to 1.296 V clamped).

Because vreg_s8c_1p3 has min =3D=3D max, REGULATOR_CHANGE_VOLTAGE is not set
and regulator_set_voltage_rdev() skips supply-headroom checks.  Consumers
requesting unachievable voltages will succeed and get an under-regulated
rail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-kebab_dts-=
v6-0-94aecc0b5bc5@fhannenheim.net?part=3D3
