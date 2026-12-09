Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844589;
	b=pqIEeMrGZzYgB48Dg9dBs/1FgWooBv1pDl3KqizeVJqbQzSJm+EpkfDm+r6+jKsIUxf0
	 evbTLzXhM85R6RV03aiw0ZJEFeZjFQbOrawBJbEwodYXTB3OA5uaRb/UvgMCFaCIhsUGt
	 AXMqahKOXqLyA5jho2mtOrzB+xAg9vHy5NBhAJ2aKB+sUAx0XBbtEhridepP6jUXEDJqC
	 I5xpUOz6ABGjW36bDdd2c7FfG9YaJ7aqIHIIejo+HWD3woUWiwAv81ODyUIFgQp89G6+f
	 urfLB56mYeTi7PsnPYQgom20o9iYrFURIlVCFKcAsa/aDAQbExQEUJ6AROUA2sH7LnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=b0U70M5uG3IFk6pIRw9n1gzoEZJ48h3WDb/WIRKRlsk=;
	b=nFusANlso/ARclYxwRdUidt/73ISHJ9L+TZCWaIDH6OLiBsv3XdD5TEQpMIyDRJS4U2n
	 kuT06Q8Vc0sofnBqpsPJiZvAMMPT/XGfFNaaOKkcQIHWyrPdgCoegEKJqcAAB5vGLwIJ0
	 EKM+QN6Geahi6DM8fJ6hHg1sIDLBDn7KaDfZbZV4iCVzqiulg1Slb7YzQ9Wx9+1SzlSR+
	 rL2rMPawNARgztK3Sy/yg7wW7KxKM1cNaGr1mfAW2OYQ9H6EvMiNqzdLzxLheHyfB1LHs
	 Ol4C5kkn0r3Ji5SlGl2r/xMjrGGl+UxwbeUqQ0zF0dc+ODxBKBISenVnC8uF3INfP5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7UHAXOiZ;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B59606A323
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B59606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7UHAXOiZ
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-563a0462094so730570b6e.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796844588; x=1797449388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b0U70M5uG3IFk6pIRw9n1gzoEZJ48h3WDb/WIRKRlsk=;
        b=7UHAXOiZLWlUXp//abrEDaFrHzpYvavXtvnpFfhkH2IyAFHYWqKoYVY4RALweGmTN8
         sOI6qmAREYkXpGHwErXrwtLKcMwLIbWhHwKaW5AAkUjomm/LWJVQJw+00NyO6nnpxV7L
         1c6x8SnW8mQa75tRf4mZoCthUIDthqnr4h7kYg1ipGS9IA+gKsmh3EGhsGIDPXAjftl2
         5m6KKbxnuignBxX2Ty2IfLTptLV2p/XEVoDPsGVN2B1TsjdpHP3r8KRGyyXF9xOsEZ8m
         6iPNoOvE6B8sNR9zuQhi3CTD3d9ReLoWNqsTGXwE5KWnNc92dBpjGxhMLb3SB7fNIeUM
         eocg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844588; x=1797449388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0U70M5uG3IFk6pIRw9n1gzoEZJ48h3WDb/WIRKRlsk=;
        b=RTEzWqDqW3lCkkI+Dd09HuujWA/msfCV/A/g1vsui7is82J+cJ9Al+YPFt5cCOB8TN
         bmOdlXHa1T20Ob1hztfettmYOnvrcMfXcPJpthbv8xsb8Meg0gzcokp56ZQHTQKUOkLm
         TucRifDfjPU5ZtheRDnfEANF8iujyl7ZW5szsSDAkKoxSaEa0JW00rEG2AJUwt+hUnMt
         ilWY2zTmF+J5xPpbS/z/iheFDipSmvwEHjbrvyhbQYr1tW5JH2HqFWrgbhZaN3Oq4RxJ
         4HIqQWPTVVSSGH1vdaKCtcEDo5pNfmwos0PngNd+AGNX1J+Y3HDq7YMb79Yg7mWK1GVt
         NN1Q==
