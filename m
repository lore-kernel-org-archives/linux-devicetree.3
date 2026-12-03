Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303604;
	b=oSri1h5Rrvs1J4iHPD/vIptrueDB5Yci9VzNlTSpq20GbZJTH4vWU+qGEKIN+kORUz1i
	 JyLU6XFOHZPMBc3C5NMSit/gES9hh1PKDDmgY4+be2gLonY8AbWE6wz/Y4Br7hjqR6rQk
	 2Oxb/6q3+sRHyQnyy1qFw8ijG+BocdWPImTCqcO7n9HDUE1610SM6vW9Fhdifd1zTOK0i
	 fEUN47zzSjLFDS8wIz13aS21NehtUsHWPLmmET1vLDbih+pkStBY3spHRUxgSIRNYLzV/
	 n3PWfEA8cckbhDmpm2AAOkNOVDf78tW0/XtqM6EIx5lw2rkL9KUrq58+XK1LUDLQalQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303604;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pepnTgWTrcSL9pGXO9t8W30bn631v1r+d5nojZLbnS4=;
	b=l/6vpu1MqUvZp/P64J6gb1F+dp3UFRGsnBTNA9mcM5O8z++fBAjcmpN7ay3CyRtL+BPw
	 CDExC6f+n6Usp96fBsYD/FJ4Lqj31lVZjYK5z5KtjoqURXCeGNvCoYwM0GxeTI3xqF9vW
	 e4q80q+hKpA9GpaB7xtWKHrH0pvZRHmcrVJSbAqB2PRNR2/5ZCLBSq1qICfPCQrybxx5R
	 Ddz/P5M+ChoBatUKQiUup+T7vJKwL8cRCFksUwQKppB8RNYOqRDv8MLHzTQci+kzKZGG2
	 P4LI0yAXFNSwtapVm0IZO6BlxWxbjWiVeuDLNQTq3Q6niMDx3AQGYumRsf3rT58wKHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Frze4XER;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64538606A336
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Frze4XER
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD0411F000C1;
	Thu,  3 Dec 2026 13:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796303604;
	bh=pepnTgWTrcSL9pGXO9t8W30bn631v1r+d5nojZLbnS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Frze4XEReE/k6IShXV8vvlbYwxKQThKHw7uLL7gqigC3qvqnmR7FIo51UpgDmCdez
	 5UFSKG90tXEV3E4nQy1xc3/Y58fIyxUcfcM+/NWyDTV8JO4GKlBfoDmf1Bo6l8b/+W
	 DjRpt06gzItN/snjTC7n6ubE8Bt1zbSomCRouoKLsx6Z8vk/rVTtfBrXi1MFxaIyYy
	 omIn2SL5qJfR0mn9cA0fNoBAFp1tSt1JAJajpPUStrmzV0ebwzzB06X8Q1jWNnPUgD
	 wlXdlQ9LzyNiwNMhRZ22et9Exkumrbzn08ZR/boLLnd0m6xSsLpE9u9l4C7mA2jOew
	 bbPEP3if9KpRQ==
Message-ID: <sashiko-outbox-247833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] riscv: dts: spacemit: k3: Add UFS support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yixun Lan" <dlan@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org>
References: <20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 13:13:23 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] riscv: dts: spacemit: k3: undocumented spacemit,k3-ufshc
  compatible
--

commit 38aaab3723e979a8de6c93b94c351be74b2f23d2
Author: Yixun Lan <dlan@kernel.org>

riscv: dts: spacemit: k3: Add UFS support

This commit adds the UFS host controller node for the SpacemiT K3 SoC and
enables it on the Pico-ITX and CoM260-IFX boards.

> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/s=
pacemit/k3.dtsi
> index e89d2cc5ca8cc..a2c1cf69eeee0 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> @@ -570,6 +570,28 @@ usb2_phy: phy@c0a20000 {
>  			status =3D "disabled";
>  		};
> =20
> +		ufshc: ufshc@c0e00000 {
> +			compatible =3D "spacemit,k3-ufshc";

[Severity: Low]
Is there a Devicetree binding schema for "spacemit,k3-ufshc" yet?

No schema under Documentation/devicetree/bindings/ defines this compatible
string, so make dtbs_check fails on the K3 DTBs and merging the node ahead
of the finalized binding risks DT ABI churn.  This should wait until the
binding is accepted and merged (or be submitted with it as a prerequisite).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-08-k3-ufs-=
add-dts-v6-1-8e0fe7290c6c@kernel.org?part=3D1
