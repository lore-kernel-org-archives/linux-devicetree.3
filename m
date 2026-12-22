Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928302;
	b=l17Rnl4JfJnzz9ghrd7FDSuKPpMHwiuZ5iUGiRvhxi3+ZowEDI6LkKjSzUl1prLOa5aY
	 pPI8g31eriykkqCyOV45K1EQwHib0I0ByLLyJfqj3YOvhYlDT8zzAnguHe+fOpdk6NdDj
	 aNi2CPhmJwgcYxkEYWz1tn+gftfdXkstRM1+u9MqNr90j4uXO4XChEgmu9d21P3s0CM0Z
	 CBk9sxllQUW30UyOCUqSZGos2IAMB+AbbM1WyFOPajNDeLN8yUBN58CBeKxwcviJB40Gl
	 iUE3mYAGs21PQOzdyMXWcD8pNTD8yn+JjZFndW+V4Au3SKfwY9joivjEqtFB5alZ4Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L45lH+5xxrrn+NPZbROEdzfbvGjxhVr+23aJQO8EVzU=;
	b=oG+XOiWIOPDHwmBwWSqRxkHIanV7HhFBFZ6LC/Fbu0SkPZuK/mPmJYd2yIpuoebmklho
	 6av3iqhgzUVL4f5lP33bv1aF4OUQOqrH9/l2uYXhnSyacxYiwu6ckN57Ni/MOLYgm7zlo
	 rfyHkT50v+ZE0JqWZt6uzNB2UYy7DF2wN4ds//54M2+dFFilLQWBS+gEJM9+VHYKeR7u1
	 I9x/+ptpOHsmpstdmq5zR+4T6JU5Y66wDvB64UEsWkfwG/6JTXbtZf5/X+E/IlMM+wuGz
	 epSJS+RjfC8j/c/3M0nImYXjcEpYFqGVNRNWf/oMTjs8w9Xpo1gMycREV55ETGdqlKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGLnWfCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F829606A31A;
	Tue, 22 Dec 2026 08:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGLnWfCS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92521F000D9;
	Tue, 22 Dec 2026 08:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928302;
	bh=L45lH+5xxrrn+NPZbROEdzfbvGjxhVr+23aJQO8EVzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RGLnWfCSBe4q2P1j2YoOPG7KVUmUp4GjlaoTHVfMulpa2UgpVrCMh9/z6i9zFgkOO
	 Ulua5i9iJK+Oa1601mDX/Dz+BauQDLWGcky2Ef1Dam7Ah1EJMX37gKuR/hbrHFhiRO
	 dKsPuyoQhmocaheOdR6+xPMyWLrzEmnhdPXvOncBu4MZuPiSK9N+MYyjjA4o/Sg+XY
	 5geErNJ+ki0piKhWHOcsVcqhKRbUIU0+2JpKy1XeFSl5NwSil1iUd4bAVzkMwd/Ba2
	 UkmcKq+Isg8L7UsBu3k3jqDIN6p9ANAR0y2SVIMXQ2TwJyANGMsGzBBs5wZdkVDRc7
	 dkufpP2fu+BWA==
Message-ID: <sashiko-outbox-283994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 9/9] arm64: dts: qcom: generalmobile-shamrock: Add
 support for rear camera
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muzaffer Kadir" <muzafferkadir@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-msm8952-camss-support-v1-9-a709c141d393@mainlining.org>
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-9-a709c141d393@mainlining.org>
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
Date: Tue, 22 Dec 2026 08:31:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] arm64: dts: qcom: deprecated non-generic fixed regulator node
  name
- [Low] arm64: dts: qcom: unreferenced gpio35 claimed in
  cam_sensor_rear_default
- [Low] arm64: dts: qcom: invalid clock-lanes value 7 on MSM8952 2-phase
  CSIPHY
--

commit 029ea6256795263466aa2d41e3e1cab558aecfce
Author: Muzaffer Kadir <muzafferkadir@mainlining.org>

arm64: dts: qcom: generalmobile-shamrock: Add support for rear camera

This commit enables CAMSS, CCI, and the Sony IMX258 rear camera sensor with
its analog power regulator and pinctrl states on the General Mobile Shamroc=
k.

> diff --git a/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts =
b/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts
> index d9ffdcf246344..992bb8f62a517 100644
> --- a/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts
> +++ b/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts

[ ... ]

> @@ -32,6 +33,16 @@ battery: battery {
>  		voltage-max-design-microvolt =3D <4400000>;
>  	};
> =20
> +	cam_vana_rear_vreg: cam-vana-rear-regulator {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "cam_vana_rear_vreg";
> +		gpio =3D <&tlmm 133 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		pinctrl-0 =3D <&cam_sensor_vana_default>;
> +		pinctrl-names =3D "default";
> +	};

[Severity: Low]
Should this node use the generic regulator- prefix (for example,
regulator-cam-vana-rear, sorted alphabetically among root child nodes)?

Documentation/devicetree/bindings/regulator/fixed-regulator.yaml deprecates
node names that do not match ^regulator(-[0-9]+v[0-9]+|-[0-9a-z-]+)?$, and
the existing fixed regulator in this file already uses regulator-vph-pwr.

[ ... ]

> @@ -209,6 +220,70 @@ blue_status: led@3 {
>  	};
>  };
> =20
> +&camss {
> +	vdda-supply =3D <&pm8950_l2>;
> +
> +	status =3D "okay";
> +
> +	ports {
> +		port@0 {
> +			reg =3D <0>;
> +
> +			csiphy0_ep: endpoint {
> +				clock-lanes =3D <7>;
> +				data-lanes =3D <0 2 3 4>;
> +				remote-endpoint =3D <&rear_cam_ep>;
> +			};
> +		};
> +	};
> +};

[Severity: Low]
Is clock-lanes =3D <7> valid for MSM8952 CSIPHY0?

In drivers/media/platform/qcom/camss/camss.c, csiphy_res_8x52 uses
csiphy_ops_2ph_1_0, which is a 2-phase CSIPHY with five physical lanes
(0..4) where lane 1 (CAMSS_CSI_PHY_LN_CLK) is the clock lane.  Lane 7 is
for 3-phase CSIPHY hardware on newer SoCs.

camss-csiphy-2ph-1-0.c currently ignores clock-lanes and hardcodes lane 1,
but any consumer honoring clk.pos would address an out-of-range lane.  This
should be clock-lanes =3D <1> or omitted.

[ ... ]

> @@ -383,6 +458,13 @@ &sleep_clk {
>  &tlmm {
>  	gpio-reserved-ranges =3D <20 4>; /* Unknown, TZ Protected */
> =20
> +	cam_sensor_rear_default: cam-sensor-rear-default-state {
> +		pins =3D "gpio35", "gpio36";
> +		function =3D "gpio";
> +		drive-strength =3D <2>;
> +		bias-disable;
> +	};

[Severity: Low]
Why is gpio35 included in cam_sensor_rear_default?

camera@1a only uses gpio36 for reset-gpios, and imx258_probe() does not
request a second GPIO.  Claiming gpio35 with bias-disable leaves an unused
pin floating and causes a pinctrl -EBUSY conflict if another device later
claims it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-msm8952-ca=
mss-support-v1-0-a709c141d393@mainlining.org?part=3D9
