Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418303;
	b=oSI1dZrT8iZS8uTmrbulkIr2rPqYeEJmsPUdZTj+RM2xR2gQRns7FNON9WUeRKhA1ovt
	 BfL0+RXvzqmZnFM59inyMGyVbENQMV3655M7Yc2rhGaKn6Pf6B1u36oH+8lEOoIjrtwCG
	 XKhqGQ0f9KzPAZBJeAoF5pHIh+dg/iEhiDxqN1g7N6gdkokeicwJKGvBigOW5RVCGof8W
	 IxN7cyxhyTzJ8PORFqV1dYkKktjTDgoyuPGZS9gRAkgAaobP9AHy7VSNQL0uXJKKPEpZ9
	 dJd1PbbYtGXReS+ySCPmZ/CFrDmtZn5JWuu0qaG7sRyJgxg/ngfEMKQ4eU6eqN5HSig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6DMO+xy1fWgAJbFxMJ9j8qw4azJ5xJ339eJv07hdV1w=;
	b=DeZ3tA9++7BzEAU1i+fNlw3oIJW8bG8L3NCGXCXzyyWjs8pHXWODHgQv3XK5fLp98092
	 EhCcI6c1Q12bXrjemyJPtG2YMALhQVcMxXHe15eY6rUfC77HROGQ7lmXukDvgRMG78k64
	 TRFLBUniIK8XIvSSvognllQfg8qy8b4tdJI55BssKlIVkuuBROXEUdBq/4l4ZoA1MkaT0
	 D1s3c2eI7TMTY9knd2DKPGWJwBhxMyF5QlGFqKZTpvZ3AyrFq6cUPMuNhV8R3V9s0Y56w
	 JvhuKBqytePzgGmsvc1n1WdpLqYZuXjwqG3GBwepHKqmK9yI0qhphzkeHHhiuMAo5XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYYJUrM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36BB606A32E
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYYJUrM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1C51F0156C;
	Wed, 16 Dec 2026 10:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418303;
	bh=6DMO+xy1fWgAJbFxMJ9j8qw4azJ5xJ339eJv07hdV1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bYYJUrM6UYvQX37m+Bik6QqNxC40j9biwgi8HVcPc7Gir85OxEcGr2uml7Z4e/WPy
	 DfIxjRlpgr71zJBHZriy2yH+fTMESs9UgiO4n0GK22j2FFpI6VYRuhFXV7d9C3H9d9
	 upfu91U586nt2eElC/SQkH425iBItDPhruAHF9h15wqUMd2uqixLYoWy5OsWeK/oQI
	 h0v7IPvtzWFVIm3awYSKFF3v8fJvxbJWH/4T/sp+CWJQtsJraYr1h9QrsfwvW+J9WV
	 /yKgZzF0O2LubPkv4oyuyVebvaJHcict2kNVcV2xSbSiGQeGs5e9dUWKQeybX6ymr0
	 x8Iu4wfkrcUcw==
Message-ID: <sashiko-outbox-272802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/5] dt-bindings: media: mediatek: Add MT8188 AIE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Justin Yeh" <justin.yeh@mediatek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261216103924.1202381-2-justin.yeh@mediatek.com>
References: <20261216103924.1202381-1-justin.yeh@mediatek.com>
 <20261216103924.1202381-2-justin.yeh@mediatek.com>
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
Date: Wed, 16 Dec 2026 10:51:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: mediatek,mt8188-aie: iommus omitted from
  required and examples
- [Medium] dt-bindings: mediatek,mt8188-aie: LARB 12 clock misplaced in
  AIE binding
- [Low] dt-bindings: mediatek,mt8188-aie: obsolete mediatek,larb
  property added
--

commit 0d8102d9d942084c90f1c8b50eeebd639c2b261d
Author: Justin Yeh <justin.yeh@mediatek.com>

dt-bindings: media: mediatek: Add MT8188 AIE

This commit adds the Device Tree binding schema for the MediaTek MT8188
AI Engine (AIE) face detection accelerator.

> diff --git a/Documentation/devicetree/bindings/media/mediatek,mt8188-aie.=
yaml b/Documentation/devicetree/bindings/media/mediatek,mt8188-aie.yaml
> new file mode 100644
> index 0000000000000..5ed08077e194a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/mediatek,mt8188-aie.yaml

[ ... ]

> +  clocks:
> +    items:
> +      - description: clock for imgsys main ipe
> +      - description: clock for ipe fdvt
> +      - description: clock for ipe smi larb12
> +      - description: clock for ipe top
> +
> +  clock-names:
> +    items:
> +      - const: img-ipe
> +      - const: ipe-fdvt
> +      - const: ipe-smi-larb12
> +      - const: ipe-top

[Severity: Medium]
Should the SMI LARB 12 clock gate (CLK_IPE_SMI_LARB12 / ipe-smi-larb12)
be removed from the AIE binding?

CLK_IPE_SMI_LARB12 clocks the shared SMI LARB 12 block rather than AIE
itself, and ipe-smi-larb12 bakes the MT8188-specific LARB index into the
DT ABI.  On MediaTek SoCs, LARB clocks belong on the independent
mediatek,mt8188-smi-larb node alongside its power domain and resets.

Once AIE declares its LARB 12 ports via iommus, mtk_iommu creates a
runtime PM device link to larb12 so mtk-smi manages its clocks and
clamp/reset lifecycle automatically.

[ ... ]

> +  iommus:
> +    minItems: 1
> +    maxItems: 8

[Severity: Medium]
Does iommus need to be listed under required, shown in the example node,
and documented for MT8188's 8 LARB 12 FDVT ports?

Leaving iommus optional lets AIE nodes without LARB 12 / vpp_iommu port
mappings pass validation.  Without iommus, mtk_iommu_probe_device()
never links AIE to LARB 12 and mtk_iommu_config() never configures IOMMU
translation or Region 2 bank settings for the FDVT DMA ports.

Without that LARB 12 link, mtk-smi also skips MT8188's secure-world port
configuration and clamp/reset handling on power-domain transitions,
breaking AIE DMA.

> +
> +  mediatek,larb:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: phandle to the local arbiter (LARB) node

[Severity: Low]
Can mediatek,larb be dropped from this binding?

Commit 6d0990e6e844 ("media: dt-binding: mediatek: Get rid of
mediatek,larb for multimedia HW") removed mediatek,larb from MediaTek
multimedia consumer bindings because mtk_iommu_probe_device() discovers
the LARB from iommus and creates the runtime PM device link itself.

No in-tree driver parses mediatek,larb, and sibling MT8188 bindings
(such as mediatek-jpeg-decoder.yaml) explicitly disallow it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216103924.1202=
381-1-justin.yeh@mediatek.com?part=3D1
