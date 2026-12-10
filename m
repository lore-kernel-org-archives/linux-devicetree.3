Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898355;
	b=aXGXCWZD33g/+GYYrm4dBmVRxnNtqYprrDK8vmRDzFRTyiaRAT3YZGad/RQ/riokcXcI
	 mEZjUlGfk/f9J8Xibay5WQk/nmUCvGxRxpJLZNxxBXZFM1BZZu2DM44U8BDUaT4at06SN
	 Xv9ecyBN72CIMUedNqXsiOpXHs+qF+axCYohdRqpva2iQZ0K4Jgpp+PzC+jXvH9VbQUcH
	 xpUfIhcxRm1wqvcTyu02f/SIECqUVaIY5TwtqJ+bSQ19WRlB/ftPd9uT9HcwdDHuxLC6R
	 YCJAEBA4QcA7j+L4EJgMeHxRivq26Z9MbHU23f0g8YeJua+AjIhQPXnmug0PbJOFamg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rDqV6CcbDqM5hv+RaKx9YnI8j4RQOW5Ms2r66mb0lcM=;
	b=F6FqhmRG+EKkzgVPhKnqfx5so0y8l+iGAQRI6WkrirxSaRNV5tis9R2PKfXe+xhWAEmc
	 pKSGURo5JCtitom/a8jQAmp23TT9V5mD+mpQZRz3ApGxP3dWPAhA6PdAPKSuu48su3HBM
	 QOIl+FTxQLyTXDr1Nn5cIHcsBNhO/Hl6p7XRZGM6XsZNkFy7IbdVDSSZVJsjysJ9ke900
	 6DL1uqw5+RNA3oPp1xwpR9v9E2nqPXg3Y88L1IdFL66a7cknTOp8Rd6NFOR6/G/IroTY1
	 HQpFbAw1wPlI1lxQcxwCfQU86T+qsWrjYJhVMIT4FCE/86VZEXvRAEGljbppruZSQKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyohvkTm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CE9606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyohvkTm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 746B51F0092B;
	Thu, 10 Dec 2026 10:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898354;
	bh=rDqV6CcbDqM5hv+RaKx9YnI8j4RQOW5Ms2r66mb0lcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fyohvkTmwd2+iBJJ4Nu/aBJNAnluMyMs4+RnyM7JIT7NwpdTB51oD/gm2sqfVtmPj
	 MeAjBgXl7PExMVAlXoOwGwPin1vHlkgVhHDhlLGDO55wp7GtzBKqqJohEcjCSZ9BTL
	 E9D4ZWsA6v6VrM4jer6aBK4aqiBKKups9MjbpBeirUFSi6cj33btmvH9Hq6Ujw/IGU
	 2QOmVf/iehHQ9Orpztpiid8fm5XaaX7G4JAKxuck3IF93ESg1XOyzc/GS/dmP3eB1c
	 bI/Gu4Jc7m3cFH+3vRZYhiZma8DPmz221qe4XTT6WyiEZNUbO/ZFmheLveC9eBh2Ht
	 K1CMZkd3bA89A==
Message-ID: <sashiko-outbox-260805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/16] riscv: errata: andes: generalize cache errata
 for Andes cores
Reply-To: sashiko-reviews@lists.linux.dev
To: "Randolph Lin" <randolph@andestech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261210100008.3628967-15-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
 <20261210100008.3628967-15-randolph@andestech.com>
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
Date: Thu, 10 Dec 2026 10:25:54 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] riscv: errata: andes: boot CCTL CSR trap risk on coherent
  non-Zicbom cores
- [Medium] riscv: errata: andes: premature noncoherent_supported hides
  missing LLC ops
- [Medium] riscv: errata: andes: unconditional noncoherent_supported
  keeps 64B alignment
- [Low] riscv: errata_probe_iocp() clobbers riscv_cbom_block_size on
  mixed Zicbom
--

commit 4beb0c60725cfd1f007409301fd4a4344f262400
Author: Mina Hui-Min Chou <minachou@andestech.com>

