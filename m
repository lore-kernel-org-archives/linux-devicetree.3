Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196841;
	b=KQAy89ERKolkQY/rZwaWBdwMktpABWnWP0oPm2o7/GJGNxvuWztg1jrWLM45vg6dcRCo
	 pf1Y6iyPCc2qNJq/8cy5/Hr1vv4ZRtLCiuvHrYkrU1RQ5w7H+nqEcBOSb2FkrjF/lis/+
	 bCgfJATRb5V8wbSo/H05uUKRCsJtUvYePCIWTYWActkD6v2R4ZuUW4N30B5FQL1CX0nvd
	 gwI8H5HgMExsdw+Xy4pwXFFm7CCt+BJOIMD3mkaKE0IFLGwzipeIjUYAVQA7wTzmDkhCI
	 zJhFqt4PhK6qNWWxBoyhX3+ZLobpROrL5YCq6X29YHYHwy5L76K+IHjOww67tqF8T1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VkkbFmusQW+EpSGt0iCmNZstykzNo4py3OKbneTWy7c=;
	b=37UvjfNMIAhKmeHBqsU4T9iEOhf5ZpgOeOZwZBOGgway6VrAIi9ZzCq7yvOhAe2F+IVy
	 cEohoBfQIRL2/6ZPBFm3Aas3s+rQDyLmOGDGhB1xqlvx3pHmplIECz1tmIrRaH/B4u/yU
	 +A3HqwfzuZ9usZsFZd0TJgBrPRv1Atx90QBBguFmbxJJDBHDBYtcOhAjJDSQW+/od0tCt
	 lr1d+kjiYGdttFdoBtBTQIbnnVpom5j+qnxkU094XiwGqjRSDTMEXLGXxBK67lCF4Pl/l
	 T56zduYAIqCeRsc8IZQ/jKJfp/iGct743mDNBiAQbET/Sv01ZS2N2B8GHUBpxLI8TbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="INFmFYn/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD80606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INFmFYn/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419651F00936;
	Sun, 13 Dec 2026 21:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797196840;
	bh=VkkbFmusQW+EpSGt0iCmNZstykzNo4py3OKbneTWy7c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=INFmFYn/XJ0OxAMW0faDXuGiuTjpjTGoTNpvg/ARdGrT4dc8KIpW++udvY4nM8g15
	 C3mUAlQRvZ4llDYbTIuUUNgOPGzRY82W+B5Mc5dBz3PjlcPhkT+lZvELnLUsarghE0
	 2NmP7JHdGqBMVh2dbZxejwxGfOypb6thINk7N8boKIWDAkhy+j+4TNZRxjEZiFVsyj
	 9NP7wsUqEGqs5ADv044PNoWsOHDKgDmmt4xknVjbo7sRNZsHkbkywtPpKd9dj2JjbY
	 TEnf0EPzvftd0oYy4O9klq0L0UVIu4YTlBxDrSG6i4XZSUkTdUAS7WL2DSzK45kD5V
	 HJXCxNJDLqBwg==
Message-ID: <sashiko-outbox-267269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dt-bindings: display/msm: dsi-controller: allow
 runtime reparenting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213210941.3423-1-zy349931@163.com>
References: <20261213210941.3423-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 21:20:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: display/msm: missing minItems on clock-names
  breaks 6-clock DTs
- [Low] dt-bindings: display/msm: flat 6-10 clock range allows invalid
  subsets
- [Low] dt-bindings: display/msm: commit message cites absent runtime
  reparenting patch
- [Low] dt-bindings: display/msm: assigned-clocks description
  contradicts legacy support
--

commit 21d069cab6f42ace16e4e642194950225517a7ad
Author: Yong Zhang <zy349931@163.com>

dt-bindings: display/msm: dsi-controller: allow runtime reparenting

This commit moves the SM8550, SM8650, and SAR2130P DSI controller
compatibles into a separate allOf branch allowing up to 10 clocks for
runtime reparenting, and narrows the assigned-clocks description to
SM8450 and older.

> The DSI driver reparents the DISPCC byte and pixel source clocks at
> runtime now, after the PHY PLLs have been enabled, in the accompanying
> "drm/msm/dsi: reparent the DISPCC link clocks at runtime" change.

[Severity: Low]
Does the driver actually reparent these clocks at runtime yet?  No commit
titled "drm/msm/dsi: reparent the DISPCC link clocks at runtime" is
present in this series or in the tree.

In drivers/gpu/drm/msm/dsi/dsi_cfg.c, MSM_DSI_6G_VER_MINOR_V2_7_0 and
MSM_DSI_6G_VER_MINOR_V2_8_0 still use msm_dsi_6g_v2_host_ops, where
dsi_clk_init_6g_v2() does not request the four new clocks.

> diff --git a/Documentation/devicetree/bindings/display/msm/dsi-controller=
-main.yaml b/Documentation/devicetree/bindings/display/msm/dsi-controller-m=
ain.yaml
> index e01569eb35d3b..57473196c3f64 100644
> --- a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.y=
aml
> +++ b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.y=
aml
> @@ -129,7 +129,7 @@ properties:
>      minItems: 2
>      maxItems: 4
>      description: |
> -      For DSI on SM8650 and older: parents of "byte" and "pixel" for the=
 given
> +      For DSI on SM8450 and older: parents of "byte" and "pixel" for the=
 given
>        platform.

[Severity: Low]
Should this description really be narrowed to SM8450 and older?  The
legacy six-clock form on SM8550, SM8650, and SAR2130P still uses
assigned-clocks (as do all current in-tree DTSIs for those SoCs), and
newer compatibles like qcom,milos-dsi-ctrl still require it.

[ ... ]

> @@ -385,6 +382,32 @@ allOf:
>          - assigned-clocks
>          - assigned-clock-parents
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,sar2130p-dsi-ctrl
> +              - qcom,sm8550-dsi-ctrl
> +              - qcom,sm8650-dsi-ctrl
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 6
> +          maxItems: 10

[Severity: Low]
Should this then block use oneOf instead of a flat 6..10 clock range?
Runtime reparenting in dsi_clk_init_6g_v2_9() needs all four additional
clocks together, so 7- to 9-clock subsets are invalid.

This also drops the required assigned-clocks and assigned-clock-parents
check for legacy six-clock nodes.  A oneOf splitting a 6-clock branch
(with those required properties) from a 10-clock branch would enforce
both valid forms.

> +        clock-names:
> +          items:
> +            - const: byte
> +            - const: byte_intf
> +            - const: pixel
> +            - const: core
> +            - const: iface
> +            - const: bus
> +            - const: dsi_pll_pixel
> +            - const: dsi_pll_byte
> +            - const: byte_src
> +            - const: pixel_src

[Severity: Medium]
Does omitting minItems on clock-names break validation of all legacy
six-clock nodes?  When minItems is omitted on an items list, dtschema
automatically sets both minItems and maxItems to the list length (10).

That breaks make dt_binding_check on the existing six-clock MDSS examples
(such as qcom,sm8550-mdss.yaml) and make dtbs_check on the in-tree
sm8550, sm8650, and sar2130p DTSIs.  Adding minItems: 6 or splitting into
the oneOf branches above avoids rejecting the six-clock form.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213210941.3423=
-1-zy349931@163.com?part=3D1
