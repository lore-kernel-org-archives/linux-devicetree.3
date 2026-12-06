Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582451;
	b=bAXgbqjYmOciTyj3dj5Lb92DKX1XXXQrRk1s8o8Q0PRSKQwAvW8S4XOQXF/fSOEoIbjt
	 vOjE+cayThqvFWBJJ5p99SYWfWI80//ByDUSL2P0NArS0FMYjtDeAWZnxCPo0F+a59Ba1
	 sRGHp7M/tt+0Z81Weak9cMnNt2v0dIc18ziwYeyd58FnHjdhE7sViC3r/S+Azur00A6Hh
	 3m01EBIti7GgqM2ABp6I01mOqvHGNJLVrbO60eFF/lMuYVvGyK+LgRof0Yv3COlEa5OLL
	 4SzmJi5iE4tVI9W+3RzweeUdd0nB7da6oek8PMDFWWu5t45FU+PrFoOCCZXvD8rrpYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582451;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=a6IpBGxHl3BWK8PnMqQkY9y9pX9h++qMFxRe4N04h+c=;
	b=MAXeMo5RJogs5TgNzmdARgKdTkDSlrmq2sR55qzZamAnA1JIado8Wifv9gexPI914UO0
	 +kqc8WT6gIO/5QX+KBTovLiEWjV93nHFnaIFROfzLAl5Hmx8mErtPXuuKuJuzqCzF/e94
	 eWVET3sZMLtKxpy5RI8N1b1WvkZS7bmHBg4Q4nSxEaBIOG5m+YrfHN1bciXNJMPBmN2lC
	 FxYAl2KKEGs0XJNEt07j4XcG2TxRD0xItXB01aGQLxDN8KaXjAfIsNiJqAIPZIjSNzeum
	 cFueANQ5qh6ACCzhDOAFUNd5DpGEi7Wf1b+B5V4PmQ4Z1z+ckk+cEuOVTqJuy5svoQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FewqcTXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6CD606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 18:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FewqcTXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B79B1F0093B;
	Sun,  6 Dec 2026 18:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582451;
	bh=a6IpBGxHl3BWK8PnMqQkY9y9pX9h++qMFxRe4N04h+c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FewqcTXZ2xLyJQ7g/IDSM/sWO3WPywQjP2CtU4QpLjBrXFQMDNU2mGbm+aDiPeimC
	 brAkh4aSn8HH59c58Nw7FRzrb77z951P3y1sljYynVNvtntV58vDAuju66s+ZkAXaV
	 e+E4y/4qv0V29P2JFLyKaI2V3gaP5WTMOtFLJrfGJYNywM4piFY+3h/Sv1KNM/bboZ
	 5Xw+hqMEguXKo0lMP1T2TYpswce/+gjdP2qzkusO/9OLwHHwfdcu/rAiihgdsvn1jq
	 3z3jwrUVWX4miARJhDLmyhJnAMGLpbQw+iQ04R+afc7bAzIeUgms/e49N33lzVU6Gn
	 Xwb7eGMGrSdqA==
Message-ID: <sashiko-outbox-252715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 4/6] remoteproc: Add fail-closed AST2600 SSP
 bring-up driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanth Kumar Padarthi" <prasanth.padarthi10@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206182304.105150-5-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-5-prasanth.padarthi10@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:40:50 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] remoteproc: 32-bit wraparound bypasses DDR window check in
  ast2600_ssp_probe()
- [Medium] remoteproc: aspeed_ast2600_ssp fails all ops as
  non-functional stub
- [Medium] remoteproc: aspeed_ast2600_ssp hardcodes lab counter layout
  and 32 MiB window
- [Medium] remoteproc: ast2600_ssp_validate_elf() accepts 1-byte or
  vector-table entry
- [Low] remoteproc: ast2600_ssp_probe() ignores required aspeed,scu DT
  property
- [Low] remoteproc: aspeed_ast2600_ssp_elf.h is missing required header
  includes
--

commit 02d85b6aaa5cd01da8db057c5dfa59c3cb8fa644
Author: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>

remoteproc: Add fail-closed AST2600 SSP bring-up driver

This commit adds a remoteproc bring-up driver for the ASPEED AST2600 SSP
that validates a Cortex-M3 counter ELF image and blocks prepare, load,
and start until DDR quiescence is established.

Link: https://github.com/AspeedTech-BMC/linux/commit/e2eb082ff25be4e8f0728f=
f06f9c7fe78953a7c9

> diff --git a/drivers/remoteproc/aspeed_ast2600_ssp.c b/drivers/remoteproc=
/aspeed_ast2600_ssp.c
> new file mode 100644
> index 0000000000000..955ffd30d33c0
> --- /dev/null
> +++ b/drivers/remoteproc/aspeed_ast2600_ssp.c

[ ... ]

> +static int ast2600_ssp_prepare(struct rproc *rproc)
> +{
> +	/*
> +	 * SCU reset readback and the reset event log do not establish that
> +	 * outstanding SSP DDR transactions have drained or been canceled.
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
> +	.sanity_check =3D ast2600_ssp_sanity_check,
> +	/* An explicit load op keeps the core from installing default ELF ops. =
*/
> +	.load =3D ast2600_ssp_load,
> +	.start =3D ast2600_ssp_start,
> +};

[Severity: Medium]
Should a driver that binds to the generic aspeed,ast2600-ssp compatible be
merged while every operational callback unconditionally returns -EOPNOTSUPP?

