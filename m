Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392986;
	b=fTbxxmjIFvHNqbpg5rGsCYEPrWEJsJR4cIdR400ow+iyeWVBU3XeQ+Sq+02A1FXvWmF2
	 OQU6FdZSUAHmILTQhN6g3Ac3zhmaqZgQVMjqIHPds2aIKeGfGm+LnwIshxb4jDym94nI9
	 5YPi/3jfUYcvrtFy0FJZ7w5M2VCsPiCnXpst7zlkLfxRKW3eyAP220GVs2jdu/CtAw1b8
	 nq3boySPAwk/AbIUvbjj9LjpwmTbfeQs5WY3YF7lO8EbKQlRsc9tiWUedUhTgUXIWuFT8
	 PljZJsETBSw+3wCb/bQFkROND9UVrnYGg4yReK4JypvfVQQIefJAC3k7bABUFdhTUhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392986;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vBsENyzzhopepiog0ujk+ZoXW45U0eTQo0z+/+mlR30=;
	b=jJSlCPWohyMUmb7SxrwXUhkbImkla7OZTyzXAZE5rt7/+oKwsgwM20WBUQaM5hnxmSH0
	 8oUVpqzDHF9RKf35tXlP1mfPcMoobfewm677+0GfbjUiO+G0Pz91VXCBwSBxY7bkZJNdP
	 yEEItKHAmvy8yYAvRWR+/cL3XeLP6BOv5/VzVilj7lcV7KtW7qUVKjjRSw8+hhIAlhRKE
	 JPMQ1JxTT5Y6BgJcHDKeNS27oKLUwl04DjCrk/0Lwk1WbSNLe+H+NacNXONA4GEOKYNQ8
	 F4qSSm+73BMIacVqnawRLNFjNoUcROs+MVBQqvyKY43UEd+6Vhc4uOdEAzRkC+7nsdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYkzstXj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D911C606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYkzstXj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B37D1F01562;
	Wed, 16 Dec 2026 03:49:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392986;
	bh=vBsENyzzhopepiog0ujk+ZoXW45U0eTQo0z+/+mlR30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VYkzstXjo3Uzv+5CNMjzLjHCUQtWDTH2akm1h5eWRc18YOgqM/rPgacy53daqVOCJ
	 DTKO4q3ZATF97daIFjEgtLC2tBY4A3Gb23iUFNeuvzSJgKJUOTJSbIVc6Jc4BWxq8H
	 GKuPtYIl2oyAsQ3sZ4GUD7kR1Siqo+ljEzURH+h4CDgJfsOdHkTPgq0xuq/QSMF/5E
	 X0MFA8x8zbyv6hRAI3Qv/CvtJqSyhP7Ulb/KKnJx/FktPipkSBVZBmA6vYvN34yT5I
	 Q6scWV1YWmEyt7JbaBOCTNGefcWawYRH68Cdb9T953av7aWmv8IORiZtUW4p6ptrlV
	 q6oo+8/ck9B7A==
Message-ID: <sashiko-outbox-272016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/3] remoteproc: Add ASPEED AST2600 SSP driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanth Kumar Padarthi" <prasanth.padarthi10@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216033659.46486-3-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
 <20261216033659.46486-3-prasanth.padarthi10@gmail.com>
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
Date: Wed, 16 Dec 2026 03:49:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] remoteproc: aspeed_ast2600_ssp registers unbootable stub with
  dummy ops
- [Medium] remoteproc: ast2600_ssp_probe() reports running SSP as
  RPROC_OFFLINE
- [Medium] remoteproc: ast2600_ssp_probe() diverges from
  aspeed,ast2600-ssp DT binding
- [Low] remoteproc: ast2600_ssp_probe() misses DDR window lower-bound
  validation
- [Low] remoteproc: ast2600_ssp_probe() redundantly re-parses aspeed,scu
  phandle
--

commit 045fd91bf6dba8eeb3c8e1892681964a32c85a9f
Author: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>

remoteproc: Add ASPEED AST2600 SSP driver

This commit adds a remoteproc driver for the ASPEED AST2600 Secondary
Service Processor that validates its SCU phandle and reserved DDR window
and registers an rproc device with firmware loading and start gated behind
-EOPNOTSUPP.

Link: https://github.com/AspeedTech-BMC/linux/commit/e2eb082ff25be4e8f0728f=
f06f9c7fe78953a7c9

> diff --git a/drivers/remoteproc/aspeed_ast2600_ssp.c b/drivers/remoteproc=
/aspeed_ast2600_ssp.c
> new file mode 100644
> index 0000000000000..ba879b0ead97b
> --- /dev/null
> +++ b/drivers/remoteproc/aspeed_ast2600_ssp.c

