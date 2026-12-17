Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469304;
	b=BUPEmvTguGUWiLHHUUpVBC+naQTQHpgslrMfgREZb08VzO9CsFGGYWIE7FtPC2bt3pxN
	 clZgWvifNlIMU0nWqHgzx7sDBWcbn+V9cKqy3al3HFmegX+kcs2az6zKXEvlkxGiMad3S
	 3aUUwfQURAZ5iiLd4PVHPu/zm43U42iKyZqFAtw+NohUbEE16mdpaia+3m6pO0a8tDfv/
	 P41aF49Z9SR4+kDjeyAnhj5DPVZNP7Md688wbvkFzGYylamGBPXQVcJYxFbnjofWkYIlr
	 9fmofTXk2VufRQeG0YmVbLu3k/GFyHNJJbkyOrq1wsquqoFf1XmbhuH4kDqjvop16zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469304;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e7kOvhJyVVooQF2cGQExo1CJpZ4iE88LOI9JuXnzOgw=;
	b=2etvg3gRTedaBQU3yJ0K0UMyLxzfuQ5idVqQyoLUq0V6QosoyLRoxs2vuWx80h3+2kSA
	 TVhNcmH2i6/1Qu2VK0IAeI8ghVlCttcFPI8D0SwUJyw8OxGxsrT6akDielyQsEIxSeoC5
	 v2krNIkX0HuNaPxBXQto3KnZcmL223cfNfiYmGyVHu8fWC0JlhifZPITRGmsNy/6p4b4F
	 YH5hBksLhlQEyzTTXDJWmXEqBzePkU9tQDf88bEaGBrn4erdpL9hC9JAHLWxU/sQ8jViH
	 Htkibqb/vGAnDXA83e5n0qF0WYlb5om734mPcL7GWRZlixNmgLPoTZ9hISBN5c9pIrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+Tn50xO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F86C606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+Tn50xO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBFA21F00936;
	Thu, 17 Dec 2026 01:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797469304;
	bh=e7kOvhJyVVooQF2cGQExo1CJpZ4iE88LOI9JuXnzOgw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O+Tn50xOtbRjd3dt/55wPt/i+rYAnW0davc6KWiiA5lGPpu9iZ5VQ1Fqj9OPgznK/
	 M7tbpSJDv1qlM9ACWUH7iTt0K5Pd+9nm5nKsicQ1IuuUelWPtsZcn7xil5Bkajmu/W
	 QwZbT+cl8LfMGWI4cPfhsrOBFpXZY88bB81c1pnz0kldvXK7jRblUDiJ5DreDOVXtr
	 +1pnssKGNCSEUWwxaedT48c+2JRU9CSkx0o0Cr+0TRjCmgL+QJb4NrhBlvoO94Uzwv
	 ZV1lvYK7lF2Nt+GVNMTEX3T6duRh1bq5HEkRq1pX42l6FivvkSqIUcE1jD67ashMmd
	 GqtbkaQ7eZA8g==
Message-ID: <sashiko-outbox-274298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page
 tables below 4 GiB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217001735.3242899-14-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
 <20261217001735.3242899-14-midgy971@gmail.com>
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
Date: Thu, 17 Dec 2026 01:01:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iommu/rockchip: iommu_data_ops_v2_rk3568 function-pointer table
  is non-const
--

commit 151a7c08446ac8e89cfadd26621d9c6953688262
Author: Midgy BALON <midgy971@gmail.com>

iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB

This commit adds an RK3568-specific rk_iommu_ops table that restricts page
table allocations to GFP_DMA32 and sets a 32-bit DMA mask, while matching
RK3576 and RK3588 explicitly to keep them on the generic v2 ops.

> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iomm=
u.c
> index 45d78fca6758a..24d240b738922 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c
> @@ -1390,13 +1390,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 =3D {
>  	.gfp_flags =3D 0,
>  };
> =20
> +/*
> + * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
> + * bus, so the page tables must live below 4 GiB (GFP_DMA32) and the DMA
> + * mask is kept at 32 bits for the same reason.  The PTEs themselves can
> + * still carry a 40-bit PA (see rk_mk_pte_v2).
> + */
> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568 =3D {
> +	.pt_address =3D &rk_dte_pt_address_v2,
> +	.mk_dtentries =3D &rk_mk_dte_v2,
> +	.mk_ptentries =3D &rk_mk_pte_v2,
> +	.dma_bit_mask =3D DMA_BIT_MASK(32),
> +	.gfp_flags =3D GFP_DMA32,
> +};

[Severity: Low]
Can iommu_data_ops_v2_rk3568 be declared static const?  Every pointer to
struct rk_iommu_ops in this driver is already const, and leaving this
function-pointer table non-const places it in writable .data instead of
read-only .rodata.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217001735.3242=
899-1-midgy971@gmail.com?part=3D13
