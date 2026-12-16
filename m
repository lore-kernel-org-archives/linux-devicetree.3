Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455711;
	b=BqJ6zQmtE2Mf72SrPLuHn/EjC8GkOrnTQ4rumI1+07xuTBsu9FVaP11SI4H0K+ePli4j
	 GZpSSdCgrc3rhXfpvypdEzJwU004P3qqjdrVDwQWJJvCx2be71vM+A9E97VHs3sM+fngB
	 Z1YZNCsrpNdlOQ4YtcEmVWxjcZ5/PMJjsyjHFU7pG3RhONZ1bE5hPv5huuDK80SLC/e3A
	 +3cnbMJr85ypE7Xa1MvsnIy6u0o6CDROtloYJUBJ/EgauWlGvEophZfLKmPbudJRhjaWm
	 ANAWaLuiLSreddIKbpaUdwrxIltTXFsQFqwM5n3+CVrkrR8Ci9soMx6fbG2ONw4vYMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455711;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=pyEoV16Jjzxvfmb4ckOQSH4h86Z2HZ56DBwLFHAjsHY=;
	b=o/wbbLarFJb8EOSma0BmJatEAKFSM/x2JGh1O/XpmhHSqzS6Xioq6a8ZDlop2WrEF91y
	 ayHUkWS+bDdiUJcQUMVdldD9KhXxikcTNm6MzlOdWRf4pbeOfg9Aguk/mADJbJNIwgNEK
	 PcIUAUTYISA8MA50lLjO6mobseuHVFFuB1UUR+5KYpaiL8YgVWiU2EFc/B0vb9jlaWwd+
	 dqUGt/Fh05qsE190Qp9e34ZpuBYCku4XWC3aK7hP3fgIZq+IFkNrruaPmS6jgpYaf0t7v
	 Eax2nWLMDm+AMVAE+5DY5WSzR18n4q5CYRMivUHzo+Dq46GH1Aulv9DBkSI5GUeuw5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TeWhxiU6;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1CBB2606A692
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBB2606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TeWhxiU6
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0248E1476
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:15:06 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 6F9793F871
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797455708; bh=/Xana0WRe5uUFagIYHqi0g4XXiByjCvTim3p2qGJiCk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=TeWhxiU6hgT+MRI5YzA7vh5KpsGSbgf43ERz9w+tfR9r/3vXdpFPfCH3X8N1y9Weo
	 Gav6bZr4JxU59B19pYCVzPXtWRPBn7sjAaZZgVK6/AnSiPXat5S4Dztb3vewHPVnp3
	 3SMK2+33wBaImR/8EVLwa+9RHdE0zYV+yQKClpSM=
Date: Wed, 16 Dec 2026 21:14:50 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Cunyuan Liu <cunyuan.liu@cixtech.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
	fugang.duan@cixtech.com, daniel.almeida@collabora.com,
	aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
	akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v5 4/5] drm/panthor: Add CIX Sky1 compatible
Message-ID: <ayL_Snv46D5WCqrz@e142607>
References: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
 <20261216123226.1848422-5-cunyuan.liu@cixtech.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216123226.1848422-5-cunyuan.liu@cixtech.com>

On Wed, Dec 16, 2026 at 08:32:25PM +0800, Cunyuan Liu wrote:
> Add a match entry and SoC data for the Mali GPU on CIX Sky1 using the
> cix,sky1-mali compatible string.
> 
> Set devfreq_disabled because Sky1 SCMI firmware performance levels also
> encode shader-core counts and are not mapped to Panthor OPPs yet.
> 
> Set sysc_alloc_disabled because devices on the Sky1 MMHUB bus cannot
> access the system-level cache, so GPU accesses must not allocate into
> the system-level cache while keeping GPU L2 caching.
> 
> Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  drivers/gpu/drm/panthor/panthor_drv.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> index 94320799d5d7..882a7ec51d94 100644
> --- a/drivers/gpu/drm/panthor/panthor_drv.c
> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> @@ -1877,6 +1877,11 @@ static struct attribute *panthor_attrs[] = {
>  
>  ATTRIBUTE_GROUPS(panthor);
>  
> +static const struct panthor_soc_data soc_data_cix_sky1 = {
> +	.devfreq_disabled = true,
> +	.sysc_alloc_disabled = true,
> +};
> +
>  static const struct panthor_soc_data soc_data_mediatek_mt8196 = {
>  	.asn_hash_enable = true,
>  	.asn_hash = { 0xb, 0xe, 0x0, },
> @@ -1887,6 +1892,7 @@ static const struct panthor_soc_data soc_data_gen5_am = {
>  };
>  
>  static const struct of_device_id dt_match[] = {
> +	{ .compatible = "cix,sky1-mali", .data = &soc_data_cix_sky1, },
>  	{ .compatible = "mediatek,mt8196-mali", .data = &soc_data_mediatek_mt8196, },
>  	{ .compatible = "rockchip,rk3588-mali" },
>  	{ .compatible = "arm,mali-valhall-csf" },
> -- 
> 2.53.0
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
