Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721696;
	b=gLhcSyEoV3sACl5ktt2joPmH0NfzM6QCdwnUkiDBn1KSAPXa4rwxKIzWjX+ntYSDfzX5
	 CaUCjv23mHqlwGQ5/ZYJM/TOLCD1BkiYaiHNW6hg02nu2JD8yukA7vSw7KlaoVLIX3F1D
	 XkWb5FJ8H6+ff8pYodrGcQyhpFrABJyqBghYgks4gD8LYTGdyJdHi35ENbDTSKaQE/5oj
	 uOIdCr7NShbqFafLZJK46HwGadr/3w5ERqvLFXqQ3YUSTfPdC3FK2u1vxxvIW/lNAnNh3
	 7cZ3DApAf2Wra14curRoyQZTTLAKImyEp0o2emns2KNt3Oz08Lrg1a+WLiAvjbD2znQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kx3JbPu2LKLQklcd/Wu2YK36o7MO5FOmxL04l7Yq3gk=;
	b=uAc0UUVMbVUs9FbOT38chQkUul5KBfnV4yF3/B3OwLr+RscDlOLqvQdjQXFn7hGMyZVH
	 1dtwu1HhPE6iIlFDnwjaYAGPCBMZHeE1XGOzNEFqc1e4jKOBj0IIL3E22sWiDgtoSeEFE
	 h6V5rLArFyue/BVRZAYEBLM+VIAwTNS6wbINh8TZUqXUy2EjQTXeR+s5HMu7P4BKXdP5u
	 Q0p+ueY/GMu6nLq4dNKs6xeOebNCiRAxUB8qT9zvVBh5Id+dm+GsyyVuHztxnd6OQSIa/
	 ZZRFJyfP6xGZHDv1BCzjAf/yULJyKmG2L0Aa1y25eMeckRda4LyKfi57qAWQzV0Hnqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knqcbCha;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E73606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knqcbCha
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E35E11F0092B;
	Tue,  8 Dec 2026 09:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721696;
	bh=kx3JbPu2LKLQklcd/Wu2YK36o7MO5FOmxL04l7Yq3gk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=knqcbChaIhpPYikoHWpd1ziJO/AYiEhLmGNAhyAcV8sz1o+rTDA2zZtfinb38kGIZ
	 wR7JF6cKKtOUE0CTsbUZBK9vdj6SUH9qyZdQrSiX0gDvyq1n6pYHaHzGnErAGWlN/g
	 W33EkuPwf0XJxh1FUEVVfJ7kg7a58/Y5U4VCtJbDaTzJh2N55IIpjUersUYqVs0Fn2
	 bj380QEeA9kL0f6xXcNR7sru9X1i7OqhKpcP1xyZigIMUMW3z2DynUQs8e1GWn+D+1
	 3UdFZ0XwapHa4sNBvPm/b/sUcxdIrW8mnUPwgiQ5pXJolk8SP/kTfFlcLkZyRPLtNk
	 2b11yuc7KGvMw==
Message-ID: <sashiko-outbox-256068@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] arm64: dts: qcom: glymur-crd: Add PM8010 camera
 PMIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-glymur_camss_dts-v3-4-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-4-29cfeb218683@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 09:21:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: undocumented qcom,pm8010-i2c compatible has
  no driver
- [Medium] arm64: dts: qcom: wrong PM8010 L1P/L2P voltage and omitted v2
  review fixes
- [Low] arm64: dts: qcom: pmic@8 placed out of unit-address order under
  i2c5
--

commit dbab30ed2712ffa67f6b1d7854292cc598d3eec4
Author: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

arm64: dts: qcom: glymur-crd: Add PM8010 camera PMIC

This commit adds the PM8010 camera PMIC node with seven LDO regulators
and a reset pin pinctrl state to glymur-crd.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/d=
ts/qcom/glymur-crd.dtsi
> index cdc24b273877e..9df4fba130e75 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -565,6 +565,72 @@ ptn3222_1: redriver@47 {
> =20
>  		#phy-cells =3D <0>;
>  	};
> +
> +	pm8010: pmic@8 {
> +		compatible =3D "qcom,pm8010-i2c";
> +		reg =3D <0x8>;

[Severity: High]
Does "qcom,pm8010-i2c" have a Devicetree binding or matching driver in
the tree?

No schema or driver matches this compatible, so dtbs_check fails on
boards including glymur-crd.dtsi and pm8010 never probes, leaving its
seven LDO regulators unavailable to camera consumers such as ov08x40.

[Severity: Low]
Should pmic@8 (reg =3D <0x8>) be placed before redriver@43 and redriver@47
under &i2c5?  Documentation/devicetree/bindings/dts-coding-style.rst
requires child nodes with unit addresses to be ordered in ascending
unit-address order.

[ ... ]

> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&pm8010_default>;

[ ... ]

> +		regulators {
> +			vreg_l1p: ldo1 {
> +				regulator-name =3D "vreg_l1p";
> +				regulator-min-microvolt =3D <1200000>;
> +				regulator-max-microvolt =3D <1200000>;
> +			};
> +
> +			vreg_l2p: ldo2 {
> +				regulator-name =3D "vreg_l2p";
> +				regulator-min-microvolt =3D <1200000>;
> +				regulator-max-microvolt =3D <1200000>;
> +			};

[Severity: Medium]
As reported by Konrad Dybcio on v2 [1], should vreg_l1p and vreg_l2p be
set to 1104000 uV instead of 1200000 uV?  Keeping both min and max at
1200000 uV causes the regulator core to apply +96 mV overvoltage onto
those camera rails once pm8010 probes.

Two other v2 review items also remain unaddressed: pinctrl-0 should come
before pinctrl-names to match the other nodes in glymur-crd.dtsi, and the
single-pin reset-n-pins wrapper under pm8010_default should be dropped so
its properties sit directly in pm8010_default.

[1] https://lore.kernel.org/r/f9de345f-ae9a-450c-bd49-3598fcfe3137@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-glymur_cam=
ss_dts-v3-0-29cfeb218683@oss.qualcomm.com?part=3D4
