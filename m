Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707234;
	b=28UnkTPmyo8wfHq8m4rEMbHQ99rPyTUo1BNBPDmuSI/ikefhwr6uN5sSVCJLkme4JxXq
	 sk8pORY02hrufYTEz+vChwVDNKWgrXh9a++ry8db5brkyQmKX2Y06scxxwbnoaw68PsMt
	 7u45edh5Beuw8M/SaMST2z/Qr+1CqaRE6OKjCNtJ/XQpVOy2EfkV4xDvNaiN3Nzj0TuyI
	 MJcbM58zQM73Zmuy4ZsIcCQhIDxCkeaD8kYCM8PPvxotugZnLATzLdtOjJzmmcXEClpGZ
	 C5xdw6eCi0/T3x3B5DMG4EYKaaONWnKR1BAnfPkWl4BMGCCukmLmDpD6t6nkx6V/KBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707234;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VWlgUqpYbeMWfEeKDJv/xOM+IfjNyIESjVZMJxmXo+E=;
	b=0rlxgS+ARxA27znA+31VwyW6yuXYcd2/Aq5Q7Fx8AhiuFTQdYH6Hkgp+r53KpAsb3N71
	 948HarwX+enBDn3BGWWI+T3KCatpep+TiOt12NxPmWqbeuhN6K22PLqPIu2H4kg97aykG
	 V3XCgO1nmouJCSjclG7axBwIg+VT78P+VQG8pSjkWtI16dIp/wIPHZUntcOzETrxMlBfM
	 bRrpIRjtr5c46lDH316LvlGX5yRPmr+I4Eid2/zjejedR6VtbJzyBluRTGsD0tQThq69q
	 itm+p7s/awUq8OaFWxlLeFHhHstb0X+A7Kbx701d+2/v7WdNsXgwA1lKdg8UJ5EJJKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caftxhPR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E870606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caftxhPR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC9351F000DA;
	Thu, 31 Dec 2026 08:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798707234;
	bh=VWlgUqpYbeMWfEeKDJv/xOM+IfjNyIESjVZMJxmXo+E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=caftxhPRUECvsGSA/sJVLyqv7fzgCocmoSkBY5Gp+DttBeHPo+DYPQTnidnQ3hRh+
	 5OfGAaHL6UdxsBiVEA6jBBCyay7SE6NGkLt1/ikVhVbtJsPhjV2EbpHZVLaDYRhOSa
	 Se2dna7sfx2Yr/5TAfg15ax2uftzB1VnBT+19JmRH4n0AzuVcSeB8YHGmdypBtJSOl
	 RmCvqFreNcb6khh6N2A+o7PD8BaAcg86tRYK2Toym3ilaYBxXESrPe9AYWukl4HpP7
	 HwLaY8SDSBtO2X6e2bS/zW2DhLArwUfh9gWTb4TfX3RH6VpK5EvIQY2OEgxggNkAn/
	 dn9fWD2LIgVcQ==
Message-ID: <sashiko-outbox-293761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 1/2] dt-bindings: soc: renesas: Describe the MFIS
 write protection lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Duc Viet Le" <levietduc0712@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261231084155.39401-2-levietduc0712@gmail.com>
References: <20261231084155.39401-1-levietduc0712@gmail.com>
 <20261231084155.39401-2-levietduc0712@gmail.com>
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
Date: Thu, 31 Dec 2026 08:53:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: mfis: forbidding #hwlock-cells encodes driver
  limit in DT ABI
- [Low] dt-bindings: soc: renesas: write-protect-lock restricted only to
  R-Car V4H
--

commit c1ba9c70f92d9ce0cb01177f7c0da74d648a68fa
Author: Duc Viet Le <levietduc0712@gmail.com>

dt-bindings: soc: renesas: Describe the MFIS write protection lock

This commit adds the renesas,write-protect-lock property to the Renesas
MFIS binding to identify a hardware lock reserved for serializing
MFISWACNTR writes on R-Car V4H, and makes #hwlock-cells mutually
exclusive with it.

> diff --git a/Documentation/devicetree/bindings/soc/renesas/renesas,r8a780=
00-mfis.yaml b/Documentation/devicetree/bindings/soc/renesas/renesas,r8a780=
00-mfis.yaml
> index 72b9fa67d1f7b..5406ab8146645 100644
> --- a/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis=
.yaml
> +++ b/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis=
.yaml
> @@ -59,7 +59,29 @@ properties:
>        of the SoC. The second cell may specify flags as described in the =
file
>        <dt-bindings/soc/renesas,r8a78000-mfis.h>.
> =20
> +  renesas,write-protect-lock:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    maximum: 63
> +    description:
> +      Index of the MFIS hardware lock reserved by the platform for all
> +      writes authorized through the same MFISWACNTR register. All writers
> +      must use this lock, including when acknowledging a doorbell.
> +      Releasing any lock in the bank also uses MFISWACNTR, so the bank
> +      cannot provide independent locks to other clients in this mode.
> +
>  allOf:
> +  - if:
> +      required:
> +        - renesas,write-protect-lock
> +    then:
> +      properties:
> +        compatible:
> +          const: renesas,r8a779g0-mfis

[Severity: Low]
Should renesas,write-protect-lock be restricted only to
renesas,r8a779g0-mfis?

The next allOf block in this binding and mfis_mfd_of_match in
drivers/soc/renesas/rcar-mfis.c treat R-Car V4M (renesas,r8a779h0-mfis)
as identical Gen4 MFIS hardware, and R-Car V4M also has Cortex-R52
real-time cores alongside its AP cores.

All four compatibles in this schema also share the same MFISWACNTR
write-authorization sequence and 64-lock bank in rcar-mfis.c, so pinning
the property to renesas,r8a779g0-mfis will reject valid R-Car V4M and
R-Car X5H descriptions during dtbs_check.

> +        "#hwlock-cells": false
> +    else:
> +      required:
> +        - "#hwlock-cells"

[Severity: Medium]
Should the binding forbid #hwlock-cells when renesas,write-protect-lock
is present?

In hardware, acquiring an MFIS lock in rcar_mfis_hwsp_trylock() only
reads MFISLCKRn without touching MFISWACNTR, and releasing another lock
only writes 0 through MFISWACNTR while holding the write-protect lock.
The remaining 63 locks stay usable in hardware.

Declining to expose the hwspinlock bank is a Linux driver and
hwspinlock_ops.unlock constraint, not a hardware limit, so encoding
"#hwlock-cells": false bakes an OS driver choice into the DT ABI.

It also conflicts with arch/arm64/boot/dts/renesas/r8a779g0.dtsi, which
sets #hwlock-cells =3D <1> on the base mfis node.  Board DTS files must
then delete #hwlock-cells to pass dtbs_check, and DT overlays cannot
enable renesas,write-protect-lock at all since they cannot delete it.

Keeping #hwlock-cells allowed (or required as before) describes the
hardware accurately while still letting the driver skip registering the
hwspinlock bank in protected mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231084155.3940=
1-1-levietduc0712@gmail.com?part=3D1
