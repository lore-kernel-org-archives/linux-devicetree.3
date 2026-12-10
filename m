Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898114;
	b=KoK+FR0MBU3v28Uulv4yOpHfLN0CDgOdH+41OVwpzPNAyXvBDVGrqs3kgO3loVepOyR5
	 OU9/Pv1NfkC6kXaI85e2wlA76xxchZd4KmJbM74DdOrelwCMwAM1415SRKEsLNc1pCB6S
	 IelWeQhrPB/1MNCKzSeQV3Pc+QQGjIE0a+pWC6snkIn+zcRxAw5f8c72GZrqr9eMtBgCg
	 ifHLDNuHxv5GL9zaHDC6/cwrxlVOcO0GkAm7b1rkjl6SJfio8r5Mo36N58/ix2otpzLIj
	 82kfy4EZAdE+NIcGxDydW8HPt1CPyXx/Ldrt/GQ4FEkZZYZ+2GjEfsByObETwEkAy+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p0MNX/v3BgfnJ9o4aZ/cIR6WIlULVkIxjA/FVpXWB6s=;
	b=Q4m52xGc0H1DDe7BoPpPp07E+9l32lidQiDL+KyGGGVeYU60ZoPthzaMHSQJTVyBM2zX
	 GyUxbj5j4sqTMyBazUae2Bu/HAivNsGm9p8zwXk8Uy3fUoaB8ZJA89v+Y0GQ5DC8vvIsG
	 3KoVdBN9HRqbBkVIBTlKUIhKHKLO+8aqJq/lQO9Qpie+I1rdwBte0MOVTGuy8Iort9GBB
	 iYBL9gd6/Rjw5b3pGy/zFgVuqlzkIUX53oAiPcgMfu7g4b4SRpqPmmkfPVgX9SPwlJ2yM
	 lNzyCQy3oKxr0cGaSnkOh+wZN/ROOZj65A5J9E4NGI3iWMIL4+v+ZTR04VsencfwQIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mg1MHEEe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68720606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mg1MHEEe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DDCD1F0092B;
	Thu, 10 Dec 2026 10:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898114;
	bh=p0MNX/v3BgfnJ9o4aZ/cIR6WIlULVkIxjA/FVpXWB6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mg1MHEEeQa80v0eckr4wrjow9yMd/Rm5jmWKXBi3kflytELe6NLMPxCWMKVDmhL/5
	 cnp2Om5Jq2rYIhS6eCstKpITLa8be0jC6SFfAcu4r0zF2qevwUVOVw3vxbIic38aHu
	 F+wuebKqgQZNzo2ZRgsa6Ug6YhoGrDcypLyK68V3TghCLAot8XwH1qMvme1fr+pOtY
	 fJl1TKNv0d9NRiVhaCklPHEEg793GFpoi4Wx7u5Vvyyc4LNfDNAf+/QZAezZefHxA1
	 JNsr/FPz3g4t9eOq3wsphHI5wdCAYFQzd2rP6deDspy0nTOd9ctpf7is/6IsXUEcj0
	 vEXxvRjpot1jQ==
Message-ID: <sashiko-outbox-260795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 1/2] regulator: dt-bindings: Document MediaTek
 MT6373 PMIC Regulators
Reply-To: sashiko-reviews@lists.linux.dev
To: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210101219.9931-2-angelogioacchino.delregno@collabora.com>
References: <20261210101219.9931-1-angelogioacchino.delregno@collabora.com>
 <20261210101219.9931-2-angelogioacchino.delregno@collabora.com>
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
Date: Thu, 10 Dec 2026 10:21:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: regulator: commit message says MT6363 instead of
  MT6373
- [Low] dt-bindings: regulator: missing minItems on mt6373
  regulator-allowed-modes
--

commit 2c5dc4c2803fafec4bf6b8bdfa347c15339732ce
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

regulator: dt-bindings: Document MediaTek MT6373 PMIC Regulators

This commit adds the DT binding schema for the regulators in the MediaTek
MT6373 PMIC.

> Add bindings for the regulators found in the MediaTek MT6363 PMIC,
> usually found in board designs using the MT6991 Dimensity 9400 and
> on MT8196 Kompanio SoC for Chromebooks, along with the MT6316 and
> MT6363 PMICs.

[Severity: Low]
Should "MT6363 PMIC" in the first line be "MT6373 PMIC"?  The subject,
filename, and compatible string all document the MT6373.

> diff --git a/Documentation/devicetree/bindings/regulator/mediatek,mt6373-=
regulator.yaml b/Documentation/devicetree/bindings/regulator/mediatek,mt637=
3-regulator.yaml
> new file mode 100644
> index 0000000000000..f5bbed54102f7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/regulator/mediatek,mt6373-regulat=
or.yaml

[ ... ]

> +  "^vbuck[0-9]$":
> +    type: object
> +    $ref: regulator.yaml#
> +    properties:
> +      regulator-allowed-modes:

[ ... ]

> +        maxItems: 4
> +        items:
> +          enum: [ 0, 1, 2, 3 ]

[ ... ]

> +$defs:
> +  ldo-common:
> +    type: object
> +    $ref: regulator.yaml#
> +    unevaluatedProperties: false
> +    properties:
> +      regulator-allowed-modes:

[ ... ]

> +        maxItems: 2
> +        items:
> +          enum: [ 0, 2 ]

[Severity: Low]
Should regulator-allowed-modes also specify minItems: 1 in both the buck
and ldo-common definitions?

In dtschema, setting maxItems without minItems defaults minItems to
maxItems.  As written, dtbs_check requires all four buck modes or both LDO
modes to be listed and will reject any board DTS that restricts
regulator-allowed-modes to a smaller subset (such as <0 1 2> on a buck or
<0> on an LDO).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210101219.9931=
-1-angelogioacchino.delregno@collabora.com?part=3D1