[ ... ]

> +	if ((ctrl & SSP_CTRL_EN) || base)
> +		return -EBUSY;
> +
> +	/*
> +	 * The SCU reset state does not establish completion or cancellation
> +	 * of outstanding DDR transactions. Refuse to overwrite the window
> +	 * while that condition remains unknown.
> +	 */
> +	dev_err(&rproc->dev, "SSP DDR quiescence is unverified\n");
> +	return -EOPNOTSUPP;
> +}
> +
> +static int ast2600_ssp_load(struct rproc *rproc, const struct firmware *=
fw)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static int ast2600_ssp_start(struct rproc *rproc)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static const struct rproc_ops ast2600_ssp_ops =3D {
> +	.prepare =3D ast2600_ssp_prepare,
> +	.sanity_check =3D rproc_elf_sanity_check,
> +	.get_boot_addr =3D rproc_elf_get_boot_addr,
> +	.load =3D ast2600_ssp_load,
> +	.start =3D ast2600_ssp_start,
> +};

[Severity: High]
Should this driver register a live remoteproc device when every boot
attempt unconditionally fails?

ast2600_ssp_prepare() always returns -EBUSY or -EOPNOTSUPP, making
ast2600_ssp_load() and ast2600_ssp_start() unreachable stubs.  The dummy
.start bypasses rproc_validate() for RPROC_OFFLINE devices, and the dummy
.load stops rproc_alloc_ops() from installing default ELF callbacks.

The driver also omits .stop (so rproc_stop() returns -EINVAL) and discards
the parsed memory resource without registering a carveout, leaving
userspace with a non-functional remoteproc interface.

[ ... ]

> +	/* The exclusive DDR limit must fit in a 32-bit SCU register. */
> +	if (memory.end < memory.start || memory.end >=3D U32_MAX ||
> +	    !IS_ALIGNED(memory.start, SZ_1M) || !IS_ALIGNED(memory.end + 1, SZ_=
1M) ||
> +	    resource_size(&memory) > SZ_512M)
> +		return dev_err_probe(dev, -EINVAL, "invalid SSP DDR window %pR\n", &me=
mory);

[Severity: Medium]
Does this range check reject valid Device Trees described by
Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml?

The binding only requires 1 MiB alignment for the memory-region base and
size, with no 512 MiB cap or limit below 0xffffffff.  On 2 GiB AST2600
boards where DDR ends at 0xffffffff, a top-of-DDR reservation has
memory.end =3D=3D U32_MAX and fails probe with -EINVAL.

Conversely, the binding requires mboxes and mbox-names for enabled nodes,
which ast2600_ssp_probe() ignores, and no aspeed,ast2600-swvic driver
exists in the tree.

[Severity: Low]
Can ast2600_ssp_probe() accept a memory-region base of zero or below
AST2600 SDRAM?

AST2600 SDRAM starts at 0x80000000, but memory.start has no lower-bound
check.  Accepting memory.start =3D=3D 0 also conflicts with
ast2600_ssp_prepare(), which treats SSP_MEM_BASE_REG =3D=3D 0 as the sentin=
el
for an unconfigured window.

[ ... ]

> +	ssp =3D rproc->priv;
> +	ssp->scu =3D syscon_regmap_lookup_by_phandle(dev->of_node, "aspeed,scu"=
);
> +	if (IS_ERR(ssp->scu))
> +		return dev_err_probe(dev, PTR_ERR(ssp->scu), "could not resolve SSP SC=
U\n");

[Severity: Low]
Could this call syscon_node_to_regmap(scu) directly instead of re-parsing
the aspeed,scu phandle?

ast2600_ssp_probe() already parsed and validated scu via
of_parse_phandle(), and syscon_regmap_lookup_by_phandle() simply repeats
that phandle lookup before calling syscon_node_to_regmap().

> +
> +	rproc->auto_boot =3D false;
> +	rproc->recovery_disabled =3D true;
> +	ret =3D devm_rproc_add(dev, rproc);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "could not register SSP remoteproc\n");

[Severity: Medium]
Will an SSP already started by an earlier boot stage be reported as
offline in sysfs?

devm_rproc_alloc() defaults rproc->state to RPROC_OFFLINE, and
ast2600_ssp_probe() registers the device without reading SSP_CTRL_REG or
SSP_MEM_BASE_REG.  Ownership is only checked later in
ast2600_ssp_prepare() after userspace triggers boot and firmware loading.

Reading the SCU state during probe would let the driver either report an
active SSP as RPROC_DETACHED or reject probe cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216033659.4648=
6-1-prasanth.padarthi10@gmail.com?part=3D2
