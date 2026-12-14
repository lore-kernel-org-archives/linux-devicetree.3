Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255967;
	b=CZV8p6TwiivygQQ1F6Bfl02g4hqfWX0Q4LtVS9MCShgyK0zgogTJeWjwiIblp8s3WqB2
	 IKMnVUWg0DFjloez5H6PMbhkN3kqzyD8huRwsAYAE5biis4RkNn5T8qwvlJ5c/pV4u8+z
	 wXy5YU/mFZgUUsH3UhuZ1ChNnx5GXHwh01LiooRB4DCTsDv2May/rq1phylryFJfBpSNw
	 WUNcuK7tZ17aSivfGAY6IzpS9t3Z+0tFUllS0J+He/bZd4dTx9OsCgr92FbE/TafQgacC
	 0odWkxte0bPWnK0UL/25zu0XxkvO2FhHDYMKOMadfOkyZDt/eFDqVS/sbipwc7EEc/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ciq/AQ97c13ZGFgp6WOBbjt2OHsLDJaixmH4W/4pNHE=;
	b=fXkGRLvLOkgywDmzBOKXNZeaW1H1lYxuJ67H5/ECozlqe84LSLoUtWtui9wY0pKdTFWT
	 kUFL9XKNtPSCGJfbP3bNm90jZ1RhT8Fif9nTSJSWF+OVCqQTZNjSh9w9WsoeeHX8tfsi7
	 kuJRHX+BB2MDeSASmxg5hqzEMieynddab91nNAY2SW2wYsUyGufrpGuErpfed1OVh08Ba
	 eGRZsz1r4SaSDifyX/cRGycVOxooojRubquUjqdqvitTWrQCgjBkY5xtyYNY4Lf25umd7
	 0V2j/N6a2zAq4hsc0TTqj3JFHM1yjtSWgao+u1MYtz8aore/qF+n9n2wOPQvy3CR9FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRtWfSxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70775606A32E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRtWfSxc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37101F01566;
	Mon, 14 Dec 2026 13:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255967;
	bh=Ciq/AQ97c13ZGFgp6WOBbjt2OHsLDJaixmH4W/4pNHE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TRtWfSxcGd5GDuWkaKxCtdMBtBQeW9YvnqicBhii0gu+LuHAqrPjDrqkvvITZ/dtL
	 RAzcN45BJt3KJz2GPlkApB59mtnNP1sNRPL8X1c4gjuAz5zoBXvyOIuHQwt72r5qkU
	 ddqx60N4NrGHHcc2J3kJMaoVorhVwlfOu2IbHbQN9+NLzRblAK5NSHzRqamlpLskmJ
	 cOWyshImgbG2m6sWtwiLyBYSTG1qh/VvOAfJaadkHj/FoPFxRtayiuy/FIp9rO/5mH
	 0P7XsIaH7RRnctNh4v6C0eZeBaunji5y2X6FM0uglr9DGyj/NUFyXKYa7Of7/R6KJD
	 /FLcpOcOmDVNA==
Message-ID: <sashiko-outbox-268635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 1/2] regulator: dt-bindings: Document MediaTek
 MT6373 PMIC Regulators
Reply-To: sashiko-reviews@lists.linux.dev
To: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214133710.2161662-2-angelogioacchino.delregno@collabora.com>
References: <20261214133710.2161662-1-angelogioacchino.delregno@collabora.com>
 <20261214133710.2161662-2-angelogioacchino.delregno@collabora.com>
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
Date: Mon, 14 Dec 2026 13:46:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] dt-bindings: regulator: commit message says MT6363 instead of
  MT6373
- [Low] dt-bindings: regulator: vsys-ldo3-supply lists unsupported
  vmch-eint nodes
- [Low] dt-bindings: regulator: missing minItems on
  regulator-allowed-modes
- [Low] dt-bindings: regulator: LDO mode 0 description refers to
  switching frequency
--

commit 36693c61939c8f2ddf9cfd6b6a7942f9f0a80981
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

regulator: dt-bindings: Document MediaTek MT6373 PMIC Regulators

This commit adds the Devicetree binding schema for the regulators in the
MediaTek MT6373 SPMI PMIC.

> Add bindings for the regulators found in the MediaTek MT6363 PMIC,
> usually found in board designs using the MT6991 Dimensity 9400 and
> on MT8196 Kompanio SoC for Chromebooks, along with the MT6316 and
> MT6363 PMICs.

[Severity: Low]
Should the first MT6363 here be MT6373?  The subject and binding file
document mediatek,mt6373-regulator, and MT6363 is already listed at the
end as a companion PMIC.

> diff --git a/Documentation/devicetree/bindings/regulator/mediatek,mt6373-=
regulator.yaml b/Documentation/devicetree/bindings/regulator/mediatek,mt637=
3-regulator.yaml
> new file mode 100644
> index 0000000000000..b7ce36efe8e7c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/regulator/mediatek,mt6373-regulat=
or.yaml

[ ... ]

> +  vsys-ldo3-supply:
> +    description: Input supply for vmch, vmch-eint-high/low

[Severity: Low]
Should vmch-eint-high/low be dropped from this description?
patternProperties only permits ^vmc(h)?$ and additionalProperties is
false, so dtbs_check will reject vmch-eint-high or vmch-eint-low child
nodes if a board DTS defines them based on this description.

[ ... ]

> +  "^vbuck[0-9]$":
> +    type: object
> +    $ref: regulator.yaml#
> +    properties:
> +      regulator-allowed-modes:
> +        description: |
> +          Allowed Buck regulator operating modes. Valid values below.
> +            0 - Normal mode with automatic power saving, reducing the sw=
itching
> +                frequency when light load conditions are detected
> +            1 - Forced Continuous Conduction mode (FCCM) for improved vo=
ltage
> +                regulation accuracy with constant switching frequency bu=
t lower
> +                regulator efficiency
> +            2 - Forced Low Power mode for improved regulator efficiency,=
 used
> +                when no heavy load is expected, does not limit the maxim=
um out
> +                current but unless only a light load is applied, there w=
ill be
> +                regulation accuracy and efficiency losses.
> +        maxItems: 3
> +        items:
> +          enum: [ 0, 1, 2 ]

[Severity: Low]
Should regulator-allowed-modes also specify minItems: 1 here and in
$defs/ldo-common?  In dtschema, setting maxItems without minItems on a
uint32-array defaults minItems to maxItems, so dtbs_check will reject
board DTS files that allow only a subset of the 3 buck modes or 2 LDO
modes.

[ ... ]

> +$defs:
> +  ldo-common:
> +    type: object
> +    $ref: regulator.yaml#
> +    unevaluatedProperties: false
> +    properties:
> +      regulator-allowed-modes:
> +        description: |
> +          Allowed LDO regulator operating modes. Valid values below.
> +            0 - Normal mode with automatic power saving, reducing the sw=
itching
> +                frequency when light load conditions are detected

[Severity: Low]
Should this mode 0 description for LDO regulators drop the reference to
reducing switching frequency?  Linear LDOs do not switch; this text
appears to be copied from the buck regulator section above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214133710.2161=
662-1-angelogioacchino.delregno@collabora.com?part=3D1
