Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415885;
	b=e4Tc6yyvQ7gqdeuoFSydMudpAh47IwLWLRNQExpAWUFVEjbJD/dX9fntWpgArNUl+bdh
	 5rSf1PEGQB04y5S7YXZRMmPjVE93vzZK8/t8ruKw+LwPVjpySKfJ6KZhI2OVT/b03UTMK
	 DhXrGgtJvbTv6NU5MrM9iIx7It9tlkemzhnsXgB+vlwljdh+CKmNSxSQxxGZnXwUuAnIh
	 OCllczNERDxynZJzwT0cZu1MltwSrtCCEqPzzlzrgoTEtSSHih8GKXDi94wM64I2QAh3K
	 be+pHb3CV0j5c0/GTHJICA+dfzqWxcIcqm1P6PGSJsE8IMpQlPoY8YaHZR9OQEoq8MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415885;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bUFdIxndTkRtZk+RlXsGX+2VvT+DWIory+1kffeFm34=;
	b=ihOH0itDZBg7lQDPcxzYHxIT44h9mieWhZxKxKBt4VE6m2ToRUGOT7Vskk7rI7tuHHI4
	 yYuDwePEpqO1OEJfDKGJ3HC6FKGgopzxtSMcfo8SYdLGCNczeg1PrdWKoO4iFZ3iaSQWM
	 +MSWDne13cx0do88bDk8XqDlnOhs8bGmhjImvx+Y4vjQyEcJJXFA/FErCbTqfVeWCLbot
	 A6P2I+tM9JpvLlUbz43kbuMMrqBmntjsqNp4ldI2d9RryIiZsdMik2CkqF59CK9dyR+br
	 Xjre6HNbu54Tj29i2niMWeYxNKhnoOctJTJd/eupv8rc8ifQqDtmYu17dl2GgWXv+1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2E19kDP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395F1606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2E19kDP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6F01F01565;
	Wed, 16 Dec 2026 10:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415885;
	bh=bUFdIxndTkRtZk+RlXsGX+2VvT+DWIory+1kffeFm34=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m2E19kDPHJT2IflZKMQMqs+PO9ffbdDwcC0seibmxfVC9cKeWqVDOweVcaCzJwqCJ
	 lzsNF3Rh0a+hPYrabzBHUZTiPBAb5hzJAd1ovpoFa1Tcb4bVhYHsSYt9Gd8/TfeKjm
	 Vu3fvv4WjQkM8Gn/QnX6z7fY5qNyNxLlwsB+cZU27hd/U18Fasw+G2ucNGsBnaD/ky
	 jy6NpS6f4YlvsI9pqRJKh7NB+VxXRNX5hC5GlUJ4a2YeWbTWniYwyUitsrf0XLaxCW
	 5vwPm84VvVxYdoHWCGsdVbfwPbIp5VFx1CD2Tk7oib0+fW+BVUK0zUFPPHZPWuWvdV
	 x9W8bQwAmX1aw==
Message-ID: <sashiko-outbox-272714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables
 below 4 GiB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216095343.2504526-14-midgy971@gmail.com>
References: <20261216095343.2504526-14-midgy971@gmail.com>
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
Date: Wed, 16 Dec 2026 10:11:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] iommu/rockchip: unused forward declarations and stray blank line
- [Low] iommu/rockchip: inaccurate comment on of_match_device() matching
--

commit d324519354fd8bfa6c71780c094b77d1202adc20
Author: Midgy BALON <midgy971@gmail.com>

iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB

This commit adds an RK3568-specific v2 IOMMU ops variant with GFP_DMA32
and a 32-bit DMA mask so page tables stay below 4 GiB, and lists RK3576
and RK3588 explicitly in rk_iommu_dt_ids[] so they keep the plain v2 ops.

> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iomm=
u.c
> index 45d78fca6758a..1d539aa2feb75 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c
> @@ -1233,6 +1233,9 @@ static const struct iommu_ops rk_iommu_ops =3D {
>  	}
>  };
> =20
> +static struct rk_iommu_ops iommu_data_ops_v2;
> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568;
> +
>  static int rk_iommu_probe(struct platform_device *pdev)
>  {
>  	struct device *dev =3D &pdev->dev;
> @@ -1253,6 +1256,7 @@ static int rk_iommu_probe(struct platform_device *p=
dev)
>  	iommu->num_mmu =3D 0;
> =20
>  	iommu->rk_ops =3D of_device_get_match_data(dev);
> +
>  	if (!iommu->rk_ops)
>  		return -ENOENT;

[Severity: Low]
Are the forward declarations for iommu_data_ops_v2 and
iommu_data_ops_v2_rk3568 needed?  Neither symbol is referenced before its
definition later in the file.  The added blank line before the NULL check
in rk_iommu_probe() also looks unintentional.

[ ... ]

>  static const struct of_device_id rk_iommu_dt_ids[] =3D {
>  	{	.compatible =3D "rockchip,iommu",
>  		.data =3D &iommu_data_ops_v1,
>  	},
> -	{	.compatible =3D "rockchip,rk3568-iommu",
> +	/*
> +	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
> +	 * compatible, and of_match_device() picks the first table entry
> +	 * matching any compatible, so list them explicitly to keep them on
> +	 * the plain v2 ops.
> +	 */
> +	{	.compatible =3D "rockchip,rk3576-iommu",
>  		.data =3D &iommu_data_ops_v2,
>  	},

[Severity: Low]
Is this description of of_match_device() accurate?  __of_match_node()
scans the entire table and picks the entry with the highest compatible
specificity score from __of_device_is_compatible(), regardless of table
order; table order only breaks equal-score ties.

The commit message makes the same claim about first-table-entry matching.
Listing the specific compatibles still works because they score higher
than the rockchip,rk3568-iommu fallback, so updating the comment and
commit message would avoid misleading future readers about table order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095343.2504=
526-1-midgy971@gmail.com?part=3D13
