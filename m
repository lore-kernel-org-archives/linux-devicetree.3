Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568694;
	b=hxlYdiC/OIRdvKO7dMIX5J9gKA0LQT0zSk+kPyJ98pL7/J3fnvXAGlhtw4LLT0l2VcLE
	 21SCnevD4+EVIbOJtG2DfJT7dAzquorIWnyCoU5OOMkK8KF7ygfYbF+23afcxGv+uSLHL
	 i3j2UBk8QezRq0mqbsX16UVez3tTEGIXk2kHetwuaHg7z/U9HIEE1o2onF6yVvgMX5j+D
	 MCyMuOBJwH8dUFUg5RtCQCjG54HmDuFJKaYaamw6YMZ8E/MgGhTq4jh11sGMSDPx4Tdjq
	 nWR/0KaTbYTUooUiI3vva7fQEvtbaE/+EnjZYKfgI1pBprAHAFKvXktX3FXdkJWqfAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568694;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V6zNrQda62N/TWG2Y66lX3HQ4W/3Slqjqxg2umwj6mI=;
	b=1m0v/OdFaetmnZvPeoPqQZ5+CJdzUf4udqPKHgQnbqC5BHaZwCxL9roKdNgUJ/n097un
	 LEncoblSRc13aplm+Wb16AYlN6JHC2AIiv1zXlCRL3+lrsBFP9k7Po+2EubauNMvi66Vq
	 aEwS3cR4nnOw9qA/2zxuBsPMy8uoNuMrEVXxdaYfUeVOKszQY5JcO2+/aYYVbkjZXsbmD
	 E4U8U2Fpt457HuxUzopw/YdX+CRkxGZQCerskzoHn+d4vjLcqjaBh3gNrx/kjG72asOoK
	 +SyexI7vJt/NYFxQbNMTqvLPJ1OrTM8BsQdwcOpoC9Scri8k1vYY03aIl7fl+ErGPcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtYEIm7+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB265606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtYEIm7+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38B4E1F000D9;
	Fri, 18 Dec 2026 04:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797568694;
	bh=V6zNrQda62N/TWG2Y66lX3HQ4W/3Slqjqxg2umwj6mI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OtYEIm7+MNgsbG6nUWVSrkRiztZlK7qs0Tppxyf+heBotQsQH0a6S86eylqsdBLnb
	 EFfcWOVFB0oZCm1L2pb7KWZhmv0ne275+PotOTGRU6PvPk5y7sixw4uMXJ6K2qVuhz
	 QZ+IxPtx2TmI4wWCBEeKwClVWWKJ9f2c/EVeRSFG08iTurCnk2284w1lf05OQAf/73
	 I23MCqdUPRKJPGXmu1FUywfmUIyDFdlYa1/OzBsNCgx6nKRwF6gn6AauJkiSKLXRR7
	 7C5nJKntJ63VsRcc77sbrwyQqnQKaVSeeFE75BN+DbWfesPdHlM3w92JoR1+7LUOxy
	 xX/ZwYwoilRrA==
Message-ID: <sashiko-outbox-276703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-nvmem-byte-mask-for-split-macaddr-v9-1-9529640df916@oss.qualcomm.com>
References: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
 <20261218-nvmem-byte-mask-for-split-macaddr-v9-1-9529640df916@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 04:38:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: nvmem: exclusive EUI-48 layout blocks cells and
  splits QFPROM
- [Low] dt-bindings: nvmem: qcom,eui-48-addr misstates cell node-name
  ABI
--

commit d23c62c9a031642cd0fc437df6af3d5ef5d4f314
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout

This commit adds a Devicetree binding schema for the Qualcomm EUI-48
address NVMEM layout and registers it under nvmem-layout.yaml.  It also
adds the qcom,nord-qfprom compatible string to qcom,qfprom.yaml.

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
Should qcom,eui-48-addr be a mutually exclusive top-level nvmem-layout
that requires qcom,byte-mask on every cell?

An NVMEM provider has only one nvmem-layout child
(of_nvmem_layout_get_container()), and direct cells outside it are
deprecated by nvmem-deprecated-cells.yaml.  Requiring qcom,byte-mask and
forbidding extra properties blocks non-EUI-48 cells on the same QFPROM.

That forces synthetic sub-range qcom,qfprom nodes like the 8-byte
efuse@360d4320 in the example.  Such a sub-range overlaps a full-block
qcom,qfprom node and fails in qfprom_probe() with -EBUSY when
devm_platform_get_and_ioremap_resource() claims the MMIO region.

Allowing plain fixed cells alongside byte-masked EUI-48 cells, or
handling byte-masking at the cell level under fixed-layout (like
mac-base in fixed-cell.yaml), would avoid splitting QFPROM nodes.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-=
addr.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-add=
r.yaml
> new file mode 100644
> index 0000000000000..b353ebc544853
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.ya=
ml

[ ... ]

> +patternProperties:
> +  "^[a-z][a-z0-9-]*@[a-f0-9]+(,[0-9]+)?$":
> +    type: object
> +    description:
> +      EUI-48 address cell. The unit-address is <offset-hex> or
> +      <offset-hex>,<index> where the optional index (0-based decimal)
> +      disambiguates multiple cells that share the same base offset.
> +      The node name (the part before '@') must be unique among all sibli=
ng
> +      cells; it is used directly as the NVMEM cell identifier by consume=
rs.

[Severity: Low]
Is this description of how consumers identify NVMEM cells accurate?

DT consumers look up cells through nvmem-cell-names and nvmem-cells
phandles; of_nvmem_cell_get() matches the cell by device_node pointer in
nvmem_find_cell_entry_by_node(), not by the cell's DT node name.

Requiring unique pre-@ node names (and instance-numbered names like
eth0-mac and eth1-mac in the example) encodes a Linux sysfs filename
collision workaround from nvmem_populate_sysfs_cells() into the DT
binding, and JSON schema cannot enforce uniqueness before '@'.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nvmem-byte=
-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com?part=3D1
