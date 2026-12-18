Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578637;
	b=wGQfBamKd4MsPr77vu5zyI/j91blAnZ6AqN7aGc4k4OwNDJnKVP7YqAOpP0Fzr5y1iuw
	 lDVAUL95WCtvYzRcpSnJxYjUg5JS7nwrNITcX1hcUht+28Qmo07/W6B6TRzJdRaUdugcQ
	 IgmjyElWKC29BXag2C4gN+muesibuCtBNvKSM24m+KUlDkQtq9Dd9YgilqGnw4qfQ8j/e
	 sIGAmCsccGfW9yhUHvwqCPXl2NGfWDbCCWmQiDqjGOoFjRsPyiV+ZN5m3mPDLQRL+0ZsU
	 QdDgkxQeHWNBsEfhEjDqITxWvw+L+AOtxuHjVbPjQEU2kZ0PBM6IALjoQIomx2T33Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=98KFQzbd2ar6rqj3s7WKw+WWbh8pn1Zcv+OeLNGOyhE=;
	b=EgsimX9o0+vT117oaQZsQ2BBvUji43axHGspHt3CMZzwfVAF6qTm6i0x1nUxrhWici16
	 Qk+qmntl2UiFoxHKw9hlI8GeohPGyn+xFU21k57H0CS9nEnCwZfsQ22RPC5rOkvPjDI9a
	 1+NbWPLNFTmP4mScxuQL24gPaBJJjKvUeTvZ/KdEf+fERvb2BNdAUu2anBGcDTbatLP3R
	 CqJHa8/JWk7Brv4hkaa6secjYym+x2uyIMX/EVK0W9SA0nCIhN10YiYCoSLTwukLAOSt4
	 yPm5Kz/uVPZNJ3NaBfPrbUpUxvWQdBkOAFphLKrgMwUitZIbdrEEq8F/nXpvbS2ZGxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IPlK/K0K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24AA8606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPlK/K0K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A503A1F000D9;
	Fri, 18 Dec 2026 07:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578636;
	bh=98KFQzbd2ar6rqj3s7WKw+WWbh8pn1Zcv+OeLNGOyhE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IPlK/K0KKXcYZNhdNFQZY5onaH5TBPcPajcDckzxbprWsZaunEmHxdi5gPqH836rw
	 PnnAG7HeL+DSR7mJo3KQELaxTI9sm7PJhQnTDh86d5MFyrESuAv7pJBE7mdoaMQQUv
	 S1T33f0C7hko1Xlf2Ti1yDGmDoNpa5A0JGe59XKA6eLxbopbGa7MvdLvR5neMsMCkm
	 ZwRK8byUTG594NeUCKsRwWZ0Wk/59yNL98LTVPnWUcDddZwhClkGHh1fwOVjDJ6MF8
	 tW6yKYsz+8Kw+qLCMY9r8X0clu7hmuaRVDpjo+JOv+d1fLAPM+kM3mZ51qO67HGXzs
	 Fky7IRFtq/aXw==
Message-ID: <sashiko-outbox-276900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC
 SSI v2.02a controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218071053.127477-2-prakriti@synopsys.com>
References: <20261218071053.127477-1-prakriti@synopsys.com>
 <20261218071053.127477-2-prakriti@synopsys.com>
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
Date: Fri, 18 Dec 2026 07:23:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: spi: snps,dwc-ssi-2.02a: generic fpga compatible
  mandated
- [Low] dt-bindings: spi: snps,dwc-ssi-2.02a: missing per-entry items in
  interrupts
- [Low] dt-bindings: spi: snps,dwc-ssi-2.02a: raw interrupt literals in
  example
--

commit 5a975c2e1fab99cfedecc3edab04bfdad556bc7a
Author: Siddhant Kumar <sidkumar@synopsys.com>

spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller

This commit adds the Device Tree binding schema for the Synopsys DesignWare
SSI Gen2 (DWC_ssi v2.02a) SPI controller and registers a MAINTAINERS entry
for it.

> diff --git a/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yam=
l b/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
> new file mode 100644
> index 0000000000000..7596bf56aba8f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
> @@ -0,0 +1,134 @@

[ ... ]

> +properties:
> +  compatible:
> +    items:
> +      - const: snps,fpga-dwc-ssi-2.02a
> +      - const: snps,dwc-ssi-2.02a

[Severity: Medium]
Should this binding mandate the generic snps,fpga-dwc-ssi-2.02a compatible
string?

Compatible strings are expected to identify a specific SoC or hardware
platform rather than a generic fpga token, and requiring it as the sole
primary compatible also prevents standalone snps,dwc-ssi-2.02a nodes from
validating even though the driver matches snps,dwc-ssi-2.02a directly.

Consider replacing snps,fpga-dwc-ssi-2.02a with a concrete platform
compatible (and updating the example), or allowing standalone
snps,dwc-ssi-2.02a if a generic IP-core binding is intended.

[ ... ]

> +  interrupts:
> +    description:
> +      Either the combined interrupt, or the four per-source interrupts
> +      (RX FIFO full, TX FIFO empty, TX FIFO almost full, write status fa=
il).
> +    minItems: 1
> +    maxItems: 4
> +
> +  interrupt-names:
> +    minItems: 1
> +    items:
> +      - enum: [combined, rxf]
> +      - const: txe
> +      - const: txaf
> +      - const: wsf

[Severity: Low]
Could interrupts use a positional items list with per-entry descriptions
matching interrupt-names instead of enumerating the four sources and their
count in free-form description text?

Per DT binding conventions, ordered multi-entry interrupts should describe
each entry in an items list (either here or in the allOf then/else branches)
rather than restating counts and listing entries in prose.

[ ... ]

> +examples:
> +  - |
> +    spi@20100000 {
> +        compatible =3D "snps,fpga-dwc-ssi-2.02a", "snps,dwc-ssi-2.02a";
> +        reg =3D <0x20100000 0x1000>, <0x60000000 0x10000000>;
> +        reg-names =3D "ssi_base", "xip_mem";
> +        clocks =3D <&ssi_clk>, <&apb_clk>;
> +        clock-names =3D "ssi", "bus";
> +        interrupts =3D <0 42 4>;

[Severity: Low]
Could the example use GIC_SPI and IRQ_TYPE_LEVEL_HIGH (by including
dt-bindings/interrupt-controller/arm-gic.h and
dt-bindings/interrupt-controller/irq.h) instead of raw numeric literals in
interrupts?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218071053.1274=
77-1-prakriti@synopsys.com?part=3D1
