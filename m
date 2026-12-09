Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784727;
	b=sqxsdfFsHmCcwSc2Jb+fK+Ibw0hVEGYGzf4pxngz5InCYC1cxDiakQ85lDcbBB2ZqvHd
	 OUevYGkgPL2kUCGgf/34tmIx8xNvJgA/AYfo9MLCuz4WpJA72IsOCjTabc92VOmOxqU35
	 hPZYHZSakQqyFXwH8QYBxKTv4RSuCg3TXOIz7+pJBEbSlcl/JMdttmJ+VP1r3Y5DBzwpv
	 cFw356GKy38+awT4PnOoCeQifHLkvGEejLgFponN50iPmXBi0wci8B1cG15iVTl8peHd2
	 RYQjkMzC/tiQU4iFKSP1djbp8VuCW2n+aV8lFX1s5TOPCYkmIBOlsDAVR1lrCgcDdNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MtZ5KqdHV3Wx5BDau3+GHlyNQPfDnAFJeDu2l+Cdcik=;
	b=d7knmZSZW5JZNGXEvDpkQQWtJuIbF3nLDzo92JKuy8Jsh8A6RPc/wp4SSzOrWahmWURD
	 9nFZozDOfFhW249sp6/HMncDuIAEmj8bp37M4A2La8363/oy0T10At4kW8PM4fNkbnWT/
	 HRMjd44K9iq0pL1Mz2aSBfx8UWua8H2rdwKy3+XbbLdDtTWD8cNdX5gASaEGAN6sNYeqn
	 QSvU6gHd5ohQP4Qs5YFOEXIhnM2I/ZI4OCnoVWnKoHY+yrulTMn1f0NAqJlR/N8glzImZ
	 MldAjHI8jRyr629upq94pp9jyiBRI3+Ycfa/gg37JoiiR1h1OviCQw2mBq9lgxqLkUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akm3Ndf3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E873E606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 02:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akm3Ndf3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2991F0092B;
	Wed,  9 Dec 2026 02:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784726;
	bh=MtZ5KqdHV3Wx5BDau3+GHlyNQPfDnAFJeDu2l+Cdcik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=akm3Ndf3YWm3k2PozWyWxwZ2q4k+YsBUK9vdPgbJ0PSS4D/F3JzEbZ0aDNgYHemZG
	 vNrg11UjojTayRriUZ5FiESmMAR6EqTEi3hKOwXnvvObCAz0zwMGhdL6t9fCE6HysS
	 d2bArWUy/YTbDx/HgTYD0bPccjKCZZah1z5ibNorNI9PuGLdJzkoEhji2uLkmSFpoN
	 57tLyesBy307q0fD9KptgO09T5+hscGRW++2qduPXBfm8ZF3IhcyqWgwl7QZiDHZFm
	 OqncG2lzmJeF+hJ/+REe8nkBfHyv9HhGoLeowFIcNKpDemDYgSt7zv7wTjiXDtO6WX
	 gbLkcOHbt4dqg==
Message-ID: <sashiko-outbox-257914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/8] riscv: build crash_mem ranges from memblock
 instead of resource tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-2-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-2-chenwandun1@gmail.com>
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
Date: Wed, 09 Dec 2026 02:52:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] riscv: arch_crash_populate_cmem() omits inward PAGE_SIZE
  rounding
--

commit 49bbc3d71715bdf234380df330ac72335a1c7512
Author: Wandun Chen <chenwandun@lixiang.com>

riscv: build crash_mem ranges from memblock instead of resource tree

This commit switches arch_get_system_nr_ranges() and
arch_crash_populate_cmem() from walk_system_ram_res() to
for_each_mem_range(), and selects ARCH_KEEP_MEMBLOCK when CRASH_DUMP is
enabled.

> diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/m=
achine_kexec_file.c
> index 26cd2a8bd0cd3..dad7f02365d3b 100644
> --- a/arch/riscv/kernel/machine_kexec_file.c
> +++ b/arch/riscv/kernel/machine_kexec_file.c
> @@ -37,39 +37,32 @@ int arch_kimage_file_post_load_cleanup(struct kimage =
*image)
>  }
> =20
>  #ifdef CONFIG_CRASH_DUMP
> -static int get_nr_ram_ranges_callback(struct resource *res, void *arg)
> -{
> -	unsigned int *nr_ranges =3D arg;
> -
> -	(*nr_ranges)++;
> -	return 0;
> -}
> -
>  unsigned int arch_get_system_nr_ranges(void)
>  {
>  	unsigned int nr_ranges =3D 2 + crashk_cma_cnt; /* For exclusion of cras=
hkernel region */
> +	phys_addr_t start, end;
> +	u64 i;
> =20
> -	walk_system_ram_res(0, -1, &nr_ranges, get_nr_ram_ranges_callback);
> +	for_each_mem_range(i, &start, &end)
> +		nr_ranges++;
> =20
>  	return nr_ranges;
>  }
> =20
> -static int prepare_elf64_ram_headers_callback(struct resource *res, void=
 *arg)
> +int arch_crash_populate_cmem(struct crash_mem *cmem)
>  {
> -	struct crash_mem *cmem =3D arg;
> +	phys_addr_t start, end;
> +	u64 i;
> =20
> -	cmem->ranges[cmem->nr_ranges].start =3D res->start;
> -	cmem->ranges[cmem->nr_ranges].end =3D res->end;
> -	cmem->nr_ranges++;
> +	for_each_mem_range(i, &start, &end) {
> +		cmem->ranges[cmem->nr_ranges].start =3D start;
> +		cmem->ranges[cmem->nr_ranges].end =3D end - 1;
> +		cmem->nr_ranges++;
> +	}
> =20
>  	return 0;
>  }

[Severity: Medium]
Can arch_crash_populate_cmem() now emit sub-page-aligned ranges into
cmem->ranges[]?

Previously, init_resources() rounded System RAM inward to PAGE_SIZE before
walk_system_ram_res() read it.  for_each_mem_range() returns raw byte
boundaries from memblock.memory, which memblock_mark_nomap() can split at
sub-page offsets (for example via arch_reserve_mem_area()).

In the capture kernel, process_ptload_program_headers_elf64() rounds
unaligned PT_LOAD headers outward to PAGE_SIZE, so copy_oldmem_page() maps
and reads partial pages shared with adjacent MEMBLOCK_NOMAP regions.  This
violates no-map semantics and can fault on PMP-protected regions.

Rounding each range inward with PAGE_ALIGN(start) and
ALIGN_DOWN(end, PAGE_SIZE), and skipping ranges where start >=3D end in both
arch_get_system_nr_ranges() and arch_crash_populate_cmem(), would preserve
the previous behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D1
