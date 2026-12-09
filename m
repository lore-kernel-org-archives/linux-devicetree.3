Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822236;
	b=d7W0kcWFg9FqedqilF16MpXwx3wfuHWC1PGp2ft+IGJKfvEId9GC4JsNQoxkHflTf9VD
	 De2wkTrzDFiIy5XZpsFymEZpwU/0H+DH0z4IDTqhbNm0ib9f1sXLlVrTjnRdxxF1oLl9F
	 hmU8wQQRbLZ3FnWucNlj0ETidYc3umpKX0lDsMHpqijAWRXQ4qLdhM1Tr41TILudqpdZe
	 mjcSSf65wiUJLjk7fnRxqQ6xlkqHUdL5R3Y9ziXTqyIUFsi1B/A9apPcdA0gXv2Y/CHaL
	 FDCYXlkShFLD6tWlm2vm3OmrMbA4g3OuJr4jDtkNLTRHTDcYRXhIyqFLL0UeO6cAZkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xrQglcX3KitYtzXoQdhzGr/ENw9ivgaXY5SezuYw/HY=;
	b=FMQZKWWbib+BGUprBh769XrGkcuw8XbxIPw/M+S4o4Ut5PFMmPs9BbZYAFjhIEA0oDmJ
	 8zg2qEvZIiKuLxTtlBczs10t+UfxZF90GS1wwB8YGUW1voYTMrGBv2v86SE3/UBcd3FSI
	 /OsJqhgpVVi0ckRjetwU9SI6roAeY+9s8YXRZZDRf6u9hOaDrPVf+vaNdvE09uYd3gkgr
	 HCrid+C0Z7NxmdTSOp02GruIX9tkFbGRQaQvf2qODzyL1OCPdjKUAr8s+uylyfo2sfozP
	 0ZOX55Oxm/aCD5pnfGFbyDMbUHZlS7WcTMP/CfahC6pMQYFG7G/H2iv2r9JNxBVjxfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/olb+M/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF195606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 13:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/olb+M/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8996A1F0092B;
	Wed,  9 Dec 2026 13:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822236;
	bh=xrQglcX3KitYtzXoQdhzGr/ENw9ivgaXY5SezuYw/HY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S/olb+M/UQqIsGMGQvStBe6+IWvcHeLtwbtOoBglolsbQUgZ4SnLxoX6wjACoD1FY
	 yolaA7n6/Y0c14+kfUvDpQw/zS4Y0o08KyXnVzzG9Kq9l+sxeOyG4b8pX9F/C3a2hq
	 mrnJz1jknenKcOmsht6qjJ3t8RNZJt6zkqiITE29h1ME9RU/a4NtQKdjuQTdA9KH5i
	 V/iFstFWoLZ+AxDlPzQaoj5DPq/YFBItVpT3EBrgzftT8Z7FxF0U3AmtzNZdsJWn+c
	 o4Z3hBkZRFNhyQM+inAO/+2z05W8XPgsYveaBSH3/7S7CRwFcpQgFwTnXXoHemprzt
	 jYRj3j2waQsBA==
Message-ID: <sashiko-outbox-258789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/5] dt-bindings: media: mediatek: Add MT8188 AIE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Justin Yeh" <justin.yeh@mediatek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261209130227.1089985-2-justin.yeh@mediatek.com>
References: <20261209130227.1089985-1-justin.yeh@mediatek.com>
 <20261209130227.1089985-2-justin.yeh@mediatek.com>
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
Date: Wed, 09 Dec 2026 13:17:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: mediatek,mt8188-aie: iommus maxItems too small
  for LARB 12
- [Low] dt-bindings: mediatek,mt8188-aie: interrupts listed before
  clocks
--

commit 8695bdbaeb115a8dda57f8bb5dad45f834a84a98
Author: Justin Yeh <justin.yeh@mediatek.com>

dt-bindings: media: mediatek: Add MT8188 AIE

This commit adds the Device Tree binding schema for the MediaTek MT8188 AI
Engine (AIE) face detection accelerator.

> diff --git a/Documentation/devicetree/bindings/media/mediatek,mt8188-aie.=
yaml b/Documentation/devicetree/bindings/media/mediatek,mt8188-aie.yaml
> new file mode 100644
> index 0000000000000..ab888f05ae6da
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/mediatek,mt8188-aie.yaml

[ ... ]

> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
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
> +
> +  power-domains:
> +    maxItems: 1

[Severity: Low]
Should interrupts be moved after clocks and clock-names to match the
canonical DT binding property order (compatible, reg, clocks, clock-names,
interrupts, power-domains)?  The same ordering also applies to the required
list and the example node below.

> +
> +  iommus:
> +    maxItems: 1
> +
> +  mediatek,larb:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: phandle to the local arbiter (LARB) node
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +  - power-domains

[Severity: Medium]
Is maxItems: 1 too restrictive for iommus on MT8188?  In
include/dt-bindings/memory/mediatek,mt8188-memory-port.h, LARB 12 defines
four primary FDVT DMA ports (M4U_PORT_L12_FDVT_RDA_0 through
M4U_PORT_L12_FDVT_WRB_0) plus four secondary FDVT_2ND ports.

With #iommu-cells =3D <1>, mtk_iommu_config() and
mtk_smi_larb_config_port_gen2_general() only configure translation and the
IOVA bank for ports listed in iommus.  A single-entry limit will fail
dtbs_check on a multi-port node or leave the other FDVT ports unconfigured.

Should iommus allow all FDVT LARB 12 ports, be listed under required, and be
shown in examples?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209130227.1089=
985-1-justin.yeh@mediatek.com?part=3D1
