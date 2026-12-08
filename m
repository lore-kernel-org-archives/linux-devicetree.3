Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724536;
	b=rOBfc0BEjf08E8olvfvR2IA07KC8WO2Qfz29eayelZZ38efaI5oJ2uI55czEvS4ck0WK
	 WUTaS+adIsVt3MECeGRtUEIWdmtEmloX1aUnjE56RaqJe/wC+3dResQHFJUqXkUCN5ZsI
	 w3KyLWyZlJ+5Wtu5vf1Q7RfaGRlAh4Up4BTvcc+TKVuE0QZ7lwXT6gEujO0ta81HNBnzB
	 xgw8UsMGTufQCYA/gJGnnF+DCnjuXA2e/IaeZy2DkUZ2ve65iuNne7RaKKWuiM99Inh9h
	 G9B6l7B/lo4S5TcamJYIuO+UX3a/fAG1u4HxOqIKVC/YHO6JePWx1JtWhSK84tuSOug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724536;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d/pOW7knZAOz82mpnpWiE25PgL80UyUazJG8l4aiwlc=;
	b=SoGQOZYZkowVQ0ZP/G+dFPPmN4TvKhyvKDRr5jC0MJ02A8zPYoUqrCLUy7nj0vIH/hHQ
	 691dCEI2bbV586vM2HDFP9LoL8aV+qTPB19d9laaqh/xq85ON11dAgfgNzhbIV3kpvNTu
	 /eUV8NaV88DW5qb3GFopB8/gVhNT5OmGBnUHTPLHWvsgXVxZjIGaHFL/sPuxnFMmYk6oB
	 E26PYeG/AuZQYaIPiqtYBFIH6OBXI0XpzzvQSAfNvuhKhjR6gfm2GCv1fldzpKuC0kFHR
	 dcxz/LkYr0Md7OYJ+LQ71ntuXmQo1HxXFJ/EaFcqqor/b/ZEfpCfIln3m8My8U2qVNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0TDf8MU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2D7606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0TDf8MU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960251F00936;
	Tue,  8 Dec 2026 10:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724535;
	bh=d/pOW7knZAOz82mpnpWiE25PgL80UyUazJG8l4aiwlc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B0TDf8MU1AN3eYQiSR2sAL4j9smupBBrbLMFieUvcaCw9X3eZ21gG8aAtJOXkdCld
	 bmGw2xY2awLlfqoXJ8aHHIB86DVtroiyRZmkHpAcSYMHPNpzc0I7vquSCAPUHhFngA
	 B0fz//MEcsnPqqh4lIXff6EBrxugBU8N31SiIMYl4W8utDRcyEP6QVbnye6+tdju3n
	 V+Q3tgqRes2QyGHjdUCN8N64xQBvVcU9g9/BGogUUy0imoQhGgVK3gUZm+mdSLP+WR
	 ex3ecQNUUTET0RPyj4r7mzGRioiytgYDGZKJ7qkCDouEu6DRn8pOQQf5t5FAPkaf7k
	 mUsAszSjd1oxw==
Message-ID: <sashiko-outbox-256140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/6] dt-bindings: gpu: Add CIX Sky1 Mali support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunyuan Liu" <cunyuan.liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261208095858.1370000-2-cunyuan.liu@cixtech.com>
References: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
 <20261208095858.1370000-2-cunyuan.liu@cixtech.com>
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
Date: Tue, 08 Dec 2026 10:08:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: gpu: non-canonical property order in CIX Sky1
  example
--

commit af3fcd2d374ae28c9076fe2c12ea747e7117517d
Author: Cunyuan Liu <cunyuan.liu@cixtech.com>

dt-bindings: gpu: Add CIX Sky1 Mali support

This commit adds the CIX Sky1 Mali CSF GPU compatible, resource
constraints, and example node to the Arm Mali Valhall CSF DT binding.

> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.y=
aml b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> index 8eccd4338a2b2..a93acc6d91ec8 100644
> --- a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml

[ ... ]

> @@ -196,4 +228,23 @@ examples:
>          power-domains =3D <&gpufreq>;
>      };
> =20
> +  - |
> +    #include <dt-bindings/clock/cix,sky1.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cix,sky1-s5-system-control.h>
> +
> +    gpu@15010000 {
> +        compatible =3D "cix,sky1-mali", "arm,mali-valhall-csf";
> +        reg =3D <0x15010000 0x480000>;
> +        interrupts =3D <GIC_SPI 237 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 238 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 239 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names =3D "job", "mmu", "gpu";
> +        clocks =3D <&scmi_clk CLK_TREE_GPU_CLK_CORE>,
> +                 <&scmi_clk CLK_TREE_GPU_CLK_STACKS>;
> +        clock-names =3D "core", "stacks";

[Severity: Low]
Should clocks and clock-names be placed before interrupts and
interrupt-names here?  Canonical DT binding property order puts clocks
before interrupts, matching the preceding mediatek,mt8196-mali example.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208094420.1363=
742-1-cunyuan.liu@cixtech.com?part=3D4
