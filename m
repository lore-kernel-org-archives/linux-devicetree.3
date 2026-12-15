Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330572;
	b=dwOAX8wuNPYpndVqtxe6vnGcavn4TIVGkmDDMl38MrPz5CJzUaRbR2vPQQ9gdl5u7bzK
	 4kd6JBtVZpcGIR+9Th2FCVUoywP6GLP8gXMsUr8wEtL5YaPdOyIybbAESFUdduUgpdh1A
	 FTpG+W+MkPpeKZeoQwc6YJx7/H5AeMtVi4Lvtbh1HWT8YUpNJHwmSYUpTyATEl47Xukx8
	 UqFLuDeRJfufYZZl2vdM4ucOzlqkbtxYoJ4tds+YK8GCfnooOPY3PuECmu+DdfkdH61bv
	 HluEVtUVzPuXFb9zNQCoSgM+ds6rR1zhVMT8ThoH0XZGNCePimThRRUbk9+rYCVQRZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XNH335COaut2DmQYgIrHzh4FRZ9+t41nWtFyvmeO8yg=;
	b=fdtwo+9eEAD7pWjCJI68RQoQedERKlTEVFbnPVn95CrUdYOT/ULrZZ31yL4o3cSM2qP3
	 FKFwYMidoXNKJlflpKiuuMBBNusw52ruVGnZgoZJALimAXTIPbm4eZh6/MEFjG++RNOjS
	 k/j13ZenOTh728GKymtO24qiH4o0bCKxABqyh47SFlr9Yn4cyOJ9sBf0igv+l2O/cs8KQ
	 LeWqJgta1BDBn5AbRSG55VC8RC6Gghzq4drDjUTC6axWDH8eLp7vgJ2pnrPPxr1dugESS
	 bSam+pCYzTj8H+71as5oVMlyxiLn86cqy/ykmlKr+1e3I8+s2WHyHngr/YhjAqeLk5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lfFz1nXJ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06120606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06120606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lfFz1nXJ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso5415225e9.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797330569; x=1797935369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XNH335COaut2DmQYgIrHzh4FRZ9+t41nWtFyvmeO8yg=;
        b=lfFz1nXJ7rRuluJZzm2ateJwAGOEK3/IXYupPaTNhJ5pggrpCJtVz6PD0ZQGae0FDM
         QJc88mM8HR3sF97w112uCQtdMqoxQAWTNY7TiRaY4j/56bVtoI8Nbzp5LOUab+whFMlQ
         TgCQMSlP44qcv7J96ejVFVcvUMjrQmFxj0e95Mpz+XJfeRAMEnkMUqhlcbxKEff+9QYD
         lVgHPCvQDzqaPdQG6FTbPokZUle0KegdaEITr6G+BZfv5ilKT2vzyT8SXD3zD6e+0KYJ
         eXzgUjjTy1G+bny/PxJ0mYZhUeNnlmlFPHIhb5TF4nEi76sbKUtn+b3vkpz2/GJGh+Wb
         coTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330569; x=1797935369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XNH335COaut2DmQYgIrHzh4FRZ9+t41nWtFyvmeO8yg=;
        b=Hw+74nxF2tqu5CP62f9r9rr/Iw0jd5LXCmf/8yUEa/9ASwKss5L0u3OYCfKnwJgSG0
         yAdMgxetrGiM+Eh2uw0w7LxrKQO2YNKqdCUB/+d5TfeCqcG2zLI+VU3dvucah9SjEW6z
         gKNMAAuNtRvUJUnOdzj77t1PRyIwDF0OK9xnEI2/SdgyEcqr3NNp51BD1/ui4dUCaewe
         n/Wjyq5flolfT691yjL7OG1DHzGKhJaWyEpMy3RJ2r72//L8LpjGgyBoLOlE4CAVmkKU
         Ak+HDIwod1W9Je1/SeCqmWCRBZmBnEhT22xSvkII4n14c2/LSeJSoqle4m0aZyMjOqCf
         PArw==
X-Forwarded-Encrypted: i=1; AL+hErFiNBwTzt67uEEaFL3iTsyOvJ2+H55R9iRqcJpQ8WUWaSfYkZMt0rqPXs5rtVskERdz/aslpYVfH7Zh@vger.kernel.org
X-Gm-Message-State: APuU4Z+nvuyC5QsLuGL41A89kj6DD0NNuk9tCLyUuDqrpAZ7WbM8eutd
	Nx4Wm8V87t9wC8KTLL1JvttIr6Vg/v2Lbzv2LGuEqOEiHjXdCmF8Db5MmBfb+7QWQNQ=
X-Gm-Gg: AZFdTZf2+Qv62uT6+uOU55/NHUXHWofNhNHrTwyLJwTCn1hRWXfSV22lxtAj+fhONqX
	XbztywdNjWUb6RvPRo4FeZSki2X62OgO3iW3NCOnIfDiMnygAnq7WkOdShnbc4M566eXy/JJMqD
	gXmhYAmLzx39Dsh4EplnxtTexxkpROYnT3KUY3x5bxLEnRSj/zLIfTG6UO9s+H7NRe7QdrlzBvB
	OczpDIA10Oda/ypGuYSkzo35TQAMJflbHY86HsxGnA2cvmCd8C1P12JZngOL4vZ9/S1GdPPU62I
	I6IHIGuuPDXZpfLMg88oFSBJ6RQN9pnAvZkxv8vzMSO9EJNuDe1OiFTfcHeFapo6I6G9NWnzndq
	msXG7NOnlsPx952h/u8RFgoRLhbu3PpBXQ0iFut3I9CNSoCZUn3M0G7lybEojeUdGix3W7Dsmso
	8hMfAT3511XqDX7mlfmTOFtN2FE/iyiJOnwqM9hquAZWkkAfrGAPdEW2mPfGF5pRYjo5e1Hp66W
	7W5d0gZOH1wfe1GXMW67wggEVVpZMYow0ko5TNT8Z4sUi6kTaY+SRrCHBnZ48kYwEmoNENXypPo
	QjshhMoVNCNcH5fPw+1e48CsrnY62PkJ5setDGWY9vzQ3yy/Nl4WMRlA9y2mNgDLr2kksug37IT
	l8AryHvkDtgrNiamBLKtgtvmOBHtUqxXEIjvNSHiyIbYzoDLc5FzLR4V0DNa8poh6DpF+2bfkO6
	0iNfl4yLbI
