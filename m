Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781483;
	b=bHp/SPrE5UhSAXIK51e0DxcCDMU34maWKPv79yovBXl+2V3pHVObyFwErgrDQzWugPy2
	 JVfC+lYUiE7+4vs79UE5UquV9FtZP2LQw9hhfYYnly+cNPFiQcCjoletOTYod6cXf9dvV
	 3IZnWAHZ87V3RvMPRXzJoj/tMJXVYbGbIEYrLf93egjrgk5VgSDg54LkZ9n4fUQi/5h3d
	 gHVMhCKA0WIQDAaRbcP8vk4eii+8aRs9JEczeFf7wb/spCvXDJ94Ga1SFZS1DQPRoZd34
	 ZOJLcp38Chd0kHtdBl2FSEsWCOv1t3h3uujRVzeFtmQ/0B7PUxDhX4mLIQydnN5C/jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/jXeUVzkPhujXKBiFQpz+GSAeP0IWsSiKpkQYdB1MOo=;
	b=dflUP00y/GsUC1QlVt/7Q6B6PQoujXRAhgeQcB0aRKr+gKH92BvvOJhroQPZR2XMgiGV
	 2lbVWnh5McHphLJ7IE6LtPNgaY8+frPHyWnNbkMroxC9Pal2WCzMKckHGfxDRZBRvnzeV
	 CaqcTf1Y01jI5JTvJSPO7BBtAYBwodg/wV/vQpoEea6FqNYn2nvPa2FWfw8RA0Yp7KVuN
	 oMFLYcC0Z2GwIcMFZZa6fhdHYC2YctavtemQT53u9zeG/miaHXQU/epxZ7mdSPwSTQbQS
	 WoUDvIqwLEVRe2DZoM93f5YGuYhIfseJbtJSS0yB6wyN/PrRAD7cB2xOgROI8Ljt8Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JAW9hEan;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E79606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 01:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JAW9hEan
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E2D61F0092B;
	Wed,  9 Dec 2026 01:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781482;
	bh=/jXeUVzkPhujXKBiFQpz+GSAeP0IWsSiKpkQYdB1MOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JAW9hEanSiErXtm/J54KJnl6DddM+vs4c4TYodnMbfoFtLdEJ3vg1DuFXKwYVOfDj
	 375hunnc8865pNkhqA/2//TyANdmvdhdfY0v15mnsLsep24N4g/xg2OdnFLl/mR52P
	 Wt5oGxz4/dJCjAIoiVWWc7LgEDuSM9HZA7UVwJ8YUVyhzxE37YPpSCtZVNkJrpilAF
	 B/Zf4XGpZZm+5p2QJg0bXI/jIkgqqbVUpX+zQ3oAmHMGCY+wEFY33SliiJS4DuX1PN
	 97O/HaLGjZ1rDfxCqWw2uaM/BnuzrTsPyF1Rpb2Uhbu2C9lin16d2c1CSQhAqhHCDS
	 SbhSCW+mI1iQQ==
Message-ID: <sashiko-outbox-257821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND net-next v7 1/7] dt-bindings: net: ftgmac100:
 Make Aspeed compatibles standalone
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacky Chou" <jacky_chou@aspeedtech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-support_ast2700-v7-1-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com>
 <20261208-support_ast2700-v7-1-02c08cf464e5@aspeedtech.com>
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
Date: Wed, 09 Dec 2026 01:58:02 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] dt-bindings: net: ftgmac100: dropping fallback breaks DT ABI
  and dtbs_check
- [Low] dt-bindings: net: ftgmac100: broken two-clock conditional in
  schema
- [Low] dt-bindings: net: ftgmac100: inaccurate DMA mask claim in commit
  message
- [Low] dt-bindings: net: ftgmac100: examples place clocks after
  interrupts
- [Low] dt-bindings: net: ftgmac100: unwieldy per-compatible
  conditionals in schema
--

commit 31fcca257fd24b9bb3d6d903592d437500e72a83
Author: Jacky Chou <jacky_chou@aspeedtech.com>

dt-bindings: net: ftgmac100: Make Aspeed compatibles standalone

This commit makes the AST2400, AST2500, and AST2600 MAC compatibles
standalone in faraday,ftgmac100.yaml instead of requiring the generic
faraday,ftgmac100 fallback, and adds per-compatible clocks and clock-names
constraints.

> The aspeed,ast2400-mac, aspeed,ast2500-mac, and aspeed,ast2600-mac
> compatibles are currently only valid when paired with the generic
> "faraday,ftgmac100" fallback: if a node ever bound through the
> generic entry alone, ftgmac100_probe() would set
> rxdes0_edorr_mask/txdes0_edotr_mask to BIT(15) instead of the Aspeed
> BIT(30), skip Aspeed clock setup, and leave the DMA mask too narrow.

