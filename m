Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011928;
	b=mvXMYYWP8IAOVkcgehulhnq+8d8vWVnSH/QEZaLPwNrUkRgGk/j6YRGV0FRyYRo5PYy5
	 xInJl7vkTWZ5tPi9SN1VC1Hh6WdOo9i4BZnF/FE2ZVzssS2Ml2IqqTUSi9/Oekj764ffr
	 xE9Ua6a11h9d6CZ3np0Hyr/lPxW1onhU4OLs0pFKG+t0l7XjoxgiYoMRA9lTqsnMmFvqM
	 D3l4HpL5vVCrv2HNNNKkKMwxbiHg9nGslM0NrhdUpytKCO862L5XK+D0u5MubP/RGgEex
	 2uQyxSUIrp6W1kvVP8tBz3IFLEVq5sp4DnElS9J+xsrhAN4dNoO/Zngo54PIjADubSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ts4Bn0GzBvQIJGVR+YFooJmizxBL3gIRGVKUVD86ig4=;
	b=z4UwPp8SheO/Sy0k5GnKo/6rWEP9D5azS6y4on50yzoJf/E2Tjv8culThKmOFkXfNEYJ
	 hLtYqZJmX9BaGUQatFgHgpjKprEBBzXyONinwPdHZX4JS6LyUBsO/YI/00XenYkfLJ7XZ
	 zmkzUaB5DoQqTpFvXPHkSMM8H+SBBfLZKpWQtgBVlEsOaej2WtrQ2Y9Dwr9RPyr3Ce13y
	 D+aoLzirqzKXkVXRYJlC85BukuGRXIOWHje7NdkdqQ/L0kEXtr7+gCwSWkxmh3Pn7lqF5
	 AaSmlQCws1M89WKP8eryOGQ+WbhNrMVv86QNGWOVceOp9D+usYhMqcndneMxjcvg/gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aR7/rytF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6731E606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 17:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR7/rytF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA3D1F01562;
	Fri, 11 Dec 2026 17:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011928;
	bh=Ts4Bn0GzBvQIJGVR+YFooJmizxBL3gIRGVKUVD86ig4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aR7/rytFv6jEzM449Mypf2USCcL4pQP2FEB4qgLgDFW0ZgnbNdITmCobW1x6nm3vM
	 R9U96TUWgGbSwXbT1HEJjc0XpBVv78ZMANIrQOThKbxKAd8daFztHC+30Z+r8mojAU
	 YU2WhHbiD0+3pBKNbzWCYz7aWtLqNyQ2tzyfiho2ySCpu63LJt/M/x9WsniXjykZES
	 WdvJ5xlhmNhMU7XTlUpFydOR4nMpp6hhyCqEQBir2yp8T1vEMzFaRDjtGKHr9eL6cb
	 F7lFtth6MtwrGAXACa4lhrk37C5SV4ZEOdFg366iZnr3qFkPKZdON57ERNHawCTri9
	 v7ChECUjU3B5w==
Message-ID: <sashiko-outbox-264197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/9] arm64: Introduce zap_direct_map() and
 restore_direct_map()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-mm@kvack.org, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org
In-Reply-To: <20261210175209.224169-9-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-9-vdonnefort@google.com>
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
Date: Fri, 11 Dec 2026 17:58:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: mm: restore_direct_map() can take non-IRQ-safe
  swapper_pgdir_lock
- [Low] arm64: mm: MTE tag cache maintenance in
  zap_direct_map()/restore_direct_map()
- [Low] arm64: verify stage-1 unmap in zap_direct_map() suffices under
  pKVM stage-2
--

commit ec3aff510daa132b08a898b6a41ac0a8474b162f
Author: Vincent Donnefort <vdonnefort@google.com>

arm64: Introduce zap_direct_map() and restore_direct_map()

This commit adds zap_direct_map() and restore_direct_map() on arm64 to
unmap and remap kernel direct map ranges for memory lent to secure
world, along with cache and TLB maintenance and hibernation protection.

> diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
> index 07d3dd9324599..697e77cbb2bf9 100644
> --- a/arch/arm64/mm/pageattr.c
> +++ b/arch/arm64/mm/pageattr.c

[ ... ]

