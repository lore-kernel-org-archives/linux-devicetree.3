Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610576;
	b=dFQnSSMzDkauY7tA0T9F9U8v4AibGUEFsa4P14A2JfpLttlI3DoPpFAPjePY/jkAevez
	 yXCfXJKpSAnZWRX4wdUXxrQi+MXSJvgnpkRSE3y8iCc7oltseGichmlh0MEOpVcRCiXIF
	 sjxJYx21XxbnI3yVAdcjcMMkvn5uxHvB/kR7JB0bT+7ikd0KWpDhID6lzLdQeCIsN6qCn
	 acz6139yFIs3Cjy4s7ytgwOgY3LHbm5RYdyfbAAY5KvKjFxvUZxDC9g0T4IzbcPnwkq/r
	 wdma/C07E0Av1MBQTUgA01MVGKJwR7SwGSQnTFbaaHjPf1VEz3fx0bzXeJJdkiadhOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VltEETfGFHv7+VbpoFqIceoCx7vPXhp0qbOFYQyKZBM=;
	b=ZqjjvEGM1DbGjSPtzeZGPcuZX/stA8fhL5KDSzkpUcA3RXxtEWKzx/8xvJbKvs/EmffZ
	 x4W5O1c6wOIEcH61p3zZeZhxw7IqGa6bk6RzqcbNi/84pI1Fiq5j9s/egppFDFRKyw8A/
	 TUz6eJja1oizk6mO962iTcblgV1oZu7PbqhKGir9JgKtNMgZ6mXqKKkJnmsRXuRf43k6N
	 J54linYfkbLjdUQq48f0OFOIYccVQbA6IqL4qugxdtC9drp8tbFIfWGlnCYI6HgOiovvo
	 8mL7pnifKTKgAG/o0Y4Gwz4y5/0HIFLPSzSE3Iv1hivicvFY3JqJmtTxeU1bYW8t8MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoqCRNDT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4D5606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 02:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoqCRNDT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CDD01F00936;
	Mon,  7 Dec 2026 02:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610576;
	bh=VltEETfGFHv7+VbpoFqIceoCx7vPXhp0qbOFYQyKZBM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XoqCRNDTsNtfN+I35neR1zZadTZR1sZ3W7L5NuAp1xaB8DiPi5MlWr818lpYZlvou
	 UD0dll2+l9ninlHGNVyfyQr/DneN5rAEzce7wGDRGOmFUW0iYOiaRQfm1aTpcUYwvl
	 BJuzlFLufafKocPcElVyEWnXxJhSduzrdeQpVWay8R0zRnBfXE/RK54WGmzNBk0OID
	 SSF6bzx4IWSEqXNhZVAewAQmOo+Dqhyin34zZ4lpRhtvKHWeZN3kL+XUpUweOTp3/v
	 HjzPRCphoas7Z7sR9a8Y9CPJELFQdTXAHODqGcHZoP+RstZq1TIlvVTnwtTNGtH3aR
	 ajGwNL9BYlnVw==
Message-ID: <sashiko-outbox-253127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207021533.1117005-2-gary.yang@cixtech.com>
References: <20261207021533.1117005-1-gary.yang@cixtech.com>
 <20261207021533.1117005-2-gary.yang@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:29:35 +0000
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

commit 5f4f05b18212c507d0e26b8cf2f2fe6eab35b0f0
Author: Gary Yang <gary.yang@cixtech.com>

dt-bindings: phy: add CIX Sky1 USB/DP combo PHY

This commit adds the Device Tree binding schema for the CIX Sky1 USB/DP
combo PHY, describing its registers, APB clock, resets, S5 syscon phandle,
USB switch properties, and OF graph ports.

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
Should this binding also describe the x4 PHY reference clock?

include/dt-bindings/clock/cix,sky1.h defines four per-instance x4 PHY
reference clocks (CLK_TREE_USB3C_DRD_PHY_x4_REF and
CLK_TREE_USB3C_H0..2_PHY_x4_REF) matching the four combo PHY instances.

Restricting clocks to maxItems: 1 without clock-names under
additionalProperties: false prevents DTS nodes from describing them and
forces an ABI change later if an OS needs to control or query the clock.

Also, scmi_clk_ops_init() registers SCMI clocks without CLK_IGNORE_UNUSED,
so unless SCMI firmware forbids state control on these IDs,
clk_disable_unused() can gate off an unreferenced reference clock at boot.

Consider describing both the APB and x4 reference clocks with clock-names,
or documenting if the reference clock is firmware-owned and not
OS-controllable.

[ ... ]

> +  cix,s5-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: phandle to the S5 system controller
> +          - description: PHY instance index within the system controller

[Severity: Low]
Can the PHY instance index cell in cix,s5-syscon be constrained to 0..3?

CIX Sky1 implements four USB/DP combo PHY instances (0 through 3, matching
SKY1_USB_DP_PHY0..3_RST_N in
include/dt-bindings/reset/cix,sky1-s5-system-control.h).

Without minimum: 0 and maximum: 3 (or enum: [0, 1, 2, 3]) on the second
item, dtbs_check accepts arbitrary 32-bit values such as out-of-range
indices or register offsets instead of catching them at build time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207021533.1117=
005-1-gary.yang@cixtech.com?part=3D1
