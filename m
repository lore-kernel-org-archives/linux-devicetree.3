Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827993;
	b=PLZ9djVMdc/vc8jU1pAijYQBSqH36lBRWi9CEAD09X4iha936ueSd2MLLzMBgC3oOh3U
	 YvegMR2f5S3EFTBCYD8TNk9YykMzRveLY6xNfhCI2wygRq7vEBOVniJhGeVWaCx9Ck+9Y
	 z6hAhF/w/UszYZ5v5ZFhFliO5EaEK+dKmwqLamXNu1V02u6ZSIRjoZIiWfl6CP1S5BUB4
	 B9WaO35+gcpUKlRofFd9n1FSNFmfxncCXAzTKUi8Le4tLlxIBamyH5SPfCJnwd34YTTV/
	 JAJww1P+YOfReMcXaNPYd/XL+/vMnnhg8PDL8r8I9m6LABajJH0keLh5FB9S0NuiVzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yYgjpSFE3rNpdty2wL5qOryQSVVlepSa8qbgAuxNWmQ=;
	b=PM/DZe97DywHRxw/MOc0mG8kfmPqlVWuHLkdRRLZsuUwBV/t3vWSD2CB0t25/lWoYUCT
	 rwypw5Zz5RpDeRJJg7o+CAyWBXQryAPZGm4eHc67mKcdTN74XTKyIdcVzfv5x/rQlI7mb
	 yaLKKlvoHuRjwgq2gnbnIclnu8zQ4s5kd10aoMhLmuvmwESS7e8YR3eq1yj4JtsVQATZK
	 35+vBLKkIIcGkenfvZ9cL8wjhauEzNCoT/W/QHy1/+DlRag5nmaTu17AS1S2oiiBVco/O
	 dQ13d6vWvHVYOfIYf+2ztwSQ1bvqBccYSnb5VfUWI0zl4ASjCt8rWWWpltvdqZO/qIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=WTANc0E9;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9950A60A5BC9
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9950A60A5BC9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=WTANc0E9
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8631e07b756so568531a34.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796827991; x=1797432791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yYgjpSFE3rNpdty2wL5qOryQSVVlepSa8qbgAuxNWmQ=;
        b=WTANc0E9WuP3lgVJuZS04up3SzZ5B/+JT0pbs7GsixKhdtkueTN3kZ+K5TBoWVKDas
         ZvVVe+uWdEuvNIS5hYOR4+eD1tv8G4ktzdr4ZN7xbkOSYLOiCWfDaIcTLavW7vtd5ICf
         7B7wMzCG/NCHyRPh3UsoCCju2V5+AWKibk9pQp76a14HDMMqevfdLkR88cR5O/EcJkbF
         +qVo5IS/s2Lb4h2ETgAzdMbzx4oMiOA+Vr2+2OeCP94qQ7BcrC5Fyf4aYnoFT66m2P2H
         lmnaqqcM7HRqcr9tKb05Z+4mDbM84y5IR4q6bQV9WyXSiZMibMY54528Gl39OKLUVdLr
         siHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827991; x=1797432791;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYgjpSFE3rNpdty2wL5qOryQSVVlepSa8qbgAuxNWmQ=;
        b=qb64YRAHYPZ/wNlNO5G+RJC5uklco8o7d5BA+5kQExYp1k9Jd3NOeSnUVImqvCLb+0
         ptR3vCFeG+LqgStmPuKKoeHIBECTnnYDw5/o6OSI35xOuucglpoixQb4gsJTrRjO1Hiv
         65pZJlrgtq4di/mGEpIQ1o/YaHskqxAnESXqtPofDHAu2wMlvKJM/b4VNKhLi1Oibydn
         RtDLvo32A4Y7xgHorBSDcP8XB8P5ZDqXaSOqdzAa503M0jh0O/ZQWtHqr6v7oOEYTLlc
         mhHiZ0gEEQqF/CI3GCUDC8bD7Ji8hCJCrYLyF0N77ms9MegNvXI0DvAbJ9vBFqDs55f9
         Ohog==
X-Forwarded-Encrypted: i=1; AL+hErFQzFUhkvCVq58Lx2sXm8DfjwzERI5whJTwH2YGcY0IGg/s7/WeHagxtbm0e9TwQUHcatF1z9e22Xh2@vger.kernel.org
X-Gm-Message-State: APuU4Z+v7NbHOmH5DKu/0OCxOOLrgTWFj9SKL3XJxBlkCovY+T3SButS
	WOVmeJXLw5hPVMTLFT2akyxzeFteYorzJCfsxIg+sCC6ToywhUg1BYDFvPP1YjACjprGO1t0CNd
	fXNtS9sM=
