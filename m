Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904742;
	b=cSJ3aTOExbKEbVIwBlWuRgMPvMhv3dvPv46B5iNIO8DNW0z9nu1mbfWBWAi2D4+MuO4n
	 owq202kzOw/FhP0mL4xSH01sIZpu6q3hRK9vYdIfIy0NpgU/dAnQptTLSPOXx+T4y9aZ7
	 V3qgvxJDltRazQiZMMuVW5njALPisYeFsLKXr2O9eUq/I9ooDumXRZudxZpcLJAsno3GQ
	 Xqo3Z4lMh6AhvQCnexJVmE9fnppJ9JPjL0IB5bpFc/yRgEeyIBOTBr1PiXUmwXhmpP7ZL
	 iB57av9tf1lb5gtV2Icl4tQMHMzqjhW97+tTMYtnnHFY9OOf9atPmF5Y5JIZRFWnY3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QIaK2LpCLdK4CqekQ74SQ8a6RE8Ce2iPKEggR1edg1A=;
	b=hdEIEWNDhwNc21EKKPfrdTFbscvkxiYoBqacGPcjTDFEDdFkbsUiOuR5wgCMftFncil8
	 DOhYaLrEsHZqxhcwv3ZZRIkrDJf1TJy87PHVbSNY0izb9fbKN7bw79gBsex+H36M4KxdV
	 mGv9EKO7DPsZFdvvEfhW06oTisBrh4fpKfyWzfNUxBXK+vSAXvAwxBPvX7sWUEq+dEWii
	 yHuq5S8fX2gg+c0iOgGeB1+1NNIuN/p564eVsS/Rw3hm/O4BKJa/Av6Dstdsq55LmiDXo
	 SXjKkXq+oRTsEnJrL+8goKSjI6E+eNHtVasYVhSIFloXd224MIFMr6zkZr1NKRop+QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CoQ2RHx4;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22475606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22475606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CoQ2RHx4
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1897021easo310755a12.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904741; x=1797509541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIaK2LpCLdK4CqekQ74SQ8a6RE8Ce2iPKEggR1edg1A=;
        b=CoQ2RHx4V1+ndEs7uMvolLzBufFXiU08vhAisYc9JutB0FdwNOjRnguXVHLgUvlIHO
         L+zgBieI1W78q7LwaVkfDjC7loE7XDKSdraM9iWeKJQ9IUv7qu5kX+Ben3YXoJ+EpsZM
         euY8W+Di/BxllaBuLljiXBsIIh79Gwdd3SmoS0E7LIPpU0NqClFt/yPlkb8Bdfp0lZXq
         Qhbg5+w62jg6JIYE2ncZoFbg/5tR68o/eGx5lUBkQmuC+5tFSA2//Ov1wqC2OW6uC6AV
         gQxmrfDgAnt61ukI+Q1lF09UAPk3GEjc5JbrM/nzKGCB85jpqiLaZaG6uIPyoiR2pQeO
         ym2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904741; x=1797509541;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIaK2LpCLdK4CqekQ74SQ8a6RE8Ce2iPKEggR1edg1A=;
        b=qmC4qSy/yEmTBRZAGzM0w5A6//zXnU0RskzTVSc76zvn/8J09wLiPpyRjx+VLgyaYx
         HCCaaNuaZl0Yqs8OmFw6puB9J7fG3SqG5JpjWN9z61cAJ1wvk7QvmVuyezobZwxVkO2n
         USukZdUZMCyAaWFiEVOmTvBkh6DMR1gSzNLq7cEJUNjJmpplKt6W0oj+ZVegCBVUhHio
         Le1r8wQ15y7TckttXruWa73aErmSkR9P/mMYp5jP5FyzOatfM19+gGWlSDZCXs1uIrBu
         VEXKLMGVvQNoE9kLpHDXv2zH2hqEHqffMcV9ErRodc+nwUBl71GmhUjU/kI6s7JHU3wL
         P07Q==
