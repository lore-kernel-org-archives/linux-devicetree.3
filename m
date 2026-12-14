Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270560;
	b=Cu1y2j5YsvJuwUo8vnK6ImzcRBBWqPKpBhPhqxt9+zllgSEqrDvtW4LVPrbw+UunJF1t
	 d7145PFaefoAm96JdN28unMuRa8NLkdPX46/Zk1kHLaAW0MEqyYxNIRGx1h7Se8s6cKj1
	 B+XsRDsUwbFWuxENchjz0XXpIdSgNG4VRgkhaDxPnj8SP0twyAxuz261BAq2LCvamFqlQ
	 YhmiUyep+X5faT16wmkVa3p9eaGrUC825YWKVKSe+lBNq8FcxIgQZc9eE47DVphsrYWKF
	 MMNLfSa7SErl7JYHy3hbL700j5mgMKcFjoBbUXCRz8LvSESqYnrbDb/b4A8SSUOOAeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rs5AxpCA/jN9rl44tq+1UbYfmKbThvCDBU5qWrRUre4=;
	b=vbmk3qWCVHnMsz8Ja14P0VyVHwA1XFjAkmu+RVFA87O0/ugOiZCQULQqjmpYZtNtZzsZ
	 QhfC2chNZrYJpAieVwwz9ZQKREobsnoM9WCpZ2ww9VP0pRfPAxNA7gulVPcg9VwqOlcgl
	 FsUA+GojLAZNY5BFQC6qfmonAu5UdqO4jRyVgZKK46m2lM6dYycyodrQwDTwhjJ/Y5NYr
	 1teBDm+GOe4oqe9ob6q1uFZgIw6vHWmlfkAs8aapUGbDfUTpY/tO/yq3oPva9fLxqLYLQ
	 rFGX8WV6TLtSncg+Es0NT3XuHcKIdfpo3Fh1YD/1iDPyKQcA++xkTfXkOrcb2Wk1VTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+sKKfXw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A408606A322
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+sKKfXw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECE8F1F01565;
	Mon, 14 Dec 2026 17:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270560;
	bh=Rs5AxpCA/jN9rl44tq+1UbYfmKbThvCDBU5qWrRUre4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U+sKKfXw2Fi16W7BNyrdlDHxIwjbwgQyyOm0B58x1kc7pfhtKmbIlhouIoWxY9Mzi
	 VeSJ10DJIQ1G4MiLYi7i8/Ommjw6gJmXhBe9E4TedeYLd3Et2n8SLQlk6GoNbvEInc
	 mBZdJ8rupIn1D04ZQifVB4428SnHVNzwK8P37a1VrK92j88rpShtRpz5ADK5aFz/sO
	 wy4V2hqGKmA81PR8kA4RjE4i49vrNvs1nsTbz0z7QiX2BupMqdBKpxAQITFP3uL1SO
	 N9hkdSlPaEjX2ozoYytC18KqBJvugDWxIrJ+K8bz11Y7AtKDFqD+3SJfahFNe/ZvXC
	 UTPiNOJ8oaHrw==
Message-ID: <sashiko-outbox-269196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 net-next 3/6] dt-bindings: net: dsa: realtek: add
 new rtl9607c switch compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rustam Adilov" <adilov@disroot.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213174812.54542-4-adilov@disroot.org>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-4-adilov@disroot.org>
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
Date: Mon, 14 Dec 2026 17:49:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: net: dsa: realtek: compatible enum rejects
  syscon/simple-mfd
- [Medium] dt-bindings: net: dsa: realtek: reg branch applies SPI schema
  and bans mdio
- [Medium] dt-bindings: net: dsa: realtek: undeclared address/size cells
  in example
--

commit 5e7a2ab4f63e5441b40ca5b35b96ee9da849e4a7
Author: Rustam Adilov <adilov@disroot.org>

dt-bindings: net: dsa: realtek: add new rtl9607c switch compatible

This commit adds the realtek,rtl9607c-switch compatible string, documents
MMIO-connected switches, and adds an RTL9607C device tree example to the
Realtek DSA switch binding.

> diff --git a/Documentation/devicetree/bindings/net/dsa/realtek.yaml b/Doc=
umentation/devicetree/bindings/net/dsa/realtek.yaml
> index b7bb60af623ca..cac3686e39e06 100644
> --- a/Documentation/devicetree/bindings/net/dsa/realtek.yaml
> +++ b/Documentation/devicetree/bindings/net/dsa/realtek.yaml

[ ... ]

> @@ -53,6 +56,7 @@ properties:
>      enum:
>        - realtek,rtl8365mb
>        - realtek,rtl8366rb
> +      - realtek,rtl9607c-switch

[Severity: Medium]
Does this flat enum reject the "syscon" and "simple-mfd" fallback
compatibles used in the new example?

A flat enum on compatible restricts it to a single string, so the
example's three-string compatible fails dt_binding_check.  Meanwhile,
rtl83xx_probe() calls syscon_node_to_regmap(), which returns
-EPROBE_DEFER without "syscon", so no usable MMIO node can validate.

Also, "simple-mfd" has no MFD child bindings modeled in realtek.yaml.
Either allow the required fallbacks with oneOf/items (and model any MFD
children), or drop "syscon" and "simple-mfd" and map reg directly in the
driver.

[ ... ]

> @@ -421,3 +427,55 @@ examples:
>                      };
>              };
>        };
> +  - |
> +    #include <dt-bindings/interrupt-controller/mips-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    ethernet-switch@1b000000 {
> +            compatible =3D "realtek,rtl9607c-switch", "syscon", "simple-=
mfd";
> +            reg =3D <0x1b000000 0x1000000>;

[Severity: Medium]
Won't the existing "if: required: [reg]" branch reject this MMIO reg
property and forbid the switch's MDIO bus?

When reg is present, realtek.yaml unconditionally applies
/schemas/spi/spi-peripheral-props.yaml#, which limits reg to single-cell
values in 0..256 and spuriously allows SPI-only properties.  Omitting reg
instead falls into the SMI branch rather than requiring reg.

That same branch also sets mdio: false, leaving no valid way to describe
the MDIO bus for the internal PHYs (phy0..phy3) that
rtl83xx_setup_user_mdio() requires and returns -ENODEV without.

> +            #address-cells =3D <1>;
> +            #size-cells =3D <1>;

[Severity: Medium]
Are #address-cells and #size-cells rejected here by
unevaluatedProperties: false?

Neither realtek.yaml nor its referenced schemas define #address-cells or
#size-cells on the switch node, so dt_binding_check fails.  No direct
child in the example has a reg property either, so drop them unless
addressed child subnodes are modeled in the schema and example.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213174812.5454=
2-1-adilov@disroot.org?part=3D3
