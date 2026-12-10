Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909935;
	b=R+BQKjgb3dfy0avKr5xHo6mwAt8HPzAgHcYu9IBBEa483o3b1cvcPdyCzWsBM2eL4mtd
	 Q64bZGSe3ogH1GVFn4pgK1Pl+VqKQK33bs/VHwwGoMJGJP0TbA7romc2zG0aqboGMs75q
	 2RpFVC93/P5uGR1rM2w8eUB6D5s9LjkN/KO4lV82aBZ0yUfhSzbL3oQjXhp4kl0NaJOd1
	 CpRTn0F7/JBBUavc0blEKCWGmA2JaZu7buA5ZHEkgZhs7a2wCpi4ggqeMIvdtaHqIRmMq
	 WvEwdHh+l4+34c2fU0PeEDFr2kmxclaKoiBuhgU9LozXXMLEqaW6SwucTZqQY/+XCFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lwpT9svSFCVQAaBhPRyQ07XhKfOk2Ba1z+RCa3j7PFU=;
	b=H2pbnUPcn0Zs8TkE0cpaOR6c5EjKBUPcOU+F6/8ekjFIE7qeFQlS8NKDBBQaNMcVTgMy
	 wz1EW5/55fzQifBtaV6V9x1sOKygH1PamaWrAES8yfosRMMX8sL1+7a43vnPgFXarWzBu
	 SpsYIbLYbKTRHcJHQJopmjVmqySdQjdNmE6G7jsaBYNxfU6H/YGMHIQcTIsq3G7pvWu7K
	 y60tswuMdc9xLjKutHC/fLdJ5abohWKXac9Cqnf9O7PhFJbTdhFvcJzPFVvV4MmXnjrOz
	 wsRUytjrGN3tKGO86mFvLhe9QiXYb0Q5hofBzFs+Q3JWRDLPt2LrnYHQdsvzTB0GiBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMK5d7QI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D5CD606A68B
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMK5d7QI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C197B1F00A06;
	Thu, 10 Dec 2026 13:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909935;
	bh=lwpT9svSFCVQAaBhPRyQ07XhKfOk2Ba1z+RCa3j7PFU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VMK5d7QID2Qjrqql7R2awC/GDk+5/U9HDIUbpyhAUuX61MVHjS0AnX5wRQx+UU916
	 q5XtJURc2rR/XXRoo+sMtyB2tL/KwfYoLlb5ABYQLirDomqZjyYsYwEbo8s9mLShoI
	 itvCEqnR/9I+uvh54kKCdR0BKnfhSSH+cWnh1ZdbgQbnKNOPA965d8M2CvzvuQ5CiP
	 B8CewwCfIcp35xdge4ASHLhEk0iK6zdd84Xw7jXhEq9shyqDFazF4ZNbzMd/WdmhB0
	 U2Jq7AlVl1JmNchzUc/IxpKNh8oWGXgZaJkw82gETr0omFoOENj7Dcao35wh7Uzr5i
	 IO0awrGxwx7oQ==
Message-ID: <sashiko-outbox-261174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] misc: fastrpc: Place SDM845 SLPI session buffers in
 their SID window
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-sdm845-slpi-v1-1-b6060bab638a@oss.qualcomm.com>
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
 <20261210-sdm845-slpi-v1-1-b6060bab638a@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 13:38:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] misc: fastrpc: dangling *obuf in fastrpc_buf_alloc() causes
  UAF/double-free
- [High] misc: fastrpc: freeing out-of-window IOVA poisons LIFO IOVA
  rcache
--

commit 88e32ed1e954f0cf0d9c24c259a18acb3eda963e
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

misc: fastrpc: Place SDM845 SLPI session buffers in their SID window

This commit sets the DMA mask of each SDM845 SLPI session to the top of its
session ID window so IOVAs carry the session ID bits directly, and validates
that allocated buffers and dma-buf mappings fall inside that window.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ea0adc8f8d750..ba56b7d507daf 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -533,6 +551,14 @@ static int fastrpc_buf_alloc(struct fastrpc_user *fl=
, struct device *dev,
> =20
>  	buf =3D *obuf;
> =20
> +	if (fl->sctx && fl->sctx->sid &&
> +	    !fastrpc_in_sid_window(fl->cctx, fl->sctx, buf->dma_addr, buf->size=
)) {
> +		dev_err(dev, "buffer %pad outside session %d window\n",
> +			&buf->dma_addr, fl->sctx->sid);
> +		fastrpc_buf_free(buf);
> +		return -ENOMEM;
> +	}
> +
>  	if (fl->sctx && fl->sctx->sid)
>  		buf->dma_addr +=3D fastrpc_sid_offset(fl->cctx, fl->sctx);
> =20

[Severity: High]
Does this error path leave *obuf pointing to freed memory?

__fastrpc_buf_alloc() already sets *obuf =3D buf, so freeing buf here witho=
ut
clearing *obuf leaves a dangling pointer.  When fastrpc_get_args() fails,
fastrpc_internal_invoke() drops the context and fastrpc_context_free() calls
fastrpc_buf_free(ctx->buf) again, causing a use-after-free and double free.

Setting *obuf =3D NULL on error, or assigning *obuf only after validation
succeeds, avoids this.

[ ... ]

> @@ -2495,6 +2528,16 @@ static int fastrpc_cb_init(struct platform_device =
*pdev)
>  		dma_bits =3D cctx->soc_data->dma_addr_bits_cdsp;
> =20
>  	spin_unlock_irqrestore(&cctx->lock, flags);
> +
> +	if (cctx->sid_in_iova && sid) {
> +		u32 pos =3D cctx->soc_data->sid_pos;
> +
> +		rc =3D dma_set_mask_and_coherent(dev, ((u64)sid << pos) | DMA_BIT_MASK=
(pos));
> +		if (rc)
> +			dev_err(dev, "session %u DMA window setup failed\n", sid);
> +		return rc;
> +	}
> +
>  	rc =3D dma_set_mask(dev, DMA_BIT_MASK(dma_bits));
>  	if (rc) {
>  		dev_err(dev, "%u-bit DMA enable failed\n", dma_bits);

[Severity: High]
Can freeing an out-of-window IOVA permanently poison the per-CPU IOVA rcach=
e?

Setting the DMA mask constrains only the upper limit_pfn, so addresses below
(sid << pos) stay allocatable if the 4 GiB window fills or fragments.  When
a cacheable-size allocation (up to 32 pages) lands there, fastrpc_buf_alloc=
()
or fastrpc_map_attach() frees it into the top of the per-CPU LIFO rcache.

Because iova_magazine_pop() pops LIFO and checks only the upper bound
(mag->pfns[i] <=3D limit_pfn), every subsequent allocation of that size on
that CPU pops the same below-window PFN, rejects it, and pushes it right
back onto the top of cpu_rcache->loaded.

This traps that CPU and size class in an unrecoverable -ENOMEM loop for the
lifetime of the rpmsg channel, even after all valid buffers are freed and
the session is reopened.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-sdm845-slp=
i-v1-0-b6060bab638a@oss.qualcomm.com?part=3D1
