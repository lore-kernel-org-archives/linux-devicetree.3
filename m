Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347545;
	b=L/evwmCX7sns4AZlnjAVuA8M7GNfy282zUhCVc90caDkrnrTAShtaQAyTIp+whFaGEEi
	 T7G9m16WoB+QF4unlY6343dK7PaVcBAmf86Y9JWSnGDrTTB2ueLj8IG/qD/JnPO6IPqbc
	 otVQ2K+8H5S9lVyQR5Hk1bvQ/aYAjRYbqZBx621vsj97KzP3Tp4ILSb3C1w/2X05exSL+
	 rK0VXn+JROV1H3NpXIdTPGR2c5mYhroYkkMit6CprVr8p0A8DU4EvfprN0dis66rLGsP+
	 Qhikh3rz8sCdkSrW8FZAnCXzxCWVz0Jv8At0/CWNluQPxQguwPeKZrtHe1qwp9+08UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sUmAUWVYMwe1u8jXVepX/4mriuBe48zPf11YCOdgb/s=;
	b=ltd+3kzSeCmZDl5b9fPlxW4vHDjl5Zfl+yr4J8+lk4s9Ou7OV4291rl31YV19nIYBZbp
	 E4Z45PG1Bo9X/7a7OS8sHTmkGWbgrUmW4oLTwNE84Qd971QMMXbar49S+zGnLJnyczgyz
	 xilWCCcJwS9b1K1WP1p0AABWW9rat+ecWN534Pleqddnu3xzvrPRNCLuJt0zG7ucaQFGO
	 GUE//oQ4EHF8X6J83rf4nze4zuk/sJihYj2ZXgycNMeJ5vm0qcwsNQtzzavh+0FtQkyF/
	 eSbFpJLx/4fyFPODzJQIKgdAOw7m99gveSCDiqRy7vZWo23ERzpPb6z5Dk5DQ2c2IAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hDIOpZTj;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C80606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hDIOpZTj
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2efe591a1f6so3852095ad.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797347544; x=1797952344; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sUmAUWVYMwe1u8jXVepX/4mriuBe48zPf11YCOdgb/s=;
        b=hDIOpZTj/wof+C9rG9+PMjqIuWb6tZYgMYfhXCgbKoUzzuGcWb1jiZMXFZGLTY8ikm
         1lTRzCtiZmDnt74x94v1sJL7/F18BqxNfWz2jTBvAKMPsLDEMXMUszMjeOdhr61JTn9u
         nDhX7rj3GFSa+ot4ZV43XDYDBFGNxhzCC4urjPU38EWSqc+hBmSTdxDlDD9sqTc8oGyl
         lSLAJEFgq1FryW6t4/Is5YKqrmB0PZrrF55x0rQCdKucwu5UMa/+C7zCyJknrR2LoII/
         KRohuvD3DycAWiVc0p05v1bcpd4+Yjh6nnXqg09G3yzgdN6NlX4HKFEPflAVG9Z2HFrc
         PXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347544; x=1797952344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sUmAUWVYMwe1u8jXVepX/4mriuBe48zPf11YCOdgb/s=;
        b=ZZssPfE7cspdkz+7/RrMTEdRq26sWhy4nXOrmEX5hpTqKuaZVarfXhksxAuqF0SgLX
         oHV9YbSqhTzqX3wGTlCrVUnKYjILp7bcGnN/u/MRTqx4l+AvIGInctkJuiclA6vYOwIL
         piGDnWxYMBBKhhb/0ijloJszkoeAYnKmBiYlqsjhtGJW5ZUUd6JKnASEj1AA95KRAJ1s
         PAm3WfYAZs4GyN8/B87yYWgNHLeGjsD8sqHLetNfbLvbj1IfXXbU3oZy18WQ/lYo9IyY
         LJG7V/OeOp2w3ozhUUn/FX2+VeQQxTSM2uraE7ylnFCkWBXMnZ7KR0MIsLNWyK2fvt/3
         WQlA==
X-Forwarded-Encrypted: i=1; AL+hErGJmGiVD3ICFyfjzbtvcaqo+B+1Ip17+hlJBnChCX1M8OAdq7OAA+r1VlaTUF/WWlh7uIPrLXWPaVXE@vger.kernel.org
X-Gm-Message-State: AB4q+uEw9psGkA7yJ/7Ycxy9rM2VhPVVDDGpz+rF8MsFe5NjDD+oL2TY
	+NoR1eKmYjoNm0XfxTn8/lJ1wbnG6K42/+b2yx3GWpJ3QWEp76rMRiZggOoUQ6ANXQE=
X-Gm-Gg: AZFdTZf1k38TmW6Z6noIHq6qJyAc3ZbaPPdRdnZ3nr6aBNUVgaAzAkEei/6yGGbDayb
	VUHG6PbWCR3RFHTFF7Hfh1bPvKJfvnX3UDlUFjLMQcwxzLdXlLZRVBzShu0w/bjLOLhoAOEmoBg
	nEb0z7HCByzOMnmlTJN65GjaU9czYk6mTHs9QGRFJD5X1LAQ3FiB97g1B4/GjAnvwEFcvTovKFi
	sE8ppRu7kPSnfz0I0lZyg/e63e9kZU1u7VZp6rA1sjAz1eA37J6Y1NROZuWfmBr+PL9RnMV4XMm
	cemWUJbCKB1x+IRjbVjasI0zmFLOCHXKlh4lUgR1A+oXR8OOWgO8kSpEEpP5sGeQf+N+UQUl/2E
	dXNvz571WlryBMqMqDfOACAmiEWGFqIrCVQJReH1bR2ZYPwu96F2bVtg16cQ4teiwlvHiHrqrSm
	ItZXp4M2GWDh6U/vWj09CM1Zkog/Fb0+Yh87Rt+XKqR8Cu7W1O53ymMvkxOD4q1SFflOcU0Plc6
	53BCRpyOLkm7jexokPZYnm/QZ5XxEfZHtKPCjCGT3Bf1eSrHNkfcUGDtUTOPV2oLos+NrhC+ytR
	2aGp+ZyVow8j+cUse/Fqvb18hoXhVZq/VCVcZ1JUHPuHt7ekQGR76w==
