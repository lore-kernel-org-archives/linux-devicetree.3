Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926771;
	b=RpNZHx6bGtTEte/sg/l4zxbThOLxAv9TjHwckXGQzC8Hx+5q/QKFVDsu+7aeFZx4V0Vf
	 kkTC/OtYDw6JJkTIvkgFI0WwaiPH0etwVi7T0ACpnFHbOMM/RMOaA7B/BpEBIXwXC4eXR
	 1ge+ns6T0BX5VBeY9ixP3ZKllfeV0mWUoslNAs92BzzMreN06Aex9LGZTOXb0k8GiC1eE
	 ZWTcDp83ilErJQ22Uc6BslFFyZ4Rym+61OjYN7Hk8k+e5a75R++bnLe8FDDkxWEw7YuE4
	 NSlsEma6E1tkQ4I95db4ABQHDuuLzfrWQK3hBhN+JK9ycsjhm+5yX8pLpxuiYvWVkuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MNi8Ns4PdxZGMYPWqtod31K7GXJnYUO2WAPeLRPR4iI=;
	b=qWRz49csjw02T+s2eerje3fOgN7eH0XUAq9101VtK3r4bPJkZcK0iRjNebCvFHll/ez1
	 pfGJ3Ua78A0yLPWRsCg4ZtBvpe5/mEFFx8bBLnBazfol9FOR8eqsFOOVhp/I+WuJGnFla
	 AfRP5acjM6TJrqkBr1rEM5PhK+KLPA21OkjMo4qwRwNnVOLdWdWhEgOdBECXMbzKt5zy7
	 3hEnFd/kPlvtktnIYaPHDMi5z7rwetV1iE/GJ15lWxTFd8GAHcxtR7bFOMGhWO8WUXPUY
	 NiBKdd7gnTKMPWvn6b4IDZOZoR6q3m282bqBxsCCzwlOJeVY61d8Ei1jKUFJ2jcHS9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSjVTpVI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A603E606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSjVTpVI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314FB1F000D9;
	Tue, 22 Dec 2026 08:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926771;
	bh=MNi8Ns4PdxZGMYPWqtod31K7GXJnYUO2WAPeLRPR4iI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dSjVTpVI5ophx+wy2whVHh95N4fS/bbOP1iMflRzSkzt1amg2IwwC6yQAvXZM/TGs
	 1ElCkkeVBipvhlbSHMUt/Qp/4pJKrMLhhh6MCU9Ivww2tkDnKDzikW6elbwC6Zby4G
	 T2fZcTdij32P7EyAUETHNVXaS2caHiKWxWg+Glh+lJ7Dkq8Pw6bbqPdQmGEbo/Iaoi
	 MMIRCjOwzAUn+qpqz1aUpmPNJOc0V7IrLaeiUczJwj5LMZb80Xnsq3yWdhfJosvMBk
	 jjret81cQ85YmwQbbRqUQ2wEIQfV3osTDiYBjnws7S4eovlr35v/GZF+LZEe6kPS0j
	 FRFbPM3BYKSgA==
Message-ID: <sashiko-outbox-283957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 11/13] dt-bindings: media: mediatek,jpeg: Add MT8196
 encoder support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222074704.2813744-12-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-12-kyrie.wu@mediatek.com>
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
Date: Tue, 22 Dec 2026 08:06:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: media: mediatek,jpeg: missing else disallowing
  smmu-config
- [Low] dt-bindings: media: mediatek,jpeg: parent iommus lacks minItems
  for MT8196
--

commit e63902e26275c8147497c7a5e3e3fb00bfdbf627
Author: Kyrie Wu <kyrie.wu@mediatek.com>

dt-bindings: media: mediatek,jpeg: Add MT8196 encoder support

This patch adds MT8196 compatible strings, updates the parent and child
iommus descriptions for SMMU stream IDs, and adds the required
mediatek,smmu-config property for MT8196 encoder child nodes.

> diff --git a/Documentation/devicetree/bindings/media/mediatek,mt8195-jpeg=
enc.yaml b/Documentation/devicetree/bindings/media/mediatek,mt8195-jpegenc.=
yaml
> index 596186497b684..46597003e0659 100644
> --- a/Documentation/devicetree/bindings/media/mediatek,mt8195-jpegenc.yaml
> +++ b/Documentation/devicetree/bindings/media/mediatek,mt8195-jpegenc.yaml

[ ... ]

> @@ -22,9 +24,11 @@ properties:
>    iommus:
>      maxItems: 4
>      description:
> -      Points to the respective IOMMU block with master port as argument,=
 see
> -      Documentation/devicetree/bindings/iommu/mediatek,iommu.yaml for de=
tails.
> -      Ports are according to the HW.
> +      Phandles to the respective IOMMU blocks. For MT8195, the argument =
is
> +      a hardware master port; see
> +      Documentation/devicetree/bindings/iommu/mediatek,iommu.yaml.
> +      For MT8196, the argument is an SMMU stream ID; see
> +      Documentation/devicetree/bindings/iommu/arm,smmu-v3.yaml.

[Severity: Low]
Does the parent iommus property need minItems: 1 for MT8196?

Without minItems, dtschema treats maxItems: 4 as requiring exactly four
entries.  MT8196 uses SMMUv3 stream IDs rather than four separate M4U
ports, so dtbs_check will reject mediatek,mt8196-jpgenc nodes with fewer
than four entries.

[ ... ]

> @@ -69,6 +78,22 @@ patternProperties:
>        power-domains:
>          maxItems: 1
> =20
> +      mediatek,smmu-config:
> +        $ref: /schemas/types.yaml#/definitions/phandle
> +        description:
> +          Phandle to the MT8196 JPEG SMMU configuration syscon used to
> +          program this encoder's GUSER_ID fields.
> +
> +    allOf:
> +      - if:
> +          properties:
> +            compatible:
> +              contains:
> +                const: mediatek,mt8196-jpgenc-hw
> +        then:
> +          required:
> +            - mediatek,smmu-config

[Severity: Low]
Should this allOf block include an else branch setting
mediatek,smmu-config: false?

mediatek,smmu-config is specific to MT8196, as MT8195 uses the MediaTek
M4U IOMMU rather than SMMUv3.  Without an else branch, dtbs_check will
accept mediatek,smmu-config on mediatek,mt8195-jpgenc-hw nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074704.2813=
744-1-kyrie.wu@mediatek.com?part=3D11
