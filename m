Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313566;
	b=FG0IAIau51RaJCTdzDeF9vLkfpnd7Sk9gzFDP9g9qi18/5dEJYG6JvwjG8ZLia3kV2lx
	 arx8LgjbkONp/1smGSqImwTstkz1VTlb+Q2IlHbNfDbOTV6CQPzbNy86O7ga8X7iEMu/u
	 44P6QRJGHDEjvr9lCQ0546B0+CFukQqbjKNbpikAs2aMqGOd/Q/pj89zoIjCdSdjOlOXt
	 Tr0fGNAFMx12oQ+IDurMdxKuIv/3yfvDWf/JtxWNtb7H/ke6so0C43VlW4VixGfcqB23I
	 HNHvyPAHgajrsmik9sOEAklGPmFBZNQsClYm5FDkbvh3P7UB+3zWGgRiu8OxUlC2GUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4cTBDNNhM/yvADzNArPLewW5VMPjOj010fQGDmyJdZU=;
	b=e1FdQrz4zUyr88aCrLsDm8rwLJPO/8rTlLXEU2SPitKTlfy9f5ULt23wd5agF6ZVq+wj
	 Cb0O2ZpKanoAbM5BQh+gbhftRQlDFQPMSOUT5OMlhlJibBs9jS81z+Uh66VTvy9nk8RLl
	 uvxJsFdt8sGphDiwAXbOcKAPmCH4Sw8Y2/2yDkyO1WM2wfHuP9rm3bbkltqs2V1dJRkD2
	 bXz/G6TyXMAMvVT0zU4OL1LgKnAaKxnqpEE8+wDww3Oa56R3lYAFjc34kbSZcIe4Ykk3N
	 907ZTiCDoRm4dPS1/uxwtx2z7tnuUncuxzNB0DzHjz1hFxHO9wi6dHthgn9nfw311eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=hT2t3rST;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDDC606A33F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDDC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=hT2t3rST
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86210f31496so1118a34.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796313565; x=1796918365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4cTBDNNhM/yvADzNArPLewW5VMPjOj010fQGDmyJdZU=;
        b=hT2t3rSTYvEUNM691EH3EDLUZu7INdI50Ig75jGXE6JUbF4XUKG1kjiKlq96xcUB/5
         rvENBaxwACKARP6dnTBku6kZDkFLLyXEUG3kUYrGqBE2nHx+vWTn05s3fOYi8IrVlr9t
         WwKR0cyhNKOvplQeZRCutMGl3eOwTvnvt1VymhmsphswEgxHwHuvyfPYMKQLjBNAEj0N
         +ikMeZKPhxva6ndMGUYmRpLnVzu7I7F0QSbljRcNVHvBN4zEtqKtjqq6fNkGOQLAIi8L
         PLsbvKsqa9dXeC6d8gEeEw8dCMV7Rn7LrF4yktGrihEsW2HFN/corguzFo8SBoB7YwCg
         Gh/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313565; x=1796918365;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4cTBDNNhM/yvADzNArPLewW5VMPjOj010fQGDmyJdZU=;
        b=Sl0zGh+0+kLZvmx16G6SiDEYpDVCmJqNzjtenINy3+delaq8E2ahlUCq+Glc6JtjNO
         AvOobc52MyXV4ApVitaBH1zcoXPHCYOycIT27BoOLmaKnA+qi7FJVfhFKsfiJUjohe8N
         V1C7EguEFGBPj5FrAesNhrpTxrnaX4WsYTbgmFN8NQcUwU6T6hyz5vegvkp1h4v/CDAb
         9oX6RLgMWSLnYI5QHV+J5i5tGdMBXU4Ir8vlrRhohnEjqv8xqAH7miIGw6TSxeQlmy0O
         4CAOFtkBgql4usO9wAfWY4XBZJ1XS82FDqpjQhS71sSb5mbi663xABHMWPAMy3v8cwmC
         qD9g==
X-Forwarded-Encrypted: i=1; AL+hErE9cP507DxhWuxACQS4rRPoW6DcrIEx1HW1RMgzADAo71lAdVQnplwwFstjPZjVSK00AZaYBRsUVQzr@vger.kernel.org
X-Gm-Message-State: APuU4Z+f2p3tkuzTegPZoQpYKc0v8UCVthRXJ98K7B0EsvSaE/+ygZjU
	c6b0wxKprdoDTwwgYAHV5ZGifntT9DEABzhZkCKbm+Eg8mK7kw4D/U3c4VOFQGyHrAYs6V85R/l
	MUURhLBuldQ==