X-Received: by 2002:a05:600c:620e:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bd8c2ef6b1mr29102525e9.23.1797330569274;
        Tue, 15 Dec 2026 02:29:29 -0800 (PST)
Received: from ?IPV6:2a02:842a:aa82:f701:d0cf:8b55:c45a:2d6c? (2a02-842a-aa82-f701-d0cf-8b55-c45a-2d6c.rev.sfr.net. [2a02:842a:aa82:f701:d0cf:8b55:c45a:2d6c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm38629615e9.4.2026.12.15.02.29.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:29:28 -0800 (PST)
Message-ID: <d09728c0-1e92-4047-90a3-a9a61ed64dad@baylibre.com>
Date: Tue, 15 Dec 2026 11:29:26 +0100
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
Subject: Re: [PATCH 09/10] hwmon: (pmbus/lm25066) Export LM5066Hx config and
 actions to debugfs
To: Guenter Roeck <linux@roeck-us.net>, sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <20261214-lm5066h-support-v1-9-d8d49ec150d3@baylibre.com>
 <sashiko-outbox-268780@kernel.org>
 <fcf627d6-1b10-47a0-a437-4fde46d4577e@roeck-us.net>
Content-Language: en-US
From: Julien Panis <jpanis@baylibre.com>
In-Reply-To: <fcf627d6-1b10-47a0-a437-4fde46d4577e@roeck-us.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/26 19:00, Guenter Roeck wrote:
> On 12/14/26 06:53, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] hwmon: pmbus: stale coefficients and limit cache after
>>    lm5066h debugfs writes
>> - [Medium] hwmon: pmbus: writable pmbus_addr debugfs file mutates slave
>>    address
>> -- 
>>
>> commit 717936bddfc50ce3872c5a59959becf7b1ba0f92
>> Author: Julien Panis (TI) <jpanis@baylibre.com>
>>
>> hwmon: (pmbus/lm25066) Export LM5066Hx config and actions to debugfs
>>
>> This commit exports LM5066Hx manufacturer-specific configuration
>> registers, send-byte action commands, and black box block reads through
>> debugfs.
>>
>>> diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
>>> index 1100d30fdcea0..59bcc9b4f2561 100644
>>> --- a/drivers/hwmon/pmbus/lm25066.c
>>> +++ b/drivers/hwmon/pmbus/lm25066.c
>>
>> [ ... ]
>>
>>> +static int lm5066h_debugfs_set_byte(void *data, u64 val)
>>> +{
>>> +    struct lm5066h_debugfs_entry *entry = data;
>>> +
>>> +    if (val > U8_MAX)
>>> +        return -EINVAL;
>>> +
>>> +    guard(pmbus_lock)(entry->client);
>>> +
>>> +    return pmbus_write_byte_data(entry->client, 0, entry->reg, val);
>>> +}
>>
>> [ ... ]
>>
>>> +/* Writing any value to an action attribute executes the command */
>>> +static int lm5066h_debugfs_exec(void *data, u64 val)
>>> +{
>>> +    struct lm5066h_debugfs_entry *entry = data;
>>> +
>>> +    guard(pmbus_lock)(entry->client);
>>> +
>>> +    return pmbus_write_byte(entry->client, 0, entry->reg);
>>> +}
>>
>> [Severity: Medium]
>> Can writing device_setup1, device_setup2, or adc_config_2, or triggering
>> restore_factory_defaults or restore_user_all, leave the driver's scaling
>> coefficients and limit cache out of sync with the chip?
>>
>> lm5066h_setup() computes the shunt-scaled direct-format current and power
>> coefficients in data->info once at probe time from those three registers.
>> Changing them via debugfs without refreshing data->info mis-scales hwmon
>> current and power reads by up to 10x and writes wrong limit thresholds.
>>
>> In addition, restore_factory_defaults and restore_user_all do not call
>> pmbus_clear_cache(), so pmbus_core keeps returning stale cached limit
>> values until they are rewritten.
>>
>> [ ... ]
>>
>>> + LM5066H_DEBUGFS_RW_BYTE("pmbus_addr", LM5066H_PMBUS_ADDR),
>>
>> [Severity: Medium]
>> Should pmbus_addr be read-only (LM5066H_DEBUGFS_RO_BYTE) instead of
>> writable?
>>
>> Writing to LM5066H_PMBUS_ADDR changes the chip's target address without
>> updating client->addr or coordinating with i2c-core, which breaks
>> subsequent driver transfers to the stale address and can collide with
>> another device on the bus.
>>
> I don't see the value of this attribute in the first place. The device
> I2C address seems obvious.
>
> Guenter

I agree.
This PMBUS_ADDR is writable through smbus and can be configured
when ADDR0/1/2 pins are open. But, as mentioned by the bot, this
generates inconsistency and potential issues that are not worth it.
This will be removed in v2 then (the address can still be configured
by hard-wiring ADDR0/1/2 pins).

Julien
