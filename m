Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028682;
	b=XmTPtoH5Px/+NAu6wyj4DuYw+Ci4Jc5Ab1afEpp7uBHcFwV7PEakcpXXzf05JfKwLgDa
	 SGGZhU/Hlh3cMejI+AkWHw85RgfHqDGVJaGRVAsv/3cZwzdH+zwOyFgw4ZUezMExG0xBz
	 bsoo3n42MWGEe16Y6/FrQj0AMldKG6fJx/zxwdKSJxj1I5K3w3c0P2YD/SxYwJORnWrqO
	 XWuoyDhTXevx8qRlQjEURo8kyozg11VnBsoEIecx5Op9rA9fC++f6VmIhGfdhWClL/DSh
	 TilSUsq41j3SjV3E626tL5dUrFIyRSTg9LubywYSOlWmkT9RYW40zebVLX0ATSphowQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yqo0KgAhlLUV9cIOX8/5Y6JoaZIeu+/ymq07SE8PTqA=;
	b=WICosqdGbwHqJ61veS7x6c/GuEyUepicYOXG20nhdL29ZGULd6C99Y9pFM2Zet2Swfaa
	 sa81/QMYSfJ2N1tE2KVngr8riZtd9ho8zj7Hpk8iBKY/ckqPLJlwy/ZcpPfYXF671uoE7
	 j9ZVKBt9cn0G6A3K6IIpX/DFM7z3UKs8EV5sdRrAFU9gdAyd0CVfz132YVNCPCONDTEEY
	 MOTcXvCBlE/3a2eRc9XeIjBPL6r+ijr/h+OHuvAo834k1toAwiZGXj3HFNAkItVOC5yRX
	 b7oB+V5LG0oiWcgFVz81EQeXI9GRNDvoPnrE3Fo54LLo5QnwUL7esakGuR4JCMOA/BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PE9q2c5H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7E0606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PE9q2c5H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE4D01F01563;
	Fri, 11 Dec 2026 22:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028681;
	bh=Yqo0KgAhlLUV9cIOX8/5Y6JoaZIeu+/ymq07SE8PTqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PE9q2c5HO64+Q5C3RSkmKtW86OPeHIrC1mmCr6c/u6Q+z3ZodPnXBGdsNuUCLoaoU
	 lnRiTMGnwLtEEfq9Ahd3PlrYF1rdpd1xVr54mDhUWD369/VKqlaWPGQ8iBMjlaXrhm
	 vhIamE83RBm4AToEpd0XifBUyHwJrd3wGip5ZYuTlo3vPJSotzQnN3AI40wu47PnIT
	 Ekb81gHnbdUY6JC3GeJ8rWuWQ8neSisK+wV4CqiEMQITxV0ddhh54DslaeyNblotAj
	 mea/G39HEEm/cSWvt3aTNzHr3FSpYvIYgFkMJz+0z18+2ynFG1ouJ7IqLj5232qHN7
	 lcrQMCwa4NAZw==
Message-ID: <sashiko-outbox-264688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Gorlas" <michal.gorlas@9elements.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-umac-v2-3-a046cb62323c@9elements.com>
References: <20261210-umac-v2-0-a046cb62323c@9elements.com>
 <20261210-umac-v2-3-a046cb62323c@9elements.com>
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
Date: Fri, 11 Dec 2026 22:38:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: net: hpe,gxp-umac allOf forbids MDIO-only UMAC
  for shared PCS
- [Low] dt-bindings: net: define shared use-ncsi locally instead of
  common schema
--

commit 42f0aaadafafcb0ba96dfa9db6248f4d87b57491
Author: Marcello Sylvester Bauer <marcello.bauer@9elements.com>

dt-bindings: net: add HPE GXP UMAC Ethernet controller

This commit adds the Device Tree binding schema for the HPE GXP UMAC
Ethernet controller, its MDIO bus, and its internal SGMII PCS nodes.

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
Does the else branch forbid a valid MDIO-only UMAC node when NC-SI is not
wired on the board?

In the example below, ethernet@c0004000 references int_pcs0 hosted on
ethernet@c0005000's mdio bus, so ethernet@c0005000 must stay enabled for
the first UMAC to find its internal SGMII PCS.

On a board where the second UMAC has neither a physical NC-SI connection
nor an external PHY, setting use-ncsi contradicts its description, while
omitting both use-ncsi and the PHY properties fails the else branch.
Relaxing the else requirement would allow an MDIO-only UMAC node.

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
redefined locally?

faraday,ftgmac100.yaml already defines the same unprefixed boolean
use-ncsi property and also references ethernet-controller.yaml.

Moving it to the common schema, as db2d2de1c2a8 ("dt-bindings: net: move
ptp-timer property to ethernet-controller.yaml") did for ptp-timer, avoids
duplicating a shared Ethernet controller property.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-umac-v2-0-=
a046cb62323c@9elements.com?part=3D3
