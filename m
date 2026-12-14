Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243527;
	b=wVKqkGB7pZWBdlaqJLGQpze2dvOuiHnoszEe3N/O7Zz9N1P4bprFMa0jXJV4eu2HDfu5
	 2Cf8cIxOIE14iL+HrJSmjJkFNIbgqpCip4iGquXmvUVplcALazopxpcp8y+wkuTKhBZNE
	 mpxPhIqAkFwUFWX2nwjlZfQALrrVNQ1nveyXS5vnK61QGpLE317PAEgnoL7Grkgnq2sQY
	 j+yJXAY4wJc1zePBau89Vj6N4rzMuvhtcp68J99+jG5t9jMmF7woZGm9RpIpBxLZ2vdC8
	 DN9vHeCfC3RHanREpE1HMEd6td4o69zfpKoqbYAqoRvvGLH3g8wFnZDwTSOCknDQNxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ocCkSWZqeELCKVSBr51yEqsmdPmrr5YVHJ7fa4Eyod0=;
	b=uVXq3H4XH2X21XLb1S5/nhAKjrDQSnfLYG5MSXGheFjPLc4Dh+04k4TbrXsyPjAMdhSp
	 cpZzk+z7XYC9xPId8QcKVCxYWWE2obHcN2NeUnfTjVa+cBzV+ukLEaMLmsjMxzCpT2gGK
	 NFEAz/sfoezUFbWCBCaR4Vv6gbp7v7azwh9msyvs1u7JOSKIJViGsp/UsM+E3tUcj/95C
	 2bNY0tAat5ZP6XWgCJZQxeKAXa4h2eN+SChEenlIyJr+lhYJqc5RsYj4IpO9A4WY90Vcd
	 q1TwdhrN8exWdefOMkQ+vNOrCvsNY1Qol30F79fMvSIJ7cDyuo7JsDpE2z8fHqNii9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9Aks5AL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BF4606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9Aks5AL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B999D1F00936;
	Mon, 14 Dec 2026 10:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243526;
	bh=ocCkSWZqeELCKVSBr51yEqsmdPmrr5YVHJ7fa4Eyod0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c9Aks5ALkYj6NE7v8zB26yaW/aEaTd+XeEQiMy24EeczcTFzH7QjghqV01hO7ffCT
	 rMfXOfnjJiljHUXlO3TjcPS6fkZOYG5aDXR0qMqNLT7MHBL/QaVtwZX4AyfRkuTxLz
	 UX9Br1lRq+29Fq5ENkij7CoHXmDTVyhZ9WRyupVJ6AeqBHKNdXg61qCtDSwTJTEuz+
	 iZhiU92j8MXc37H/BhHLgo/HgUNN9MYEmQrBSWtI0tYV4rhk12o7ckcz/9NGusTS14
	 oCm8LNlbuCIeNeQhVGl642C6k569puCcY8WDDSZYjnNjVj8Nndr2oiOXtArXUSW8V1
	 xdMOXMK0b3JoQ==
Message-ID: <sashiko-outbox-268290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v3 5/6] arm64: dts: qcom: sm8250-hdk: Add support
 of QCA6390
Reply-To: sashiko-reviews@lists.linux.dev
To: "ShiTou Hong" <redstone.dcity@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214100225.2115624-6-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-6-dc_redstone@outlook.com>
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
Date: Mon, 14 Dec 2026 10:18:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: sm8250-hdk uses pm8009 instead of pm8009-1
  for 0.95V smps2
- [Low] arm64: dts: qcom: sm8250-hdk: redundant output-low in
  qca6390_pins
--

commit 3f2f89a0b881640fa275975f049484dd93192546
Author: ShiTou Hong <redstone.dcity@gmail.com>

arm64: dts: qcom: sm8250-hdk: Add support of QCA6390

This commit adds devicetree support for the onboard QCA6390 WiFi/BT
module on sm8250-hdk, including its PMU, pinctrl, PM8009 smps2 supply,
PCIe WiFi node, and UART6 Bluetooth node.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dt=
s/qcom/sm8250-hdk.dts
> index fe89af06770cd..f25447f1d46c5 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts

[ ... ]

> @@ -346,7 +407,6 @@ vreg_l11c_3p3: ldo11 {
> =20
>  	regulators-2 {
>  		compatible =3D "qcom,pm8009-rpmh-regulators";
> -		qcom,pmic-id =3D "f";
> =20
>  		vdd-s1-supply =3D <&vph_pwr>;
>  		vdd-s2-supply =3D <&vreg_bob>;
> @@ -354,6 +414,15 @@ regulators-2 {
>  		vdd-l5-l6-supply =3D <&vreg_bob>;
>  		vdd-l7-supply =3D <&vreg_s4a_1p8>;
> =20
> +		qcom,pmic-id =3D "f";
> +
> +		vreg_s2f_0p95: smps2 {
> +			regulator-name =3D "vreg_s2f_0p95";
> +			regulator-min-microvolt =3D <900000>;
> +			regulator-max-microvolt =3D <952000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_AUTO>;
> +		};

[Severity: Medium]
Should regulators-2 use "qcom,pm8009-1-rpmh-regulators" for this 0.95 V
smps2 rail?

Under "qcom,pm8009-rpmh-regulators", qcom-rpmh-regulator binds smps2 to
pmic5_hfsmps515 (896/912/928/944/960 mV steps) instead of
pmic5_hfsmps515_1 (900/916/932/948/964 mV steps), added in commit
951384cabc5d ("regulator: qcom-rpmh-regulator: add pm8009-1 chip revision").

Because of_get_regulation_constraints() sets apply_uV for this range,
machine_constraints_voltage() clamps vreg_s2f_0p95 to 912..944 mV and
caches an off-grid selector (912 mV when VRM has no prior vote) that is
flushed to VRM when pwrseq-qcom-wcn enables the rail.

Commit c3da02421230 ("arm64: dts: qcom: qrb5165-rb5: fix pm8009
regulators") switched qrb5165-rb5 to "qcom,pm8009-1-rpmh-regulators" for
the same rail.

[ ... ]

> @@ -650,6 +736,24 @@ rst-pins {
>  		};
>  	};
> =20
> +	qca6390_pins: qca6390-default-state {
> +		wlan-enable-pins {
> +			pins =3D "gpio20";
> +			function =3D "gpio";
> +			drive-strength =3D <16>;
> +			bias-pull-up;
> +			output-low;
> +		};
> +
> +		bt-enable-pins {
> +			pins =3D "gpio21";
> +			function =3D "gpio";
> +			drive-strength =3D <16>;
> +			bias-pull-up;
> +			output-low;
> +		};
> +	};

[Severity: Low]
As reported by Konrad Dybcio on v1 [1], should output-low be dropped
from both wlan-enable-pins and bt-enable-pins?

pwrseq_qcom_wcn_probe() already requests both bt-enable and wlan-enable
with GPIOD_OUT_LOW and manages their direction and level, so setting
output-low in pinctrl duplicates GPIO ownership.

[1] https://lore.kernel.org/r/7c287dda-9e81-4e98-8a8e-0984afa5507d@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214100225.2115=
624-1-dc_redstone@outlook.com?part=3D5
