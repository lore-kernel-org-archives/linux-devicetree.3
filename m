Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406677;
	b=HDuCM7v5HU5wHy8GUg0bh2INuE5qJ4Ym97qYVLMqylAuuyF0ojX32XAtMSxY3fwoK7dY
	 2m4YneHkGMlVdkU/JQGHe6jYfOsrqEfuQ9gmgzh5ilQXIV2qx9hn2Bw2PpaqLhqCsd2lZ
	 YD7OtHOL09y1VtLlIKYWrBszaDClyW+pZuYrC5aR0BMmG+HgLJUJ1BT5Md+qAnWldrArT
	 tbveYnOo/8HEVRpMEN2hpcu43G1JqOFjhcSjjrfz1PLZS2+h1liFIdS3rFuhYByurLp3q
	 MSyPOytomOVeU4DWSs1ONOKQO8cM4WFbp5J52lCKr4YoZd/k1Fz3zo6pcLZfya4TstA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UpSWpDF7NuWguhBdsp/6IKEtR4jeTr5hN1jg0vSexk4=;
	b=Rr0thkPy9HLV2yOSLavFFClkdxm9AysjdLFS03qujqT1886dZsmb0VTrFb3ICRkPwReL
	 AV+Spl2ZmEv/eYzguMQsAQlajoqNEY+1dT3nzE7ldf+io6LlOVZwdnKgfiKkyTioTIgDf
	 GFDwjy3x32me+bflUJK7CeTJDnDF1INC2Odmxe8FG02G30FyRZGGtSEx9p5iHu6IENmR6
	 QIucWoFPNlwepRm2hSAHyrbjVkAZSO6Ab6BJDZKkaBa+tbnPVEw6IVcuj1qqQR79tO+M7
	 ++hJS19Pc+2TTZ1j5krVV2lFMmwnIHa6hbHnITQhCSHXdXzLroM9HJSfDErCRhjLNtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmv2qGO7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DC5606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 17:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmv2qGO7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEB811F0093B;
	Fri,  4 Dec 2026 17:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796406676;
	bh=UpSWpDF7NuWguhBdsp/6IKEtR4jeTr5hN1jg0vSexk4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bmv2qGO7bjGv9ohdJWT93VMgr3DXY0UabY62Rc0P4IclyxLZ0m9pA87ntqZNfqBIf
	 hNvM5sm9iYLdab50hRBXMiXk5CrKLAqihZVAcYPnF56mshCyUjheNcxXDNwLtCYRaa
	 qlrflLTEwSJ9xAUcVDgN4f4YRjMqzUYTU/TQJaXmNMuv/yxU2nxRP73w3T0Y8bY5zA
	 sB5MAif9VhtFX541WAgK2sqEGULhgGL8B8ozKNwbM/+YQoC5zXoK/q5aiCAxGobdaC
	 YMMM/MvXL8AsQH3y4qVE3FKnQkQlZyq/Oew+Fu583fryp/5OhGRXVFPJc1c0T0UMx9
	 RErc6EuqAtB7A==
Message-ID: <sashiko-outbox-250348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/5] arm64: dts: st: add bootph properties for
 STM32MP23 boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-upstream_uboot_properties-v8-4-d6d1e68661cc@foss.st.com>
References: <20261204-upstream_uboot_properties-v8-0-d6d1e68661cc@foss.st.com>
 <20261204-upstream_uboot_properties-v8-4-d6d1e68661cc@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 17:51:16 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: st: missing bootph-all on pinctrl_z parent of
  gpioz
- [Low] arm64: dts: st: bootph-all splits imx335-en-hog comment in gpiob
--

commit 53e453cf9b482d50c95a6b9a7f9939a7fe0e9f21
Author: Patrice Chotard <patrice.chotard@foss.st.com>

arm64: dts: st: add bootph properties for STM32MP23 boards

This commit adds bootph-all properties to nodes in stm32mp235f-dk.dts
that are needed during early boot stages, mirroring the U-Boot overlays.

> diff --git a/arch/arm64/boot/dts/st/stm32mp235f-dk.dts b/arch/arm64/boot/=
dts/st/stm32mp235f-dk.dts
> index 1f9dfa390f19c..cc575246b88b7 100644
> --- a/arch/arm64/boot/dts/st/stm32mp235f-dk.dts
> +++ b/arch/arm64/boot/dts/st/stm32mp235f-dk.dts

[ ... ]

>  &gpiob {
>  	/* Enable the IMX335 power line */
> +	bootph-all;
>  	imx335-en-hog {
>  		gpio-hog;
>  		gpios =3D <11 GPIO_ACTIVE_HIGH>;

[Severity: Low]
This isn't a bug, but placing bootph-all; here splits the comment from
the imx335-en-hog node it describes.  Moving bootph-all; above the
comment keeps the comment attached to imx335-en-hog.

[ ... ]

> +&gpioz {
> +	bootph-all;
> +};

[Severity: Medium]
Does gpioz also need bootph-all on its parent controller pinctrl_z?

In stm32mp231.dtsi, gpioz is a child of pinctrl_z rather than pinctrl
and has no compatible property of its own.  In stm32mp25xxak-pinctrl.dtsi,
gpioz also references pinctrl_z via gpio-ranges.

This patch marks pinctrl with bootph-all but omits pinctrl_z, so
pre-relocation boot stages will not bind pinctrl_z, leaving gpioz
unbound and making bootph-all on gpioz ineffective.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-upstream_u=
boot_properties-v8-0-d6d1e68661cc@foss.st.com?part=3D4
