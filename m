Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011925;
	b=oB3lN9UOIhFSpbL44liUsmsomjQZuUHVrU57HgAp8QLIvsZojqUlQ1NSGR1OEXuW1bMp
	 /4Nu2oL7u3uBGHdJhi6n4wNxi5wzHF4SiOczLneT/mVc70WfSpvqlDHwQxOv5HvI+BYB4
	 Bcl0GqNcg+1Gxi9nXhCBJ4NzcCLSojHdpcGOekwkvasfrCyVAO3pEquKLeirewLY0HR00
	 fJC66/6pVEj8Pkxtr0aDys58jHuQwGIH+ABDNeOgjAbsNKLZEy97xr2JrSMo58YvXz0bA
	 GvccNVdsvJT3PL4fEpaETz1WKgEZHnG2+Bp5lfwh4IDJ9LxhPLq/eqN9VULzpZW+Whg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rg+LugedIJCyBq0KKd0zqPnkaN82bdIEcDpqOmeoCVk=;
	b=DFT2pAZ/r2ctN7jqKkk32c84xWHWFJA3eF06YxgogVP0tkWooJGwvUTpJvxkE8YE0Xtv
	 7ptx7cW6fIIL7Z+xP1fBvunTj6xnXn2PS6RsOG9GNEBswgsBdnCXkczIzOTj19cApBKnL
	 MjoMjsQjTKW1icrBbTcon5yKLPURTJANrlj+CEhuYbndzJ1ZPw4euV8UfyvE8qlA7nHDj
	 mM6gN2YVnMlJw4GPHu4NJ/wG/KEEZBO2GHiQpKVQkw4+yTNsc7PBNo6hXLuINPauXyT4W
	 Lj7RhLEH1wvrtH80qLJRYg9LoJ6946/UBRzU8C+rvzOtRHKHxC/seLJHRBC8UWNOZKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni0bQkvp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68398606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 17:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni0bQkvp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACC671F01563;
	Fri, 11 Dec 2026 17:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011925;
	bh=rg+LugedIJCyBq0KKd0zqPnkaN82bdIEcDpqOmeoCVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ni0bQkvpZ3zYddV52q7Jr//1Qk3KslP2QUaZ27vlvRAuGwK0ZREk61HvyvIxwXUgk
	 4oQg47pyHodKT049AXhREbApddcPrZPfMiAJp6MQNRDz6ugjOQBo4aTX+O5Hj8UsmH
	 FwimrEbwJbtxVLmjmOe0JPgDE1fmLO+90gS+S/D39ls8ys5dMY6ezweA0wsKxt3+zf
	 9mDf/DIdqQNh5mYNQuIR4VFn5sFk/f14AcaQwGtem9wbonPRkGYvIPP3hs8kHEKNnH
	 uMUUhJ0PpRG7cVECkYuL3hzbEJF0/s+ExGDH0AHJRi8AL9V9KnvU7GSwxGTN8kvZcQ
	 re7ZeU5ecxDmA==
Message-ID: <sashiko-outbox-264191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/9] arm64: Add support for MEMBLOCK_PTEMAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-mm@kvack.org, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org
In-Reply-To: <20261210175209.224169-3-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-3-vdonnefort@google.com>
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
Date: Fri, 11 Dec 2026 17:58:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: mm: map_mem() maps MEMBLOCK_PTEMAP after kernel linear
  aliases
--

commit 4c41f4b786816194b864bbf6ca068246f21f3d80
Author: Vincent Donnefort <vdonnefort@google.com>

arm64: Add support for MEMBLOCK_PTEMAP

This commit switches map_mem() from for_each_mem_range() to
for_each_mem_region() and adds NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS
when mapping memblock regions marked with MEMBLOCK_PTEMAP.

> diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
> index 19459a4a870a2..f90138dcfcc2a 100644
> --- a/arch/arm64/mm/mmu.c
> +++ b/arch/arm64/mm/mmu.c

[ ... ]

> @@ -1237,17 +1241,21 @@ static void __init map_mem(void)
>  		 * regions. The cost is at most one page of unmapped gap at
>  		 * each boundary.
>  		 */
> -		start =3D PAGE_ALIGN(start);
> -		end =3D end & PAGE_MASK;
> +		start =3D PAGE_ALIGN(r->base);
> +		end =3D PAGE_ALIGN_DOWN(r->base + r->size);
>  		if (start >=3D end)
>  			continue;
> +
> +		if (memblock_is_ptemap(r))
> +			rflags |=3D NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS;
> +
>  		/*
>  		 * The linear map must allow allocation tags reading/writing
>  		 * if MTE is present. Otherwise, it has the same attributes as
>  		 * PAGE_KERNEL.
>  		 */
>  		__map_memblock(start, end, pgprot_tagged(PAGE_KERNEL),
> -			       flags);
> +			       rflags);

[Severity: Medium]
Can mapping MEMBLOCK_PTEMAP regions after the kernel linear aliases
trigger a BUG_ON() panic during early boot?

When force_pte_mapping() is false, map_mem() maps [kernel_start,
init_begin) and [init_end, kernel_end) first without NO_BLOCK_MAPPINGS
or NO_CONT_MAPPINGS, installing block or PTE_CONT mappings.

If a MEMBLOCK_PTEMAP region overlaps either range, re-mapping it here
with NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS hits BUG_ON(pud_leaf(pud)),
BUG_ON(pmd_leaf(pmd)), or BUG_ON(!pgattr_change_is_safe(...)) in
init_pte() when clearing PTE_CONT.

For a static reg lendable-dma-pool DT node (added in commit
"dma-mapping: Introduce lendable-dma-pool"),
early_init_dt_reserve_memory() skips memblock_is_region_reserved() when
nomap is false, and rmem_lendable_fixup() does not check for overlap.

Mapping MEMBLOCK_PTEMAP regions before the kernel linear aliases,
alongside arm64_kfence_map_pool(), would preserve map_mem()'s
finer-before-coarse ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175209.2241=
69-1-vdonnefort@google.com?part=3D2
