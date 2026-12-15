Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331871;
	b=GY3b2LJ4hXzA+FV0k/7l0PTAc/Az8leZCuegq9Uxq4SdwXIsnZ4CF9EGsbdS4encwsZp
	 8uvUhHTGgnSEjskUUarpq9bLZr+01oOHAFs8Xispg4Tx6BgquW6LAyHWTaH7gWkYsKvDh
	 9sjt5VC9w8ryx/3w7SyTtSiSCK2YqwwZUUl0l8Ow/UEEyzEEbPWgXMU0NlKBnDzQRvZAI
	 GmxiBSLrk/mpoZJUcY5qmcLfdSn7qWiH6nBAuKuESEXUU9URtxHsWuTVq8YwvP38cYsod
	 zl5+b04ZpAU6lfPLmaAhI7ViT31PtZPeRkSOk+RnLQx/3cI7at1Kll+c66xuqwmor8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JFh6sBTbY8/KX+KgW3Foy2E3c5wQwDv+oImDWKERXO0=;
	b=AjDJMQr8KlHkUeay0n07gqHBoXzCLldrsAFyi7FBJNjLgLlVZXypXIpMu+7BHfVySl7M
	 HyRJHndn7OXCEGj8b7spi1Enn+gAXLUwxfU93UplnanwUcs5g0FakK4LTciTLAMkvXLnk
	 Tzy0iLHvWewtAQihIpCdxYpsNFOQlLflz3W/UI7CsgUFvQHhJDptb1NFYId4xYsSvE50P
	 nmLJ1diy2iAtBuLv20eIU/BQSgmJgP57n6XGnMIGryxOrwexR4ObFohMuB4OmNudl/jFU
	 plFYX0mUuOVi4Vib/TPLnGl+ShNhcLmNO7wBLaMe7Uo+IM9RCwZwSetAE7LhgHVf7Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaPyyJTw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA79606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaPyyJTw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 717451F00936;
	Tue, 15 Dec 2026 10:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331870;
	bh=JFh6sBTbY8/KX+KgW3Foy2E3c5wQwDv+oImDWKERXO0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TaPyyJTwoSruamDEpA+amDj2jgkq8YTZ+dg3DBwVp8EmT05wtx3AgGhL18b95KthI
	 5H4LlbVohoVqUMXbCVOLiyvesKp5xnWrQS34gLwXeRarfV4TLMO+hQa4Mp8k+LZTnF
	 YgNR2TDnHu602eTkbJng9OEaQei13Kr5lKIn1GF0GGuvvvkwKFQqiiip1Dj+iwzf6/
	 ZhAEKZjuwDwH1RuzNq374nWayKuyTur6BNUtQbvN4O748XO0I6sVWzzTKZnfHEXTVn
	 VCny6Xs5p+uylVftN0DVYJH4yh96K89zpbxnQN+o2HtDjjZKiA+c9UPwzE6WYa9lwq
	 cA+3lK83aDpMA==
Message-ID: <sashiko-outbox-270425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/15] dt-bindings: npu: rockchip,rk3588-rknn-core: Add
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-7-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-7-midgy971@gmail.com>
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
Date: Tue, 15 Dec 2026 10:51:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: npu: required rockchip,pmu duplicates genpd and
  is unused
- [Low] dt-bindings: npu: allOf does not disallow SoC-specific
  properties
- [Low] dt-bindings: npu: commit subject line is split across a blank
  line
- [Low] dt-bindings: npu: rockchip,pmu placed ahead of standard
  properties
--

commit b24cfebb8353d7b83947a95f6f801dc8c96e3d60
Author: Midgy BALON <midgy971@gmail.com>

dt-bindings: npu: rockchip,rk3588-rknn-core: Add

This patch adds the rockchip,rk3568-rknn-core compatible to the Rockchip
NPU binding, introduces a rockchip,pmu property required for RK3568, and
restricts the sram-supply requirement to RK3588.

> dt-bindings: npu: rockchip,rk3588-rknn-core: Add
>
>  RK3568

[Severity: Low]
The subject line is split across a blank line, which truncates the git
oneline summary at "Add" and leaves "RK3568" indented in the commit body.
Rejoining it onto one line would fix the header.

> diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-c=
ore.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.=
yaml
> index caca2a4903cd1..fac807db6526d 100644
> --- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
> +++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml

[ ... ]

> @@ -50,6 +51,13 @@ properties:
> =20
>    npu-supply: true
> =20
> +  rockchip,pmu:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Phandle to the PMU syscon.  On RK3568 the NPU's NOC bus-idle and
> +      power gating are controlled through the PMU; this points to that
> +      syscon so those registers can be reached.

[Severity: Medium]
Should rockchip,pmu be part of this binding at all?

In drivers/pmdomain/rockchip/pm-domains.c, rk3568_pm_domains[RK3568_PD_NPU]
already handles PMU power gating and NoC bus-idle handshaking, and this
binding already requires power-domains.  In drivers/accel/rocket/,
rk3568_noc_init() relies on genpd for this and nothing reads rockchip,pmu.

Requiring it locks an unused syscon phandle into the RK3568 DT ABI and
duplicates power-domains.  Dropping rockchip,pmu from the binding and
commit message would avoid that.

> +
>    power-domains:
>      maxItems: 1

[Severity: Low]
If rockchip,pmu is kept, should it be placed after the standard properties
rather than ahead of power-domains, resets, reset-names, and sram-supply?
DT bindings place vendor-prefixed properties after standard ones.

> @@ -75,7 +83,24 @@ required:
>    - resets
>    - reset-names
>    - npu-supply
> -  - sram-supply
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: rockchip,rk3588-rknn-core
> +    then:
> +      required:
> +        - sram-supply
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: rockchip,rk3568-rknn-core
> +    then:
> +      required:
> +        - rockchip,pmu

[Severity: Low]
Should the allOf branches disallow properties that do not exist on each
SoC?

Because sram-supply and rockchip,pmu are listed under top-level properties,
additionalProperties: false still accepts sram-supply on RK3568 and
rockchip,pmu on RK3588.  Setting inapplicable properties to false in the
corresponding branch lets dtbs_check reject invalid nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D6
