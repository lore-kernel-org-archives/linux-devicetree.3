Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784743;
	b=a86MWmgiNABrn+5DDqCoBxP/iXCal20GWxEssiBloq9lPFQlTGWR6Dt4oZzYy9TO8Yml
	 tRYZwvbOh/RdiZpbOQ4LLK574O/8Ao/DDxqHPN0R8b/0D1yq1rbAWXdyz5Jx8tyxzuB1z
	 PjahNBcWtRBUfWWfGiDJz1bGBeAlx5VLtGUpsihKLYjsTmkyL/fs8o/t/ONqYveI/+RXP
	 DVHpUnbfF3KTpLRrpC1rWKcTlnMA/sIAFnMk4wv3rMdo48c2CsuR93vIYxSSLJkAdKLC5
	 z0Fcs0lHOqyw7UN5RoQsetP1ljo28YTDVntclCpQZi4Z/vFFG6U/4day4PSyRRmOp4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9f8fHPfTof/ovUTziUUVrCAqgeWdWo/jQ1MWVFsgQY8=;
	b=WnwUWa3oHpVBtvJLLHSy+5iHRssez3OcRKL4acLVuuuhUry1iZzYoLkbjW5FuQmsyUV9
	 lbfsIo9qYqhaspOaeDbdLcavNT9QERY9C/dq0XZfN0+Tg2ewzXegb6dE7bBrk+FavYV8k
	 X3OBI6Tjlt6Gykd7GAB5MQgOqBrF0SznN28uvj6n8TUj1Iq7QtJjUgw4lAFcXIyS6K7en
	 B/J9EvWkQwFwVTW45J8N+9fbdlVf8Kdu4lNmS3En8j0wfAtKobO3tMz0XwYpGI1+FQmOt
	 27XvwN7bM0ZI5EVcIbqQ2Cc+9sbDleyjWW8VKaJmTB3WKj5B3CLo6dCrQc3dCfVG4IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gwen2Dd/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA5B606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 02:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwen2Dd/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E1D1F00936;
	Wed,  9 Dec 2026 02:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784743;
	bh=9f8fHPfTof/ovUTziUUVrCAqgeWdWo/jQ1MWVFsgQY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gwen2Dd/2DrFaRU8MM5D+yuiH1zBz467DOntFBzdzZleR5Iz+jOayH98oWNWBpN1v
	 PzTfLCPArKygcFgirwzh3B4patkMK/qMMEs5+EmlKF9OKXrFIw9EDhMWQHraC8TyDB
	 gvqE5qhcbX4yzKEu5U69Ex/JabM4tPL43ank4RRlH2hliU2xdbfvtudjo/yT65zu5I
	 q/eTHeUA6Wb7KbqTa7Tl/oKYmRzCizMhrA0NtBsmtFjf2Svxtja4TUNUMdOz4i3+7Z
	 Aqlrr5sex11AcX0SHOMw2tj0YcE5KVHiss+4hPxkl0d1/tICNOzytgHr7uifq8dPW1
	 9vX11z8TvkHiQ==
Message-ID: <sashiko-outbox-257921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 8/8] crash_core: skip MEMBLOCK_NODUMP regions when
 building vmcore ELF header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-9-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-9-chenwandun1@gmail.com>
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
Date: Wed, 09 Dec 2026 02:52:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] of: reserved_mem: undeclared reserved_mem_reserve_failed breaks
  build
- [Medium] crash_core: PowerPC vmcore header builders do not skip
  MEMBLOCK_NODUMP
--

commit 32968be8d45a90273c50affa99e51585da83b69a
Author: Wandun Chen <chenwandun@lixiang.com>

crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF header

This commit updates crash_should_skip_region() to also exclude
MEMBLOCK_NODUMP memblock regions when building the vmcore ELF header.

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index 394a0bbcd01e8..edb3947fc3138 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -283,10 +283,10 @@ static struct crash_mem *alloc_cmem(unsigned int nr=
_ranges)
>  }
> =20
>  #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
> -/* Exclude NOMAP regions from the vmcore. */
> +/* Exclude NOMAP and NODUMP regions from the vmcore. */
>  static bool crash_should_skip_region(struct memblock_region *reg)
>  {
> -	return memblock_is_nomap(reg);
> +	return memblock_is_nomap(reg) || memblock_is_nodump(reg);
>  }

[Severity: High]
Does this series build with CONFIG_OF_RESERVED_MEM enabled?

In drivers/of/of_reserved_mem.c, fdt_mark_reserve_mem_nodump() from commit
"of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP"
checks reserved_mem_reserve_failed, which is never declared anywhere.

__reserved_mem_reserve_reg() only logs early_init_dt_reserve_memory()
failures, so removing the check without tracking them would let unreserved
static regions be marked MEMBLOCK_NODUMP and omitted from /proc/vmcore.

[Severity: Medium]
Should PowerPC's vmcore header builders also skip MEMBLOCK_NODUMP regions?

PowerPC selects ARCH_KEEP_MEMBLOCK and OF_RESERVED_MEM, so
fdt_mark_reserve_mem_nodump() splits memblock.memory with MEMBLOCK_NODUMP,
but PowerPC does not use crash_should_skip_region().

Instead, get_crash_memory_ranges() in arch/powerpc/kexec/ranges.c and
fadump_populate_elfcorehdr() in arch/powerpc/kernel/fadump.c iterate via
for_each_mem_range(), which skips MEMBLOCK_NOMAP but not MEMBLOCK_NODUMP.

Because add_mem_range() and sort_memory_ranges(*mem_ranges, false) do not
merge adjacent ranges, PowerPC still dumps MEMBLOCK_NODUMP regions while
emitting extra fragmented PT_LOAD headers for each split region.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D8
