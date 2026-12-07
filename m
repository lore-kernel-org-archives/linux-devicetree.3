Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642122;
	b=XFfdJN/t3xrbkrv1iWhagNxarvAHqiXAV38tXbCUuchwippGm4V/G6Ud7RLVA6sOGQO9
	 gE3FiwvM2C3LHXK8/luTqJ7bPJgEouOZMpANxemy14cdSDkGbZ1dgwi3HcpxCUpOqS112
	 Wb8o+TufBB/iO6IER8Fap/lkj+rxeJeSGWjTknk2k/q/kSpBq6XlEjEJcCMf6LROW3LsQ
	 CtG4rp7+rNH65PNn25SySaYdzIn7Ni7PJruppo+xdE7xb6UsDhC3pHFByhUNIzs4/vO12
	 zJYcvYn04FH73HICDa5YCGtHDEL9VEJFJucEyPDA8EtYWNn5jXmJHMalBTUqyz18mLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642122;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=S/n9XoVw8MqffWxEd2OyUh5/0yMGTWn3yxwynd9iics=;
	b=5LkKjCt5z5xsl1nk7Ty+ogDSYl8MEK0neVyYuQxdCmK8/zAgf4hz8ucvF4IFIyzpx7o5
	 5PlbuLdGw1st5EZs2sAC2a6Ebq5hd5vLUqORA18xk0nzvPHdpAbHQurXPdcsm+wHV9iiF
	 ZHWdmaDYwqAextKR6NT0YNSpRD0WHHOTjnAcHPSsadu1d9PS0yXVdZXcQAWNDTFo/XWj0
	 qBdMn5P+M4jcyoOJAHZRFvgNyPkWkBSb5gWXhJDJRjR4uZNaxIBT9MANgYcySgd40lqFC
	 tM7KpC54LcpKAGIVZfoOjbGoajyHUqtRViUmZpnKhxOjfd6sq57Top2OB/tspFoPOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKVyt89m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E223606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 11:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKVyt89m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2AD81F0093B;
	Mon,  7 Dec 2026 11:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642122;
	bh=S/n9XoVw8MqffWxEd2OyUh5/0yMGTWn3yxwynd9iics=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZKVyt89m3QS3xO2INEHKIFdzdgxSqhc6qKQE1kxXuUrwn/FHQfD435NnCiWWPF4Z9
	 0VOvvyqO23CoGa101j/Z/M+l/OsGM10LiWRoLIkbIObXz4hyDbsMma8Mck02zb3aSA
	 qdiWY2QUAC1kFhypPWVhjMPyN84eWOUhmpE+zyfrFVlviNBRyVlKPf8L84fE//2Nke
	 HX6RL6amaYrztqtSToyvvnZE/km7Xtnm+oN0aT8+HenE5FJKlZBSzM+10pPlWm8YuR
	 I0bMGyDqUKwIPDdaeA9d9Y0078fzuFCTWDd+vvKTJV57MmUB7uFBXZcdZNMDDqaK6M
	 0lKEcMOD+KE0g==
Message-ID: <sashiko-outbox-253878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-1-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
 <20261207-nvmem-byte-mask-for-split-macaddr-v6-1-a2598b14abbb@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:15:21 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: nvmem: MAC-only layout blocks other cells and
  splits QFPROM
- [Medium] dt-bindings: nvmem: mismatched cell unit-addresses and
  decimal-only regex
- [Low] dt-bindings: nvmem: off-by-one reg size bound for qcom,byte-mask
- [Low] dt-bindings: nvmem: trailing whitespace in
  qcom,efuse-eth-mac.yaml
--

commit bcf67e2cadfceb286bd23d62597e5544611596b2
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

dt-bindings: nvmem: layouts: add Qualcomm eFuse Ethernet MAC layout

This commit adds a Device Tree binding for the Qualcomm eFuse Ethernet MAC
NVMEM layout, registers it in nvmem-layout.yaml, and adds the
qcom,nord-qfprom compatible to qcom,qfprom.yaml.

> diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-e=
th-mac.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-et=
h-mac.yaml
> new file mode 100644
> index 0000000000000..5c87b2ebd6301
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.=
yaml
> @@ -0,0 +1,93 @@

[ ... ]

> +patternProperties:
> +  "^eth[0-9]+-mac@[0-9]+$":
> +    type: object
> +    description: Ethernet MAC address cell
> +
> +    properties:
> +      reg:
> +        maxItems: 1
> +        description:
> +          Physical span within the NVMEM device as <offset size>. The
> +          size declares the byte range from which MAC bytes are selected;
> +          the highest set bit index in qcom,byte-mask must not exceed si=
ze.

[Severity: Low]
Should this say "must be less than size" (or "must not exceed size - 1")?

qcom,byte-mask uses 0-based bit indices for bytes 0 through size - 1, so a
bit index equal to size addresses one byte past the reg span and is
rejected by the driver with -EINVAL.

> +      qcom,byte-mask:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        minimum: 1
> +        description:
> +          Bitmask selecting which physical bytes within the reg span
> +          contribute to the 6-byte output MAC address. Bit i set means
> +          byte i of the span is included; selected bytes are compacted in
> +          ascending bit-index order and remaining output bytes are
> +          zero-filled. The number of set bits must not exceed 6. Absent=
=20
> +          when all 6 bytes are contiguous.

[Severity: Low]
There is a trailing space after "Absent", which triggers a trailing
whitespace error in scripts/checkpatch.pl and a warning on git am.

[ ... ]

> +additionalProperties: false
> +
> +examples:
> +  - |
> +    soc {
> +        #address-cells =3D <2>;
> +        #size-cells =3D <2>;
> +
> +        efuse@360d4320 {
> +            compatible =3D "qcom,nord-qfprom", "qcom,qfprom";
> +            reg =3D <0x0 0x360d4320 0x0 0x8>;

[Severity: Medium]
Does restricting the layout solely to eth[0-9]+-mac cells with
additionalProperties: false prevent other QFPROM cells from coexisting on
the same nvmem provider?

An NVMEM provider supports at most one nvmem-layout child container via
of_nvmem_layout_get_container(), and direct child cells are deprecated.
As shown in the example, this forces carving a QFPROM block into a
synthetic 8-byte qcom,qfprom node just to attach the layout driver.

Supporting both generic fixed cells and masked Ethernet MAC cells in one
Qualcomm QFPROM layout binding would let the full QFPROM node use a
single nvmem-layout container without splitting the hardware block.

> +            nvmem-layout {
> +                compatible =3D "qcom,efuse-eth-mac";
> +                #address-cells =3D <1>;
> +                #size-cells =3D <1>;
> +
> +                eth0-mac@1 {
> +                    reg =3D <0x0 0x6>;
> +                };
> +
> +                eth1-mac@2 {
> +                    reg =3D <0x0 0x7>;
> +                    qcom,byte-mask =3D <0x5f>;
> +                };
> +            };

[Severity: Medium]
As reported by Rob Herring (Arm) on v5 [1], do the unit addresses @1 and
@2 contradict reg =3D <0x0 ...> here, and does the decimal-only pattern
^eth[0-9]+-mac@[0-9]+$ reject valid hexadecimal offsets?

Unit addresses must match the reg base address and use lowercase hex
digits per dts-coding-style.rst, so offsets containing a-f fail schema
validation.  Changing both nodes to @0 instead triggers dtc's
unique_unit_address_if_enabled warning across sibling nodes.

Adding an optional comma sub-qualifier as in fixed-layout.yaml
(@[a-f0-9]+(,[0-7])?$) would disambiguate cells sharing a base offset while
keeping unit addresses aligned with reg.

[1] https://lore.kernel.org/r/179638952505.2348566.14750622000881517504.rob=
h@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nvmem-byte=
-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com?part=3D1