X-Received: by 2002:a17:902:fd87:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f4a93e1ff2mr87938975ad.56.1797347543493;
        Tue, 15 Dec 2026 07:12:23 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:a847:ecde:8aee:8e8c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56039sm21890785ad.27.2026.12.15.07.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:12:23 -0800 (PST)
Date: Tue, 15 Dec 2026 09:12:20 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v24 3/6] remoteproc: Introduce optional release_fw
 operation
Message-ID: <ayFY1I0Ot4Bik0sC@p14s>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>

Hi,

I spent a fair amount of time looking at this set.  My comments will be
scattered over several patches, starting with this one.

On Fri, Dec 11, 2026 at 02:51:53PM +0100, Arnaud Pouliquen wrote:
> The release_fw operation allows releasing remote processor resources
> configured during rproc_parse_fw() and rproc_load_segments().
> For example, it can release carveouts mapped during these operations.
> 
> This operation is invoked in the following cases:
>  - When an error occurs during remote processor boot.
>  - When an error occurs during remote processor recovery start.
>  - After stopping the remote processor.
> 
> This operation is required for the remoteproc_tee implementation following
> a stop or upon encountering an error. Since the remoteproc image is loaded
> during resource table parsing, multiple failure scenarios may occur prior
> to remote processor startup, including issues with resource handling and
> carveout allocation.
> 
> Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> 
> ---
> 
> Updates from version 18:
> - Rewrite rproc_ops::release_fw documentation
> - Improve commit message
> 
> Updates from version 16:
> - Removed the rproc:load_fw() ops introduced in previous version.
> - Removed duplicate calls to rproc_release_fw in rproc_fw_boot and rproc_boot.
> ---
>  drivers/remoteproc/remoteproc_core.c     | 6 ++++++
>  drivers/remoteproc/remoteproc_internal.h | 6 ++++++
>  include/linux/remoteproc.h               | 5 +++++
>  3 files changed, 17 insertions(+)
> 
> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> index 49ea577cae81..390d68470c7c 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -1869,6 +1869,8 @@ static int rproc_boot_recovery(struct rproc *rproc)
>  
>  	/* boot the remote processor up again */
>  	ret = rproc_start(rproc, firmware_p);
> +	if (ret)
> +		rproc_release_fw(rproc);
>  
>  	release_firmware(firmware_p);

Releasing the FW image on the secure side should be part of of
rproc_resource_cleanup() rather than peppered thoughout the code as it is
proposed here.

>  
> @@ -2020,6 +2022,8 @@ int rproc_boot(struct rproc *rproc)
>  		}
>  
>  		ret = rproc_fw_boot(rproc, firmware_p);
> +		if (ret)
> +			rproc_release_fw(rproc);
>  
>  		release_firmware(firmware_p);
>  	}
> @@ -2072,6 +2076,8 @@ static int __rproc_shutdown(struct rproc *rproc, bool force)
>  
>  	rproc_disable_iommu(rproc);
>  
> +	rproc_release_fw(rproc);
> +
>  	/* Free the copy of the resource table */
>  	kfree(rproc->cached_table);
>  	rproc->cached_table = NULL;
> diff --git a/drivers/remoteproc/remoteproc_internal.h b/drivers/remoteproc/remoteproc_internal.h
> index d587a3301811..fa6c43c72a4b 100644
> --- a/drivers/remoteproc/remoteproc_internal.h
> +++ b/drivers/remoteproc/remoteproc_internal.h
> @@ -275,4 +275,10 @@ bool rproc_u64_fit_in_size_t(u64 val)
>  	return val <= SIZE_MAX;
>  }
>  
> +static inline void rproc_release_fw(struct rproc *rproc)
> +{
> +	if (rproc->ops->release_fw)
> +		rproc->ops->release_fw(rproc);
> +}
> +
>  #endif /* REMOTEPROC_INTERNAL_H */
> diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
> index 80488b6077e1..7ecb5754a678 100644
> --- a/include/linux/remoteproc.h
> +++ b/include/linux/remoteproc.h
> @@ -93,6 +93,10 @@ enum rsc_handling_status {
>   * @panic:	optional callback to react to system panic, core will delay
>   *		panic at least the returned number of milliseconds
>   * @coredump:	  collect firmware dump after the subsystem is shutdown
> + * @release_fw:	Optional function to release resources allocated during
> + *		parse_fw() or load() operations. This function is called after
> + *		stopping the remote processor or in case of an error during the
> + *		boot or recovery sequence.
>   */
>  struct rproc_ops {
>  	int (*prepare)(struct rproc *rproc);
> @@ -118,6 +122,7 @@ struct rproc_ops {
>  	u64 (*get_boot_addr)(struct rproc *rproc, const struct firmware *fw);
>  	unsigned long (*panic)(struct rproc *rproc);
>  	void (*coredump)(struct rproc *rproc);
> +	void (*release_fw)(struct rproc *rproc);
>  };
>  
>  /**
> 
> -- 
> 2.43.0
> 
