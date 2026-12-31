Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679773;
	b=0ru3KjQjcF0bvpoGDJc4GMrVp8WJgBzjroHDBOW95bQEhT8hZ3klWPpzP6a0xe6HnopQ
	 hB7d+RprR4uF2poDgyqLiLMz+LagptQRRGpMawpYepT7Nz6KzzSqQcNFNaNxMtEfr59+y
	 XwNSOJKZp87YKaduII9zdmat9RVLlYBUXdRqV/n7TQk0lyWaAY9yX8v8t0sVObM+fGN/K
	 cLrvkpyOOW0w2IxvUvv6RtsCNa29YwInHWp4whUype+LKe/hIXq2dGsRnQu5sYTmOX904
	 VAzCwZoBkWXk/NxnIfZQjZrVPl4g5/xFzJKCrj+g15cZidVkh/k9N3N6gzTZCJV3nCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679773;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yah2gXC+KMwvaViJ0qkpke5IY1rFyTCnyk0FqwVjGZg=;
	b=NkyGy61ammTpAZNZapIDcXCwyoroDqq9DRR2Ztr3Rb4qpMxF7v++CfVXTsNzZZoRUgcr
	 lz/QoMwx5+ONb/oq+MCWLe2K+7AWYYrh6pV4zrC42619dUD+Yw2XTHTEDvYoOdZBBN3xg
	 LxKPUnfU/ItGvtiKHrpfkOJdZEGt+aMB7Z0c6L8H6GcqeG54Cktb6wtGHFZy9vv5OmgwK
	 StBlYlQYpI9SpBmkvIGrpFUK8U89Zij8/MoZd/P13JGPpTr0Nn+mJKK3WgDAqaziQZyIE
	 CuNrFV1XnsBwy9/44ZvbWeq/KrAASObXivMBZ9bxioKcsRBJJQ04qQt6KRQO42TYhqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKfCGFr3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2020606A684;
	Thu, 31 Dec 2026 01:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKfCGFr3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ED621F000DA;
	Thu, 31 Dec 2026 01:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798679773;
	bh=Yah2gXC+KMwvaViJ0qkpke5IY1rFyTCnyk0FqwVjGZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QKfCGFr3XXLyTw7qR8ptdpHC3PtGDbFkP3Bxlxz5go4xdlcqvFkbuT8vHvVtp6dNN
	 4lxNhUVKFSez5i0KulZiGn+x46mW+0GaTR86rBABpbMe/v1vUolojg0g2+awz/Q1gZ
	 /Y8sJwh0W5r7Cvb3Itbol77JF/6FgzNW5MLlkIbh8fwRA44z+79TcVI0xU+DfVvumz
	 y9L/9+qI1FELrMQK3CDzKsIcvkk25etknPeFTEcJYrx5cF11YWDckgZMFlXfqsuWtg
	 PGSLNro9gwL5LbIk/0aOgLKr3Dm3L6mqsRD+b6s2ShxeXCCWA0YRIzcuZiRoy3OkP5
	 DlqkC0CENRkzQ==
Message-ID: <sashiko-outbox-293456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sm8750-lenovo-elden: add board
 power and UFS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231010714.1304880-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261231010714.1304880-1-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Thu, 31 Dec 2026 01:16:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: missing vdd-s4-supply on regulators-3 for
  smps4
- [Medium] arm64: dts: qcom: active pmih0108_eusb2_repeater lacks
  supplies
- [Low] arm64: dts: qcom: non-empty chosen node contradicts commit
  message
--

commit 818addf263165a9806a822756ebac67ec53319a0
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

arm64: dts: qcom: sm8750-lenovo-elden: add board power and UFS

This commit adds the PMIC includes, apps_rsc RPMh regulator banks,
vph_pwr, a chosen node for ABL, and the UFS host controller and PHY to
sm8750-lenovo-elden.dts.

> diff --git a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts b/arch/arm6=
4/boot/dts/qcom/sm8750-lenovo-elden.dts
> index 73f4452f46120..bdff3573b112c 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
> @@ -6,13 +6,27 @@
>  /dts-v1/;
> =20
>  #include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>  #include "sm8750.dtsi"
> +#include "pm8550.dtsi"
> +#define PMK8550VE_SID 8
> +#include "pm8550ve.dtsi"
> +#include "pmih0108.dtsi"

[Severity: Medium]
Should pmih0108_eusb2_repeater have its vdd18-supply and vdd3-supply
properties configured, or be disabled until USB is wired up?

pmih0108.dtsi leaves pmih0108_eusb2_repeater enabled without supplies, so
eusb2_repeater_probe() -> eusb2_repeater_init_vregs() falls back to dummy
regulators and logs missing-supply warnings for both vdd18 and vdd3 on
boot.

> +#include "pmk8550.dtsi"
> +#include "sm8750-pmics.dtsi"
> =20
>  / {
>  	model =3D "Lenovo Legion Y700 Gen4";
>  	compatible =3D "lenovo,elden", "qcom,sm8750";
>  	chassis-type =3D "tablet";
> =20
> +	/* ABL requires the chosen node to be present to boot. */
> +	chosen {
> +		#address-cells =3D <2>;
> +		#size-cells =3D <2>;
> +		ranges;
> +	};

[Severity: Low]
The commit message says an empty chosen node is added for ABL, so are
#address-cells, #size-cells, and ranges needed here without any child
nodes?

Other Qualcomm boards that only need an empty node for the bootloader use
"chosen {};".  If ABL expects these properties for a runtime-injected
child node, mentioning that in the commit message would keep it aligned
with the diff.

[ ... ]

> +	regulators-3 {
> +		compatible =3D "qcom,pm8550ve-rpmh-regulators";
> +
> +		vdd-l1-supply =3D <&vreg_s1d_0p97>;
> +		vdd-l2-supply =3D <&vreg_s3g_1p8>;
> +		vdd-l3-supply =3D <&vreg_s7i_1p2>;
> +		vdd-s1-supply =3D <&vph_pwr>;
> +		vdd-s3-supply =3D <&vph_pwr>;
> +
> +		qcom,pmic-id =3D "g";

[ ... ]

> +		vreg_s4g_0p75: smps4 {
> +			regulator-name =3D "vreg_s4g_0p75";
> +			regulator-min-microvolt =3D <300000>;
> +			regulator-max-microvolt =3D <900000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +		};

[Severity: Medium]
Is vdd-s4-supply =3D <&vph_pwr> missing from regulators-3?

pm8550ve_vreg_data in qcom-rpmh-regulator.c maps smps4 to parent supply
"vdd-s4".  Without vdd-s4-supply, regulator_resolve_supply() fails to
link vreg_s4g_0p75 to vph_pwr and falls back to the dummy regulator (or
defers probe when full constraints are not enabled).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231010714.1304=
880-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
