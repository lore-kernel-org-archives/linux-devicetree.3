Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759616;
	b=lOo24lvzrLDXU0GW2v2b8zCtyOqwKXtv9oM4nBtNihXIqy6QC3/qI3FoOM3JShcT+mk8
	 n2AwPwakSahKByy+1fehbXZtBUFCTfguOqsjts8v8oi3E4ZC+8POSgEJ3he4yjAlHIKHp
	 iBt0JyXEiReXj38HyIZazmA5eLNpkVo9bIP4bsoSDC3XJ8HdJAvwepcTPh1AwpVCk6mzr
	 SSE+AFnD7zcKc3VN2j9zSwHaktEZfoYy2xWorZGz7HpxD9VXILmW8xKjx38O6h+XizIeF
	 +R222vdUEjFwwTLY/40kYT7QJuoNPkTPMoBReJYgSgUJzIDi1LOe1zdfjzFxsRVZj0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759616;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Olbv+cP5DEgvJxzXHbsvpSYRctbRo/zqThawgbVR9sQ=;
	b=yejroaMuHViINRiIh7/K+OGOcYOeu1IYB0vNmnDTnffkwezUBFN/pBqZb3BnJSXm6dS5
	 iksyxJDEjQEptmQrcsovmZCy9D8uDnDWlXaBCx+BOP3Et/ZlKPDkr06P1XeRnKlrjICg/
	 0+4Fb8p9nvhYHRNuzln9NJwXApCl81flsKLtygJGOT4A92pPnZR0CQuw8CIfErsVFJXOA
	 27T9dyVd0PGomf8nl8t7MUQOtfWkK0+m3vqcH5Mituext49umJ4d2sHerrUQnDtqbx44M
	 7Uf7oLOzhaLxKLhAbJvQ2PbwSYP8+lE2L/jgpeSlStd3EPZltK1ygDsIii1IV2BU9qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPzv8k6H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29045606A685
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPzv8k6H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 670E01F0092B;
	Tue,  8 Dec 2026 19:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759615;
	bh=Olbv+cP5DEgvJxzXHbsvpSYRctbRo/zqThawgbVR9sQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FPzv8k6Huaf0eFLY3nxd1mAp92odaJBbgQwrOdQop5BIdoOH38RdbOlx7pgyvpZqc
	 I+Lholt4hj4a1QLSTE12m+hLnqFB8DXnJbYD7PUhAahX/lBypnl+z1q+707ITzsIG7
	 mhnxU4NAa1JmkcPFGaicUbGYD52Geenpj9Ob0Hxx4NEacSqDTJaPCNPhsxS0xZPTPc
	 FLFUyHXYXnBq9s/x1CpAVxJomWaThGQUCp8lpTPL7BUYDeKr84cTmwRNphPPqoS5yn
	 I6LTelmR60kjHVNPB62yOyoGRqQ3/3jbn17GrJpLPjGDDTkasL12B8h5gNiry3CHdB
	 Do/j9clL2N2mQ==
Message-ID: <sashiko-outbox-257365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/27] media: mali-vpu: add MMU software page table
 manager
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-10-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-10-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 19:53:34 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: mali-vpu: per-PTE DMA sync amplification in bulk MMU
  map/unmap/remap
- [Medium] media: mali-vpu: missing dma_wmb() in
  mali_vpu_page_table_walk()
- [Low] media: mali-vpu: redundant DMA sync in mali_vpu_mmu_alloc_page()
- [Low] media: mali-vpu: misleading multi-VA comment in
  mali_vpu_mmu_map_pages()
--

commit b266eff9c738f6cf73f34c51ce5f816bade0a983
Author: Rath Sankaralingam <rath.sankaralingam@arm.com>

media: mali-vpu: add MMU software page table manager

This commit adds the Mali VPU two-level MMU page table manager for
allocating, mapping, unmapping, resizing, and writing firmware-visible
virtual address ranges, and configures the V76 40-bit DMA mask and
maximum DMA segment size.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-mmu.c b/drivers=
/media/platform/arm/mali-vpu/mali-vpu-mmu.c
> new file mode 100644
> index 0000000000000..0723b0a31034f
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-mmu.c

[ ... ]

> +	/* Map in L2 page if it is missing. */
> +	if (!l2->linux_page) {
> +		if (!alloc)
> +			return ERR_PTR(-ENOENT);
> +
> +		l2->dma =3D mali_vpu_mmu_alloc_page(mmu->dev, &l2->linux_page, DMA_TO_=
DEVICE);
> +		if (!l2->linux_page) {
> +			dev_err(mmu->dev, "failed to allocate L2 page. va=3D0x%x", va);
> +			return ERR_PTR(-ENOMEM);
> +		}
> +
> +		l2->cpu =3D page_address(l2->linux_page);
> +
> +		/* L1 entries require read/write access. */
> +		pte[index] =3D mali_vpu_mmu_set_pte(MALI_VPU_ATTR_PRIVATE, l2->dma,
> +						  MALI_VPU_ACCESS_READ_WRITE);
> +		dma_sync_single_for_device(mmu->dev, mmu->root.dma + index * sizeof(*p=
te),
> +					   sizeof(*pte), DMA_TO_DEVICE);
> +	}

