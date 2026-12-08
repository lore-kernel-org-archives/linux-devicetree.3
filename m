Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770268;
	b=x6CBqPjn4mFRM1qt3V57do0uCqbHM9Rc3eJDgIGfzQgbWYy6gXYCa20lBLnjz3mayCcq
	 hBCFsG1mxqulSp6ULCwXeAOpdcGpMzW6OtHpjdDUBOen4Gw6MXc9mJp1vdQfNX8w6rAcB
	 0tGOrKBBkXbW5vk27TWylGzkFQNlyc9RRlXEuieT8ogwO59GSgZ7QVUACmLEp3RLSFcw4
	 z4JkPJvGGLS5zvGJ2A6E+NlUeEV6tJ9JMdIuvw2LYtOFRDD+nNqSvV7/ey1uBTQxnTwFe
	 iFsNV1Gxgtw4h7m6mPpRJpyTs0FOUCO6Qh/DvS9Mk6DuAPk5q+akw9f/xZPF4NJRK5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UTnlif4eBizgWsWHSJhh8bNHIQEuGyDkkNaflAaij3c=;
	b=GRzuSVN7Zf7eY28fX/dzT1C4bwH1D9powE5R6WdyEOS8nzlRDGYSfSYN9a2DXl+Fm4s/
	 hslgreVEQthgOJRmkyPCfl0c0E/9WcQxWA8kV6wyS+bRz8Dgi2bZXZIqPSVgOVvZt6tS6
	 KbYSIeVcD6hr9VzDjqjWQGRqhur95lURt9Tsn3vfU23AfUsOBMlKscBsu3ibq2WTO/1tP
	 eNN8Bm4l9t4O4YBWnzDhIxtARgfd8vEKb9cpuutjjbTA86Xb2+FLooOJySculDXK5y0lo
	 1Np+kUEiscGF42cyksmPnF0WSAO9xT5wnkECw77aBfplnp2NMp/DwJ7h3nUCoQu283w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6SdNW8n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC46E606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 22:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6SdNW8n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34AE41F0092B;
	Tue,  8 Dec 2026 22:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770268;
	bh=UTnlif4eBizgWsWHSJhh8bNHIQEuGyDkkNaflAaij3c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P6SdNW8nd8Ce8KgsE/hj99XG5TVMKPE/WzOv7+xNk/1c1DcCdG17dFsYtAcAG2ABh
	 PnNYuq4akHT32Im0Qr9YHZXsagYkGnTX+E0lJrP9t5kglmceQlMgMOGm9yTbnttkaC
	 xBFvw/zcgWkNG0ntGICgKNvPWgfCU48eu5+ZOosNoyhZPgIaQyCXSgRSX37hdcR8ss
	 1S5jS6dk6/cgbxA0bAaTsEBM6zs8EnJEeNpf6GqQFwVaBF8SOyV951HoXL6d5SO9d5
	 rN1OkQYrzSVQVsHimftn6CHNRkMjIphmQa4YL4uIpac3HOT3Zhz+CCxEnyIDZ33HLo
	 08jopuQf2IZug==
Message-ID: <sashiko-outbox-257646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 19/27] media: mali-vpu: implement vb2 buffer queue
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-20-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-20-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 22:51:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: mali-vpu: quadratic VA probe thrash in
  mali_vpu_buffer_plane_map()
--

commit 9d843278b44fc73bf9dd401dc01e8459bc5b7b3b
Author: Rath Sankaralingam <rath.sankaralingam@arm.com>

media: mali-vpu: implement vb2 buffer queue handling

This commit implements the vb2 buffer init, queue, and cleanup callbacks
for the Mali VPU driver, mapping buffer planes into the firmware virtual
address space and deferring submission until the firmware is running.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c b/driv=
ers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
> index 52491c0721d2c..be5cb438e6713 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c

[ ... ]

> @@ -52,3 +143,168 @@ int mali_vpu_vb2_buffer_out_validate(struct vb2_buff=
er *vb2_buf)
> =20
>  	return 0;
>  }
> +
> +static int mali_vpu_buffer_plane_map(struct mali_vpu_buffer *vpu_buf, ma=
li_vpu_mmu_va begin,
> +				     mali_vpu_mmu_va end, u32 plane)
> +{
> +	while (begin < end) {
> +		struct mali_vpu_buffer_plane *p =3D &vpu_buf->planes[plane];
> +		int ret;
> +
> +		if (p->pages->capacity > ((end - begin) / MALI_VPU_PAGE_SIZE))
> +			break;
> +
> +		ret =3D mali_vpu_mmu_map_pages(vpu_buf->mmu, begin, p->pages,
> +					     MALI_VPU_ATTR_SHARED_RW, MALI_VPU_ACCESS_READ_WRITE);
> +		if (!ret) {
> +			dev_dbg(vpu_buf->dev,
> +				"memory map buffer. buf=3D%p, plane=3D%u, va=3D0x%x, size=3D%zu.",
> +				vpu_buf, plane, p->pages->va,
> +				mali_vpu_mmu_size_pages(p->pages));
> +			return 0;
> +		}
> +
> +		if (ret !=3D -EAGAIN)
> +			return ret;
> +
> +		begin +=3D SZ_1M;
> +	}
> +
> +	return -ENOMEM;
> +}
> +
> +int mali_vpu_buffer_map(struct mali_vpu_buffer *vpu_buf, mali_vpu_mmu_va=
 begin, mali_vpu_mmu_va end)
> +{
> +	u32 i;
> +	int ret;
> +
> +	for (i =3D 0; i < vpu_buf->nplanes; i++) {
> +		struct mali_vpu_buffer_plane *plane =3D &vpu_buf->planes[i];
> +
> +		if (plane->pages) {
> +			ret =3D mali_vpu_buffer_plane_map(vpu_buf, begin, end, i);
> +			if (ret) {
> +				mali_vpu_buffer_unmap(vpu_buf);
> +				return ret;
> +			}
> +		}
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can this 1 MiB speculative probe loop cause quadratic PTE and DMA-sync
thrashing in mali_vpu_mmu_map_pages()?

mali_vpu_buffer_map() restarts from the region base for each plane without
checking if the VA range is free.  On -EAGAIN, mali_vpu_mmu_map_pages()
rolls back every 4 KiB page mapped so far (two dma_sync_single_for_device()
calls per PTE), and the loop advances begin by only 1 MiB.

Because mali_vpu_rpc_mem_alloc() shares the same regions with a 16 MiB
granule (MALI_VPU_RPC_VA_GRANULE), RPC allocations can leave multi-megabyte
gaps that larger 4K/8K luma planes cannot fit into, repeating the map and
rollback cycle at every 1 MiB step.

Since mali_vpu_submit_deferred_bufs() maps deferred buffers under
sess->lock on the single-threaded vpu_dev->irq_wq, this stalls firmware
IRQ/RPC handling and session ioctls on non-coherent ARM SoCs.  Tracking
allocated VA ranges or checking availability first would avoid the thrash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D19