X-Gm-Gg: AZFdTZdIIRo5a6n8ejhutkC6maZEre4UtDJ6NlxLMiG9txXS+1F3E+f0gXHAfAwPl3K
	NmZrg0fXYXIY+D59qdEORO0abHta7H1kyAViZAQJQd3wtDCHiR12FZlrtIw+JU1xz8gFC0SZKrR
	bOQJSHYcPv74DTmCiFqZwatAanETbk58reEecTz/qZ3APS3rLdhBQplqPC9OLNzLTZKFezPn7dR
	P6aCFYawNK2v2/eS3W7MmySIZaeRmR37APW97RcHet0JzQZw2DKZ3lwSb50ChaSiFyXk0vMjO+C
	lN2p6h+hfubwnRjtGWrqHNxL2n5fKNykYB5CjCNgO1SKQEQdZBoULrNWQU4tLV4Po9RADoipOHA
	iIiBf9pSNfTbMqhruMXKttr01gZU0W5rLvdafFhRnhmQt9uHckke7OhigsldieD82RHMwD0U8fh
	q0IRbWGdIqKI/Fr/Ucntinj4sKF8YJc4vVpAq+8AUneX+pj6yI/PyoCubcSjFTdZtcAA2R2jhwa
	vcliy9Uq6ISN9wHmMCx8NjSVJl9VbPMKZvEoukBpgLW3bIry3jt6tzOCAdeE5qFv+kgO0H11wZS
	OTL7963nOmudCqndrANaP/h+z9XCL0cJZDr3sEAcDiskS3Hq0V/V
X-Received: by 2002:a05:6830:2b0d:b0:861:580a:e3d7 with SMTP id 46e09a7af769-86315948fd6mr50031282a34.14.1796313564861;
        Thu, 03 Dec 2026 07:59:24 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm16687448a34.24.2026.12.03.07.59.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:59:24 -0800 (PST)
Message-ID: <c827b20f-081d-496d-859b-bf9c6a4f5b83@riscstar.com>
Date: Thu, 3 Dec 2026 09:59:24 -0600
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
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <sashiko-outbox-243673@kernel.org>
 <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
 <179630455194.3767986.11607648073194181268.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179630455194.3767986.11607648073194181268.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 7:29 AM, Jerome Brunet wrote:
> On 2026-12-01 12:22:47-06:00, Alex Elder wrote:
>> On 12/1/26 10:21 AM, sashiko-bot@kernel.org wrote:
>>
>>> Thank you for your contribution! Sashiko AI review found 5 potential
>>> issues to consider:
>>> - [Medium] clk: tc9564: conflicting OF clock providers registered on
>>>     same DT node
>>> - [Medium] clk: tc9564: premature kfree() of reset_aux outside
>>>     reset_dev_release()
>>> - [Medium] clk: tc9564: missing select AUXILIARY_BUS in Kconfig for
>>>     COMMON_CLK_TC9564
>>> - [Low] clk: tc9564: hardcoded adev->id in devm_reset_setup() breaks
>>>     multi-instance
>>> - [Low] clk: tc9564: unused lock field, write-only gate_data, and reset
>>>     header
>>> --
>>
>> Summary of what's explained further below is that all of
>> these are legitimate issues that I will address in the
>> next version of the series.  The first one will take a
>> little more work to resolve.

Thanks for your review.  I acknowledge what I'm doing in the
next version (to be sent most likely today), below.

