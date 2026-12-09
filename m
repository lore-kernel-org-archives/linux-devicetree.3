Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813481;
	b=NtMpVj8sspAhyAPyJNw1Wvfn+VTisgl28xlBNQKtyjBigH3uWt3WzqkURBJhXqa9owR2
	 AdAAN6XxR3yeDmSG7fH8UYz/+HXuS5zX8M/hWxu2TAc6IqdIBDXvFFf4W2F53NuDTeP8F
	 +G4hfuITYiAdYUK5VRTRNE93pmz/ME/POIaCCljjndPxTWrW55ae8zX3OwNT3hVhFWgsR
	 TQE4z/L31z8ParaFdgJhGpMA8591TITCQVN3OuMUiL8+Q+dnStKgRcrIW7/QO23G9Tguq
	 Y+iCrQAjXx4dHv3LUnjxyfVWXAfZz7ExcBzcKQQLq8VwJeZUMV5seEzUfuIPussDFxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eLuIxxgc66/lkK5eGV7odB8HxRdBW7x6vH/WoP8vU2s=;
	b=Uj849NMMK1RVDAcmowxhLPwXCbtk1tfsXGxKZgtV8f9UA6pDHWJH971e8GJZyUEZGJdV
	 xYoMBjDWeSwtPHQbcC3NELFdat3/muih008X9h00NaOLGk3+zwfCzTjvrKYnWasa+2BSX
	 y9XDXYCKSbrXOK8VWJv0R+S0OoDb/is74XLRPiz2S+Q0B4P298F6ydbbjSj5adx3PTSsn
	 P4J9eExiweOBNv/WkhnkpUSkhMi5eKdPYw32SBQX0X8ElGPCTQIzQn/s9+EY7ZR35XNpz
	 Ammm+1vf/6sV8uLQdP9slGMYwzID+Lt83KrAzptpWwSfx6R9t9tDT71higPnyT0vcDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E97sSYZm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA3B606A335
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E97sSYZm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E535A1F00936;
	Wed,  9 Dec 2026 10:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813481;
	bh=eLuIxxgc66/lkK5eGV7odB8HxRdBW7x6vH/WoP8vU2s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E97sSYZmqzDEysRSVmJmqVcTvq2J7TUGLB8wy9C3OkRNDGHGdYwSMBwW+wb4s8IWW
	 F+hYfk2d4BOejPCuooAwTtS3s4M6ncYGy8Q7UXzPK+A2yzh+abHfOA/TC3rYThRDm1
	 zhh4pGdSl6gK756nUq2iwyorxo7RoKfOgdwpgydmnYI8+nphKSRlc3nyn7iF74+k02
	 NfJQkozWzUgsUKPAxDrCkTztSe1QVa+w8OAyxdLFBczJoGhOPiNfqs1wGD+ErgLULE
	 bhVQr9Y7ClaJCJGZsbA9BGntnjAoaZaWs7+2St+u8Qh/rseXBEBIl6FY+uxUeQarOR
	 Qp+Nv7p/6z9dw==
Message-ID: <sashiko-outbox-258551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard
 Checker
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chien Peter Lin" <peter.lin@sifive.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209104031.190581-1-peter.lin@sifive.com>
References: <20261209104031.190581-1-peter.lin@sifive.com>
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
Date: Wed, 09 Dec 2026 10:51:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: access-controllers: embeds firmware policy and
  raw WID registers
- [Medium] dt-bindings: access-controllers: inconsistent sentinel,
  region, and slot model
--

commit 14284e242ec68e4c81293cf080d117d82a210f27
Author: Yu-Chien Peter Lin <peter.lin@sifive.com>

dt-bindings: access-controllers: Add SiFive WorldGuard Checker

This commit adds a Devicetree binding schema for the SiFive WorldGuard
Checker (wgChecker) access controller, describing its register block,
interrupt, and partition child nodes for M-mode firmware configuration.

Link: https://github.com/riscvarchive/security/blob/main/papers/worldguard%=
20proposal.pdf

