Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979889;
	b=J5TbzEjtRJXkyfFXVWsxipRkDzIf2ynQs6NZT7H2uwObyhVvhmL1u36B/Z2E6FyShIeL
	 Bm2JjyywvOa30WRlKU+bvaWk2mwXam2WtFulZTSkpvy/cwoRmSN1G4brTZ91wlZKe8Uj6
	 gugLLOGsVMg7NAHoZ4XWma2hRj3Z9VjMbawRJsVbCmA48GAgHyNnZ6qT+94OGYz5ji1s9
	 aFOPIGlw5Uai72j/IciOJk6+SV2PtzctFpX4nqx+M/3xVtOpDVbxYWw9aPw5L6jQlVsc0
	 pWZ/KHjZcIU0PAzSd5cw7WMSqZneGi17d1yTMwXc+UfmF1t+FIkt2c3qZhrl6QRAAdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979889;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=V7ffYfuoSi19XgNvQbT9NHVQsDDjg+0KGMpxB/NMITQ=;
	b=K6VNmrScHxNmBwOMmMfX5emMaHESUH/7cta/5NiAgFNSYnW5fRSfWOq4OlRgewXw3WF0
	 cf+EyqDFIvvk+y8JnZVk7uPUIfdWcV6SgtSFRg4yPEtmRu6nceNTUmi+CDSGQTGjy4sTE
	 e1HcG53f4rdz+XNvQBO6kVsHKp64aSMX3E4YiZfjDBY+8MKwSOzx2BdB2JY8oCBCGwDyF
	 /UvDTSCwWW3TxEy2OFvnyKngS21xQ06Z28avQ2X9aYfjlcCYCwDNF4jr3ol8MX2ZpyXqF
	 1YFZdr2cDp2/QhR7ZqHu7PhsrBPR9/HmQvP2u2Mo25AN/qHnAExjdV0J6M/ULVUIIXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=h4PMTtlv;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372D0606A334
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372D0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=h4PMTtlv
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261211090442euoutp0296c25af7f27bacb7a7ca0a94dfcf05a0~wJ66z3y0X3076330763euoutp02e
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:04:42 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261211090442euoutp0296c25af7f27bacb7a7ca0a94dfcf05a0~wJ66z3y0X3076330763euoutp02e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796979882;
	bh=V7ffYfuoSi19XgNvQbT9NHVQsDDjg+0KGMpxB/NMITQ=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=h4PMTtlveyCboxekZ24SJU4Xrclho8Sfmaq8fpQMyzSvFhC/wpGMUYhwdeuBfNGeB
	 ftpKWwvLaMsqjJnjz5Eg/sGNPBA36iQfPmieDyJ8+m0XhOYgyipEEa7GMOhlRNo1lJ
	 pCR6j8Nj6MBnoNEA6FSTIpVItEB5BKkVUTqzL8og=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261211090442eucas1p2dda6aeb1cef84fc2e69bb09daaf5bd9a~wJ66jI52d0726207262eucas1p2W;
	Fri, 11 Dec 2026 09:04:42 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261211090441eusmtip10b5afd5cab9543ac3fde02843f704f17~wJ65lthxf0900009000eusmtip1l;
	Fri, 11 Dec 2026 09:04:41 +0000 (GMT)
Message-ID: <d27b3472-6d38-48ab-8406-fa00e12ea931@samsung.com>
Date: Fri, 11 Dec 2026 10:04:40 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH v2] of: reserved_mem: Don't report a freed region as
 allocated
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
	robh@kernel.org, saravanak@kernel.org
Cc: qperret@google.com, aisheng.dong@nxp.com, sibi.sankar@oss.qualcomm.com,
	devicetree@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261211055331.4080549-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261211090442eucas1p2dda6aeb1cef84fc2e69bb09daaf5bd9a
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261211055341eucas1p2a89d3a1fb310fdc504f49c3aaddfbb32
X-EPHeader: CA
X-CMS-RootMailID: 20261211055341eucas1p2a89d3a1fb310fdc504f49c3aaddfbb32
References: <CGME20261211055341eucas1p2a89d3a1fb310fdc504f49c3aaddfbb32@eucas1p2.samsung.com>
	<20261211055331.4080549-1-gopikrishna.garmidi@oss.qualcomm.com>

On 11.12.2026 06:53, Gopikrishna Garmidi wrote:
> early_init_dt_alloc_reserved_memory_arch() stores the allocated base in
> *res_base before it marks the block nomap. If memblock_mark_nomap()
> fails, the block is returned to memblock and an error is returned, but
> *res_base still holds the freed address.
>
> __reserved_mem_alloc_size() only treats base == 0 as failure, so for a
> dynamically allocated no-map region (and for the last range of an
> alloc-ranges list) it goes on to register memory that memblock may hand
> out to someone else.
>
> Only set *res_base once the allocation has fully succeeded.
>
> Fixes: 7b25995f5319 ("of: of_reserved_mem: mark nomap memory instead of removing")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

Reviewed-by: Marek Szyprowski <m.szyprowski@samsung.com>


> ---
> changes in v2:
> - Send as a standalone patch instead of as part of a series, since it is
>   independent of the other patches
>  drivers/of/of_reserved_mem.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
> index a5cd8c2fffc3..d2aeb2c0a1e6 100644
> --- a/drivers/of/of_reserved_mem.c
> +++ b/drivers/of/of_reserved_mem.c
> @@ -45,15 +45,16 @@ static int __init early_init_dt_alloc_reserved_memory_arch(phys_addr_t size,
>  	if (!base)
>  		return -ENOMEM;
>  
> -	*res_base = base;
>  	if (nomap) {
>  		err = memblock_mark_nomap(base, size);
> -		if (err)
> +		if (err) {
>  			memblock_phys_free(base, size);
> +			return err;
> +		}
>  	}
>  
> -	if (!err)
> -		kmemleak_ignore_phys(base);
> +	*res_base = base;
> +	kmemleak_ignore_phys(base);
>  
>  	return err;
>  }

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