> +	/* Flush any lazy vmap TLB aliases left from a previous use */
> +	vm_unmap_aliases();
> +
> +	dcache_clean_inval_poc(start, end);

[Severity: Low]
On systems with FEAT_MTE enabled, do dc civac (via dcache_clean_inval_poc())
and dc ivac (via dcache_inval_poc() in restore_direct_map()) also clean and
invalidate cached MTE allocation tags to the Point of Coherency, or do they
only operate on data cache lines?

This rests on an architecture detail that could not be confirmed from the
kernel source.  Because map_mem() maps linear-map memory with
pgprot_tagged(PAGE_KERNEL) when MTE is enabled, if dc civac and dc ivac only
maintain data lines, zap_direct_map() would leave dirty allocation tags in
non-secure caches that could be written back while secure world owns the
memory, and restore_direct_map() would leave stale cached tags on reclaim.

> +
> +	if (in_ptemap)
> +		ret =3D __set_direct_map_invalid_noflush(page, nr);
> +	else
> +		ret =3D set_direct_map_invalid_noflush(page, nr);
> +
> +	if (ret) {
> +		atomic_dec(&direct_map_zapped);
> +		return ret;
> +	}
> +
> +	flush_tlb_kernel_range(start, end);

[Severity: Low]
As reported by Sumit Garg on v3 [1], when an arm64 host runs under
two-stage translation with host stage-2 enabled (such as pKVM), can a CPU
still speculatively access or cache-fill physical addresses whose EL1
stage-1 direct-map PTEs have been invalidated and flushed with vaale1is,
solely because valid cacheable host stage-2 mappings remain?

This rests on an architecture detail that could not be confirmed from the
kernel source.  Under pKVM, __do_ffa_mem_xfer() handles FFA_MEM_LEND via
ffa_host_share_ranges() -> __pkvm_host_share_ffa(), which marks pages
PKVM_PAGE_SHARED_OWNED without unmapping them from host_mmu.pgt.  If the
answer is yes, unmapping only EL1 stage-1 in zap_direct_map() would not
prevent non-secure speculative accesses on pKVM hosts unless host stage-2
also unmaps lent pages.

[ ... ]

> +/**
> + * restore_direct_map() - Restore a zapped page range in the direct map
> + * @page:	First page of the memory region
> + * @nr:		Number of pages
> + *
> + * Restores the default kernel direct mapping and invalidates caches for=
 a range
> + * previously zapped with zap_direct_map().
> + *
> + * Context: Any context.
> + */
> +void restore_direct_map(struct page *page, unsigned int nr)
> +{
> +	unsigned long start, end;
> +
> +	if (WARN_ON_ONCE(!page || !nr))
> +		return;
> +
> +	if (WARN_ON_ONCE(!is_ptemap_range(page, nr) && !can_set_direct_map()))
> +		return;
> +
> +	if (WARN_ON_ONCE(__set_direct_map_default_noflush(page, nr)))
> +		return;

[Severity: Medium]
Can restore_direct_map() acquire the non-IRQ-safe swapper_pgdir_lock,
violating its documented "Any context." guarantee?

On systems with 3-level paging (!pgtable_l4_enabled()) or 2-level paging
(__PAGETABLE_PMD_FOLDED) and block mappings outside MEMBLOCK_PTEMAP,
split_kernel_leaf_mapping() leaves full aligned PUD or PMD leaves unsplit.
Restoring such a range calls __set_direct_map_default_noflush() ->
pageattr_pud_entry() -> set_pud() (or pageattr_pmd_entry() -> set_pmd()),
which routes entries in swapper_pg_dir through set_swapper_pgd() and takes
plain spin_lock(&swapper_pgdir_lock):

vmalloc() / zap_direct_map()
  set_swapper_pgd()
    spin_lock(&swapper_pgdir_lock)
    <hardirq>
      restore_direct_map()
        ...
          set_swapper_pgd()
            spin_lock(&swapper_pgdir_lock)  <-- spins forever

In addition to self-deadlocking on interrupt re-entry, spin_lock() sleeps in
atomic context on PREEMPT_RT.  Should restore_direct_map() document a
stricter context requirement?

[1] https://lore.kernel.org/r/179578166371.172025.10770561998032628043.b4-r=
eview@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175209.2241=
69-1-vdonnefort@google.com?part=3D8