>> 					-Alex
>>
>>> commit 36b5909afe8d085c12caff8d18e2b1828c4c5a70
>>> Author: Alex Elder <elder@kernel.org>
>>>
>>> clk: toshiba: introduce a TC9564 clock driver
>>>
>>> This commit adds a platform driver for the Toshiba TC9564 SoC clock
>>> controller and registers an auxiliary device for the SoC reset controller.
>>>
>>>
>>> [Severity: Medium]
>>> Should COMMON_CLK_TC9564 select AUXILIARY_BUS?  devm_reset_setup() calls
>>> auxiliary_device_init() and auxiliary_device_add(), which are only built
>>> when CONFIG_AUXILIARY_BUS is enabled, so linking fails with undefined
>>> references when no other enabled driver selects AUXILIARY_BUS.
>>
>> This is correct.  COMMON_CLK_TC9564 needs to select AUXILIARY_BUS
>> for exactly this reason.
>>
>> I ran COMPILE_TEST builds on a bunch of architectures, but never
>> saw this problem.  It looks like this already gets enabled on all
>> the architectures that allow this to build (arm64, arm, riscv,
>> loongarch, arc, mips).
>>
>> Anyway, I will add this select statement for version 5.
>>
>>>> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
>>> [ ... ]
>>> [ ... ]
>>>
>>> [Severity: Low]
>>> This isn't a bug, but <linux/reset-controller.h> and clock->lock appear to
>>> be unused leftovers from splitting out the reset driver, and
>>> clock->gate_data is only written in gate_clock_setup() and never read.
>>
>> Yes the lock and reset-controller include were detritus that
>> should have been removed when the reset driver was separated
>> into its own file.  I'll fix this.
>>
>> It's also true that there's no need to store the gate_data
>> pointer.  It gets cleaned up by devm_of_clk_release_provider()
>> and we don't need it once the provider is added.  I will drop
>> this field from this structure.
>>
>>> [ ... ]
>>>
>>> [ ... ]
>>> [ ... ]
>>>
>>> [Severity: Medium]
>>> Should only gate_clock_setup() call devm_of_clk_add_hw_provider()?
>>>
>>> Calling devm_of_clk_add_hw_provider() in pll_setup(), fixed_clock_setup(),
>>> and gate_clock_setup() registers three OF clock providers on the same
>>> dev->of_node.  Because the PLL and fixed-factor clocks are wired as
>>> internal parents via clk_hw pointers and the DT binding only exports the
>>> gate clocks, the extra providers mark the DT node initialized and run
>>> of_clk_set_defaults() before the gate clocks exist.  Also, in
>>> of_clk_get_hw_from_clkspec(), any out-of-range clock index falls through
>>> gate_data and fixed_data to of_clk_hw_simple_get(), returning pll_hw
>>> instead of -EINVAL.
>>
>> OK this was something I obviously didn't understand.  I followed
>> the suggestion of setting up multiple hardware providers on the
>> same device, and now Jerome's "That would means have a 2 cells
>> controller" makes a little more sense to me.
>>
>> I'm going to have to look further into this and reconsider how
>> to implement these different types of clocks.
> 
> You've registered 3 providers here on a single node but all you
> can do in dt is <&clk N> and this will basically return a clock from the
> first provider that does not error out.

Sashiko pointed this problem out as well, and I proceeded to
address it.

> Even 2 cells is way too complex for the job as I previously pointed out.
> 1 cell is more that enough. If you don't want the provider to expose
> all the clocks, you are free do to so (though this is type
> of filtering is rarely correct in the long run)

The next version registers a single provider for all clocks.
That means there's just one clk_hw_onecell_data structure
with a hws[] array covering all clocks.

The provider only exposes the gate clocks, and a custom "get"
function passes back the clk_hw pointer found within a subset
of the hws[] array that's associated with a (public) gate
clock ID.


>>>> +
>>>
>>> [Severity: Low]
>>> Will hardcoding adev->id = 0 fail when a system has more than one TC9564
>>> instance?  A second instance registers the same
>>> "clk_tc9564.tc9564-reset.0" name on the auxiliary bus and fails in
>>> auxiliary_device_add() with -EEXIST.
>>
>> I mistakenly thought that this would be unique, because
>> each TC9564 instance would have a distinct clock device.
>>
>> I'll add an IDA to assign a unique ID value for each
>> created reset device.
>>
>>> [Severity: Medium]
>>> Can freeing reset_aux right after auxiliary_device_uninit(adev) in
>>> devm_reset_setup() and reset_adev_remove() cause a use-after-free on
>>> adev->dev?
>>>
>>> Once auxiliary_device_init() succeeds, adev->dev is a reference-counted
>>> device whose memory must be freed in its release callback.  If another
>>> reference to adev->dev is still held when auxiliary_device_uninit() calls
>>> put_device() (or when CONFIG_DEBUG_KOBJECT_RELEASE delays release),
>>> kfree() frees reset_aux before reset_dev_release() runs.  Moving
>>> kfree(adev_to_reset_aux(to_auxiliary_dev(dev))) into reset_dev_release()
>>> and dropping the kfree() calls after auxiliary_device_uninit() avoids this.
>>
>> The adev pointer refers to a part of the reset_aux structure
>> (which also contains data not touched after the auxiliary driver
>> probes).  The lifetime of the reset_aux structure is therefore
>> the same as the lifetime of the auxiliary device.
>>
>> The auxiliary device structure won't be touched again once
>> its release callback has been called, so the device lifetime
>> ends after that.  That means the reset_aux lifetime should
>> end at that point as well.
>>
>> The comments above auxiliary_device_init() explain that
>> memory cleanup is expected to be handled in the release
>> callback.
>>
>> So this is a correct observation, and the fix will be:
>> - Do not call kfree(reset_aux) here.
>> - Do not call that kfree() in reset_adev_remove()
>> - Instead have reset_dev_release() call that kfree().
> 
> IDA or not, please use the helpers provided by the aux bus.

Yes, I now see devm_auxiliary_device_create() (created by
*you*) is there to use, so I'll use it.

Thanks again.

					-Alex


