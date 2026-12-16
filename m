Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392824;
	b=RLB2m3MuJzzmwrVmdzerXWI8aLmNt3aeLrCUFQxb8CLnCLj0UrkbBJg5m7m9oqhSIWF/
	 dOyBnuF7jgLGQjwtmBHuLpBjcJuUKuK+kh3l/XtaEgGvU1NXk19LWgUs/NPf8b83KqMLQ
	 XYSuqzhQbUB21oyO6EmqNfqC9tlK9Kv+jn3k/enSG5bq7SGUgOhimn96BJOw2i8FGalbd
	 VyRgVoweEz/Nkipa4adwjwQBL14ggYsr9rP+BgQr5YH/KVNPeqBqemx7mBOSd3rFAW8vB
	 TJUcaT0gr9IsXhTmVRbT7sGfE8O44npyHKv/YrK8nFOOZ+5T25Fhpgm009FYVZ7LFFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UIvM+GmDDTK9+OgIsZFHuXGFANc2MNkJUqnKoYzwcGE=;
	b=xWJCBX6Fa2CKgbZOfKT+vTJKO6gluRhktFHGuvtVR6I+/Mg6uN1aFmCs4brHqcKHgSqf
	 bewnbewqMo9HXGTSF8H3H9yLVtcssicaz54gwCBRdn3sCVwluWw/VVWxl99TgHrilj5S2
	 oDE/lwnWux3Q9ruIbts8Ym/cktBsNX7r53o5kONWT+NZZv0U6jH6PZRzeXqWxf45U5SUQ
	 nmHryWCeqPf2XHd9rD4EhRujejKyL5Pa0qnS+4WU8DtQl1KuD8zBwt4Tr+cc2sTsQ/RYt
	 GIJ5ucjvtQMtqKoQu7K+BhcuRBUflP+4fUIq1m/cuDM6ZmaArkIYJYq7Q2WcKupOHZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ns0CudWn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD2C606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ns0CudWn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E68E1F00936;
	Wed, 16 Dec 2026 03:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392823;
	bh=UIvM+GmDDTK9+OgIsZFHuXGFANc2MNkJUqnKoYzwcGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ns0CudWnRIcnlcAqm2kyF/gJcYf/+Y3QplwUEM0Gc+til+O38i2w+KEgbxwceo8cL
	 +ai1qZ1UUWJReYOkJo7dIumUbELw6fKxyYbgCJRTSxYEJFz5CoafSFnwdDalY55/nE
	 oyuvqpRVcIR2hmhsuK0DdvWXUQaYwIRRm23RcIm0p8vVwM8oa+540Gym6rUYcUTqaJ
	 o4CxXyvb/7FoFyKiYnuoKrxkjwpHIOBOzZeJIzNKE8wZC2ecX6H0/BhpNhyGiFfq2Y
	 x6P9IpuI0HHFp88DpMzjXuR/qYjTj0hboMUSg207O3gCCvRAsYG3W4pTtxm+OxJwJV
	 dqXXI/xJCw41A==
Message-ID: <sashiko-outbox-272012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/3] dt-bindings: remoteproc: Add ASPEED AST2600
 SSP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanth Kumar Padarthi" <prasanth.padarthi10@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216033659.46486-2-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
 <20261216033659.46486-2-prasanth.padarthi10@gmail.com>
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
Date: Wed, 16 Dec 2026 03:47:03 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: remoteproc: example syscon node fails SCU schema
  check
- [Medium] dt-bindings: remoteproc: example uses undocumented
  ast2600-swvic compatible
- [Low] dt-bindings: remoteproc: non-standard if/then gating required on
  status
- [Low] dt-bindings: remoteproc: example violates DTS node and property
  ordering
--

commit bb77a8c5bb20798edbad89dda9a2863204e0c18d
Author: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>

dt-bindings: remoteproc: Add ASPEED AST2600 SSP

This commit adds a devicetree binding schema for the ASPEED AST2600
Secondary Service Processor (SSP) Cortex-M3 remote processor.

> diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-=
ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.=
yaml
> new file mode 100644
> index 0000000000000..cdef0b55270c6
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
> @@ -0,0 +1,114 @@

[ ... ]

> +required:
> +  - compatible
> +  - aspeed,scu
> +
> +if:
> +  properties:
> +    status:
> +      not:
> +        const: disabled
> +then:
> +  required:
> +    - memory-region
> +    - mboxes
> +    - mbox-names

[Severity: Low]
Is this if/then block gating required properties on status needed?

dt-validate already skips disabled nodes, and status is handled
automatically by dtschema rather than declared in top-level properties.

Matching status !=3D disabled also evaluates to true for other non-enabled
values such as reserved or fail, and leaves mboxes and mbox-names
unpaired when disabled.  Listing memory-region, mboxes, and mbox-names
directly under required avoids these issues.

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    reserved-memory {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;
> +        ranges;
> +
> +        ssp_memory: ssp-memory@99000000 {
> +            reg =3D <0x99000000 0x02000000>;
> +            no-map;
> +        };
> +    };
> +
> +    syscon: syscon@1e6e2000 {
> +        compatible =3D "aspeed,ast2600-scu", "syscon", "simple-mfd";
> +        reg =3D <0x1e6e2000 0x1000>;
> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;
> +        ranges =3D <0x0 0x1e6e2000 0x1000>;
> +    };

[Severity: Medium]
Does this syscon@1e6e2000 node fail make dt_binding_check?

Documentation/devicetree/bindings/mfd/aspeed,ast2x00-scu.yaml requires
#clock-cells and #reset-cells on aspeed,ast2600-scu nodes, so
dt-validate rejects this example DTB.

Per writing-schema.rst, binding examples should not instantiate unrelated
provider nodes because phandles do not need to be resolvable.  Dropping
the syscon@1e6e2000 node while keeping aspeed,scu =3D <&syscon> in the
remoteproc node fixes this.

> +
> +    swvic: mailbox@1e6c0000 {
> +        compatible =3D "aspeed,ast2600-swvic";
> +        reg =3D <0x1e6c0000 0x80>;
> +        interrupts =3D <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
> +        #mbox-cells =3D <1>;
> +    };

[Severity: Medium]
Does compatible =3D "aspeed,ast2600-swvic" break make dt_binding_check?

There is no schema defining aspeed,ast2600-swvic anywhere under
Documentation/devicetree/bindings/, so dt-validate flags this node as an
undocumented compatible during full validation.

As with syscon above, removing the unrelated mailbox@1e6c0000 provider
node (and the then-unused arm-gic.h include) while keeping mboxes =3D
<&swvic 0>, <&swvic 1> resolves the failure.

> +
> +    remoteproc {
> +        compatible =3D "aspeed,ast2600-ssp";
> +        memory-region =3D <&ssp_memory>;
> +        mboxes =3D <&swvic 0>, <&swvic 1>;
> +        mbox-names =3D "vq0", "vq1";
> +        aspeed,scu =3D <&syscon>;
> +    };

[Severity: Low]
Does the example violate DTS node and property ordering enforced by
scripts/dtc/dt-check-style --mode=3Dstrict?

In both reserved-memory and syscon@1e6e2000, ranges appears after
#address-cells and #size-cells instead of before them.  Among top-level
siblings, mailbox@1e6c0000 follows syscon@1e6e2000 out of ascending unit
address order, and remoteproc follows reserved-memory out of alphabetical
order.

Dropping the unrelated provider nodes (reserved-memory, syscon@1e6e2000,
and mailbox@1e6c0000) resolves all of these style warnings at once.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216033659.4648=
6-1-prasanth.padarthi10@gmail.com?part=3D1
