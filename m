Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042845;
	b=gST4aiR+R66CQ/kXGk/N9QF9iMqDk1Ir46X7DJ+oKChhbLTywlojDrm/uApQvoAuhxZF
	 jF6BqVVLiotVnh7+okfujy+xWQffwoOd7nYSPGlWw4f5d4aH8gn7twLRkijFPXTZRcIFG
	 6mERgdFBhfWaeDo+nkqf9UgCydGMrwqhGZbxGadzM+L2W2Y1sA/o6Ya4woLYo1nh7Yk8c
	 YMc2PRpYYgTyKVmib3IX+QPxJj6KBLXWCJNEDgdW2c8ceW/HMdwyA/lpveRSglJO8QpeE
	 6xmuy1tCtmJqy159e2vHCIo672vPzlmGTRVZU87IJrTcX8gN+j85IhKrZIUfhKupL4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8IXfI4DJSxvIB7TG7srOYOSCvYdlVoLranH/cZ/6eFc=;
	b=ELtuU8GA0yeO5yxr0VsX5As+le+zfyvalFhdtZFCc+mCQiitYfL6HiwE/hplY50jeYPj
	 Yy63LPNVl6V9OIQB8HOlXReSRE2ne8TSpqfwWWNlcvxda1GBRFfW/MvPH4qRpEJRJQZWF
	 /7ywFfMbYp2knU1BKBCA0BWvaAfEg7yPBZVK73stTHdOxwrSs4gdNpi1kSqzz7TbMHzfi
	 f7FY2XTIH0CpJFNu6GDxdq/IAKOTzLIU1T5hELhadouXdWiuRcx8WGOdpW53BP1ZzXXaK
	 jZIs75kfV0TcrGbjd7j71/cpsWWLwui7340JsPGeros5ivuMJBW4C8kye5xJLelW6KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBLMaPcN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A42606A68C
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBLMaPcN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E53BB1F000D9;
	Wed, 23 Dec 2026 16:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042845;
	bh=8IXfI4DJSxvIB7TG7srOYOSCvYdlVoLranH/cZ/6eFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VBLMaPcNox5r0Cr6gbQVJF6pCuyaqiHmXH7B/x5mpTrz1WBds9kyPigkm5L+/ePan
	 OOF1DoMiVMkrDJqiEi1Gm/K6W/40LxhGjWCETzOjACvO7Z0rU7wUUcJdpJxZzFd477
	 RzcOaEa33P0lABo2RKPXlpDbeNna6MJpmZJTlCWzOqBeaj2O75htuAAxJpX3CjRwXd
	 l+BkBU0UypVGy4aQE6SEtxZdBtinlrrJpoYOuXC78vvvr5hCyT+UklTzNPNo4FOiaB
	 O7QkJ3PxpF9hDpZ2+robE5ri0fvUq2eN6eVWUYeqVjzUtelUFRf7O+2P8BnzlkqLdI
	 XH06nqPJ3LLTQ==
Message-ID: <sashiko-outbox-286382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v27 13/15] dt-bindings: net: pcs: Document
 support for Airoha Ethernet PCS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-phylink-generic-pcs-v27-13-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-13-b8ad23a7bcc1@gmail.com>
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
Date: Wed, 23 Dec 2026 16:20:43 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] dt-bindings: net: pcs: airoha,scu targets non-syscon scuclk
  and bypasses PHY
- [Medium] dt-bindings: net: pcs: #pcs-cells =3D 1 conflicts with
  ethernet-controller.yaml
- [Medium] dt-bindings: net: pcs: pcs-pcie reg ranges overlap
  airoha,en7581-pcie-phy
- [Medium] dt-bindings: net: pcs: missing resets properties rejected by
  schema
- [Low] dt-bindings: net: pcs: unwieldy per-compatible conditionals in
  new binding
- [Low] dt-bindings: net: pcs: description lists 10BASE-R instead of
  10GBASE-R
--

commit acd3abdced69f8d79daed5410cb356e9a8b530b7
Author: Christian Marangi <ansuelsmth@gmail.com>

dt-bindings: net: pcs: Document support for Airoha Ethernet PCS

This commit adds the Device Tree binding schema for the Airoha AN7581
Ethernet PCS and SerDes blocks.

> diff --git a/Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml b/=
Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml
> new file mode 100644
> index 0000000000000..9c1d116c1b016
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml
> @@ -0,0 +1,261 @@

[ ... ]

