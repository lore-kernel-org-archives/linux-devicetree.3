Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151540;
	b=wEQhsEXetjRgoYqEhslqB8+7yAooXUG+jLeZkkhDO+pNa5uNIqIkYI9x7AJEReNR++BW
	 ZGc76F4XOkJ1T6Dcqv1MuGzj4BTU6t2Gy6WcHSms5zHIRT4Ox/lfBO1EBgDlf3wXcyqxi
	 CNkixlL9i01u/8TG0ULXqwU1KJEEJLzI/U4/1NbNH6zF+TB8sm2txousVnm5u6/zqXjTn
	 B84VDn4iLVdJVjPTxa3chyAsbqbwb/vaXNawacOBXz0gDD7ETMbR2HTEUHXywhpWv9e12
	 kXmqDH15FQIsQUFuvvnZwFfWDnWE6/GA9ocxU9obd0y5KQWK+pCzPphQgT0jE5F/pEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TZA/ioR9J3I1fbXxnKwe7gzp+vJuF60XEVe0qBHb2Zk=;
	b=sRbprTwUdcEbfrmKhSVEjGAAvgxkX8QR5eWZRDEZvQZ5qw9XCAcJt6wnwDCYjGmeyGW9
	 2k2xKVE82e5xjexsmKz9a15yIuIQA81jk4zK1pt3yrtbpY/MVb6ko61Fnnd9mM88bcp/E
	 r09diFFvs7AeNSI1s0PuIHcyDozMakigy6rOVw+O0UUgdIPlfFbMobRoEUm/gu9E2hS3D
	 uCsRpg7wyPsOYrHm1B2nsA/5bdi+x4EjEsqI/9xg+tbWe4NUZzQhsg6BQZ5ca4efKxDa/
	 f1aYIWn1DVAzCyAf7h78jdpLAuIRFA62BeRsIdl11il9iaBl35W8T1lMUqHHRLl3uZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQOdq2Ib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C20606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQOdq2Ib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C4D1F00936;
	Sun, 13 Dec 2026 08:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151540;
	bh=TZA/ioR9J3I1fbXxnKwe7gzp+vJuF60XEVe0qBHb2Zk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AQOdq2IbVjTR+3KCW3Vj+OF9AML0LRkqMyvGtnIPSCALmD6FSWbc8G0tjygWpAiYe
	 17rzmxVXa0Y0EVJWfoXOa/1Q4h5zXpzOMd81Sp2MXORK7NSO6ZxQXmE3B5aGhvzjyQ
	 Eow6IKHDMM8TRdEcNk10dS6zY+IDUWVyDet51rlFWliBRG4vPd7l1dLXrmN/LQMduo
	 Rd02AlbsXNQiQT0j80iPIxUUq4I1wHCfAEa+CZ63xrzQzUqcUx8C2OZwuMlACuKd60
	 /k1aYtQKPqaF2tM50nZeD0zQAxcDmViaLjMmTt2qYNMZIYiY7tf4yPs/JGsSMk7q98
	 XFMUweU5p3x+w==
Message-ID: <sashiko-outbox-266461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: memory: mediatek: smi: Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-iommu-v1-1-707362ad3b10@yahoo.com>
References: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com>
 <20261213-aries-iommu-v1-1-707362ad3b10@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:45:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: mtk-smi: mt6983-smi-sub-common wrongly requires
  4 clocks
--

commit ac93b95dada2893f94355396262164330b67b437
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: memory: mediatek: smi: Add MT6983

This patch adds Device Tree bindings for the MT6983 SMI common,
sub-common, and LARB blocks, making power-domains optional for the
always-on MT6983 SMI commons.

> diff --git a/Documentation/devicetree/bindings/memory-controllers/mediate=
k,smi-common.yaml b/Documentation/devicetree/bindings/memory-controllers/me=
diatek,smi-common.yaml
> index a2544f5685fad..8d4b6fbb4d91e 100644
> --- a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-c=
ommon.yaml
> +++ b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-c=
ommon.yaml

[ ... ]

> @@ -128,12 +144,26 @@ allOf:
>          compatible:
>            contains:
>              enum:
> +              - mediatek,mt6983-smi-sub-common
>                - mediatek,mt8188-smi-sub-common
>                - mediatek,mt8189-smi-sub-common
>                - mediatek,mt8195-smi-sub-common
>      then:
>        required:
>          - mediatek,smi
> +    else:
> +      properties:
> +        mediatek,smi: false
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - mediatek,mt8188-smi-sub-common
> +              - mediatek,mt8189-smi-sub-common
> +              - mediatek,mt8195-smi-sub-common
> +    then:
>        properties:
>          clocks:
>            minItems: 3
> @@ -143,15 +173,13 @@ allOf:
>              - const: apb
>              - const: smi
>              - const: gals0
> -    else:
> -      properties:
> -        mediatek,smi: false
> =20
>    - if:  # for gen2 HW that have gals
>        properties:
>          compatible:
>            enum:
>              - mediatek,mt6779-smi-common
> +            - mediatek,mt6983-smi-sub-common
>              - mediatek,mt8183-smi-common
>              - mediatek,mt8186-smi-common
>              - mediatek,mt8192-smi-common

[Severity: Medium]
Should mediatek,mt6983-smi-sub-common be in the 4-clock gals block here?

The commit message says MT6983 sub-commons are like the MT8195 ones
(3 clocks: apb, smi, gals0) but without their clocks, yet this puts
mediatek,mt6983-smi-sub-common under the gen2 gals rule that requires
4 clocks (apb, smi, gals0, gals1).

In drivers/memory/mtk-smi.c, mtk_smi_common_probe() only ever requests
2 or 3 clocks for MTK_SMI_GEN2_SUB_COMM, never gals1, and commit
"memory: mtk-smi: Add MT6983 support" maps mediatek,mt6983-smi-sub-common
to mtk_smi_sub_common_mt8195 (3 clocks).

As written, dtbs_check will reject valid MT6983 sub-common nodes unless
they supply an unused gals1 clock.  If MT6983 sub-commons have no clocks
at all, clocks and clock-names also need to be conditionally required.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-iomm=
u-v1-0-707362ad3b10@yahoo.com?part=3D1