[Severity: Medium]
Does installing a new L2 table into the live L1 table need a dma_wmb()
and WRITE_ONCE() here?

On DMA-coherent ARM64 systems without SWIOTLB, dma_map_page() and
dma_sync_single_for_device() emit no memory barrier.  Without a
dma_wmb() before writing pte[index], the L1 PTE store can become visible
to the VPU before the __GFP_ZERO stores to the L2 page complete.

If a running VPU speculatively walks that L1 slot during the window, it
can read stale memory as valid L2 PTEs and cache bogus translations,
causing DMA faults or memory corruption.

[ ... ]

> +	/* Map in DMA address and flush data. */
> +	*pte =3D mali_vpu_mmu_set_pte(attr, dma, access);
> +	l2 =3D &mmu->l2_tables[mali_vpu_get_index(va, 0)];
> +	dma_sync_single_for_device(mmu->dev,
> +				   l2->dma + mali_vpu_get_index(va, 1) * sizeof(*pte),
> +				   sizeof(*pte), DMA_TO_DEVICE);
> +
> +	return 0;
> +}
> +
> +static void mali_vpu_unmap_page(struct mali_vpu_mmu *mmu, mali_vpu_mmu_v=
a va)
> +{
> +	struct mali_vpu_mmu_pt_page *l2;
> +	mali_vpu_mmu_pte *pte;
> +
> +	pte =3D mali_vpu_page_table_walk(mmu, va, false);
> +	if (IS_ERR(pte))
> +		return;
> +
> +	/* Unmap virtual address and flush data. */
> +	*pte =3D 0;
> +	l2 =3D &mmu->l2_tables[mali_vpu_get_index(va, 0)];
> +	dma_sync_single_for_device(mmu->dev,
> +				   l2->dma + mali_vpu_get_index(va, 1) * sizeof(*pte),
> +				   sizeof(*pte), DMA_TO_DEVICE);
> +}
> +
> +static int mali_vpu_remap_page(struct mali_vpu_mmu *mmu,
> +			       mali_vpu_mmu_va va,
> +			       dma_addr_t dma,
> +			       enum mali_vpu_mmu_attr attr,
> +			       enum mali_vpu_mmu_access access)
> +{
> +	mali_vpu_unmap_page(mmu, va);
> +	return mali_vpu_map_page(mmu, va, dma, attr, access);
> +}

[Severity: Medium]
Can the bulk paths batch dma_sync_single_for_device() per L2 table range
instead of syncing each 4-byte PTE individually?

mali_vpu_mmu_map_pages(), mali_vpu_mmu_unmap_pages(), and
mali_vpu_remap_pages() invoke these helpers in a loop, and
mali_vpu_remap_page() syncs twice per PTE.

On non-coherent ARM64 systems, 16 PTEs share a 64-byte cacheline, so
per-PTE syncing repeats cache cleans, barriers, and IOMMU page-table
walks 16x per cacheline (32x during remap).  For 4K to 8K video buffers,
this turns one map or unmap into thousands of 4-byte DMA syncs.

[ ... ]

> +	dma_handle =3D dma_map_page(dev, page, 0, PAGE_SIZE, dir);
> +	if (dma_mapping_error(dev, dma_handle) !=3D 0) {
> +		dev_err(dev, "cannot map page to DMA address space. page=3D%p", page);
> +		goto free_page;
> +	}
> +
> +	dma_sync_single_for_device(dev, dma_handle, PAGE_SIZE, dir);

[Severity: Low]
Is this dma_sync_single_for_device() redundant?

dma_map_page() omits DMA_ATTR_SKIP_CPU_SYNC and already syncs the
freshly zeroed page to the device.  Syncing again with no intervening
CPU writes doubles full-page cache maintenance, barriers, IOMMU lookups,
or SWIOTLB bounce copies on non-coherent or SWIOTLB systems.

[ ... ]

> +	/*
> +	 * A pages object may be mapped at multiple virtual addresses. For exam=
ple,
> +	 * each core maps the same physical firmware text pages into its own vi=
rtual
> +	 * address region.
> +	 */

[ ... ]

> +	pages->mmu =3D mmu;
> +	pages->va =3D va;
> +	pages->attr =3D attr;
> +	pages->access =3D access;

[Severity: Low]
Should this comment be updated or removed?

struct mali_vpu_mmu_pages only tracks one (mmu, va, attr, access)
mapping, which mali_vpu_mmu_map_pages() overwrites.  Calling it twice on
the same pages object would cause mali_vpu_mmu_unmap_pages() and
mali_vpu_mmu_resize_pages() to miss the earlier mapping.

Multi-VA mappings need to use mali_vpu_map_page() directly instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D9
