Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468296;
	b=uY9gYkMle1eAufC3chvT0w/OOyL89M3CX8i9TQPNTPBEniQu5AdgQ8RLJD9HRVFNOMjR
	 JoCrPdanRzAgDowUgUHMigD++jrU+kDs5DkgmLSIPxsH5G5eLytxKVOEzB8f5UCwChrnJ
	 ksuNwUVCheviTvRxlO/j4Zkf7QAo6P7C+bBb+8pdB1cEodel6LrML+CqYRQ0yWHpvYwTI
	 riGpKv1cw4NdncFHM51AQHPnkc09tc2dfj9Cke5NYmDpUUTY9oJ5YqheFBvl+iVJc++zG
	 eHGEw8r4LRP6htdQH3PJbwj8Crmt9p9QuM7ckJI+NkQ2Tq2CKI2ON8oB01GT2VxTWNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IQRwMmoUClPIavl+gryV17qdXVMD7LorIIX2B3DGR+Q=;
	b=ReYhhrlGnQ3a20w0M2OH44uxljtWGEdR/sJMz6NVVHAr9R3268yUv/ilAsKMuBTsyapq
	 2M7RsvScLsb5DU5uvfDdfwkoQa0jAf6fFAwf0uZv8sccfhW6a8khuL9lGrzWNN/9XTlle
	 v5QyWSFFI/6grZxFM7QR7FGqoTyiJCvEffBttT1YySlIk8bZl6uftoKl1PgkTkNGTFawM
	 kGylJocr+e7rxQvu+3s+8V5UAZxA/2tV0BF1PpdoeWe+nuIPjMWfPPyjjq4QbtCu04g+5
	 r/otY+1yMGxfs/GwouNSiyXbh+UU1eNmnC05WJvY+AMVDqLON0RuJg8lb2BBjVFLrzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjqxPTDa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9F3606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjqxPTDa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAE441F000DA;
	Mon, 28 Dec 2026 14:31:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468296;
	bh=IQRwMmoUClPIavl+gryV17qdXVMD7LorIIX2B3DGR+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KjqxPTDaCPC9JJGxiUvwi+LreAu1ztVr8hctn20Rpixe0lvbHWXZ7JL3J+qaKnykO
	 FeQeUNyhMdbtGHfGpseoi8k9TgAnEgiJypr3xp4Fg2IIOaawvrYAx3jlFPt1/9SJWV
	 xF7Yfnwp3bQbj0uUx71Tenn+QkyYPBy6J1vONoD9kHI1vhOBq200w6gPOy3RITvJoa
	 qJveQf2s4NDYyEPDXewbcXFAzCNy7ViE6LcN8Li2x0u4PsWXM3QYZC8+R1URhDScKU
	 4K0z2SwrZDx/hlvoVyoV5/J+cmPSXIjvJNvNYcycnO9tZfLc5ujOnDgkfg3m2gdI1P
	 lZH7tu7oxm32g==
Message-ID: <sashiko-outbox-290532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: phy: add spacemit,k3-usb3-phy binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Iker Pedrosa" <ipedrosa@redhat.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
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
Date: Mon, 28 Dec 2026 14:31:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: phy: invalid maxItems on ports node and
  incomplete graph schema
- [Low] dt-bindings: phy: redundant word binding in commit subject
- [Low] dt-bindings: phy: redundant unconstrained pinctrl-0 and
  pinctrl-names entries
--

commit f74e675bc01d27d877f5bcb10d57bd4a84dcec62
Author: Iker Pedrosa <ipedrosa@redhat.com>

dt-bindings: phy: add spacemit,k3-usb3-phy binding

This commit adds the devicetree binding schema for the SpacemiT K3 USB 3.0
Port A PHY, documenting its dual register regions, APB SPARE and APMU syscon
phandles, and optional Type-C orientation switch graph.

> dt-bindings: phy: add spacemit,k3-usb3-phy binding

[Severity: Low]
The dt-bindings: prefix already indicates that this patch adds a binding, so
the trailing word "binding" in the subject is redundant and can be dropped.

> diff --git a/Documentation/devicetree/bindings/phy/spacemit,k3-usb3-phy.y=
aml b/Documentation/devicetree/bindings/phy/spacemit,k3-usb3-phy.yaml
> new file mode 100644
> index 0000000000000..13fe7c95bf70e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/spacemit,k3-usb3-phy.yaml

[ ... ]

> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +    maxItems: 1
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Output endpoint to the USB Type-C connector

[Severity: Medium]
Does maxItems: 1 on ports fail dt_binding_check?

ports references /schemas/graph.yaml#/properties/ports, which is an object
schema rather than an array.  dtschema meta-schema validation rejects
maxItems on node schemas, and it does not limit the number of child port
nodes.

ports also omits required: [port@0] and additionalProperties or
unevaluatedProperties, so an empty ports node or extra port@N children still
pass validation when orientation-switch is set.

Since this PHY only has a single output endpoint to the Type-C connector,
replacing ports with a direct port property (and updating allOf and the
second example) avoids the wrapper; otherwise, drop maxItems and constrain
required and child properties.

> +
> +  pinctrl-0: true
> +
> +  pinctrl-names: true

[Severity: Low]
Are pinctrl-0: true and pinctrl-names: true needed here?

dt-schema automatically allows common pinctrl-* consumer properties even wh=
en
additionalProperties: false is set, so they only need to be listed when the
binding adds specific constraints such as required pinctrl state names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-usb3-phy-d=
river-v1-0-afedf9d632da@redhat.com?part=3D1
