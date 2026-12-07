Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611064;
	b=tPV1lYqo9WWeNPvAsD9ZwVWSmklyUqQ5tGjIUeFHBaC88LtnRpSTNPjMn9/jPiUGquEZ
	 5vBkNPiBFuBN6MLMwntgVnMx290upr2o8lhK7YSDNxPKmyuWgZU5v7AGfvCjUJOI/oL4F
	 ByZYsDeH9dtyOdkqYsGQEjkg950CCoBqHPO4rFuGukRWl1LnSotHr+D0U70YfTVv82sU5
	 kuF/VeQSFdPVG8CdRoC/LBbUFj38LgZ/7uP8LGRI1PohqX6SpYguj0R91oL6Yy5gfG7yg
	 SQHC4UfhRitrT5xWYc/en2THOakCEgN5QH27Yi6KWu6QEDdS0q6KfyFsP5XqelhKf2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YdbTRgC+l2eN1QsCrTNf+gGWkdBoqjqUAtw95H1znWI=;
	b=Oc9+IF1fJnArJy1o7jbuEyszmVQlZxW6nVOEPpoxhpnfYMXTHpU6AjFWzfIO8N336N6r
	 vm/C+2dYYkTc87c6pHQIT9XQT+0aJM7a0bvUjHli9mr5taOctoVsvE8c4VJpI183e86K7
	 dPVptzkQkfT17dm5J7Y1JrdiXBSolPpDQk6ShNZXDhi+j2agcNFWuVwR2WoEkc9KNudN4
	 zl32ZTvZ9wcTVcsxxZEq2jEiuxwE1C7RbygWWLVd5gDjcKOn05jXR9RjDollvSSmQEOoj
	 1ofeCj+m3xRRNZ4+t3SwNs7EDORXPeJPrGrBLCgvVY+uYmYJbnr3v/KpQXroQjhLyRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBnegLpS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773CE606A324
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 02:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBnegLpS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35D81F00936;
	Mon,  7 Dec 2026 02:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796611064;
	bh=YdbTRgC+l2eN1QsCrTNf+gGWkdBoqjqUAtw95H1znWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NBnegLpSkHmy2RUdsV2MLyb2o/MgI5mRGEjMg9/fIEAbpODhgAV3NKy1RgaGQtC0M
	 /YBP6r8Cg6eht8t++CeViIevaYkU2Bq9qnOA2ZosNCYGhNl14fyTxvMXCQFszKK5tP
	 zAAJvr4AZ0QWIfgsNPJ1gdt95e98m4luByp/MFYrAt9AMc5HK9aOiEvsqqbqinTYTS
	 P4p0y1q1D9uARf2qppW1ru1+ub/syQTx+nNYUZ8z/bxuUm26TdvIYFkFe0e5Aa9LGs
	 S9pYA1GnPF1PugvWyMYsVXM2Rk+Ho7RjboPxlHve3O9MBI7ky06XSd1pY99/2DqsTg
	 4ZpFAQvB5jSHg==
Message-ID: <sashiko-outbox-253131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v10 1/2] dt-bindings: phy: add CIX Sky1 USB/DP
 combo PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207022411.1118675-2-gary.yang@cixtech.com>
References: <20261207022411.1118675-1-gary.yang@cixtech.com>
 <20261207022411.1118675-2-gary.yang@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:37:42 +0000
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
- [Medium] dt-bindings: phy: cix,sky1-usbdp-phy omits x4 PHY reference
  clock
- [Low] dt-bindings: phy: cix,sky1-usbdp-phy: unconstrained
  cix,s5-syscon PHY index
--

commit 02768161edcb819b8c0b3dad77c43eb3d7227797
Author: Gary Yang <gary.yang@cixtech.com>

dt-bindings: phy: add CIX Sky1 USB/DP combo PHY

This commit adds the devicetree binding schema for the CIX Sky1 USB/DP
combo PHY, describing its clocks, resets, S5 syscon reference, and Type-C
switch graph ports.

> diff --git a/Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yam=
l b/Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
> new file mode 100644
> index 0000000000000..20027e923b4e1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml

[ ... ]

> +  clocks:
> +    maxItems: 1
> +    description: PHY APB clock.

[Severity: Medium]
Should clocks also describe the per-instance x4 PHY reference clocks
(CLK_TREE_USB3C_DRD_PHY_x4_REF and CLK_TREE_USB3C_H0..H2_PHY_x4_REF in
include/dt-bindings/clock/cix,sky1.h) along with clock-names?

Capping clocks at maxItems: 1 under additionalProperties: false prevents
DTS nodes from listing the reference clock, creating an ABI gap if a
driver later needs it.

Also, scmi_clk_ops_init() registers SCMI clocks without
CLK_IGNORE_UNUSED.  Unless firmware forbids OS state control on these
clocks, clk_disable_unused() can gate off an unreferenced PHY reference
clock and break USB3 and DisplayPort operation.

If the reference clock is not OS-controllable, documenting that here
would explain the omission.

[ ... ]

> +  cix,s5-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: phandle to the S5 system controller
> +          - description: PHY instance index within the system controller

[Severity: Low]
Should the second item of cix,s5-syscon constrain the PHY instance index
to 0..3 (with minimum: 0 and maximum: 3, or enum)?

Sky1 has four USB/DP combo PHY instances (SKY1_USB_DP_PHY0..3_RST_N in
include/dt-bindings/reset/cix,sky1-s5-system-control.h).  Without a
constraint, dtbs_check accepts out-of-range values and leaves the valid
range undocumented until probe fails at runtime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207022411.1118=
675-1-gary.yang@cixtech.com?part=3D1
