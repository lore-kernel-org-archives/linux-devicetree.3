Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400525;
	b=LyFayjq6VNMQr/L7veCTI+KZsvcKcLvHDiLGuZoAfrboni33lD9otHlgNrQDCcPZNn0b
	 g1hfQB0zK7GU0b4R8seMCyqwOG02/QLWMyR8SMs/oQ/kUUcEz5ewKybRKPT5g4QnmkD6N
	 uJlwuHbtD1Gks4Qt7sYkz3xjmj4v/9PjWpeh6wWbo3F3YYc95AP7c9kEIW0TQJTa5Ha1F
	 YOBGs66+5tE7Su8HSub3gB6p1dhyHC+ISxPcxRXWWvxjj+IdCstuzQxS2C6lvcmKrHqV4
	 vcOiHpr+9Cng88F71ZOSmc7g3UN3zu1oS3zoquKzTl1PXNGi7z8Uv+s/fXSPvUwmY6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=86+tTEHsJrVj54dLNBDkjoqBWtp4gu0Svm33TR3/18k=;
	b=ZIXFx2RR+hrbSKmgdpBblK3F66BlyMpGl3F2yIs/6bp/qFtcLHO4Fj4elXBxm6xqq0ib
	 5eQoaMRo1TfgggmYRuMndoTn7UGAEpcWt0+nYWLNNVvLkx4vrLBOt+p9T98B1+z15jd+X
	 OVCgfR1jHd75IBWCOqSr8+JRRfjnkXPujGKAGwosEEns8vXvepTxhD1GaR5tvwYmkMMoQ
	 xAEgYcrQv0anVg8SHc7w76mYO60Mr6uM8JMivyXYwp329zzr5zp7RpC2L8oIzRcC9LdeN
	 EURgInRvQtGkUG2f4kMGNrLV9zEEuUACiifD8GJIqZa4z9EbUc1sUG5mSzxYzUK6Jjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf27cKIa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6249F606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf27cKIa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5CD31F00936;
	Wed, 16 Dec 2026 05:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400525;
	bh=86+tTEHsJrVj54dLNBDkjoqBWtp4gu0Svm33TR3/18k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pf27cKIawceCzq78O+CE1gdjMvcRarqFiZqFHuOuQhJ7xI9At8ZfUEVv0ruLf3n/r
	 F26E5YLSN/miEsZl2AKdSaNe3p2gHwPkOc+0VZjDmC2PhRjpNJfsq1e9I0pykXnVxQ
	 NTLIDXOeHYd8RGX8kjUfn6EaDpifKMeyhOPNBjjYMYktSMoGJ8xSVnwYZjmEXgGWws
	 TaZGwftveLUHGqWV5J4VuhoatFSpS2ByJhzefpZdZyYihCKNQLwdGvv+XTnLSle1mp
	 PehFURKIWRkY9D8GJ/MCeVPrl00a2qiFs8dO8kNFxQWP7NMMw5ZEwmK86zkTrS2g/X
	 vTcNhYqu0gMDg==
Message-ID: <sashiko-outbox-272218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-nvmem-byte-mask-for-split-macaddr-v7-1-4dfa1b4e15d3@oss.qualcomm.com>
References: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
 <20261216-nvmem-byte-mask-for-split-macaddr-v7-1-4dfa1b4e15d3@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 05:55:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: nvmem: EUI-48-only layout blocks other QFPROM
  cells
- [Low] dt-bindings: nvmem: undocumented and 0-7 capped cell
  unit-address suffix
- [Low] dt-bindings: nvmem: contradictory zero-fill wording for
  qcom,byte-mask
--

commit 6aa91820e2623026d6e7d1522205c8531e3829cd
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout

This commit adds the DT binding schema for the Qualcomm EUI-48 address NVMEM
layout, registers it in nvmem-layout.yaml, and adds the qcom,nord-qfprom
compatible to qcom,qfprom.yaml.

> diff --git a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout=
.yaml b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
> index 3825070606511..66ebda995c58f 100644
> --- a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
> +++ b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
> @@ -21,6 +21,7 @@ oneOf:
>    - $ref: fixed-layout.yaml
>    - $ref: kontron,sl28-vpd.yaml
>    - $ref: onie,tlv-layout.yaml
> +  - $ref: qcom,eui-48-addr.yaml
>    - $ref: u-boot,env.yaml

[Severity: Medium]
Does making qcom,eui-48-addr a top-level nvmem-layout prevent other QFPROM
cells from coexisting on the same qcom,qfprom node?

An NVMEM provider allows only one nvmem-layout container
(of_nvmem_layout_get_container()), making qcom,eui-48-addr mutually
exclusive with fixed-layout.  Because every child is restricted to an EUI-48
cell without properties like bits, other QFPROM cells cannot share the node.

Carving out a sub-range qcom,qfprom node (as in the 8-byte efuse@360d4320
example) collides with qfprom_probe()'s exclusive MMIO request on a full
QFPROM node and creates a synthetic node solely for a driver.  Supporting
fixed cells alongside masked EUI-48 cells would avoid this ABI restriction.

> diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-=
addr.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-add=
r.yaml
> new file mode 100644
> index 0000000000000..fe5cb0a3bafef
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.ya=
ml

[ ... ]

> +description:
> +  Layout for reading 6-byte EUI-48 addresses (Ethernet, Wi-Fi, Bluetooth)
> +  from Qualcomm QFPROM. Each cell node declares the physical offset via =
reg.
> +  An optional qcom,byte-mask property selects which physical bytes contr=
ibute
> +  to the 6-byte output address; selected bytes are compacted in ascending
> +  bit-index order and unset positions are zero-filled. Without qcom,byte=
-mask,
> +  reg[1] contiguous bytes are read and the remaining output bytes are
> +  zero-filled.

[Severity: Low]
Should "unset positions are zero-filled" say "remaining output bytes are
zero-filled" instead?  Unset bits in qcom,byte-mask are skipped during
compaction rather than zero-filled in place, and only trailing output bytes
are zero-filled as described under qcom,byte-mask below.

[ ... ]

> +patternProperties:
> +  "^[a-z][a-z0-9-]*@[a-f0-9]+(,[0-7])?$":
> +    type: object
> +    description: EUI-48 address cell

[Severity: Low]
What does the optional (,[0-7])? unit-address suffix denote here, and why is
it capped at 0-7?

In fixed-layout.yaml that suffix encodes the 0..7 bit offset for the bits
property, but this binding operates on whole bytes and has no bits property.
In the example, eth1-mac@0,1 selects byte 0 (bit 0 of 0x5f), so the suffix
only acts as an undocumented disambiguator.

Capping it at 0-7 also rejects a ninth overlapping cell at the same base
offset even though qcom,byte-mask is 32 bits wide.  Documenting the
unit-address convention for overlapping cells without the 0-7 cap would
avoid this mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-nvmem-byte=
-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com?part=3D1