riscv: errata: andes: generalize cache errata for Andes cores

This commit extends errata_probe_iocp() to enable Andes CCTL cache
maintenance and non-coherent DMA support on non-AX45MP Andes cores that
lack Zicbom, and renames the ERRATA_ANDES Kconfig prompt.

> diff --git a/arch/riscv/errata/andes/errata.c b/arch/riscv/errata/andes/e=
rrata.c
> index 015a07aef413d..9840a0de9a33a 100644
> --- a/arch/riscv/errata/andes/errata.c
> +++ b/arch/riscv/errata/andes/errata.c
> @@ -52,11 +52,12 @@ static void errata_probe_iocp(unsigned int stage, uns=
igned long arch_id, unsigne
> =20
>  	done =3D true;
> =20
> -	if (arch_id !=3D ANDES_AX45MP_MARCHID || impid !=3D ANDES_AX45MP_MIMPID)
> -		return;
> -
> -	if (!ax45mp_iocp_sw_workaround())
> +	if (arch_id =3D=3D ANDES_AX45MP_MARCHID && impid =3D=3D ANDES_AX45MP_MI=
MPID) {
> +		if (!ax45mp_iocp_sw_workaround())
> +			return;
> +	} else if (riscv_isa_extension_available(NULL, ZICBOM)) {
>  		return;
> +	}
> =20
>  	/*
>  	 * riscv_noncoherent_supported() needs a non-zero riscv_cbom_block_size,

[Severity: High]
Can this trigger an illegal instruction trap at boot on coherent Andes
SoCs without Zicbom?

Even with no dma-noncoherent devices in the devicetree,
andes_cache_init() registers andes_cmo_ops when an andestech,ax45mp-cache
node is present.  dma_atomic_pool_init() -> atomic_pool_expand() ->
arch_dma_prep_coherent() then runs andes_cpu_cache_operation() at boot.

If M-mode firmware has not enabled S-mode CCTL access on that SoC,
writing ANDES_CSR_UCCTLBEGINADDR traps and panics the kernel.

[Severity: Medium]
Does setting noncoherent_supported here hide missing cache ops when
andes_cache_init() fails or finds no LLC node?

If andes_cache_init() fails or finds no available andestech,ax45mp-cache
node, noncoherent_cache_ops is never registered while
noncoherent_supported remains true.  arch_setup_dma_ops() then skips
WARN_TAINT() and DMA syncs silently become NOPs, risking DMA corruption.

On coherent Andes SoCs without an andestech,ax45mp-cache node,
andes_cache_init() also logs a spurious warning on every boot.

[Severity: Medium]
Will calling riscv_noncoherent_supported() unconditionally cause a memory
overhead regression on coherent Andes SoCs without Zicbom?

With noncoherent_supported set, riscv_set_dma_cache_alignment() leaves
dma_cache_alignment at 64 instead of 1.  On RV32 without SWIOTLB,
__kmalloc_minalign() then rounds small kmalloc slabs up to 64-byte
multiples, increasing small-slab memory usage by up to 8x.

On RV64, arch_mm_preinit() also reserves an unused SWIOTLB bounce pool
because dma_cache_alignment is not 1.

[Severity: Low]
Can andes_set_cctl_cmo_needed() overwrite riscv_cbom_block_size on a
heterogeneous system with both Zicbom and non-Zicbom harts?

riscv_isa_extension_available(NULL, ZICBOM) checks the global riscv_isa
bitmap, which clears ZICBOM if any hart lacks it, while per-hart
hart_isa[cpu].isa keeps it for Zicbom-capable harts.  Falling through
overwrites riscv_cbom_block_size with ANDES_CBOM_CCTL_MARKER (1).

hwprobe_one_pair() checks per-hart ISA via hwprobe_ext0_has() and would
then report 1 instead of the real block size for
RISCV_HWPROBE_KEY_ZICBOM_BLOCK_SIZE.  Using a separate boolean flag
instead of overloading riscv_cbom_block_size would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210100008.3628=
967-1-randolph@andestech.com?part=3D14
