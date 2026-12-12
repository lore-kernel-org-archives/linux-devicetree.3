Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073905;
	b=0KDODNkvG8oj321Rc/aOvcpSnfCJjt8YVh7iF9LcOkNQGm6X6kkSSgoKesbwK5JrIwzP
	 PLZuayohizryGljO+QGsvtMYLjLhOJqca/iUDZAB7MjUZHDQGGnpj41+PR9gNsEOBfTHS
	 dire34a1IR0muGYisuXn9iREtpZnX5fhpEtOF4WJTw4Wz7Nmu9djcYs6g+Pu6V0wXFZnF
	 ksCH1zn/wyuyNQ8YuMpXzYCn5tXcpGBmrGXiJ1K2TkhD8IW6AZqShTEUWGC9deYlptyAn
	 AjYzZZen66xQidQTzwnyoW40AA0Uip6m6+KsT+MzbGPi4uaZr8KQcJkZ8DCv6p9a39Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gU7ZgCrI+b5j7WBID42wmsAsxcscBtDRBPnJVDrVXak=;
	b=IdxrFXgnCEGDBqGQTn453lKGxggx1VzdvAy0SIgpUZ7rDRlqScO9Hl+9PoCegVI6BFQd
	 beDbegRuQjM0pS+DfskyT06wnPVWZSh/hfFF49XbqCZGPk++h2GnuVQIwRF32CMdNg2Z5
	 6l9dzBrE9QNA8/7XYnh8bwSVeV2SwgZksBPfbIQwBkV4DAcJBu7M7WY2uhbxPCilDdLLE
	 8phevRUqWunHCVIu2V7pZR64cIUb5BBWwP8Y9UsGwq+IoAmBiBj4rWpoMQhQ9wsZfq2ag
	 wtIPPQBtaDoGKzE22wmGM2MZ0Pw0Nt2KJbRZ9KjbjEkQzTnhkcQy7B7eEITDXTn9igg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUumHRWL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E41606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 11:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUumHRWL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4480E1F01564;
	Sat, 12 Dec 2026 11:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797073905;
	bh=gU7ZgCrI+b5j7WBID42wmsAsxcscBtDRBPnJVDrVXak=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CUumHRWLciW1GFEhW342PsI5k+W8v49DpBhnZKGkSYwgTsj33R92eGOiPChrRb55d
	 x0L5c5HN+FQCQYncWFO9BTxpejXSMHmBX+6zWPv1R0olm3NHMJaaeSeNN1F58lGrEg
	 tRr+ysTUC2AYexhogC1Qs5JhgdDwhws0/23Up4KUd5/qp/KS0vgfngnlLSoYCx9AuB
	 x55kDRzPNluHhAjZXysw2/n0lKKc5h8G5KMX4eXp9GRK+rsVUsSL/5bN7kpK90qdz/
	 aP+54Yomy0SD36tmVP4YYllghVxnAWB/HMuj5nIjf7LZUi2R0E/NiG92Uj7FAA/JDs
	 Nowa5G7c95eYg==
Message-ID: <sashiko-outbox-265468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/9] arm64: dts: apple: Correct the T8140 and T8142
 watchdog interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Murray" <ryan@aurorasilicon.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-1-54315d7a72ec@aurorasilicon.org>
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
 <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-1-54315d7a72ec@aurorasilicon.org>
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
Date: Sat, 12 Dec 2026 11:11:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: apple: suspect T8142 watchdog AIC interrupt 361
  outside NUB range
--

commit 30861a20e5d576101d454f2c66525a9d3c2c179b
Author: Ryan Murray <ryan@aurorasilicon.org>

arm64: dts: apple: Correct the T8140 and T8142 watchdog interrupts

This commit updates the AIC interrupt numbers for the watchdog nodes in
the T8140 and T8142 device trees from 507 to 481 and 361 respectively.

> diff --git a/arch/arm64/boot/dts/apple/t8142.dtsi b/arch/arm64/boot/dts/a=
pple/t8142.dtsi
> index 3befa95fb3376..a8003d144bdc1 100644
> --- a/arch/arm64/boot/dts/apple/t8142.dtsi
> +++ b/arch/arm64/boot/dts/apple/t8142.dtsi
> @@ -285,7 +285,7 @@ wdt: watchdog@3882b0000 {
>  			reg =3D <0x3 0x882b0000 0x0 0x4000>;
>  			clocks =3D <&clkref>;
>  			interrupt-parent =3D <&aic>;
> -			interrupts =3D <AIC_IRQ 507 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupts =3D <AIC_IRQ 361 IRQ_TYPE_LEVEL_HIGH>;

[Severity: Low]
Is AIC interrupt 361 the right line for the T8142 watchdog?

Across all 12 other NUB-based Apple Silicon SoCs (including T8140 here,
473..479 -> 481), wdt uses last(pinctrl_nub) + 2.  On T8142, wdt stays in
the NUB MMIO block above pinctrl_nub (IRQs 574..580), which would put it at
582, whereas 361 sits just above pinctrl_ap (347..353).

Since apple_wdt_probe() does not request this interrupt, boot testing
cannot catch a misread IRQ number, and future watchdog interrupt support
would listen on the wrong line or collide with an AP peripheral.  Could the
M5 ADT watchdog node be double-checked to confirm T8142 moved it to 361?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-patchdrop-=
arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasili=
con.org?part=3D1
