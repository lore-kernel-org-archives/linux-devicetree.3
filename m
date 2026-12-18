Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594018;
	b=l7mv1udtVS21A2kajmgs+r3a9PLWaliYZwn3872axPT8MD9TL62xuLda1B2gFz6lfriK
	 DQlAy8zIlkXFat4QujCBNkT5zHBxZoW8XCyDQnVSlF1KEgM8ChPbMDledk6p+d7u+EfWE
	 gBzfq4j5gGW2vupuMeCCeJrcoodF2ddILtmPMBH3XLGzQFjZlx1giFlDYdt3a1CKQZwhm
	 ko8+XtXnfXh6h+kdTCRU3tHTKFEK4Az8HXACMY2RcqBo5P8cNCFDm8/2F4m+sAd4ai191
	 g6Aad4iITRdULTsCQWw4eQE9krNWZ/lqFsEOOIUIC+B20vXbcDtGR1JDoothwBrlWSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/VXnGoybCceAJ49cp8bbCvTGUj7Jz+VrULNeVjiTWZ4=;
	b=3zpZm+DZH4k7lRGUhB0V8a7LoewhFRaMKyxWgXHwhsUb5Z6fu3oTMpt0w0Q/jJ97ULYP
	 vWGcTTiZrjVKsoOKE/w2B6VYsH1x+XMNMkUBhQcAM7SmE2zTpy1HMEVj77BKyv3BiF+Kh
	 VPFGjTp+0zzFogBVHReOmaj4B9lQ8t7hUbx36t3k40KuTVrhwg3dLQw8tick7ggoTFNXA
	 9+jkSQ2oYdPTu4ulIqpXkSoD0caHH/NJZ4izOIruyKaoCrsAe5s68L+0JQzL90+7xj44a
	 f5Xj7kusvD2yNKLlx/Brm/LKhpWhOvl8ccbL/9jZFQ5MqEem3Q3/vLZMO3hq/n2YAgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOGsKkas;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D12606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOGsKkas
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7835C1F000D9;
	Fri, 18 Dec 2026 11:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594017;
	bh=/VXnGoybCceAJ49cp8bbCvTGUj7Jz+VrULNeVjiTWZ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EOGsKkasWLXrWO5spvZdnk41Gl/TNS+brPPUm96NZbtEIKJOa4bNmhZStmKYd/mnZ
	 ZbnJ3uEFMxlpXv7vZNg4iw89jjhc+FdQD2+x2wSoaME7+nC3/uykQrTuRBPQTn8/hA
	 2YYDAnAUiMhDGaTRo4f0F40LOJm9JE/G6g07C/E3ARSPu/cBBJJBiBF/C+/EFijRKv
	 gZB8fEW+rV18hFEq5wd2UZIUzG2KZiIBG1J0RzjpqmIpakYGAkyf01s4Eq9IaVj7tK
	 UYhsiVzz3JTABNMugiYPEp7pK1zgX/VNzfMT/lUqHAAaysdVppJW1A2hav+hmgemSP
	 4H3w02cJLfpmA==
Message-ID: <sashiko-outbox-277472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/5] dt-bindings: gpu: Add CIX Sky1 Mali support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunyuan Liu" <cunyuan.liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261218113245.3008548-4-cunyuan.liu@cixtech.com>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
 <20261218113245.3008548-4-cunyuan.liu@cixtech.com>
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
Date: Fri, 18 Dec 2026 11:40:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: gpu: non-canonical property order in CIX Sky1
  example
--

commit ce8e37d7f8502dce7905fb2006dfdd7860aa07c8
Author: Cunyuan Liu <cunyuan.liu@cixtech.com>

dt-bindings: gpu: Add CIX Sky1 Mali support

This commit adds the cix,sky1-mali compatible string, a resets property,
Sky1 resource constraints, and an example node to the ARM Mali Valhall CSF
binding.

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
> +        resets =3D <&s5_syscon SKY1_GPU_RESET_N>;
> +        power-domains =3D <&smc_devpd 21>;
> +    };

[Severity: Low]
Should clocks and clock-names be listed before interrupts and
interrupt-names here?  DT binding examples follow the canonical property
order (compatible, reg, clocks, clock-names, interrupts, interrupt-names,
power-domains), as in the adjacent mediatek,mt8196-mali example.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218113245.3008=
548-1-cunyuan.liu@cixtech.com?part=3D3