> diff --git a/Documentation/devicetree/bindings/access-controllers/sifive,=
wgchecker2.yaml b/Documentation/devicetree/bindings/access-controllers/sifi=
ve,wgchecker2.yaml
> new file mode 100644
> index 0000000000000..a43dc737bfebf
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/access-controllers/sifive,wgcheck=
er2.yaml

[ ... ]

> +  "#access-controller-cells":
> +    const: 1
> +    description:
> +      Specifies the partition identifier to reference a partition child
> +      node that defines the access control region, WID permissions, and
> +      access failure configuration. The special ID 0xFFFFFFFF indicates
> +      that the consumer is not associated with any partition. No partiti=
on
> +      applies to it and no access is granted.
> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 0
> +
> +patternProperties:
> +  "^partition@[0-9a-f]+$":
> +    type: object
> +    additionalProperties: false
> +
> +    properties:
> +      reg:
> +        maximum: 0xFFFFFFFE
> +        description:
> +          Partition identifier. Must be unique within the wgChecker node.
> +          The value 0xFFFFFFFF is reserved and must not be used.
> +
> +      sifive,wg-region:
> +        $ref: /schemas/types.yaml#/definitions/uint32-array
> +        description:
> +          Protected memory region encoded as a base address and size.
> +        items:
> +          - description: Upper 32 bits of the base address
> +          - description: Lower 32 bits of the base address
> +          - description: Upper 32 bits of the region size
> +          - description: Lower 32 bits of the region size

[Severity: Medium]
Can the 0xFFFFFFFF sentinel in #access-controller-cells actually guarantee
that no access is granted?

Because wgChecker matches by address range, omitting a partition only
denies access if an unspecified catch-all deny policy is active and no
other partition overlaps the consumer.  Standard DT marks inaccessible
devices with status =3D "disabled" or omits the node instead.

In addition, sifive,wg-region manually splits 64-bit base and size into a
four-cell uint32-array instead of using standard DT address/size encoding
or uint64-array, and duplicates a peripheral consumer's reg without
defining mismatch or overlap handling.

Finally, reg allows an arbitrary 32-bit partition ID while sibling
properties configure hardware checker slots, without specifying whether
reg maps 1:1 to a hardware slot index, how overlapping regions are
prioritized, or how the default catch-all slot is configured.

> +      sifive,slot-permissions:
> +        $ref: /schemas/types.yaml#/definitions/uint64
> +        description: |
> +          64-bit WID permission bitmap. Each WID N uses two consecutive =
bits:
> +            - bit[2*N]  : Read  permission for WID N
> +            - bit[2*N+1]: Write permission for WID N
> +          Set bits grant access.
> +
> +      sifive,slot-config:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        maximum: 0x1F
> +        description: |
> +          Access failure configuration flags for this slot:
> +            bit[0] (ER): report read  violations as bus errors
> +            bit[1] (EW): report write violations as bus errors
> +            bit[2] (IR): report read  violations via interrupt
> +            bit[3] (IW): report write violations via interrupt
> +            bit[4] (L) : lock this slot against further modification
> +          Bits[5:31] are reserved and must be zero.

[Severity: Medium]
Should M-mode firmware security policy and raw hardware register bitfields
be encoded in the Devicetree binding?

The partition child nodes embed software-chosen policy as raw register
values: arbitrary DRAM splits, a 64-bit WID permission bitmap in
sifive,slot-permissions, and hardware slot control bits (bus error,
interrupt reporting, and slot lock) in sifive,slot-config.

Existing access-controllers provider bindings in the tree (such as
st,stm32-etzpc.yaml, st,stm32mp25-rifsc.yaml, and fsl,imx8mp-aipstz.yaml)
do not embed firewall policy tables, permission bitmaps, or lock register
bits as DT child nodes.

Indexing sifive,slot-permissions directly by numeric WID also freezes a
WID-based DT ABI before any RISC-V Worlds or WID bindings exist under
Documentation/devicetree/bindings/riscv/, risking an incompatible ABI
once those bindings are defined.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209104031.1905=
81-1-peter.lin@sifive.com?part=3D1
