Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943689;
	b=B2ElqDIJeGZVtIz3JMynQ1H7WispOIXd3M1qpEEUJiGqA7tup1D0zVwKJgEkjJgLgWTq
	 1OEAGPoc15IhPrgk2qhFXTFWjznzfWhZh/f8QZGWRNIxtucBSkY7kIMpn1G6p35CyxEgQ
	 EV7ALsYqDVPEMhKRHyqAETHn4D8xwznCgCP6RwUKfsSpqLZ2gjUfXgfwJZCUPoCbDLNSv
	 sMhmvke5uVwB0p94hwwzm5JnPKXTHttR2ab21+7FIcWsYQb4+IU8NP+ohWXIQsRlspkjZ
	 JzNsfpu3pJSl4eQj+oqe3S8VShWOBXuYKCGA4pMKPCV1SF5CFY/bTyDeZIx1Gb5URnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CbB0qbfFh2662TBgH1mPolquNvy3FeoWlK2dp0TfnNE=;
	b=jDIrA4HlNXz5AQrKxLQEFoRAynKt0dptwdTLHAo1SnmSNLgMhhppmYLtTh6Kx3E4/MXD
	 SuZ6wEeYEjc3XYiCio7411Ci7UZ31/mxdy4UN0SdDOzn08C3jgcm0OsgK4BAXLbqD6EbC
	 eaEEjpTwxfS29QE5TU9Ckps8nn4YuTEc3rzSLQ/31J+mvqYA3JG6AUO79cL2ZMbdCm573
	 hcNrMZ8Ra3ER7Bhl1qc9I7p0zmAmy2ajBOrec10tkWaMhQNojg+h7jwOZ97TXSsaaCtSm
	 PNX/msmitLGqKRlD1jOdA/42CO64YFHfPwfAz2FnDdufwgHC4DfbFt8KEdrhHkw66LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5UWnZPO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276B4606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5UWnZPO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D9811F000E7;
	Tue, 22 Dec 2026 12:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943688;
	bh=CbB0qbfFh2662TBgH1mPolquNvy3FeoWlK2dp0TfnNE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L5UWnZPOkNhmpFNbZ+mHqEuki7nPdPsq7Wwd86rl+t6dYeXJcdd9DtnyP+b3897LB
	 BDqceb2j4Z2KTFd6oM53yzIRKCKrt0jzqKHYkpkCd2ekCYkpEwTd6n115S7JP6Q3xh
	 igommaiFIcyTGSUNiLs0of9WPGZmSFTWx45o3IvqlrcpkTppqXP9DSVQCKcKNWwuvL
	 6I3/f0hkKQP0/tpy3kARX4kwiTAUm4zoypL17ELZCzNKi460fiM53b+rjQkzl7yeY7
	 /EMzE6rdOqCp6n6w7Fm7qNdKR3cwepW+ZftRTYY0VhAkRlmtb0UuZVlJEipIgymy3U
	 EboWZ0TXO+zRw==
Message-ID: <sashiko-outbox-284302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable
 the NPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222123354.89289-4-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
 <20261222123354.89289-4-midgy971@gmail.com>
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
Date: Tue, 22 Dec 2026 12:48:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: assigned-clocks runs before PD_NPU and
  vdd_npu power-on
--

commit 3ba525edce2216c65c3f879650f805b01656261b
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU

This commit enables the NPU and its IOMMU on the ROCK 3B, wires vdd_npu
as the domain-supply for pd_npu, raises vdd_npu's minimum voltage to
825 mV, and sets regulator-enable-ramp-delay to 500 us.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64=
/boot/dts/rockchip/rk3568-rock-3b.dts
> index b9f09087b1766..bb3ca4cb69db3 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts

[ ... ]

> @@ -721,6 +726,15 @@ &pwm8 {
>  	status =3D "okay";
>  };
> =20
> +&rknn_core_0 {
> +	npu-supply =3D <&vdd_npu>;
> +	status =3D "okay";
> +};

[Severity: Medium]
Does enabling rknn_core_0 run its assigned-clocks before pd_npu and
vdd_npu are powered on?

The commit message states that genpd brings vdd_npu up with pd_npu and
the PVTPLL compute clock is brought up later by assigned-clocks, but
platform_probe() runs them in the opposite order:

drivers/base/platform.c:platform_probe() {
    ...
	ret =3D of_clk_set_defaults(_dev->of_node, false);
	if (ret < 0)
		return ret;

	ret =3D dev_pm_domain_attach(_dev, PD_FLAG_ATTACH_POWER_ON |
					 PD_FLAG_DETACH_POWER_OFF);
    ...
}

Because RK3568_PD_NPU is powered off at probe (need_regulator is set)
and vdd_npu has no regulator-boot-on or regulator-always-on, both pd_npu
and vdd_npu can be off when a modular NPU driver probes rknn_core_0
after late_initcall_sync cleanup.

If RK3568 TF-A firmware accesses NPU PVTM/PVTPLL registers during
clk_set_rate() on SCMI_CLK_NPU while pd_npu and vdd_npu are unpowered,
the rate change could hang or fail silently since __set_clk_rates() only
logs an error and returns 0 without retrying after power-on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123354.8928=
9-1-midgy971@gmail.com?part=3D3
