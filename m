Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043711;
	b=kND0BaIbyPzHP8aYGx2fgrgpfQ4fyGkksIlvsO2b+e3ei61GiJZUEQGclL7ZEKhqJ/VM
	 wMaeiuLguQ27PS2YlVQF4nLrAmQW1Hq/SdxB2EcUepo5wYuk9MC8vvhzaPRrvC7KhH2Z+
	 1cmnTJ/i6LDTmpYtvXrVCdReLjfe0D5pAZeIY+hVG6JzxOIzM7M88Aux7TRwmEQYv0Qty
	 amoffImEGgTwoIf5PEG1GBEvDfFZFWapsMURphFXX4UdLTmKs0nsI8idkN5GcAdDw0ZHg
	 s5CCZWC6unT1AQbl6Oh4QOEo3D+E0csPzHjwGgU7tawCRZw2Z6ZYZ1tVAMlQKZaSWBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hi3jexZo6p3RKD8XTtUbCA5dYbJjhVGfP/VBLxDVE6E=;
	b=EXFpvky8NpH2//msrCYV1273DSeS6ISIqaxqeCE3JDbUsu27IXd2aZuqybUV6SDZD6Hl
	 f2myF/8/0s866RMbl+l6nn+AOnPS7P4zZKR6DnS//q2kD4C7teEPvw7G1W+xXTipIrDT3
	 3dZeq6/CueD72g14K5iI243HWvYd/NrfFQlvd/uujrSX3w9kuiax3BGs8+GGrIyKeDuxL
	 LlaVmo4fJ+ZM4RJuIDjIjNJt1l66xiAb+eKEhxubZF64PiaK4XecG7SHfIENRaoKnZyXL
	 pj9c9xBU6fcYpf1IyIwTy7kLomGxhg2bXhrBvYk5SXy5JXXs9UoR8Mjf7If4JVtCz4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGLsPT1R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187C7606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGLsPT1R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85AF81F00936;
	Sat, 12 Dec 2026 02:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043710;
	bh=Hi3jexZo6p3RKD8XTtUbCA5dYbJjhVGfP/VBLxDVE6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IGLsPT1Rr19ufVwt6FUHZ1birivmMcHFg8bGDxxx1QzLDDMZPsdOGxOeEtURvRmq4
	 P1rqxkfW5HBJZkOAOl02gjYLfF7sDQOWQSY8hIddy+z9Vu2hyjIpb99h2dyfdqIq8m
	 56Po4Dje33ueU1OcR8mloVDRua6D6KFcdi3QQp/+S3ur0A9PGMH8g6xTEOcSpOuD1H
	 d27PoO1iBpvs1WYLOPF4A3/q5H7y+tZjNZvIfx6xxgKWCWc6pAj79F6Xu/Jt6wSG0u
	 l7ItKEpoRSF5NLNywPV+ikTGiRHVeOscGqWO+3U/WtlBttMKQB+ct/PIrs2MEPy8eO
	 pcgj4lEcIVTWg==
Message-ID: <sashiko-outbox-264901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 01/11] dt-bindings: net: dsa: add Microchip KSZ
 IBA transport
Reply-To: sashiko-reviews@lists.linux.dev
To: Tristram.Ha@microchip.com
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211024928.12686-2-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-2-Tristram.Ha@microchip.com>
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
Date: Sat, 12 Dec 2026 02:48:30 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] dt-bindings: net: dsa: avoid transport-suffixed -iba
  compatible strings
- [Medium] dt-bindings: net: dsa: missing KSZ9477 properties with
  unevaluatedProperties
- [Medium] dt-bindings: net: dsa: example usb_eth node fails
  dt_binding_check validation
- [Low] dt-bindings: net: dsa: example mdio node omits required
  phy-handle on port@0
- [Low] dt-bindings: net: dsa: mdio subnode omits unevaluatedProperties:
  false
--

commit 806b870dc79f2de866bdb6bff7aec20feef528cd
Author: Tristram Ha <tristram.ha@microchip.com>

dt-bindings: net: dsa: add Microchip KSZ IBA transport