X-Forwarded-Encrypted: i=1; AL+hErHMXKNA4iG4ElvUATaRv7w4ofJpyswSczL/CceoYtij39aai9XduYaxXdE3R/+d2KVYIZrAWI/8Y939@vger.kernel.org
X-Gm-Message-State: APuU4Z9IctzLHt2PBahrhfbR31cdYS10JdjA9BnLkfMExbqo/ddPBZQN
	2R1bE4Btih3bxRdunK7lIumJw/NAiMfk/DBuFJCPO+fROtYSTFCgke8EZMTJoebNCtA=
X-Gm-Gg: AZFdTZdKGI56zUJiPtUEyOihzjYeuGeGPIzuu06W3LndYS9/3ZPrRqoDwzKpNyL+/ZC
	BeV1upzXrA259J25mUXi9f/p3D1qtDE3u0NvF3rNBBpa43w6Gg1RJpY/8bvCVKawv3L4N99/Tks
	RCqKl1mK5pvykGJB0tcJ5cUHBRF9+gtPA9qSvLGRTJ2RelauDhOsdSqUuaccCftT+gp5und3FU+
	gNmu3obr4Ou+zrjhIu3BRRquUVC/pFhN6ABslbrb8zdrPscTpfxnaDYUdIkvb1khieXXkAEzAtf
	br2NmXwa8lz96Ey1cMMrTYLpIxGKl64WeD6yzlbYh3AEpE5qVFN2Y2kWt31FOdSoRS5P13WMkGp
	zY2wgs0Tshv6x/EBrEcUofDFbOTHcKpiMXyDoXb1gLmRuRKoIoJoze7kRDSgf1qXUmxbp/p9xRi
	81Pf6iyGGrKqOBlVWmr7VNTIZxOgydTUds73ffs0m1ZM7t+QEoI7JJIHrXVqq2YhP1MEoJcC0gF
	3jncDeNIhgTDByzczOO4kCJbX8DVbT14D10kXxTEnWKhTCUCkmVBWr/JjaLKcFpjiNn47gPxb/K
	cu1hNUfD0U4xYA2h3FUjPoeTccG4nU4=
X-Received: by 2002:a05:6808:5389:b0:576:4595:983a with SMTP id 5614622812f47-57f93e731d0mr3068904b6e.28.1796844588429;
        Wed, 09 Dec 2026 11:29:48 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960d1b27sm2281818b6e.16.2026.12.09.11.29.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 11:29:48 -0800 (PST)
Message-ID: <28ab04f1-8d0a-407b-b4b4-a472412c8654@riscstar.com>
Date: Wed, 9 Dec 2026 13:29:46 -0600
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
To: Bjorn Andersson <andersson@kernel.org>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-4-elder@riscstar.com> <axmnPHSb35fUwQDH@zenbook>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <axmnPHSb35fUwQDH@zenbook>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:10 PM, Bjorn Andersson wrote:
> On Wed, Dec 09, 2026 at 08:18:36AM -0600, Alex Elder wrote:
> [..]
>> +static void reset_adev_id_free(void *data)
>> +{
>> +	unsigned int id = (unsigned int)data;
> 
> drivers/clk/clk-tc9564.c:233:27: error: cast from pointer to integer of different size [-Werror=pointer-to-int-cast]

Yes, Sashiko reported that as well and somehow I missed seeing
these in the log.

It's an easy fix, and I'm going to send it, but I already
sent v6 and v7 back-to-back today so I'm waiting until
tomorrow to try again...

Thanks.

					-Alex

> 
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
> drivers/clk/clk-tc9564.c:255:65: error: cast to pointer from integer of different size [-Werror=int-to-pointer-cast]
> 
> You're looking for "unsigned long" in both cases.
> 
> Regards,
> Bjorn

