Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827085;
	b=1XMvx7wY5p34Cb7uN1xTVeW7dckFiIBmN5FU3ngMotBZUv2mI6yaiLN+P8+l6dOXvAVA
	 mjJCinl+luQDATGfmF0qrYd4nnqoA/UzgEgMOzw4NiNGntVif36kMaK0eIpeqRuGLoAIr
	 QEJlnTu9NSoGIWARfASIw6Ro236DHrQV4YJdTk1ny1jNnOB2Zd/sFP6z/CrhroBv78CMR
	 /ubLD2PKJlsBAgORNgUVcdS17r5h/5cdKllreY9J122w28BfeEolH7rhEsMhoIg6Y5bx2
	 y9fLrvQr46Uu0eVG2a3qpX5nlkKnQZR869vIPHznU1odoEVx0nRsms3twWIheCJ0xZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pxf9DoQjHnuPRxJ1MShOoSC29UJqfZrG9JOagQ74+LA=;
	b=afjNFqb+jVIp+m5YcMBefSm4Zf2Kt6f0NehNvGl8HeKs+L0+IGoCBJAGEx4pUWe9goJb
	 TXR1PN1/Jypz7tnxHF/+uqVrZJhR+FmyulUdd9vLvhfskHDXjPznr5HxNIKhy/7FSz8Ze
	 H8pX51c9gWQUZf8IMrRocSZox2fuEHNIzo9YEEcNDHxwON67FGCgp/UragRNhwGT6iZgH
	 UZl1o+P2X3/a0wtqn/PbcLd04hvD6jpUetTbraysgrtdS9WEb106iKmFaRfaHssQbjlM2
	 PHY18RwGnnZKz/+hwL4rClr06F7X20R9L7edIJOqDstmZuRE/wlKHwO808gg4SpJifg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwYtT6E8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ABC606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwYtT6E8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D828E1F00936;
	Wed,  9 Dec 2026 14:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827085;
	bh=pxf9DoQjHnuPRxJ1MShOoSC29UJqfZrG9JOagQ74+LA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WwYtT6E8U0XIatsSoaFgpJ06zcvnF5X+pXgzT4EZFkC+I12qrHg/Q/+8VN87gh92E
	 GpMzwj8rQ/NaCY295lCfGCSDbhF4eab3JO6M3ufphvT3HCqGjx/haxuub/6BrXLy3O
	 gYs7JKqcjeuhBDcmmZXpYthg+LIyH/w5bTy6V9wC656FFUFUv8YXAnb0M4qeJuzTz0
	 AvDThxHSBs8dnD+e7HlQxj3+59bw5ZFqlE6m03nCYijXIFAZu3L7MCehT5N70TXHAl
	 LJfaps1ZGNJx8te6CHlrKzKzknBymWrboo1QB0Y1dY054T8xwIaSKh6YOEdt8G05v+
	 75g0l50cyN7nQ==
Message-ID: <sashiko-outbox-258942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 13/15] dt-bindings: net: pcs: Document
 support for Airoha Ethernet PCS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208134922.236684-14-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
 <20261208134922.236684-14-ansuelsmth@gmail.com>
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
Date: Wed, 09 Dec 2026 14:38:04 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] dt-bindings: net: pcs: airoha,scu breaks syscon probe and
  duplicates SCU PHY
- [Medium] dt-bindings: net: pcs: #pcs-cells =3D 1 conflicts with
  ethernet-controller.yaml
- [Medium] dt-bindings: net: pcs: airoha,an7581-pcs-pcie overlaps PCIe
  PHY MMIO ranges
- [Medium] dt-bindings: net: pcs: missing resets and reset-names used by
  PCS driver
- [Low] dt-bindings: net: pcs: description lists 10BASE-R instead of
  10GBASE-R
- [Low] dt-bindings: net: pcs: unwieldy per-compatible conditionals in
  airoha,pcs.yaml
- [Low] dt-bindings: net: pcs: vendor property airoha,scu ordered before
  standard ones
--

commit 792bf0d7de2f05bc541a8d79b68347d1b82f9aea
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
As reported by Benjamin Larsson on RFC v5 [1], this isn't a bug, but
10BASE-R should be 10GBASE-R here and in the commit message.  There is no
IEEE 802.3 10BASE-R mode, and the hardware and driver support 10GBASE-R
(PHY_INTERFACE_MODE_10GBASER).

[ ... ]