This commit adds a Devicetree binding schema for Microchip KSZ9897-family
Ethernet switches managed over in-band access (IBA) frames on a DSA CPU
port, and registers the new binding in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.=
yaml b/Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml
> new file mode 100644
> index 0000000000000..88f90f72d7573
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml
> @@ -0,0 +1,100 @@

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - microchip,ksz9897-iba
> +      - microchip,ksz9896-iba
> +      - microchip,ksz9567-iba
> +      - microchip,ksz8567-iba
> +      - microchip,ksz9477-iba
> +      - microchip,ksz9563-iba
> +      - microchip,ksz8563-iba

[Severity: Medium]
Should these seven switch models reuse the existing un-suffixed compatible
strings in Documentation/devicetree/bindings/net/dsa/microchip,ksz.yaml
instead of adding -iba variants?

Documentation/devicetree/bindings/writing-bindings.rst advises against bus
or interface suffixes in compatible strings, and duplicating them fragments
the DT ABI.  The existing SPI, I2C, and MDIO KSZ drivers already share the
bare silicon compatibles.

Multi-transport DSA drivers such as rtl8365mb_smi_driver and
rtl8365mb_mdio_driver in drivers/net/dsa/realtek/rtl8365mb_main.c share one
compatible across platform and MDIO buses (distinguished in realtek.yaml by
reg).  Extending microchip,ksz.yaml with an optional reg avoids new strings.

The top-level description also refers to Linux-specific details (platform
DSA device, conduit net device, and driver rejection on mismatch) rather
than describing the hardware.

[ ... ]

> +  mdio:
> +    $ref: /schemas/net/mdio.yaml#

[Severity: Low]
Should the mdio subnode set unevaluatedProperties: false?

Documentation/devicetree/bindings/net/mdio.yaml sets
additionalProperties: true, and the top-level unevaluatedProperties: false
does not apply inside child nodes.  Without it (and child PHY constraints
as in microchip,ksz.yaml), invalid properties in mdio pass validation.

> +
> +required:
> +  - compatible
> +
> +unevaluatedProperties: false

[Severity: Medium]
Does unevaluatedProperties: false reject standard KSZ9477-family hardware
properties on IBA-managed boards?

ksz_switch_register() parses reset-gpios, wakeup-source,
microchip,pme-active-high, and the synclko properties, while
ksz9477_parse_drive_strength() parses the drive-strength properties and
ksz_mdio_register() parses mdio-parent-bus (along with interrupts).

Because none of these are defined or referenced here, any board DTS
describing those hardware features will fail make dtbs_check.

> +
> +examples:
> +  - |
> +    usb_eth: usb-ethernet {
> +        compatible =3D "usb424,7801";
> +
> +        fixed-link {
> +            speed =3D <1000>;
> +            full-duplex;
> +        };
> +
> +    };

[Severity: Medium]
Does this usb_eth example node fail make dt_binding_check?

The compatible "usb424,7801" matches microchip,lan7800.yaml and
usb-device.yaml, which require reg under a parent USB bus node.
microchip,lan7800.yaml also references ethernet-controller.yaml, whose
$nodename pattern (^ethernet(@.+|-[0-9]+)?$) rejects usb-ethernet.

Placing usb_eth: ethernet@1 with reg =3D <1> under a USB bus node (or using=
 a
placeholder node without a schema-matched compatible) would fix validation.
There is also a stray blank line before the closing brace of usb-ethernet.

> +
> +    ethernet-switch {
> +        compatible =3D "microchip,ksz9897-iba";
> +
> +        mdio {
> +            #address-cells =3D <1>;
> +            #size-cells =3D <0>;
> +
> +            ethernet-phy@0 {
> +                reg =3D <0>;
> +            };
> +        };
> +
> +        ethernet-ports {
> +            #address-cells =3D <1>;
> +            #size-cells =3D <0>;
> +
> +            port@0 {
> +                reg =3D <0>;
> +                label =3D "sw0p1";
> +            };

[Severity: Low]
Does omitting phy-handle on port@0 cause switch registration to fail when
an mdio subnode is present?

On KSZ9897, port 0 uses an internal PHY.  When an mdio child node is
present, ksz_mdio_register() calls ksz_parse_dt_phy_config(), which
requires every internal-PHY user port to have a phy-handle pointing to its
PHY node and returns -EINVAL otherwise.

Adding a label on ethernet-phy@0 and referencing it via phy-handle on
port@0 (or dropping the mdio subnode) would make the example valid for the
driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211024928.1268=
6-1-Tristram.Ha@microchip.com?part=3D1
