Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429446;
	b=ztU59CUUtyDWO8+MH4/MdZVtHNhV1rUtvSyVRZyterCnNymKhq7PU6nttcAx3q8po5wE
	 2QJGOD8Q3PsdAcoPuOH9lYThsZXG67zXdToJBzVWTNLjmp/7E30ydGCmbYUZQwXFjfvJ/
	 mZ0mcctdtFtlLgFtDSCxKO+l38FhmKUoJ8M0/kkAy2f4wSeYLguXdfTRKWGX6aQSx2svU
	 6LgxWh3G+ftBJRd+cizHO5N2m+dUd5acXDsIZgvqeOwbayZOwvlgjJeX3/b4b7LDi5KJr
	 ThIeTaOFoqCIijD/4OAz7gP3qOvv6Pp+GA1I2xi7NYOcTFf2HwAXWLscq5nnJg9V34Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aGmUqR57o81fx1CDLoEYfow9NG2sxZojaK8bsBLTHiw=;
	b=gDNtXsuLpzgB7cfF4pvGzxBJxfzxgA1PclkPE6czgR2NmTsSTpBebhHwEGocNSJ1Am5T
	 atClQhLF/NfkOSrWHp1Seo8SDI24hTsW3+yHahwkm+uUp05RWZp64E9YRENiiB6uWQKdB
	 D33/QQB7Sv5+cLUobmpZhv0TdR+4q6wXAut5EV4JnLoztFRY4YE/N88B8XhJVfQpgGSzU
	 znEuLA/QOY0ZlMkh+37NXAOJ2jRumMLjH+dpUJyPdUaIO3KO5gh+VP4Y0WRMoXV1bRcC+
	 lJnfKyzufx1JztyS9RlAHzujmjsiWEWcDTc6MSHSUGRPMi4ndOeKKU3n0CEC8s220IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9BFw+90;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83907606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9BFw+90
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EECDB1F00936;
	Wed, 16 Dec 2026 13:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429446;
	bh=aGmUqR57o81fx1CDLoEYfow9NG2sxZojaK8bsBLTHiw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K9BFw+90fZv7oAjL3AYjEX0QEx8E1ikwzO0CidVrdIAYdDu9J8kIWLbRODcZWnNO5
	 e1pNieIVQ/KN7ewlkgmNuHMv4n0u6ELEZVdYS0eKMcs9J37Oj3x4raheHW34nu7Psv
	 rI/TZhx9TBoXLsZ0VkG4ON2xZOeQl/M1XOXeNPR5UBUtZ7f+9gJqcoI3+P0K/gMROh
	 G6ohrtrPOHE1AkzywCvv+QO2efpSNQB/ahxrbH3QtqMea/Yb0eupPESsyXPo3S2jwg
	 D3JRjz139Pb2cGzvtuOMJNKFwAIVROfj5evYCle6yZSmVSJNxOf6WOh1Ht+GsBmjmu
	 J/l6HCeJVd0gg==
Message-ID: <sashiko-outbox-273124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Gorlas" <michal.gorlas@9elements.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-umac-v3-3-8197af91cffb@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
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
Date: Wed, 16 Dec 2026 13:57:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: net: hpe,gxp-umac schema forbids MDIO-only UMAC
  for shared PCS
- [Low] dt-bindings: net: define shared use-ncsi locally instead of
  common schema
--

commit 55b21d25863e4c0400f78d4e2e8626dd700f1427
Author: Marcello Sylvester Bauer <marcello.bauer@9elements.com>

dt-bindings: net: add HPE GXP UMAC Ethernet controller

This commit adds the Device Tree binding schema for the HPE GXP UMAC
Ethernet controller and its MDIO bus, including the internal SGMII PCS
nodes and NC-SI configuration.

> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/Do=
cumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> new file mode 100644
> index 0000000000000..9cde099faaea9
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> @@ -0,0 +1,156 @@

[ ... ]

> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +  - if:
> +      required:
> +        - use-ncsi
> +    then:
> +      properties:
> +        phy-mode: false
> +        phy-handle: false
> +        pcs-handle: false
> +    else:
> +      required:
> +        - phy-mode
> +        - phy-handle
> +        - pcs-handle

[Severity: Medium]
Does this conditional prevent describing a board where the second UMAC
only provides the MDIO bus for the first UMAC's internal SGMII PCS?

In the example, ethernet@c0004000 points pcs-handle to int_pcs0 on
ethernet@c0005000's MDIO bus, and commit "net: ethernet: add HPE GXP
UMAC driver" returns -EPROBE_DEFER if that PCS is not registered.
Meanwhile, use-ncsi requires a physical NC-SI connection on the board.

On a board with neither NC-SI wiring nor an external PHY on the second
UMAC, disabling ethernet@c0005000 leaves ethernet@c0004000 permanently
deferred, while keeping it enabled without use-ncsi violates the else
branch requiring phy-mode, phy-handle, and pcs-handle.

Also, the resets description does not note that asserting the second
UMAC's reset line resets the MDIO controller hosting the other UMAC's
internal SGMII PCS.

Similarly, the mdio patternProperties section accepts ethernet-pcs nodes
under either UMAC without documenting which bus physically hosts them or
how addresses 0 and 1 map to the two controllers.

[ ... ]

> +  use-ncsi:
> +    type: boolean
> +    description:
> +      Whether the device should use NCSI. Only one of the MACs can
> +      support NCSI, and it requires a physical connection on the
> +      board to be present. This property being set implies that the
> +      physical connection is present and should be used.

[Severity: Low]
Should use-ncsi be moved to ethernet-controller.yaml instead of being
redefined locally here?

Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml already
defines the same unprefixed boolean use-ncsi property, and
Documentation/devicetree/bindings/writing-bindings.rst advises against
redefining common class properties.

Defining use-ncsi in ethernet-controller.yaml, as commit db2d2de1c2a8
("dt-bindings: net: move ptp-timer property to ethernet-controller.yaml")
did for ptp-timer, would let this binding keep only the device-specific
description.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-umac-v3-0-=
8197af91cffb@9elements.com?part=3D3
