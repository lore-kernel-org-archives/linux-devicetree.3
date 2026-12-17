Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534124;
	b=fs4/7JTTB7wXzE+WQB/5t8P1klQtUKfu60HQBf/mfmfyWmF0JZfZu3MLsDH5EInunR+s
	 WwoMo3z1YkhPNsJJQuTZmOJn1yaq96vWgwycUyjBpJWAyysRvC+OCF5UjTSOM+sxoMoZf
	 +YXZMUC3ZyaqJ8JR5Od0tzaGl6z0Jw4knKlBXJHJjOwT9ovFfJ5ppDegX/8gZ0dFYOQ+C
	 SqzmZ5drsofDSa4mfcW8PdZ3sRbZ9ay6dHi1FrqpVZz9eKBtaUuPQCHmWAeTT2sDqP3/W
	 7g6W6OxJ3u6Xbypho4eRiFmXkIsjsvR//5mSspFcNOy4Wp/piEOJBhDKwzjzT/9nEJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534124;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pt3cD56Ea6BUSUenoOMnI6nR6A0PnshhrXSY2wcMh/g=;
	b=j/iQZIHBgKxdk22o9y+L7GNQJUaUvgePqVJ1VwZcyZ8SY7EhgGnQaqRKoalJzXUbS0RR
	 J4fFRG2eND4Q1eVlahjkwMnoNWvcx90pplJYnTns0DPmw35r+e1oCOlkbISa8mV1ixMjX
	 B7eVDUlrsUUrmPX8YDyiKFbWh/V7Do4U7p+hYnfAXtyZ8PXIMy8WbUb+a9SNOladvgOTg
	 P0RbDdwzrciihd/K4S4p8vH95WHL0znluzjgOKRxu5pax/q3cvg1INjkqIF2RXPNylnYA
	 sgQFkybg/ICeVN57byNN9b+LrIP0fsRD1u7zVtdQ14PCVns2K036jTgrvnSs5wN6LqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQTekKgp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB92E606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQTekKgp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544211F000DA;
	Thu, 17 Dec 2026 19:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534124;
	bh=pt3cD56Ea6BUSUenoOMnI6nR6A0PnshhrXSY2wcMh/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SQTekKgpdgoKp3W4v+PXVZz+9IJscUrauDk/wilhZ+bdlmmeDAjosmOadtIpfGbVy
	 Z9ipmrOgDKLlJAAP7bu/PFZNdoJ9Zz2SxVTi5gLC64Kw6+L0xrUonww7ITYsvidJ8O
	 bOpQK9YHCHeRRhdVNsq+jgvGnrVxqXYGEy3dw1LIBMfeBM7xKJGS/jLSvxwNWexUyq
	 soOa5U3sg+qEIitJZVbN9osxDJELT1wu5uKI0R+rWFck5q3L64+Bui5TpSraLxYG1m
	 g/yFsgafwqN3PPFkV1PzY8o1JCS2TJTEX1nwVmit3CofNzKFWxMRGdkt9RVf29eBWl
	 /1MDoHaGhFWeQ==
Message-ID: <sashiko-outbox-275974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/36] dt-bindings: media: Add Qualcomm Glymur AV1E
 video encoder
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-2-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-2-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:02:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: media: artificial video-firmware child node for
  IOMMU workaround
- [Low] dt-bindings: media: undocumented multi-entry opp-hz and
  required-opps mapping
--

commit b69a690b72f1adeee84d967a189a9b19fa1aea80
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

dt-bindings: media: Add Qualcomm Glymur AV1E video encoder

This commit adds the Devicetree binding schema for the Qualcomm Glymur
AV1E video encoder block, describing its register regions, clocks, resets,
power domains, interconnects, OPP table, and a video-firmware child node
for the firmware SMMU stream ID.

> diff --git a/Documentation/devicetree/bindings/media/qcom,glymur-av1e.yam=
l b/Documentation/devicetree/bindings/media/qcom,glymur-av1e.yaml
> new file mode 100644
> index 0000000000000..add1829b91b40
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/qcom,glymur-av1e.yaml

[ ... ]

> +  video-firmware:
> +    type: object
> +    additionalProperties: false
> +    description:
> +      Stream ID of the firmware. When the OS runs at EL2 it owns the SMM=
U and
> +      has to map the firmware carveout for this stream before the secure=
 world
> +      takes the core out of reset. The stream needs a domain of its own,=
 apart
> +      from the one the OS uses for the encoder's DMA buffers, which a se=
cond
> +      iommus entry in the parent cannot give, so it is described in this
> +      child node. Not needed when a hypervisor manages the SMMU.
> +    properties:
> +      iommus:
> +        maxItems: 1
> +    required:
> +      - iommus

[Severity: Medium]
Should the firmware stream ID be described directly on the AV1E node
instead of introducing a synthetic video-firmware child node?

As the description notes, there is no separate video-firmware hardware
block; the child node exists only to work around Linux per-device IOMMU
domain allocation at EL2, which encodes an OS limitation into permanent
DT ABI.

Commit 6d3926a237b6 ("dt-bindings: media: qcom,sm8550-iris: Do not
reference legacy venus properties") and commit cc59dbb862ac ("media:
dt-bindings: qcom-sc7180-venus: move video-firmware here") rejected this
subnode for new Qualcomm video bindings and pointed to iommu-map instead.

[ ... ]

> +        av1e_opp_table: opp-table {
> +            compatible =3D "operating-points-v2";
> +
> +            opp-300000000 {
> +                opp-hz =3D /bits/ 64 <300000000 300000000 300000000>;
> +                required-opps =3D <&rpmhpd_opp_low_svs>,
> +                                <&rpmhpd_opp_low_svs>;
> +            };

[Severity: Low]
Should opp-table document how the three opp-hz entries and two
required-opps entries map to the ten clocks and three power domains, or
use a single opp-hz entry instead?

opp-v2-base.yaml leaves multi-clock opp-hz mapping and ordering to the
device binding, and drivers/opp/of.c:_read_rate() returns -EINVAL if the
opp-hz count does not match the driver's OPP clock list.  Leaving
opp-table as an unconstrained type: object omits that positional contract.

In addition, drivers/clk/qcom/av1ecc-glymur.c has only one scalable RCG
(av1e_cc_av1e_core_clk_src) parenting four CLK_SET_RATE_PARENT branches
(core, core-axi, core-apb, and noc-core-axi), so repeating the same
frequency three times is redundant and omits the fourth branch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D1