> +  airoha,scu:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: phandle to the SCU node required to configure
> +      the serdes line to the correct interface mode.

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], won't airoha,scu =3D <&scuclk>
cause airoha_pcs_probe() to fail permanently with -EPROBE_DEFER?

The scuclk node (airoha,en7581-scu) is not compatible with syscon and
en7581_clk_hw_init() never registers it with of_syscon_register_regmap(),
so syscon_regmap_lookup_by_phandle() cannot resolve it and eth, pon, and
pcie PCS devices following the examples never probe.

In addition, airoha,en7581-scu already exposes a generic PHY provider
(#phy-cells =3D <1>) in drivers/clk/clk-en7523.c that updates
REG_NP_SCU_SSTR and REG_NP_SCU_SSR3 under priv->lock, so writing those
registers via a separate regmap introduces unsynchronized register updates.

A bare phandle also cannot select which SCU SerDes lanes the dual-lane
pcie node controls, and forbidding airoha,scu on airoha,an7581-pcs-usb
while capping phys at maxItems: 1 (already used by usb0_phy) leaves no
property to reference AIROHA_SCU_SERDES_USB1.

> +
> +  phys:
> +    maxItems: 1
> +
> +  "#pcs-cells": true

[Severity: Low]
This isn't a bug, but vendor-specific airoha,scu is listed ahead of the
standard phys and #pcs-cells properties here, and ahead of #pcs-cells in
the example nodes.  Per writing-schema.rst and dts-coding-style.rst,
standard properties should precede vendor-specific ones.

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
Could this new binding be split into separate schema documents for the
distinct PCS variants instead of using three large per-compatible if/then
blocks?

Combining eth/pon, dual-lane pcie, and usb into one schema forces loose
top-level bounds on reg, reg-names, and #pcs-cells while overriding nearly
every property under allOf, which goes against DT binding conventions for
new schemas.

[ ... ]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: airoha,an7581-pcs-pcie
> +
> +    then:
> +      properties:

[ ... ]

> +        "#pcs-cells":
> +          const: 1

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], does #pcs-cells =3D <1> conflict
with ethernet-controller.yaml?

Documentation/devicetree/bindings/net/ethernet-controller.yaml restricts
pcs-handle to items: maxItems: 1 (a bare phandle only), and
airoha,en7581-eth.yaml references it, so any MAC node passing a 2-cell
pcs-handle such as <&pcs_pcie 0> fails dtbs_check.

The binding also leaves the meaning and valid values of the single
specifier cell undocumented.

[ ... ]

> +additionalProperties: false

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], shouldn't resets and reset-names
be documented here?

airoha_pcs_probe() requests "mac" and "phy" resets via
devm_reset_control_bulk_get_optional_exclusive() for airoha_pcs_setup_scu().
With additionalProperties: false, a DT supplying those resets fails
validation, while a valid DT turns the reset sequence into a no-op.

[ ... ]

> +    pcs@1fa04000 {
> +      compatible =3D "airoha,an7581-pcs-pcie";
> +      reg =3D <0x1fa04000 0x1000>,

[ ... ]

> +            <0x1fa5a000 0x1000>,
> +            <0x1fa5b000 0x1000>,
> +            <0x1fa5c000 0x1000>;
> +      reg-names =3D "pcs_mac0", "hsgmii_an0", "hsgmii_pcs0",
> +                  "multi_sgmii0", "usxgmii0",
> +                  "hsgmii_rate_adp0",
> +                  "pcs_mac1", "hsgmii_an1", "hsgmii_pcs1",
> +                  "multi_sgmii1", "usxgmii1",
> +                  "hsgmii_rate_adp1",
> +                  "pcs_ana", "pcs_pma0", "pcs_pma1";

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], don't these three register
ranges collide with the existing airoha,en7581-pcie-phy node?

In arch/arm64/boot/dts/airoha/en7581.dtsi, pciephy is enabled by default
and already claims 0x1fa5a000, 0x1fa5b000, and 0x1fa5c000.  Both
airoha_pcie_phy_probe() and airoha_pcs_init_named_regmap() map them with
devm_platform_ioremap_resource_byname().

Whichever driver probes second will fail with -EBUSY, preventing boards
from using one PCIe SerDes lane for PCIe and the other for Ethernet.

[1] https://lore.kernel.org/r/5f3b3b38-1b53-4b9a-9673-de4ca321b3f1@genexis.=
eu
[2] https://lore.kernel.org/r/20261121232654.1365615-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134922.2366=
84-1-ansuelsmth@gmail.com?part=3D13
