Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096503;
	b=KHxdE14fKxWZvhzBQyL34yrby6QSMFbMrqGtENINTff1vpWIaIZAjATDfea0G6Vg8GKd
	 1bPL3TPwiCYRj3//QlTSjGdfsyLCPpG5NZl4zzGBzQU/Upddua2OtA1ThYbqBx7nt07mt
	 taIG2onF4YQIAprXsS5TVd2mbhhBbBIn3YfHHu1GdFE3gub1L/Vg7qq1dlbqhANywVj/a
	 Q1ZuXOXg2iez4s6tsfm5PtrtVblD5ruF7p+pkSDSPaG8MpP/lEazcvMETTvhNWZvaQQf2
	 wz/dCPlWDWBg7xrUQTL4lLFb7QqsoO7GEJbSyrndgqEqsBzQM6BU2E3f6S8QXHdWgQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096503;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CUV34UsX0Ox9+Oln+AwvZmr9T5psH4OM4WxTwtw3pMM=;
	b=oi6FcaLuiutQHUdhF4kCi0+NoHp7kRt7ycPpDSSaNFcL+6v02jkWomMvd2rcNiznXW2g
	 x1nw7DfuVuTNWsjMQu7tIKzD9UCGFWXGpEF3NNl8nKeBuiu+f+PsYPdy08NLp71trWL8D
	 F3+/IW+z+D5TVZA7XkmvAAddAhPFGxmya4VQHsqSRR3eZuMPTsPj3xemYxHEcgFSxF4TZ
	 m+LrobSG6xSGPjfdX7r5ao5BAgwrombYotYjS3cdBbfv2NSWD41qABBNR9bzuSnOXbKds
	 MOuRMQVanKpR3guS4FJlsKEGaSN8uJfKLcLxemPq1DA/yV1b8NFn18WKOqL4nfwdsrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZwP2C/wb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EA3606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 17:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwP2C/wb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 132C01F00936;
	Sat, 12 Dec 2026 17:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797096503;
	bh=CUV34UsX0Ox9+Oln+AwvZmr9T5psH4OM4WxTwtw3pMM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZwP2C/wbBNkGIT8MFLh+AMeBOyqzOcgP6/CGa4lSfdDkJoPTZDcwdYkkdajFy19KY
	 TIxlMTLYhz5EadJ61nni3QciUkhAeK27zms7Dq+Jk4AfIh3rPF10UKeodYAJGDj/Ag
	 0uNzuW5DOOkg0k1e8pwkRl/f/RGmbDWSgwBPhoDtcIK7iicmlbqWvdYwTzrELYsn5b
	 rQpdzMTrWex19WfqjEqyIdbmt/uy6midKOJoZbdG5cwMHGpYItst3kAPV50L7A1T20
	 x2KrRGLcVy3mvyILInjBozigo1QXPbcfeXDzJJyfwCpw2DgKy2dkQxjnW5PGXJvgyr
	 +6WSfpPDvVUrg==
Message-ID: <sashiko-outbox-265835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] dt-bindings: interrupt-controller: Fix apple,aic1
 schema and compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-b4-n94ap-dts-v1-5-0d0516171be4@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
 <20261212-b4-n94ap-dts-v1-5-0d0516171be4@gmail.com>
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
Date: Sat, 12 Dec 2026 17:28:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: apple,aic1: mixes binding, DTS, and driver changes
  in one patch
- [Low] dt-bindings: apple,aic1: missing SoC-specific compatible string
- [Low] irqchip/apple-aic1: duplicate IRQCHIP_DECLARE entry for
  apple,aic1
--

commit 0235141c953ccc0034dc911659bb9f050f77c386
Author: Shashwath <shashwath.manjunath@gmail.com>

> dt-bindings: interrupt-controller: Fix apple,aic1 schema and compatible
>
> Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>

[Severity: Low]
Should the DT binding, board DTS, and irqchip driver changes be split into
separate patches, or folded into the earlier commits in this series that
introduced each file?

Documentation/devicetree/bindings/submitting-patches.rst requires
Documentation/ binding changes to be submitted as a separate patch so
devicetree, ARM SoC, and irqchip maintainers can apply them independently.
The commit message also has no body describing the board DTS change or the
driver dropping "aic,1" matching.

> diff --git a/Documentation/devicetree/bindings/interrupt-controller/apple=
,aic1.yaml b/Documentation/devicetree/bindings/interrupt-controller/apple,a=
ic1.yaml
> index 12bd136f93b53..17aa2c616c6a4 100644
> --- a/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.y=
aml
> +++ b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.y=
aml

[ ... ]

>  properties:
>    compatible:
> -    oneOf:
> -      - const: aic,1
> -      - items:
> -          - const: apple,aic1
> -          - const: aic,1
> +    const: apple,aic1

[Severity: Low]
Should compatible allow a SoC-specific string ahead of the generic fallback,
such as "apple,s5l8940x-aic1" followed by "apple,aic1", with
arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts updated to match?

Restricting compatible to const: apple,aic1 across the A4 through A6X S5L
SoCs prevents distinguishing SoC-specific AIC1 quirks later without breaking
DT ABI.  Documentation/devicetree/bindings/writing-bindings.rst directs SoC
sub-blocks to use SoC-based compatibles, as in apple,aic.yaml and
apple,aic2.yaml.

[ ... ]

> diff --git a/drivers/irqchip/irq-apple-aic1.c b/drivers/irqchip/irq-apple=
-aic1.c
> index c2eba37f83394..b5e6dded77be4 100644
> --- a/drivers/irqchip/irq-apple-aic1.c
> +++ b/drivers/irqchip/irq-apple-aic1.c
> @@ -1074,5 +1074,5 @@ static int __init aic1_timer_init(void)
>  }
>  early_initcall(aic1_timer_init);
> =20
> -IRQCHIP_DECLARE(apple_aic1, "aic,1", aic1_of_init);
> +IRQCHIP_DECLARE(apple_aic1, "apple,aic1", aic1_of_init);
>  IRQCHIP_DECLARE(apple_aic1_vendor, "apple,aic1", aic1_of_init);

[Severity: Low]
Does this leave a duplicate IRQCHIP_DECLARE entry for "apple,aic1"?

Both apple_aic1 and apple_aic1_vendor now emit identical __used entries into
__irqchip_of_table for the same compatible and aic1_of_init() callback,
leaving the second entry unreachable.  The redundant apple_aic1_vendor
declaration can be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-n94ap-d=
ts-v1-0-0d0516171be4@gmail.com?part=3D5
