Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424752;
	b=jhJQC0d46xSJ0CDp7gBSmD65qzQyr8JV1kA6+t9W9MjDy273ZRPN5yS69Ly2+G/8ewrH
	 xEd0EuQdVEUY0mHxjmSzPxkm6XvYNvfszKS1Wo4SVW/5zcgC3C+25rDM9hlrXUw/V3yrI
	 Slm8yWWbPObXSfMu3eihyPzGm2oUlXksHzhKo+JERiIcbjPUFn7dTv5lQCOkQICi6Adtm
	 tRZPHOcOh/TiHaHh+ranMKuhpQ9NfmT90ShPHmvQq4dnRrZ2OccMBW8+VMJsIWICSnyBx
	 iMqD5utat0ChD6bO4Y3406jrgwGHgCasLpeEH54Z1PAId5i+zlt0cxxDhyr0yX/8vtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FLnasf2F6gxhfJlJwNZbnhZ00zqqysWU9ZGEy0ITMYk=;
	b=w7lXx3pTlO+31bNIpNlG+SQDBMK+3HjuvT+sM7o83WcvvD3bYcOeHyDdIT0XK6rdhN+a
	 0NnbM4dLLOAAaLDUwbBOJ15OSL3fsmrWc4T6kEA7xPNvlxu/BXwj03foWcwBeVBO/K00m
	 zhktB0FS6v1SlUUR2W7S6XyAYCrTyACXbHqKpVnUGOekcczc1/Ml/ixXs6GnoW/fnvk7e
	 lB+3Q6MTqw2zqtCO90Zfa8pY68BVgvujMnL3InKuTsV6Pjjrzw+CpExJtsFMvAhGlRCQE
	 l2LSfW8QNPloWZLtnaqaxdjVQVZU2F4hDdJO4suiX+DtymjvBdoXBbRcqsqiHOry7Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNGwwT+G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD10606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNGwwT+G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6C51F00936;
	Wed, 16 Dec 2026 12:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424752;
	bh=FLnasf2F6gxhfJlJwNZbnhZ00zqqysWU9ZGEy0ITMYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kNGwwT+GkqEISsLHzDVKGMsE1GmiST5N48NcFvBYzW9/X+cruOow4EKEMBc1bSDuN
	 crX3FBgJ7GmhSfnB85BGkuafRxT+vm0MNx7Fdn1UV7qdB6p6QGmb9E1KkHNysMEKmt
	 certCO+x3+kXGZBINsmcq/UGM39XTlnPlKL3qyKh0taLkIqqgTqDXcTdkRICkP8nZT
	 bgiY0Lhjsg1/K1E1Rmddlb1B9mK286Ho+LmzmHAouwnqU25R3U2XIBT8BX+SVxKKhF
	 iDIhOIMSo8pb5ewI2/GFNp5BtyT1jT4E8gNR74TxZnA6tGVSnzOHHbBXX1vpvRFKVl
	 jXv7Zdybt9p0w==
Message-ID: <sashiko-outbox-273024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] dt-bindings: gpu: Add CIX Sky1 Mali support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunyuan Liu" <cunyuan.liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261216123226.1848422-4-cunyuan.liu@cixtech.com>
References: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
 <20261216123226.1848422-4-cunyuan.liu@cixtech.com>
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
Date: Wed, 16 Dec 2026 12:39:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: gpu: non-canonical property order in CIX Sky1
  example
--

commit db0d6d4677d32e8f078fb33d5398b34d7929db28
Author: Cunyuan Liu <cunyuan.liu@cixtech.com>

dt-bindings: gpu: Add CIX Sky1 Mali support

This commit adds the cix,sky1-mali compatible string, resets property,
per-compatible resource constraints, and an example node to the ARM Mali
Valhall CSF binding.

> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.y=
aml b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> index 8eccd4338a2b2..a93acc6d91ec8 100644
> --- a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml

[ ... ]

> @@ -196,4 +228,23 @@ examples:
>          power-domains =3D <&gpufreq>;
>      };
>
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
> +        resets =3D <&s5_syscon SKY1_GPU_RESET_N>;
> +        power-domains =3D <&smc_devpd 21>;
> +    };

[Severity: Low]
Should clocks and clock-names be listed before interrupts and
interrupt-names in this example?  DT binding conventions put clocks ahead
of interrupts (compatible, reg, clocks, clock-names, interrupts,
interrupt-names, power-domains), as in the mediatek,mt8196-mali example
above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216123226.1848=
422-1-cunyuan.liu@cixtech.com?part=3D3