X-Gm-Gg: AZFdTZcgr6/LFuh5AypulrjnJl0ooZ+c2fTWjUqgTBTd6PW7iCXHCNbcNvBLOuPsGp9
	ZQTEphPOc8BQTW/QjDIhFzRFeUK1/yGGoZsDtgGlc6LKpch/AvGsmW6ibk/CFdy0aJHpjcmCxhF
	CQlvYJLlcy4qy9f6VfpARc62OXgc4jiSz5CBKFwkLAnhcJmX0EBGDHwf9aXnzdeYF2K6S9PBypi
	duJb7YMBpYxroEoOh/OgaKS5K3qyafvixSLSlrwzs+ojFCSOdtu6hIw4/7wExFBYMx7xWVP+CwM
	CLrrzr33oOgIk8Nd7yTj9KjPg9ja8Q2/DV67obumNTqXsz9WZXzMZxGawr0xyoEIoWUXGogIUiR
	HS64ynz3TyVyfxEQKqYjJ4TV36YtbftrM6rzADW+31uK7fii5zLAHMlicTpC7V4fYC/HOQMCxGY
	gcT4F1fgpNg8ti8ChOHIBS//iAOoXMJ9C7XU3HTFyq1o/Hfujvm1vjz6r+Vun7lsWYzffyA4F10
	8uGUsdAqYShLXU0huf1oJ+2ZdZ2A9iskXL/WyU0M4UrKPuIPHJr1Qm0DOrZIFkoRfuBhqqO/Z4q
	IaG3N1eGfYy95pNZkKeKbhZY/lBGyM8=
X-Received: by 2002:a05:6830:268c:b0:863:eee3:be63 with SMTP id 46e09a7af769-8643c4d79famr2176055a34.10.1796827991378;
        Wed, 09 Dec 2026 06:53:11 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9838d2sm2454330a34.22.2026.12.09.06.53.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:11 -0800 (PST)
Message-ID: <667d5aba-c188-4876-9f7d-95da15358740@riscstar.com>
Date: Wed, 9 Dec 2026 08:53:09 -0600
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
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-4-elder@riscstar.com>
 <sashiko-outbox-258919@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-258919@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 8:31 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: tc9564: direct int-to-void* casts break 64-bit
>    CONFIG_WERROR builds

I should not have missed this warning.  It's an easy fix but I
will now wait until (at least) tomorrow to send yet another version
of this series...

> --
> 
> commit 1791ab0097713faa3f93e7199f93dca72890262b
> Author: Alex Elder <elder@kernel.org>
> 
> clk: toshiba: introduce a TC9564 clock driver
> 
> This commit adds a platform clock driver for the Toshiba TC9564 SoC that
> registers its PLL, fixed-rate, and gate clocks and creates an auxiliary
> device for the embedded reset controller.
> 
>> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
>> new file mode 100644
>> index 0000000000000..b3e5e0f2f1014
>> --- /dev/null
>> +++ b/drivers/clk/clk-tc9564.c
> 
> [ ... ]
> 
>> +static void reset_adev_id_free(void *data)
>> +{
>> +	unsigned int id = (unsigned int)data;
>> +
>> +	ida_free(&reset_ids, id);
>> +}
>> +
>> +/* Create the TC9564 reset auxiliary device; called by probe */
>> +static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *regs)
>> +{
>> +	struct tc9564_aux_data *aux_data;
>> +	struct auxiliary_device *adev;
>> +	int ret;
>> +	int id;
>> +
>> +	aux_data = devm_kzalloc_obj(dev, *aux_data);
>> +	if (!aux_data)
>> +		return -ENOMEM;
>> +	aux_data->regs = regs;
>> +
>> +	id = ida_alloc(&reset_ids, GFP_KERNEL);
>> +	if (id < 0)
>> +		return dev_err_probe(dev, id, "failed to get reset id\n");
>> +
>> +	ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
> 
> [Severity: Medium]
> Will these direct casts between 32-bit integers and void * break 64-bit
> builds with CONFIG_WERROR enabled?
> 
> On 64-bit targets, casting int id to void * and void *data back to
> unsigned int triggers -Wint-to-pointer-cast and -Wpointer-to-int-cast
> (and the Clang equivalents), failing the build under CONFIG_WERROR=y.
> Casting through uintptr_t or unsigned long avoids these warnings.

I can't really believe it, but yes, this did warn in my build and
I managed to miss it.  I will wait for a day before fix this.

The fix will be:

Assigning the ID from data in reset_adev_id_free():
         unsigned int id = (unsigned int)(uintptr_t)data;

Passing the ID to the cleanup function in tc9564_reset_auxdev_create():
	void *data;

         data = (void *)(uintptr_t)id;
         ret = devm_add_action_or_reset(dev, reset_adev_id_free, data);

					-Alex
