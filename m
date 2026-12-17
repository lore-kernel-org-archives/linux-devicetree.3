Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496621;
	b=SXmVAU7uqTo8ILBOcunqzRofNg7u9gR3yk7xIXYrAYLHMvk7snJOvdJg7WGwUbdthrw6
	 6QgV4ggRptLEjcLbPJ/KKGcD/KpgPE8uiiSoVyDX7WHV6BortyipeKysUpAWCGWYYXenZ
	 CnztSQkBL1sy+RaR5Alvd49WugkpJIhTTCnVJxGMMomIBhW/mAwp3Dh2Q8kjZV6222zuj
	 hV/qpE41DrMjkQMHnOezEj4Exuy1u2FpjkZYTm80bIx2jSj96Kno0ySNpslgspAaCB7Fd
	 wY0fyTTyKqp5BIM44x8ldYHpbB7/bZ/rdUD9VnF2z8u+wsHvoBSZP9D1KffKntdhWSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xvllM/otcF5t5/iX45nM96jUJGczm1oWz8PCRkrtn4o=;
	b=42Znr5Q24gO0i+bO39G7phxA/w2ChiiVNjK9w5AKdrZpOOJkZH8bq4nqr8RthmR5DzpR
	 GHudJNdfGsK5Y6MV8GGvvdPGed+ZGhcNDiaj92dVkqse+zop6+0jhesZsKeRe6JK2WChb
	 7XXqYaLLriXR6Q2XgJWSzbBZdPY2qDRtDQU6+k74HeV/0y8oGcLUgRvUZgAtzygtzSDrZ
	 /7+ftvIgENNjAtIcnw7hQF/s3ovuw7JMOZ7fLygXdCn57q+b8arwdPqz1ojacb88u1B0v
	 dfmxiL71OZEso4l8dHW78WMI0huHRyUrDcIhbxljmCkpKMkWFV+viz8NhEMNjWZ6CFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNiCheT4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68793606A683
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNiCheT4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD3D21F00936;
	Thu, 17 Dec 2026 08:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496621;
	bh=xvllM/otcF5t5/iX45nM96jUJGczm1oWz8PCRkrtn4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oNiCheT4Quv0LIgQgXkNhcGXpr+K8tU+vdB3pF3SA+mKdIZKI/Wi6Qr2d6DlULHEX
	 eluAk0sjK+tjLXpy+uVFoJRIdngfTBepTSTCMisVSp/JMKnd16iXatszRr7z93k0Sp
	 bU6VoYy1u2XOcYKP/ZmekjE6UAOPb+Y0ddqEM42YUyoHyR7hf3eelthFgIb6+q5c8x
	 qExbbUqvguYLdCzrjrpO9Kc6k4I+KZb0ygEtdKBz7lchQgGmul9uyo4mMZV4mjeDOf
	 MzVdAOFJUa21RVSimmLPLarnUjktXPBI/teC3Yvxsh38K6GJ4SbZVcaDL2QysnOfFw
	 AuiK6CRDhNcRA==
Message-ID: <sashiko-outbox-274789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-nvmem-byte-mask-for-split-macaddr-v8-1-fe594aaa9653@oss.qualcomm.com>
References: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
 <20261217-nvmem-byte-mask-for-split-macaddr-v8-1-fe594aaa9653@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 08:37:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: nvmem: exclusive layout relies on deprecated
  broken direct cells
- [Medium] dt-bindings: nvmem: bare qcom,qfprom compatible in Example 2
  fails validation
- [Low] dt-bindings: nvmem: cell nodes use additionalProperties true and
  omit label
--

commit cfff88a41d76d76276c4bbc3b2e1b804cda195af
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout

This commit adds a DT binding schema for the Qualcomm EUI-48 address
NVMEM layout, registers it in nvmem-layout.yaml, and adds
qcom,nord-qfprom to qcom,qfprom.yaml.

> diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-=
addr.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-add=
r.yaml
> new file mode 100644
> index 0000000000000..68b868a9e3895
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.ya=
ml
> @@ -0,0 +1,137 @@

[ ... ]

> +description:
> +  Layout for reading 6-byte EUI-48 addresses (Ethernet, Wi-Fi, Bluetooth)
> +  from Qualcomm QFPROM. Every cell node under this layout must carry
> +  qcom,byte-mask which selects which physical bytes within the eFuse span
> +  contribute to the 6-byte output address; selected bytes are compacted =
in
> +  ascending bit-index order and remaining output positions are zero-fill=
ed.
> +  Even cells whose bytes are contiguous must set qcom,byte-mask explicit=
ly
> +  (e.g. <0x3f> to select all six bytes in order). Plain fixed cells that=
 do
> +  not require byte-selection (chip IDs, calibration data, etc.) should be
> +  placed as direct children of the NVMEM device node alongside the
> +  nvmem-layout node; the NVMEM core handles them independently.

[Severity: Medium]
Does requiring qcom,byte-mask on every cell under this exclusive layout
force DT authors onto the deprecated direct-child cell syntax, and does
the NVMEM core actually handle both independently?

An NVMEM provider supports at most one nvmem-layout child, and
nvmem-layout.yaml makes qcom,eui-48-addr mutually exclusive with
fixed-layout.  Direct child cells violate nvmem-deprecated-cells.yaml,
which forbids that deprecated syntax in new bindings.

The NVMEM core does not handle direct legacy cells and nvmem-layout
independently.  Once nvmem_register() exposes direct cells and sets
sysfs_cells_populated, a modular layout driver probing later returns early
in nvmem_populate_sysfs_cells() and leaves all EUI-48 cells out of sysfs.

In addition, of_nvmem_cell_get() calls nvmem_layout_module_get_optional()
unconditionally when nvmem->layout is present, so direct-cell consumers
fail with -EPROBE_DEFER if the layout driver is disabled or not yet bound.

Carving out an 8-byte efuse@360d4320 sub-range node as in the first
example also hits -EBUSY against a full-block qcom,qfprom node because
qfprom_probe() claims exclusive MMIO ownership.  Supporting plain fixed
cells alongside masked cells inside the layout would avoid both issues.

[ ... ]

> +    required:
> +      - reg
> +      - qcom,byte-mask
> +
> +    not:
> +      required:
> +        - qcom,byte-mask
> +        - bits
> +
> +    additionalProperties: true

[Severity: Low]
Should these leaf cell nodes use additionalProperties: false instead of
additionalProperties: true, and document the label property?

No separate schema matches and closes these cell nodes, so
additionalProperties: true allows arbitrary or misspelled properties such
as qcom,bytemask without failing validation.  The layout driver also reads
an optional label property that is currently missing from properties:.

Because qcom,byte-mask is already required, the not: required: block only
serves to exclude bits.  Adding label to properties: and switching to
additionalProperties: false would document label, reject bits and unknown
properties, and drop the redundant not: block.

[ ... ]

> +        efuse@784000 {
> +            compatible =3D "qcom,qfprom";
> +            reg =3D <0x0 0x784000 0x0 0x1000>;

[Severity: Medium]
Does this example fail make dt_binding_check against qcom,qfprom.yaml?

qcom,qfprom.yaml requires a two-item compatible list with an SoC-specific
compatible before "qcom,qfprom", so a bare "qcom,qfprom" fails full schema
validation.  Prefixing an SoC-specific compatible such as
"qcom,sdm845-qfprom" or "qcom,nord-qfprom" fixes it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-nvmem-byte=
-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com?part=3D1