X-Forwarded-Encrypted: i=1; AL+hErHNWqftKb9qqhsQxQsk96fIPPahP5Zg93w2q1GadAZexXirtPJQLyZQtkOt0PM4xDFmUTpDr1dkJnZT@vger.kernel.org
X-Gm-Message-State: APuU4Z8r9OhqFU9ECK0Uk3eAtpDIqefww1rb8/n2Y7HIvhbAvsSeGNaJ
	qBDZabjvcUi4rHTYGfGJEgoMC/jz8GkCuYT03YlZuoaRsSS2HQxKUvoNNHp8pA==
X-Gm-Gg: AZFdTZcV+nlYiJ5Y3FaEtexZmZ9rh1Yb9LItylTrzpwMlP6mgvf9yS+A8xqZX7Ed+Z9
	2Vo9zxs/AMbKKdD/aeiR0YTUAmUpP4oRgUdpWiTZLigcNjIUraPU0lllswsnPfCLt3Mhn0TPokC
	CkhXf63oLG8os7xu7o++d6go6KTFxTecTd9ATXEWjChAu8Wlje6dN+96Xx7zUIdXVV75iw95laj
	qj1jOFO+bafsiOmwQGJxBBPJf3OjchERP1QRKNls8RXUXDZzmoZ+CbW5YGwpGMRug+EtFxuiC6Z
	qgRNfucsZOx42YMt8anhmEesazYJ6Oknd+H64hmTXr0xfa9pVGbeMvwm6AisFEGKRpSBTj8JbOP
	Bubo5AIucDdBxu5/1VwAH4dJR5LWdQRgjASc+zY68hdhTQtbcmwIkIN8vEQfI3M29AM5v5EbFBR
	+aGonxUYyuKILq8Ruos8GNHOOJR0Bpew78+9ceRZAIsyisIB2X60WPnzCIHDEXa8S2vdxYMxRj6
	L9+5YuDzrKmdhqn8uAHigNMBRGGSUQQzvvfkjTqQ32lNZ2D+BLZMFX42zhkFzDqLw9Um1JIjxJv
	USWrYJPp44soy5yD0rnyKTDrFuCr316gVH2WNjgCYKNIiDT+z1W2oCkhWElzQHDBkrz+gqKeJDR
	HJuarww==
X-Received: by 2002:a05:6a20:e20f:b0:3f9:7db7:735d with SMTP id adf61e73a8af0-41c5b0ed859mr6145503637.36.1796904741406;
        Thu, 10 Dec 2026 04:12:21 -0800 (PST)
Received: from [172.19.1.42] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174734da3sm3457770a12.19.2026.12.10.04.12.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:12:20 -0800 (PST)
Message-ID: <ba88e05c-32d7-486c-a354-f53f5cc99f77@gmail.com>
Date: Thu, 10 Dec 2026 20:12:16 +0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/3] iio: adc: Add Nuvoton MA35D1 EADC driver
To: Jonathan Cameron <jic23@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 chernyakin.victor.j@outlook.com, cwweng@nuvoton.com
References: <20261117082832.1551574-1-cwweng.linux@gmail.com>
 <20261117082832.1551574-4-cwweng.linux@gmail.com>
 <20261122030647.70b41b61@jic23-hlaptop>
 <c88fd429-025a-406d-ad80-ec464db7d1cd@gmail.com>
 <20261129001728.41b338e1@jic23-hlaptop>
Content-Language: en-US
From: Chi-Wen Weng <cwweng.linux@gmail.com>
In-Reply-To: <20261129001728.41b338e1@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Jonathan Cameron 於 2026/11/29 上午 08:17 寫道:
>> Would it make sense to initialize pf->irq to 0 in iio_alloc_pollfunc()
>> and clear it on the attach error paths?
> 
> Perfect. I'd written exactly that above before reading down to here.
> 
> Thanks,
> 
> Jonathan
> 

Hi Jonathan,

I've sent a separate patch to initialize pf->irq to zero in
iio_alloc_pollfunc() [1].

I'll leave the attach error path for a separate fix and keep the
iio_buffer_enabled() checks in the EADC driver for now.

Thanks,
Chi-Wen

[1] 
<https://lore.kernel.org/linux-iio/20261210114936.2437932-1-cwweng.linux@gmail.com/>
