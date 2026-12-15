Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332253;
	b=r1SyrqtYXl4amt2QUQMyCfPXipsZdLF3C2C5ysXr58grb8uagsJalke78WD/OvOVpx2N
	 WbvKexdTe+/NaThlCq1lNZGhHNvWE/RjtXyQHHoxIIYEngY6/D6U80VujaML/ssh8dRjU
	 vqYfvMjvHgJpxVNUT6KaVo7D/N/7SgYUQXDnrXrsW9B71cup3eDswpQCRGXJHOfQZRsii
	 Qi/attIB0rNDE6mbh3iLLbpqOsURSYzxklVEfCqWklf4YiHiha9/brzcxzXbBa1PtcqQV
	 Jy9g9NHcaSe4aB6cL5hysXsd40ybPhyBWtwXntbCoaJ83U7ZltMi0Co3G4K+y5FIyCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8X7Jlj9mS0kQM4YGtX3R2QQ2EikLuCnHK7UXjjwsxqk=;
	b=DmWy6ZuxduZu2TS4DYe8ea2vzelTRZTy9Z1uOCkmlw4xnnXEmDEqmL2KDgc8kSAVkLdE
	 WocMEsShk915a7HdFaAoZqcqRNcQMgUrtiq5tDPGauB+fYlfi9hH2zfLXML4Lx4tIPi2k
	 ZNKmX7WV4faIt8pBaBAmpayr/TEmlpALxmX0S33hSuHIEz/ljZpsPMpPibsSba4YdDdSO
	 J2bomN+R5pO1mK0/Wn+Ugv7Wkhw7pAFhGFgyV2SQ8WEKxWtDgOuYwMDr8eIrHZlLIvuC3
	 kogU/ynfJCCHBuZcHPe2/Av6MKTrtt9FdLd24Mv75o+HTM1/lHKAHOIdj8AWCq7KSxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RszItvxr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7F4606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RszItvxr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BF51F00936;
	Tue, 15 Dec 2026 10:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332253;
	bh=8X7Jlj9mS0kQM4YGtX3R2QQ2EikLuCnHK7UXjjwsxqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RszItvxriVDCMPEWEXZgVxEPKMRprl8xLOm8x2Q2QL8taW36bnV4vBGMASgHrKaCv
	 3w7q22ErSVfW/iQfTS+72ysAXQTG14C8PtlwypYrOxcUoIYX07ANrRPXkLidL57Mfw
	 wWDzTLS0E46504+mnOw4AGBKkYu9wFBnxgl8malgal5WI/Sa46OaO+qPWo/Q3dTIvZ
	 MJsTPfCDmV6/I70YwsTAGZtN/wxJplQ1Ifr7Iyki8e6HsrBMrk5L3Zxz4Q1nYbq4LO
	 /FJ2dOzVbMwfmFXLuGd2bsb2+f7lunPAi9+exlK88t8ZHCSYHGARF9UVpFsZ2c2Km5
	 MW74WYqpXqvVw==
Message-ID: <sashiko-outbox-270437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/15] arm64: dts: rockchip: rk3568-rock-3b: power the
 NPU power domain
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-13-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-13-midgy971@gmail.com>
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
Date: Tue, 15 Dec 2026 10:57:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: rockchip: duplicate pd_npu domain-supply contradicts
  commit msg
- [Low] arm64: dts: rockchip: nonexistent sram-supply added to RK3568
  rknn_core_0
--

commit c40e987d3ee2f855688cdd8c6451d52fb131bcd4
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk3568-rock-3b: power the NPU power domain

This commit adds sram-supply to rknn_core_0 and sets domain-supply on
power-domain@RK3568_PD_NPU in the RK3568 Rock 3B device tree.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64=
/boot/dts/rockchip/rk3568-rock-3b.dts
> index fe5350f2fc255..95715a4506237 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
> @@ -860,9 +860,16 @@ &pd_npu {
> =20
>  &rknn_core_0 {
>  	npu-supply =3D <&vdd_npu>;
> +	sram-supply =3D <&vdd_npu>;
>  	status =3D "okay";
>  };

[Severity: Low]
Does RK3568 have a separate NPU SRAM supply rail?

Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
scopes sram-supply to rockchip,rk3588-rknn-core, and drivers/accel/rocket/
does not request sram-supply.  Adding it here describes a supply rail that
does not exist on RK3568 and has no consumer in the driver.

> =20
> +&power {
> +	power-domain@RK3568_PD_NPU {
> +		domain-supply =3D <&vdd_npu>;
> +	};
> +};

[Severity: Low]
Is this &power block a duplicate of the &pd_npu override just above it?

In arch/arm64/boot/dts/rockchip/rk356x-base.dtsi, pd_npu is the label on
power-domain@RK3568_PD_NPU under power: power-controller, and &pd_npu in
this file already sets domain-supply =3D <&vdd_npu>.  As a result, this
block produces no change in the compiled DTB and contradicts the commit
message's claim that domain-supply was missing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D12
