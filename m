Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798381969;
	b=g8+BYECsyqaPAwW7oGtlovTPYp4JcRC9ogvFogD7Hhsvizr+ko+adX30Jfsw29UyVlCg
	 1bJmWTMLavIFc5+5elj2x/7zEXPqreykhOFe7BBspgIvgnq/+WtuUsNISzVOCd06c5KbN
	 h6GMouVNvasmwfaauVSwAeOkaIOtoXfwpllzcnqzuP1BLMRFg0sZZjmNxHmdtXQvMljUA
	 LqhJPTm9wlb/5Q4AQXMubLnnse3/fPMTDPYrfjo3qDfadQkBEjUhZNLr/XPDvRhG7M8rP
	 AUDsvZ4bQu6YrIppYD0SSdyJcaeYiJ7TEM90Ybl7frDi4ysgeiNDGRNE4Q455VmKdOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798381969;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p3IUZ7DhybPJUjuXXAnclQscqlK1BeCWMrSW64noP2Q=;
	b=1sDjaozguwVbadffatW7Iyb6z0t4Z0y8CcYqjfKZiQZjf35YjWds4HHtvU/02ZUdJ1/A
	 Ax7tOcUdg5jv6LkbrznDF/LHL5Npwgvvn71tgmOGkUSrwHcY7BgnkPe3/9aXsEmcPDt9T
	 U/TZk3ZsL1/I12zkxSTXiO3/8N4YgFD41BNwk2e6sqq0S85VKwDuOlL3uaMGvRgQ2e0vm
	 dC4TRSceRMTsNZynsSgyUcWNLK9dhz/zwLRFceajNhRGcIhUPcsIkX8giMJNPmvBDww8j
	 kjkawostSNyyN2H8Qijjx9p5z9A02g39Xx1Nk5kjGmnA9QqSXdXKT+XzSeGPMMAYQAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKLetvUl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A4E606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKLetvUl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAC641F000D9;
	Sun, 27 Dec 2026 14:32:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798381969;
	bh=p3IUZ7DhybPJUjuXXAnclQscqlK1BeCWMrSW64noP2Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bKLetvUl8ITYHTlPzABrCoX3yEqiTqNEMQ8rROYoCMpEK5w0Iu4Au/Ajh4wr4SRXq
	 kCSUSCV0dWyOXMYzKehIPyGaKwE0jPnlm11YSurkjIHk5qSU0w20t0lHJQDJybLVct
	 1OE/Y75P59JJ8lWiMgqRZeuJpTaQFXhnnQyQm5Sa7X0W7VbIHXnljCYmEM9D2kmbBT
	 UVMLy/JHqyaMgqkLZplQHM1/2DQ1DscDjppyv5A3Y5AY+DVczDZ992dvFeBGIuVmuO
	 RkreinCEp1ch8jnEHnFgQ+XzB+fjiovexSN4iQXkWym7EKnFITXkWF2AKMlXKYXLq+
	 AC+CunLsuX4xg==
Message-ID: <sashiko-outbox-289603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback
 compatible for brcm,bcm2712
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <ukleinek@debian.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227142537.2488276-2-ukleinek@debian.org>
References: <20261227142537.2488276-2-ukleinek@debian.org>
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
Date: Sun, 27 Dec 2026 14:32:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: binding schema and DTS changes combined in one
  commit
- [Low] dt-bindings: missing Fixes trailer for commit 38967fcac1e3
--

commit 13fd504e3cfc50221965a2f879895aa3bd53c1e1
Author: Uwe Kleine-K=C3=B6nig <ukleinek@debian.org>

> arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback compatible for brcm=
,bcm2712
>
> Without brcm,bcm2712 the bootrom loader on my rpi5 logs
>
>         ...
>          88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
>          88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm=
,bcm2712
>          88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
>          88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string=
 brcm,bcm2712
>          88.87
>          88.88 The installed operating system (OS) does not indicate supp=
ort for Raspberry Pi 5
>          88.95 Update the OS or set os_check=3D0 in config.txt to skip th=
is check.
>
> and then fails to boot. While some people report that os_check=3D0 makes
> the machine boot, it doesn't for me. Instead of reverting the commit
> that switched from brcm,bcm2712 to brcm,bcm2712-d0 add the former as
> fallback.
>
> Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compat=
ible")
> Closes: https://lore.kernel.org/all/ay5oircIf0RCLGqV@monoceros
> Cc: stable@vger.kernel.org
> Signed-off-by: Uwe Kleine-K=C3=B6nig <ukleinek@debian.org>

[Severity: Low]
The existing Fixes: tag covers the DTS change, while the BCM2712-d0 entry in
Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml was introduced
separately.  Should the binding fix also include:

  Fixes: 38967fcac1e3 ("dt-bindings: arm: bcm2835: Add 2712-d0 Stepping")

> diff --git a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml b/Doc=
umentation/devicetree/bindings/arm/bcm/bcm2835.yaml
> index 7ad6583f7fae0..a0f61ede0065b 100644
> --- a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
> +++ b/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
> @@ -34,6 +34,7 @@ properties:
>            - enum:
>                - raspberrypi,5-model-b-d0
>            - const: brcm,bcm2712-d0
> +          - const: brcm,bcm2712
> =20
>        - description: BCM2835 based Boards
>          items:
> diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts b/arch/ar=
m64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
> index ae4b7c587dbc5..b8ebf75a4bd4b 100644
> --- a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
> +++ b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
> @@ -4,7 +4,7 @@
>  #include "bcm2712-rpi-5-b.dts"
> =20
>  / {
> -	compatible =3D "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0";
> +	compatible =3D "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0", "brcm,bcm=
2712";
>  	model =3D "Raspberry Pi 5 d0 Stepping";
>  };
> =20

[Severity: Low]
Should the Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml update be
split into a separate preceding patch with a "dt-bindings: arm: bcm2835:"
subject prefix?

Documentation/devicetree/bindings/submitting-patches.rst requires binding
schema changes to be submitted separately from DTS changes and ordered
before them, as was done in 38967fcac1e3 ("dt-bindings: arm: bcm2835: Add
2712-d0 Stepping") and ef76568f5191 ("arm64: dts: broadcom:
bcm2712-d-rpi-5-b: add compatible").  Splitting this into a two-patch
series (both carrying Cc: stable@vger.kernel.org) keeps them together while
letting each patch carry its own Fixes: tag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227142537.2488=
276-2-ukleinek@debian.org?part=3D1
