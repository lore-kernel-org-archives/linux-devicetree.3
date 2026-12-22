Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965723;
	b=z/mNgp+r3zDTUWLrPgJ9MCg+KhkD+36/XFbJWk3LfTm0JhPrno7Bc6Pqo9ty78H0ur5J
	 3zUYxBPgHdvCYPCrazDVR/Ycd/wNZ2DXtTdNm3jhulzGe/H2dG6Z8KTbg6lVe43ZVnUfE
	 LyYnpwTDX7tnX3uqAdupa8HEx3aTe1ZfxLbRThq17j5LkfnZGcjKV8qMXenFWmS+owOuq
	 KEDnyNQ8vEPVWpzqwChvPyVXlZg94nOpiYQky0Nyqd0bBEN6ULDWCrSIUdiNP6u+jjHaH
	 igBjO2gcJmdUSJEs15l7fL7td1Fg5ZmEPrs1nqtWSvqHWz4rDQ/IaUkxXJ5Vbxu4UGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d+dLgF2DUWHl0A19MN8Tzmd/lUe/PkRYhxaSh3oFMO0=;
	b=xJPg1C3I/R+RNI68NmXymY4TphX8EGNl+8BBvsZ8tk3gvvYBSBAdFL1NI0gsN03h54Om
	 Z7quyPB1y8/WCMzPt9jLdQpKTsWsS9x+XQYhDlh5rd+EOcg3lpVxJb3YYzQhETceBtkav
	 HrUs+3cDFxJJ76G8Nr6IMDbxEobO8d3gNZtYFYJxPHNVyf8mdpUe4UOYBtVlhmTJw9b4p
	 wZw+krGwChVi3gYT9DURv+D1qtKEvg72lmBpYzuvIShOyTkI9Hsqe5BloA3LvNQzRAdNo
	 WoCgjdvZ8YjNCDjFB80ibe86Juyepdee8+uWkRO4sgciiX3027fyHltTneO6r4aiJJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGS4Zg0I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8D3606A333;
	Tue, 22 Dec 2026 18:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGS4Zg0I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03DF61F000D9;
	Tue, 22 Dec 2026 18:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965723;
	bh=d+dLgF2DUWHl0A19MN8Tzmd/lUe/PkRYhxaSh3oFMO0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dGS4Zg0IYaCkgfXGC+eWJfl3vaIMp+T+CCooAUodKpDhqpuzMfkVJIl8Ndjcw7hB6
	 Zv0RVLCvXMI8sBUbJww23CBLnP4RtsrllR3tW5HwPq0F0Kqk5/kah8kVcmofJfb9Ju
	 1hXfUdN/DGE/WKee5yU9joDCwfH1dnCFQpaeWrCQPbZ12g9xRka/WdnJot/uVr8xFg
	 MCg4oy+AG3cXiX1ApF0KDls76SfuiZgqN1Q0qsNp7kRtCg1y9KxKDOWn6LhI0JjPwF
	 LJEd3MqSMlLt66s+hAwVbSb1CqRDN/pkp1VwyIlZ+laCAlWfQUqzST0mbhNQxoF2lj
	 pkR92ks+XB5Wg==
Message-ID: <sashiko-outbox-284854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/3] arm64: dts: qcom: oneplus-kebab: new device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frieder Hannenheim" <git@fhannenheim.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-kebab_dts-v7-3-e4c102dfe4a9@fhannenheim.net>
References: <20261222-kebab_dts-v7-0-e4c102dfe4a9@fhannenheim.net>
 <20261222-kebab_dts-v7-3-e4c102dfe4a9@fhannenheim.net>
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
Date: Tue, 22 Dec 2026 18:55:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: pm8008 ldo1/ldo2 max voltage exceeds
  vreg_s8c_1p3 rail
- [Medium] arm64: dts: qcom: battery design energy computed from max
  voltage
--

commit bdaa6df91b77e28fbd4189cc0702ab4ab56e5e61
Author: Frieder Hannenheim <git@fhannenheim.net>

arm64: dts: qcom: oneplus-kebab: new device

This commit adds the initial devicetree for the OnePlus 8T, defining its
battery, framebuffer, PM8008 PMIC, and BQ28Z610 fuel gauge, and adds the
new dtb target to the qcom Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-oneplus-kebab.dts b/arch/arm=
64/boot/dts/qcom/sm8250-oneplus-kebab.dts
> new file mode 100644
> index 0000000000000..72ee7b5452307
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm8250-oneplus-kebab.dts
> @@ -0,0 +1,125 @@

[ ... ]

> +&battery {
> +	charge-full-design-microamp-hours =3D <4500000>;
> +	energy-full-design-microwatt-hours =3D <19575000>;
> +	voltage-max-design-microvolt =3D <4350000>;
> +};

[Severity: Medium]
Is energy-full-design-microwatt-hours computed from the maximum voltage
instead of the nominal voltage?

4500000 uAh * 4.35 V equals 19575000 uWh, using voltage-max-design-microvolt
rather than nominal discharge voltage.  Since bq28z610_props omits design
energy, __power_supply_get_property() falls back to battery_info and exposes
this overstated energy_full_design value to userspace via sysfs.

[ ... ]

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
vreg_s8c_1p3 can regulate?

In sm8250-oneplus-common.dtsi, vreg_s8c_1p3 is fixed at 1.352 V, while
qcom-pm8008-regulator.c defines ldo1 and ldo2 as step-down regulators with a
225 mV min_dropout_uV.  That caps their regulated output at 1.127 V, below
both ldo1 (1.504 V, above the input rail itself) and ldo2 (1.300 V).

Because vreg_s8c_1p3 is fixed-voltage, of_get_regulation_constraints() leav=
es
parent voltage changes disabled and regulator_set_voltage_rdev() skips
dropout checks.  Consumers requesting unachievable voltages will succeed in
software while the hardware drops out of regulation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-kebab_dts-=
v7-0-e4c102dfe4a9@fhannenheim.net?part=3D3