This registers a user-visible remoteproc device with no .stop callback and
no SCU or hardware control, so any attempt to boot the SSP fails.  Hardware
control (verified SCU quiescence, firmware loading, start, and stop) should
be in place before claiming the generic SoC compatible in mainline.

> +
> +static int ast2600_ssp_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct resource memory;
> +	struct rproc *rproc;
> +	int ret;
> +
> +	struct device_node *region __free(device_node) =3D
> +		of_parse_phandle(dev->of_node, "memory-region", 0);
> +	if (!region || !of_property_read_bool(region, "no-map") ||
> +	    of_property_read_bool(region, "reusable"))
> +		return dev_err_probe(dev, -EINVAL, "expected a dedicated no-map memory=
-region\n");

[Severity: Low]
Should ast2600_ssp_probe() also validate the required aspeed,scu property?

Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml lists
aspeed,scu as required, but probe only checks memory-region.  A Device Tree
node that omits aspeed,scu or points to an invalid phandle currently probes
and registers a remoteproc device without error.

[ ... ]

> +	/*
> +	 * SCUA04 encodes the DDR base in 1 MiB units. Use the SDK's lab
> +	 * window size and ensure its one-past-end limit fits in 32 bits.
> +	 */
> +	if (!IS_ALIGNED(memory.start, SZ_1M) ||
> +	    resource_size(&memory) !=3D SZ_32M || memory.end >=3D U32_MAX)
> +		return dev_err_probe(dev, -EINVAL, "invalid SSP DDR window\n");

[Severity: Medium]
Can a 32-bit wraparound in memory.end bypass the upper-bound check here?

On 32-bit ARM builds without CONFIG_PHYS_ADDR_T_64BIT (the native config
for ARCH_ASPEED), of_reserved_mem_region_to_resource() computes
res->end =3D res->start + size - 1 in 32-bit arithmetic.

For a DT memory-region starting at 0xff000000 with size SZ_32M, memory.end
wraps to 0x00ffffff, resource_size(&memory) wraps back to SZ_32M, and
memory.end >=3D U32_MAX is false.  Checking memory.end < memory.start would
reject wrapped ranges on both 32-bit and 64-bit resource_size_t builds.

> +
> +	rproc =3D devm_rproc_alloc(dev, dev_name(dev), &ast2600_ssp_ops,
> +				 "ast2600-ssp-counter.elf", 0);

[Severity: Medium]
Does hardcoding the lab counter image layout and exact 32 MiB window
prevent this driver from loading general AST2600 SSP firmware?

ast2600_ssp_probe() requires an exact SZ_32M memory-region and hardcodes
ast2600-ssp-counter.elf, though the DT binding only requires 1 MiB base
alignment.  ast2600_ssp_validate_elf() also limits segments to 56 KiB,
requires p_vaddr =3D=3D p_paddr, and checks for a literal AST2600_SSP_STACK=
_TOP.

Real Cortex-M3 firmware can exceed 56 KiB, place its initial stack anywhere
in RAM, or use distinct LMA/VMA.  Using rproc_of_parse_firmware() and the
generic remoteproc ELF helpers (and removing the board-specific B650D4U lab
wording from Kconfig) would keep the generic SoC driver reusable.

> diff --git a/drivers/remoteproc/aspeed_ast2600_ssp_elf.h b/drivers/remote=
proc/aspeed_ast2600_ssp_elf.h
> new file mode 100644
> index 0000000000000..ad5c68f133d07
> --- /dev/null
> +++ b/drivers/remoteproc/aspeed_ast2600_ssp_elf.h
> @@ -0,0 +1,84 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +#ifndef ASPEED_AST2600_SSP_ELF_H
> +#define ASPEED_AST2600_SSP_ELF_H
> +
> +#include "aspeed_ast2600_ssp_layout.h"
> +
> +#define AST2600_SSP_MAX_PHDRS	16
> +#define AST2600_SSP_VECTOR_SIZE	64
> +
> +/* The counter image and its loader both use little-endian ELF32. */
> +static inline int ast2600_ssp_validate_elf(const void *data, size_t size)

[Severity: Low]
Is aspeed_ast2600_ssp_elf.h missing its required header includes?

It uses types, ELF definitions, EINVAL, and memcpy()/memcmp() without
including linux/elf.h, linux/errno.h, linux/string.h, or linux/types.h, so
standalone inclusion fails to compile.  aspeed_ast2600_ssp.c currently
includes linux/elf.h only to satisfy this header.

[ ... ]

> +		if ((phdr.p_flags & PF_X) && entry >=3D phdr.p_paddr &&
> +		    entry - phdr.p_paddr < phdr.p_filesz)
> +			have_entry =3D true;

[Severity: Medium]
Can ast2600_ssp_validate_elf() accept a truncated 1-byte Thumb entry
instruction or an entry point inside the vector table?

On Cortex-M3 the minimum Thumb instruction width is 2 bytes, yet this only
guarantees 1 file-backed byte at entry.  An odd p_filesz with entry on the
last byte passes validation even though the second instruction byte is not
in the file; checking phdr.p_filesz - (entry - phdr.p_paddr) >=3D 2 fixes i=
t.

This check also does not require entry >=3D AST2600_SSP_VECTOR_SIZE, so when
the vector table and code share an executable segment at 0x0, a malformed
ELF with e_entry pointing inside the 64-byte vector table (such as 0x1) and
matching vectors[1] passes validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182304.1051=
50-1-prasanth.padarthi10@gmail.com?part=3D4
