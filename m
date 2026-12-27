Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355613;
	b=Xfn8RLs8Y5eNP+xRtLfKH/99cBNltwMDuuRpaoBFdGx78h70TyNRKyyDyZGG9uZ95wwB
	 zTesv7aHpV857zv+4P1DNnOkubGEKVLpqtyecoCPAu7Rd1SLd1zw0tCho1oT2LIh0ibsd
	 uLvXMVzybttG6hhl+Jy5SeMx7EBB5Utb1b0VRtPbnhARdR0dt+r3JFPGW5iNsUPsg7249
	 Sc9UWc1GM85hJZkw55TuLRf42OiaDWkKoig1cAzbuOiKf2//vG1LaB9yVisViKncq2SqA
	 gVOHY3C0VwRWyHZU2Un24cPak+NvraNmRg1oH4+5S5+DIvxCdShBiLt7HuCFNUAN6Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1tNFOA+W0bRE7tlRQuPPDktxxK9fVNbkDiUyvb+qLtk=;
	b=Yob8tqcHA7lRQVPRe8WdD1rBAKwa7MuiH9MMEC/lRsXsh9EpwtLMqRpJXV8kVWjPuuMd
	 Z+JBEBCTBofXwry1ag0gdlJIc2vU+buWVOs5PSIygBACjYQLKLBiF5tgFmzHCRntH5EpZ
	 ahQiMg6r9SjmTJKFm8d2HgQ31sH/zjCILGDFS3rVqnLp+wgLGmHbBLjz/jnsntEprDBw4
	 w1mSdqmEgZBcQppt4a0QN+5055ZWiKCmplw9BkEg0peXAfp/Ys835EClMz0Zd+jm0VY5E
	 vqGcabtdjlHXSKvKAzkCRfLBtO+ZKkB1GuXn+rKTMdNwxVoEpFIRgcJFnI51CVTn94A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VT7xNmFN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D77A606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 07:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VT7xNmFN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03BDC1F000DA;
	Sun, 27 Dec 2026 07:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355613;
	bh=1tNFOA+W0bRE7tlRQuPPDktxxK9fVNbkDiUyvb+qLtk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VT7xNmFN9CBai6XkgL8Iyr9TnZL/9wxWSWysltIWKM+PoalZjTOAPzBy+PjzkpJEG
	 HSLgJelDMfWDm3iv5NPbBw7j3mjBQF4UzOM18FLA1VZkfYta0VPVe/N30JkzfteSlI
	 nC9WMNqjs/Lbz0l2PjZ7dOVkQlTS4NTXD1LU7QbSwO8PvXkv67bjpUcmsBC2NWRw5y
	 JhLBcXOF4Q/QIJuA0uvFdNgOpzNYf3UU2se5DtAddW5k8AVMUm+WTjtI1+Ixw369yy
	 KiT/R1SU9oN62ZrFLLRlsnz225AW9GKDQ8erPhpcrerSrL1U2a/lcT437/b46E5tsq
	 5ZGNMuzodDLnA==
Message-ID: <sashiko-outbox-289450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: rockchip: rk3399pro-vmarc-som: describe
 the npu
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rudi Heitbaum" <rudi@heitbaum.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227065525.1579-3-rudi@heitbaum.com>
References: <20261227065525.1579-1-rudi@heitbaum.com>
 <20261227065525.1579-3-rudi@heitbaum.com>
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
Date: Sun, 27 Dec 2026 07:13:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: rockchip: missing DT binding schema for usb2207,180a
--

commit 00e369ded5e7850ee000b5c377b15b5e72563779
Author: Rudi Heitbaum <rudi@heitbaum.com>

arm64: dts: rockchip: rk3399pro-vmarc-som: describe the npu

This commit describes the RK1808 NPU die on the VMARC RK3399Pro SoM, adding
its six fixed regulators, pinctrl entries, and USB3 host path with the NPU
device node under usbdrd_dwc3_1.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi b/arch=
/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi
> index 46ef524ed368d..d06ecd6663aaa 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi

[ ... ]

> @@ -526,10 +640,36 @@ &usbdrd3_0 {

[ ... ]

> +&usbdrd_dwc3_1 {
> +	dr_mode =3D "host";
> +	status =3D "okay";
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +
> +	npu: device@1 {
> +		compatible =3D "usb2207,180a";
> +		reg =3D <1>;
> +		clocks =3D <&pmucru SCLK_WIFI_PMU>;
> +		assigned-clocks =3D <&pmucru SCLK_WIFI_PMU>;
> +		assigned-clock-rates =3D <24000000>;
> +		vdd0v8-supply =3D <&npu_vdd0v8>;
> +		vddlog-supply =3D <&npu_vddlog>;
> +		vcc1v8-supply =3D <&npu_vcc1v8>;
> +		vddcpu-supply =3D <&npu_vddcpu>;
> +		vccio-supply =3D <&npu_vccio>;
> +		vdd-supply =3D <&npu_vdd>;
> +		reset-gpios =3D <&gpio1 RK_PA0 GPIO_ACTIVE_LOW>;
> +	};
> +};

[Severity: Low]
Does usb2207,180a need a DT binding schema under
Documentation/devicetree/bindings/ before being used in a DTS file?

Documentation/devicetree/bindings/submitting-patches.rst requires compatible
strings used in a DTS to be documented first.  Because usb-device.yaml only
covers the generic compatible and reg, dtbs_check cannot validate the clock=
s,
reset-gpios, or six supplies from rockchip_rk1808_data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227065525.1579=
-1-rudi@heitbaum.com?part=3D2
