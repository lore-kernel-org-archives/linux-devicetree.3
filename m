Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205655;
	b=K46tHVymQlESLqx+tyHYXWRxavSkCAW/P1F5mQ+xPhbyZeXRhgAnxLrPNBCisVxg7d6s
	 Oau3vlQCrqKhDuJaliBi3ZuFviHlepWzQgUG4Az3F3BzBsQJTSDBiUm21O4KCw7+BT6Dc
	 XylRBrROL0obOx9FuYcheljeDPcwqBMhrSK3r/iezkTLm9Oe9zbkfmQSvDSkXLEu4/4ez
	 XxEz+4FIw2VVIbKiAkEQO6HL7U8KrhYehxvrQtXw7PlcXziwcS5NlVsxYi588YPUBD5rz
	 fmm1MJzuJCDQ4KjIm2CqHRNuI8ajPI2SY/HThQ9VfI3AJMMaYdHCZCIqrE3KQgiDh7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
	b=Gh57vRU/8OIiToUDWlpABT7EVuq5R8AanM99ZWc5jlTbQ9cjZRqKmby5sbM9CvBP/uhS
	 94OoJ/HVAPca27qbDwx8vOiz+2GoY+LRLsSC/Sn51TfTzjiezhuIP6CDtfe9oofz51WTc
	 WVJKbuYsENXlPUmIKmO0qQBylPHcI+GoxzJwtTmvVcqi076/CssLcyGGS8WftOgqL6Sbu
	 0k6/I89b/ZNw+eRsFe+mGtIerkGh6tMwNzPZ4mb+C53o6imnU/jEF+6cXcI2ZyBUGGiV/
	 umfbcMpmVyKaakma3JQduXwzasa68DqRkQ0VB44c7EuJGBtWBN8gsjaHNui2kpE7VcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f4SfTC8M;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0D7606A68C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0D7606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f4SfTC8M
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c513a854320so1107332366b.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205653; x=1796810453; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
        b=f4SfTC8MBDSOSNdmMU4uwFXVjroz+bsOk5mQjj1Oaa6kBXUUEGznaG7W1vmmgN60Ax
         WwxOc7Bb8vvUJqxSN8AWrtjnI4fguzEuihGwRcI0YB1wpDU9f6fZsvOrF2MN4SDXqb+y
         uxixasBVNUVUyYOkYyph1v/HbGuPmrsGqT4XvKDaBbfzH/fZSon5pY61Szbo5PF9pZzN
         o05ONwNEBajCeZeXOrHh2/2A03NRyxG7vsq+Ig9HWKxTzTFu785sGkOQBU9De8FWibIu
         Xr/55lUFag0Qk67HWYPO+B1Y2tRP79GIr8fCMmddpdvA8a4Bzgmw7XVMpWh+IUGHwrPc
         ZLBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205653; x=1796810453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
        b=WSisEjFT0UCHmKubnw0QFJ0i226m8l3mNFpNu+N494od4D/lMaS6p8B3yqBB1tEP8p
         ilY35rxiH9KnTMEhHAX9kq6BW2wTM77pHntcr0csJA09QxSY71der1OO96riXcPkYSue
         0RU8/hk/8lg0sKC8X7Iw0ttm6vRwFyi6aMvlYPSHEU8zge7aPtn3RcQQdRKfE3QoxRAI
         XYGR5z/BPRiZnQdAZ3ssZ5AU7oIGvzLWkw0faF4EgNQmW/bmmBGJ8XgmtnwP3QUBikEH
         9DF3PSiKZf9aKvLLAnKRVPD/wX/58nanqq/CkKEbpsTKazHEZiwutmgSmNhGOuCuhPil
         BHuQ==
X-Forwarded-Encrypted: i=1; AL+hErGXBhfwK2V2pfKWpE07j6SUffHNUyA0mFx2ZFucIJJQTBpiK1lQAg98EvxLrUscq8fp0fpPq5MLTU3R@vger.kernel.org
X-Gm-Message-State: APuU4Z8UpiTVFy5nlIrh6gktv8DUy8zjW9N4fiPsksm/4cjW4BZKYKRy
	ntqRz22OhvBj4gFxNnjt1iqxBqGmBvMm4uCOW9Zo2s8TEfTYP2OLNYv7k71hzqoscA==
X-Gm-Gg: AZFdTZeCfZurKEURzFRqUODu5vbX5+lEEmBSJOZ11YZJV2Wp7+2hRUrtXaSVzWoRdz9
	Dq5WmtS+VCicWBYlgsuyueTemvdFbTaZ1V5yCfOUomhIEfQQilmccAJAo1UVBXayEXbxxOzvQRe
	/8E7lwXiNme9qrRnLJa/wsHzuRkeD1PgwiI1sDV8yWDTZXYIwg5TV0lzhyMrwArTpb3q90y78w5
	5jMWwd3PhUx6ZZ+48sayzyHDlihe+PuSvTjsQM8On/xksrJYcNat5X2rEEVVxK2Lo5y842ifwNn
	5tIk9Jf2CvQcpMbNJYgKZxeAfvhilaMyJFq1xoP6DJPIU7CKVKk/nRTNP7UKIiPhBWngE+zt559
	UttHOlHdyeE+ve+OqsEkVR6C8MtMyBVlH9o/5qYgw5i2ouQbh5YAByQgeHBVRcC8OZoZCDY0fZL
	Pkg9GNXU4fG3mXUockVC5+W7Qvo0yfsL/9un1it8JdL5aydju4Sph34nXnHXNjaOxgsjm+QVdtE
	RsMpOYo2ypI22C1hasiKQBKXYMkLiZ4VxElix8QIHrMpUdcpWQcgqee4NZ5JEVGylfhyHj6OUwu
	2M9rDp5udJBORqVuvtPvnwbvonyeXqDAUs2adYb6A4UijFqTdnTBgCLbRGz+oIx24lMNWyqerHv
	ConMdiVKwv8nRkeCqkJEI
X-Received: by 2002:a17:906:da0e:b0:c46:a72:e0c3 with SMTP id a640c23a62f3a-c513a84dd04mr2658000566b.16.1796205651971;
        Wed, 02 Dec 2026 02:00:51 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm692933766b.14.2026.12.02.02.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:51 -0800 (PST)
Date: Wed, 2 Dec 2026 10:00:47 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Sumit Garg <sumit.garg@kernel.org>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com,
	jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, mark.rutland@arm.com, robin.murphy@arm.com,
	hch@lst.de, ryan.roberts@arm.com, sudeep.holla@kernel.org,
	ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org,
	danielmentz@google.com, linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org, iommu@lists.linux.dev,
	op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 8/8] optee: Add support for lendable-dma-pool
Message-ID: <aw_sT2Za4HvDFBDc@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <20261111110738.872947-9-vdonnefort@google.com>
 <179578166371.172025.1170602724631713692.b4-review@b4>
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
In-Reply-To: <179578166371.172025.1170602724631713692.b4-review@b4>

On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > When memory is lent to secure world, fatal CPU speculative reads can
> > still occur while it retains a cacheable mapping. Use the
> > lendable-dma-pool API to unmap pages before lending and restore them
> > upon reclaim.
> > 
> > Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
> 
> Thanks for all the rework, the OP-TEE changes looks good to me. FWIW:
> 
> Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>

Thank you for the review, the new approach looks better than what I had in the
v2.

-- 
Vincent
