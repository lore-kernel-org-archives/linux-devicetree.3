Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205577;
	b=4WODEA9bbLkQdg2ZcP7hnVugpH/tofOujI5dqWNZJGCRBBJvwhr5ap7fWlJfL1xQl8Ka
	 +pSQlESz1xfScJ+Wr64icAPg6Rt/YbT2As83MwkzfHeZxwoMZU8AJu/yJxsudtZ0DMPhN
	 R0HW9VhTeCbv5oBn3ZH2OHZv4P6IdCt6KvSWr7pBPJS+G0B9hWMrCmBwbS+/Hoa+dBkiH
	 uY5RrLFtONaiqu58QmW1cKUHrjVW8mwiueHiwHptugq/hoU3ELy7s2D2wqxeoXcD3Srhm
	 NX3wtYtv6Qd4UHbHfKsPERcuL2rBQR+EmqnZgHNWgfy1aQpFL7UkJ36KpKkHqovJqjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
	b=vF0XIrY4PzUNPALeoqG8LLzVs7UwL8Yr0xXPP4YtSua9tdf1JyPbgVqZh6eXqMnUECPy
	 Rok/2FGg2K7vz8xWA94CFbmYGJeueRNoZZ6EzOqAN1FJSmkw4Ozc2QSo5gjwPvfbI9tJd
	 t28VeNXO9xsso4R6xtmHLhfgeWivNj6ctY/Dwj+5aIdUUjhSyDVcIoAu7gTP/8ijmkWR0
	 oQ7q0o3AWIEQiRquWC2SWljqMngyI9RZxLw9bkAdRALzSYOD0xnEr4tst2xSuylghPFd+
	 cOQAdU67gb7Q67SkKJ5Gm5PdInHnCKdvUhxCF8p9SrpSgkZwdjIW1HxebszeiohyXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B2LM2EpY;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04851606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04851606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B2LM2EpY
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b88bc47e23so16507735a12.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205575; x=1796810375; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
        b=B2LM2EpY7UFjA8/SBo7MnMln58M2TFRsU+LgUJrj7EQpYDsyxHt0ffIpzdtDq9ZCXY
         j52mEAELI3nmPs8EQY9SE078O6P+9iy1odyIjIbmUNeLm4W8aPT8+F21D0Ujt18wOnrX
         fBgCsD5afjsKnYgj4akOcUn5G1mYrJ9Ippgml22RuYEihKnFHlHMOTfHMeETkyiGfNaU
         nTa93N+Hvq69+pZv5D7HA8ubiXKxbPMshWWCUcVbHX/ETyCHWqev8SEwyE8RGwmLvpzN
         V7BbNF45co/fvi4IHj7AW2xL7OXQxppi3WBGrzrnjXl+p8NdMc+G41deqTE3tUphyisX
         9ADQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205575; x=1796810375;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
        b=JUL3toCMhuaM7DvrDhuelCW49uaK9YCW9OqhSC6uZcn7Z3k8+D+9uEnjIU/QiOxOeR
         KIqKrB1PE5/3g1/By7qQavB9Ice670HWkxt+kRM783/6boAVPiJ4DVWQq9i88nYJhi/M
         aQAFqNWvTYyB0hQ6zWrgmLEsHGRr4V/sr0aD1w8MmB6cxTAtMqinGunKeMJi/8wkqi1p
         mMRywVNfSkyPGjZabLDMqvGOyuy056BY0/+NR5Fw1RMkGT+O/z/p5jxMhYiGl99EfAeT
         9xMFyxKWmpa+0OEUoYImGeSBsmWosEc2U0ks8+s42y/r5rdxrYRRKolZjVHBya+t8Wy6
         gOgw==
X-Forwarded-Encrypted: i=1; AL+hErFTlt1f4Gf0kWjqpR5RmGSoVTt+CJg1fwTjxJD8xH9bcYZ7c9/l5c/V8lxKCQURvjm3ZCjpeYRfpf+/@vger.kernel.org
X-Gm-Message-State: APuU4Z90Q0/tmAlSHen8XC8Eu/qntkDoIej7qJ+zWZDSzgMj1eYcMHAE
	XwoV+tHPJ6NubjfM6Vor4Anq/4yddth9NmNIuzXRuxwAEkowaR/frmGib8gqFWoHPw==
X-Gm-Gg: AZFdTZeLOdZ5NgBPqnYFi8/9jtw8OlrmMxcMYcGRQK3uzFxm7L52QxaWFSplv4Ui3ZE
	tTEUcPmI2ktFWcev1DrIwWTlBQmCdEU7Q9cQkHW2wyztaXiXhbhDB9ameXNg3QjL+yjTANwWnSw
	oYvk7llIqB6/TKCIDuLKj0JYQ1omeMZjU1cMEGBb/aTIoucbS7rvdBpJt9OjJfbp17vabwWs2DH
	590Wd2j5+XHLSGha0GFZDUNePK6yBqkJ2SMpmdsnhefnch1Yde3KazzC78z6riH+8ldXiNLcq2U
	H50GDS1w8aoRk1pZhFQo3K7nJlmOxHG/gn2NqaSi3BqtC/il9rhvOxUpthb+VIKxjIAi96sAWtR
	c3R35k+gjB1s0Rk+CPqO76BDI4TJNIFtYVSeCh32h+tlzyLDCEXmcZiZVUSTY7CmgH23gRyVU3R
	s0GwLlU7rDm1+PXFDjFsydQlM12GeyfbIMZKqV4/v/bidZyOS70EEOZ4YF/MvT2mz7/fyTLKKEN
	q15JRwD/UjICiqGaTEm6kyVjwPnQ+QU6FRbTTAv5iVTVIFKJAuXCLzv92F8Tf1TS6KqN9KXeS7b
	M/8hGjma9GL2ZMglj2WXg88ZBxFFv53+oJRpzePTvGDzfdAmT8LNsllyzsH5jYED7OFrBlFzd1N
	y/SHmxFGJaE8lNhyZZ9ff
X-Received: by 2002:aa7:df08:0:b0:6bc:5f9e:cf15 with SMTP id 4fb4d7f45d1cf-6bc5f9ed382mr1125037a12.32.1796205574973;
        Wed, 02 Dec 2026 01:59:34 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm14341535a12.30.2026.12.02.01.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:59:33 -0800 (PST)
Date: Wed, 2 Dec 2026 09:59:30 +0000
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
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
Message-ID: <aw_sAlZK4LKIF2BN@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <179578166371.172025.10770561998032628043.b4-review@b4>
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
In-Reply-To: <179578166371.172025.10770561998032628043.b4-review@b4>

On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > This series is a follow-up to the discussion that has started here [1].
> > 
> > When memory is lent to the Secure world via FF-A, CPU speculative
> > accesses from NS to the lent pages can still occur as long as it retains
> > a cacheable mapping to it.
> 
> One thing I forgot to ask during last review, in case of hypervisor
> support like pKVM how are going to handle unmap from stage-2? As I can
> see from code pKVM doesn't support FF-A lend calls to unmap pages from
> stage-2.
> 
> I think overall it is important to unmap memory from both stage-1 and
> stage-2 to avoid CPU speculative accesses from NS when memory is lent to
> the secure world. Is there plan to support stage-2 unmapping like in
> case of pKVM?

Unmapping from the stage-1 is enough to protect against speculative accesses.

Android's pKVM has an option to unmap from the stage-2 and getting rid of it was
the original intent for this series. The hypervisor really isn't the place to do
the unmapping. The platform should be able to work without the need for a
hypervisor.

-- 
Vincent

> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>
