Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582071;
	b=BaI8DkA8KpR/IaOks9NpPLINzO4akYxuGe5t4FF/HBBACiFZCPtpxDDUYzZAi8PKL/q6
	 79XNbStlnz0e8dDdJHW/93su+F85io2tLPtBetiNPvQ0LRDYVAZF12sCXvc+yFW+f4qBh
	 CPjIyJFo1sFAvwhB5uKVkO/TZ1zekq/GGFblNzDs/tOi6eeu1xHaDhBVJv6YShafZcvZF
	 X8znCbhGjmalBSg7Kt4qr1j22sFs3mDUTvR+T+9RJclZ4Ivr/09+zQdSVwR5Gs8Bq+VOg
	 FCQbpI4U7Dh1XnH7wbQhugeLPbAgto8ssEjGBY3B55kUzUlqs1tmb6GEvCcSo8rmwSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582071;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=PY5zX5UuP6gCtaP1Qr0GeoIQsZgK7XSLIRknn/0AMbE=;
	b=vxBlrOQnJLZD+jwtoi9F86Ah8uWQ8fGnuS56gr8Fo3JzGAmxWUuRQwMUpvz6iSYJfrZn
	 xACNPckgic5cTnf3RV9ArlJ2lfGPpjtH5LnxJOf3K2T/vqjDNSMuYPryekdhz9fSmovP3
	 PFH1TaZHFdMz74+3sFY4hVMW0nDYYZnvFEL3naWxnYafsf/+7g8hynIXBjdDbbZjd/El7
	 wzEE24+3A+ZJs6BKANXvu5tHxKHYJHaACEhQUMVBSUaOzIwgHc8wdDDk/6BeKGtszttXz
	 fclrGe3GS/dK8SUeVxu367sjNxmQR3i0L8StL2DgfDCsNIG6aqu02la7se77V/Lvgvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mH9Fh3jj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123DA606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 18:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mH9Fh3jj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C09C1F0092B;
	Sun,  6 Dec 2026 18:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582070;
	bh=PY5zX5UuP6gCtaP1Qr0GeoIQsZgK7XSLIRknn/0AMbE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mH9Fh3jj6jasRi2o4hcpu/IF3BIKjo6D3+84xKi6rH/7lGZdmBWF5k2BbuaXGevVS
	 b5nTxSTa2lx3cO6iRtHab2ukUoXvRDsFC5cabdbO0z5LdytVFQc7RrQmjgw/WAAuNJ
	 6zm73uFA7uVxCZjyO69Ls+1SOTL6Jv2HcDmdC5V5UKLpadXrx5Mp4hco/F/mrzxEfl
	 +GLKyXDjF4+crx1fAtafTBhOVcrYU8LUWa3ad1aqrtw/pK13O6luQ3kDE8W08N6kE6
	 +xtyi+Fc5gkJEQidz2O/ExElgw5SVSL7t0466PjjKj9lw7IWV0ybqXMBsNomY1mYme
	 P1SYkbX6Got9w==
Message-ID: <sashiko-outbox-252710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 5/6] selftests: firmware: Add AST2600 SSP counter
 test image
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanth Kumar Padarthi" <prasanth.padarthi10@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206182304.105150-6-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-6-prasanth.padarthi10@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:34:28 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests: firmware: missing Makefile and unresolved header
  in ast2600-ssp
- [Low] selftests: firmware: remoteproc image misplaced and unrunnable
  by driver
- [Low] selftests: firmware: counter.lds.S lacks orphan discard and
  output format
--

commit d423819f50bf54273f726c5418b9461854f3cbd8
Author: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>

selftests: firmware: Add AST2600 SSP counter test image

This commit adds a minimal Cortex-M3 assembly source and linker script
under tools/testing/selftests/firmware/ast2600-ssp/ for an AST2600 SSP
counter test image.

> diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.S b/too=
ls/testing/selftests/firmware/ast2600-ssp/counter.S
> new file mode 100644
> index 0000000000000..32f2fa8cbdd02
> --- /dev/null
> +++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
> @@ -0,0 +1,40 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +#include "aspeed_ast2600_ssp_layout.h"

[Severity: Medium]
How are counter.S and counter.lds.S meant to be built?  Both include
"aspeed_ast2600_ssp_layout.h", which only exists as a driver-private
header under drivers/remoteproc/, and nothing wires these files into
tools/testing/selftests/firmware/Makefile.

As a result, "make -C tools/testing/selftests TARGETS=3Dfirmware" ignores
the new sources, and building them manually fails without undocumented
flags (-Idrivers/remoteproc, -E -P for counter.lds.S, -nostdlib, -no-pie)
and the expected ast2600-ssp-counter.elf output name.

Should a Makefile and kselftest runner (skipping with a reason when a
Cortex-M3 toolchain is unavailable) be added, with the layout header
placed in a shared include path?

[ ... ]

> +.syntax unified
> +.cpu cortex-m3
> +.thumb

[Severity: Low]
Does a bare-metal Cortex-M3 remoteproc image belong under
tools/testing/selftests/firmware/?  That directory tests the generic
firmware_loader subsystem (request_firmware() paths), not single-SoC
remoteproc firmware.

In addition, ast2600_ssp_prepare(), ast2600_ssp_load(), and
ast2600_ssp_start() in drivers/remoteproc/aspeed_ast2600_ssp.c all return
-EOPNOTSUPP, so the driver cannot load or execute this image.

If the goal is to test ast2600_ssp_validate_elf(), could a KUnit test
under drivers/remoteproc/ using synthetic ELF32 buffers cover it instead,
without needing a Cortex-M3 cross-toolchain?

[ ... ]

> diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S b=
/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
> new file mode 100644
> index 0000000000000..d6ecc6ccdfbbc
> --- /dev/null
> +++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
> @@ -0,0 +1,18 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +#include "aspeed_ast2600_ssp_layout.h"
> +
> +ENTRY(reset_handler)
> +
> +PHDRS
> +{
> +	image PT_LOAD FLAGS(5);
> +}
> +
> +SECTIONS
> +{
> +	.vectors AST2600_SSP_VECTOR_BASE : { KEEP(*(.vectors)) } :image
> +	.text : { *(.text) } :image
> +
> +	ASSERT(SIZEOF(.vectors) =3D=3D 64, "invalid Cortex-M3 vector table")
> +	ASSERT(. <=3D AST2600_SSP_STACK_BASE, "image overlaps the SSP stack")
> +}

[Severity: Low]
Can orphan sections such as .note.gnu.build-id break linking or image
validation here?  Standard Linux ARM cross-compilers pass --build-id by
default, and this script has no /DISCARD/ block for .note*, .comment*, or
unwind sections.

Without discarding them, an allocatable .note.gnu.build-id section can
collide with .vectors at 0x0 or land ahead of .vectors at offset 0 of the
PT_LOAD segment, failing the vector table check in
ast2600_ssp_validate_elf().

This script also omits OUTPUT_FORMAT("elf32-littlearm"), so a big-endian
ARM toolchain invoked without -EL emits an ELFDATA2MSB image that
ast2600_ssp_validate_elf() rejects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182304.1051=
50-1-prasanth.padarthi10@gmail.com?part=3D5