[Severity: Low]
Is the DMA mask claim in the commit message accurate?  ftgmac100_probe() in
drivers/net/ethernet/faraday/ftgmac100.c does not configure a DMA mask for
AST2400, AST2500, AST2600, or generic Faraday MACs.

> diff --git a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml=
 b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
> index d14410018bcf6..9d352e3686aaf 100644
> --- a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
> +++ b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
> @@ -11,14 +11,11 @@ maintainers:
> =20
>  properties:
>    compatible:
> -    oneOf:
> -      - const: faraday,ftgmac100
> -      - items:
> -          - enum:
> -              - aspeed,ast2400-mac
> -              - aspeed,ast2500-mac
> -              - aspeed,ast2600-mac
> -          - const: faraday,ftgmac100
> +    enum:
> +      - faraday,ftgmac100
> +      - aspeed,ast2400-mac
> +      - aspeed,ast2500-mac
> +      - aspeed,ast2600-mac

[Severity: Medium]
As reported by Rob Herring on v4 [1], does dropping the two-string
compatible form break DT ABI compatibility and make dtbs_check fail?

All in-tree MAC nodes in aspeed-g4.dtsi, aspeed-g5.dtsi, and aspeed-g6.dtsi
still pair the Aspeed compatible with faraday,ftgmac100, and kernels prior
to 03a2aba50b2c ("net: ftgmac100: List all compatibles") rely on that
fallback to probe.  The dtbs_check breakage note also sits below the ---
line instead of in the commit message.

Keeping the legacy two-string items entry in oneOf (optionally marked
deprecated: true) alongside the standalone compatibles preserves ABI
compatibility and avoids dtbs_check regressions.

[ ... ]

> @@ -88,22 +85,76 @@ allOf:
>      else:
>        properties:
>          resets: false
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: aspeed,ast2400-mac
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 1
> +        clock-names:
> +          maxItems: 1
> +      required:
> +        - clocks
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - aspeed,ast2500-mac
> +              - aspeed,ast2600-mac
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 1
> +          maxItems: 2
> +        clock-names:
> +          minItems: 1
> +          maxItems: 2
> +      required:
> +        - clocks
> +  - if:
> +      not:
> +        properties:
> +          compatible:
> +            contains:
> +              enum:
> +                - aspeed,ast2400-mac
> +                - aspeed,ast2500-mac
> +                - aspeed,ast2600-mac
> +    then:
> +      properties:
> +        clocks: false
> +        clock-names: false

[Severity: Low]
Is faraday,ftgmac100.yaml becoming unwieldy with these per-compatible
conditionals?  This adds several if/then blocks, duplicates top-level
clocks and clock-names bounds, and introduces a negated compatible list
for plain faraday,ftgmac100 that must be updated for each new Aspeed SoC.

Splitting the standalone Aspeed MAC bindings into a separate schema
document would avoid piling on variant conditionals.

> +  - if:
> +      properties:
> +        clocks:
> +          minItems: 2
> +    then:
> +      required:
> +        - clock-names

[Severity: Low]
Does this conditional reject every plain faraday,ftgmac100 node?  Because
the if block does not include required: [clocks], JSON Schema evaluates
properties vacuously to true whenever clocks is absent, requiring
clock-names in direct contradiction with clock-names: false above.

The then branch also omits minItems: 2 on clock-names, letting a two-clock
node with one clock-names entry pass while ftgmac100_setup_clk() silently
misses RCLK.  A one-clock node with two clock-names (as in
aspeed-bmc-ampere-mtmitchell.dts) also passes without maxItems: 1.

Adding required: [clocks] to the if block (or nesting it inside the
AST2500/AST2600 then block) and constraining clock-names to minItems: 2 in
then and maxItems: 1 in else fixes both issues.

>  unevaluatedProperties: false
> =20
>  examples:
>    - |
> +    #include <dt-bindings/clock/aspeed-clock.h>
> +
>      ethernet@1e660000 {
> -        compatible =3D "aspeed,ast2500-mac", "faraday,ftgmac100";
> +        compatible =3D "aspeed,ast2500-mac";
>          reg =3D <0x1e660000 0x180>;
>          interrupts =3D <2>;
> +        clocks =3D <&syscon ASPEED_CLK_GATE_MAC1CLK>;
>          use-ncsi;
>      };
> =20
>      ethernet@1e680000 {
> -        compatible =3D "aspeed,ast2500-mac", "faraday,ftgmac100";
> +        compatible =3D "aspeed,ast2500-mac";
>          reg =3D <0x1e680000 0x180>;
>          interrupts =3D <2>;
> +        clocks =3D <&syscon ASPEED_CLK_GATE_MAC2CLK>;

[Severity: Low]
Both example nodes place clocks after interrupts.  Per DT bindings property
ordering conventions, clocks should come before interrupts.

[1] https://lore.kernel.org/r/20261020181441.GA510274-robh@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-support_as=
t2700-v7-0-02c08cf464e5@aspeedtech.com?part=3D1
