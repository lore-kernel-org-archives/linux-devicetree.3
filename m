Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926404;
	b=0RbhqrrZb1SZjeVo0u0PqA2R8R1mQJiRZ8qPjYXg6EGuSyw4WflXn+uxlj8lWm35d+TK
	 mr6ornh1oo7vXkMlGDNuiSaM9lhh0EXRbmFat/wy/Zy0am6doYb3Qnvzr0Yf5HT+9K7MC
	 U0TJeCSZNYoixID449jomKVulXZtDmgk3ZUd2b05ExHHWk18vE4BsC8ofdXT7RQxdPlOk
	 Na4QH4lVzhoNMbA/cIfTlJJrxpFDL5UY3Fq0vTYNTxinpuHYzAyHLtJdxOhNyg4sAKxRh
	 UsWAq9RW3/WGPP5dpF1R5KPsEwVrBk9DSPeNZTEn0+VZIIrolUfDtG42pNV/prvpy9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xXc40gA1cMRBApzM9GGRdnUKzCnw+J4Gu9O86dNKC6s=;
	b=B6XDFkF9p0jbtxvB/mSFbMqLnhfy7yow4cro075b8zpG+gKT9TXpqEHaBMWoW4EdF0Hj
	 IGw4xA9Z1mk/GR6p0OluXUssgXm8PJ58+RLBJTVwzUqTupcLgK3So73ocCYtyR1i2MWLS
	 WeZDBaA4+BvSadfe2j0eP8lUmqR+I2YJA9doty297wZSO+mki5EhKoYERGrM26ua8KKwe
	 0TqRDPJdKIux1zBhMC8M9he06MdX3mk6KIdnayHN6/Ww3dTGo9wdw/BnpmiyK7mZ09DWi
	 4KyZuftx/xxC8MXlaimegKR8rNdYT3O68sFWwjSYmbnJFUh0E50ndI10mgeLDqSw1FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6rHyb1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA23A606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6rHyb1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E78A1F000D9;
	Tue, 22 Dec 2026 08:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926404;
	bh=xXc40gA1cMRBApzM9GGRdnUKzCnw+J4Gu9O86dNKC6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U6rHyb1+aD93M72Vxj1rANUltYjle/PNDy6kG9IB7wtrJpQL5zYyU2qN0BbNjhWDo
	 Y1mIAHoj+89MsGqIu40Wyz/07w3JwvORxBBJELhI1f+mBGkzzTX1bDgGVkTiP5iAsq
	 0X/Qpm3gdJ/Ar0ADNStAmFAnvoaUU97C2YLqL7RFREA2BBSAiQCYLea3stRRErdjhV
	 dK6eqcdcae1UkOF6Rx6CVAt4OZ356/E7zBuGwF8K3s2bclxA195hidI7U9/awuPgLl
	 7f8E2SxoSIz+CTDdosI0UrZ3XSrt+XBdZP477y9hdFcmke0am3JuBFUlDFvPcwk9j0
	 BQYLcxIKS8JJg==
Message-ID: <sashiko-outbox-283946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 10/13] dt-bindings: media: mediatek,jpeg: Add MT8196
 decoder support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222074704.2813744-11-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-11-kyrie.wu@mediatek.com>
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
Date: Tue, 22 Dec 2026 08:00:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: media: mediatek,jpeg: missing else for
  mediatek,smmu-config
- [Low] dt-bindings: media: mediatek,jpeg: iommus descriptions omit
  MT8196 SMMU
- [Low] dt-bindings: media: mediatek,jpeg: stale Reviewed-by tags on
  expanded patch
--

commit bedae36a13434e00fdfce97cd81c0e743889a12a
Author: Kyrie Wu <kyrie.wu@mediatek.com>

> dt-bindings: media: mediatek,jpeg: Add MT8196 decoder support
>
> Add the MT8196 JPEG decoder parent and hardware child compatible
> strings. Describe the mediatek,smmu-config phandle to the MT8196 JPEG
> SMMU configuration syscon used to program a decoder core's GUSER_ID
> fields, and require the property for MT8196 decoder cores.
>
> Introduce the compatible strings and their mandatory SMMU property
> together so the MT8196 decoder binding is complete in this commit.
>
> Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
> Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collab=
ora.com>

[Severity: Low]
Should the Reviewed-by tags be dropped here?  This version folds the new
mediatek,smmu-config property and its mandatory allOf constraint into a
patch whose Reviewed-by tags only covered the earlier compatible-only
version.

Per Documentation/process/submitting-patches.rst, Reviewed-by tags should
be removed when a patch changes substantially so the new ABI gets fresh
review.

> diff --git a/Documentation/devicetree/bindings/media/mediatek,mt8195-jpeg=
dec.yaml b/Documentation/devicetree/bindings/media/mediatek,mt8195-jpegdec.=
yaml
> index e5448c60e3eb5..b1dccc3c899c5 100644
> --- a/Documentation/devicetree/bindings/media/mediatek,mt8195-jpegdec.yaml
> +++ b/Documentation/devicetree/bindings/media/mediatek,mt8195-jpegdec.yaml
> @@ -14,7 +14,9 @@ description:
> =20
>  properties:
>    compatible:
> -    const: mediatek,mt8195-jpgdec
> +    enum:
> +      - mediatek,mt8195-jpgdec
> +      - mediatek,mt8196-jpgdec
> =20
>    power-domains:
>      maxItems: 1
> @@ -44,7 +46,9 @@ patternProperties:
> =20
>      properties:
>        compatible:
> -        const: mediatek,mt8195-jpgdec-hw
> +        enum:
> +          - mediatek,mt8195-jpgdec-hw
> +          - mediatek,mt8196-jpgdec-hw
> =20
>        reg:
>          maxItems: 1

[Severity: Low]
Should the parent and child iommus descriptions also be updated for
MT8196?  Both still refer only to M4U master ports in
Documentation/devicetree/bindings/iommu/mediatek,iommu.yaml, which only
covers MediaTek M4U through MT8195, whereas MT8196 uses SMMU stream IDs.

Commit "dt-bindings: media: mediatek,jpeg: Add MT8196 encoder support"
later in this series updates both iommus descriptions in
mediatek,mt8195-jpegenc.yaml to reference arm,smmu-v3.yaml for MT8196.

> @@ -69,6 +73,22 @@ patternProperties:
>        power-domains:
>          maxItems: 1
> =20
> +      mediatek,smmu-config:
> +        $ref: /schemas/types.yaml#/definitions/phandle
> +        description:
> +          Phandle to the MT8196 JPEG SMMU configuration syscon used to
> +          program this decoder's GUSER_ID fields.
> +
> +    allOf:
> +      - if:
> +          properties:
> +            compatible:
> +              contains:
> +                const: mediatek,mt8196-jpgdec-hw
> +        then:
> +          required:
> +            - mediatek,smmu-config
> +
>      required:
>        - compatible
>        - reg

[Severity: Low]
Should this allOf block include an else branch setting
mediatek,smmu-config: false?  MT8195 uses MediaTek M4U rather than the
MT8196 JPEG SMMU syscon, so without the else branch dtbs_check will
silently accept mediatek,smmu-config on mediatek,mt8195-jpgdec-hw nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074704.2813=
744-1-kyrie.wu@mediatek.com?part=3D10