> +description:
> +  Airoha AN7581 SoC expose multiple Physical Coding Sublayer (PCS) for
> +  the various Serdes port supporting different Media Independent Interfa=
ce
> +  (10BASE-R, USXGMII, 2500BASE-X, 1000BASE-X, SGMII).

[Severity: Low]
As reported by Benjamin Larsson on RFC v5 [1], should 10BASE-R be
10GBASE-R here and in the commit message?  The hardware and PCS driver
support PHY_INTERFACE_MODE_10GBASER.

[ ... ]

> +  airoha,scu:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: phandle to the SCU node required to configure
> +      the serdes line to the correct interface mode.

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], won't looking up airoha,scu via
syscon_regmap_lookup_by_phandle() in airoha_pcs_probe() return
-EPROBE_DEFER on every attempt?

In arch/arm64/boot/dts/airoha/en7581.dtsi, scuclk only has compatible
"airoha,en7581-scu", not "syscon", and en7581_clk_hw_init() never calls
of_syscon_register_regmap().  Updating REG_NP_SCU_SSTR and REG_NP_SCU_SSR3
through a separate regmap also bypasses priv->lock in
drivers/clk/clk-en7523.c, which already exposes SerDes mode selection via
#phy-cells =3D <1>.

Using the generic phys property instead of airoha,scu would avoid both
issues and also allow airoha,an7581-pcs-usb to reference
AIROHA_SCU_SERDES_USB1 alongside usb0_phy.

[ ... ]

> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - airoha,an7581-pcs-eth
> +              - airoha,an7581-pcs-pon

[Severity: Low]
This isn't a bug, but should this new binding be split into separate
schema files instead of combining three divergent layouts under large
per-compatible allOf conditionals?  The eth/pon, pcie, and usb variants
differ in reg/reg-names counts, #pcs-cells, phys, and airoha,scu, leaving
almost no shared constraints at the top level.

[ ... ]

> +        "#pcs-cells":
> +          const: 1

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], will dtbs_check reject Ethernet
MAC nodes that reference airoha,an7581-pcs-pcie with pcs-handle =3D <&pcs N=
>?

Documentation/devicetree/bindings/net/ethernet-controller.yaml restricts
each pcs-handle entry to items: maxItems: 1 (a bare phandle with no cell
arguments), so 2-cell references fail validation unless that schema is
updated alongside this binding.  The binding also does not document the
meaning or valid values of the specifier cell.

[ ... ]

> +additionalProperties: false

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], does omitting resets and
reset-names here prevent Device Trees from supplying the "mac" and "phy"
resets requested by airoha_pcs_probe()?

With additionalProperties: false, any DT node that provides those resets
fails dtbs_check, while a node that passes validation leaves the reset
sequence in airoha_pcs_setup_scu() as a no-op.

[ ... ]

> +    pcs@1fa04000 {
> +      compatible =3D "airoha,an7581-pcs-pcie";
> +      reg =3D <0x1fa04000 0x1000>,
> +            <0x1fa50000 0x60>,
> +            <0x1fa50a00 0x164>,
> +            <0x1fa54000 0x450>,
> +            <0x1fa55900 0x338>,
> +            <0x1fa56000 0x300>,
> +            <0x1fa05000 0x1000>,
> +            <0x1fa60000 0x60>,
> +            <0x1fa60a00 0x164>,
> +            <0x1fa64000 0x450>,
> +            <0x1fa65900 0x338>,
> +            <0x1fa66000 0x300>,
> +            <0x1fa5a000 0x1000>,
> +            <0x1fa5b000 0x1000>,
> +            <0x1fa5c000 0x1000>;

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], won't the pcs_ana, pcs_pma0,
and pcs_pma1 ranges (0x1fa5a000, 0x1fa5b000, 0x1fa5c000) fail to map with
-EBUSY when pciephy is enabled?

In arch/arm64/boot/dts/airoha/en7581.dtsi, the enabled-by-default
airoha,en7581-pcie-phy node already claims those same three regions.  Both
airoha_pcie_phy_probe() and airoha_pcs_init_named_regmap() call
devm_platform_ioremap_resource_byname(), so the second driver fails probe.

Forbidding phys on this node also prevents boards from using one PCIe
SerDes lane for PCIe and the other for Ethernet.

[1] https://lore.kernel.org/r/5f3b3b38-1b53-4b9a-9673-de4ca321b3f1@genexis.=
eu
[2] https://lore.kernel.org/r/20261121232654.1365615-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phylink-ge=
neric-pcs-v27-0-b8ad23a7bcc1@gmail.com?part=3D13
