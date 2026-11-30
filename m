Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024141;
	b=GxbtnUM1DwgoTx1sVPlKSQVZLh+GcZLI7BaZiTjjDQ9e6UQzFQcRnUEQylENGqgBE11X
	 qhR0u+Etn/XGD5lX/4c3ZiRROS0MYcBTwtQDseBhylvzjHCoiT7xz3/HtKU95Rro6AnGd
	 ZF9NyLAIh9yYHkYl/wLdAW4tRQRjHgdLP0oIoc0ObKZpu7dFxa49j90XlqS8MSXQHZzBL
	 hxyGSlPFGPZOC30VFW9v5LPd04e0fG8jks9KB+lWRkrQq7nMW3ePGbDCrry30bA8gqnUl
	 xXpawD+8/STiCuxRSymbYND2VyDOWxei4n+BTij/sqi0Ww81U384R6XUl4OElg1JT3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wli60krWi0d1Amwv2xmsHUpoVe5bxXwWV9Hx71zR/RM=;
	b=MLbOtZC+cYB3bB1nSU5+uUq00ZLf25zE34SNffW3bqpnv6WT1vYM+QMtV/pscfbVnPtm
	 CI9xWG9hAnBp8eq8FELZT3paVPLY/9VVjMLch6K1iU0qheesEjFdOvnm/njczFl4LeACK
	 UbW6ERAW0z6/mcD7pmWnciaGvW6KJ5TZe4inyG4BICBLdU6WDlIqOqP8Cgdi+TTKMCbLP
	 EjKvOaX73APm0eMC49YRawnIp15+EwomIazYX6jENYdjhnfdPeuAoZWJ4ybBbAWBGs9K3
	 GXQlF2BzjDfw40zDjhiJxPztwC6GvS5BeTKBS83o2jHx7ckV6GCu9V1fhjsAQrzG0qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R21awKgO;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F3A606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F3A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R21awKgO
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c08539c827so7851803e87.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 23:35:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024139; x=1796628939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wli60krWi0d1Amwv2xmsHUpoVe5bxXwWV9Hx71zR/RM=;
        b=R21awKgOUeC9ZNPSed+OZctrb4uI+oLVUv6gyGHW4LeHX12s/UNSBryePyXCSUo8Eq
         kshMf8h540i7pOi0KJeejSwH5/N8dlANAA8ak1Y4I7oPIXuZ2DL0MVrRU8DW94HpvpyT
         t3AJX+Tg/lGZQRrbYNuf0ezcr/ugcqiR9rTNuxrFuZdeCqDqhwEUUAuLVbEdBP9dbKuw
         KWzCG/EZdUT+ZgLUQsCe/mjHTMD2KUix+RShV7aPOXP39UVQVYJnSw2/mhr6xmKZ6ryx
         o8/8FAbCf4XaHSvBsW/k2ZF/mIaMyuMQ6hz6ZswkWc4jMF/G0waEkTi8uZ6eEeaXrAuH
         jDYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024139; x=1796628939;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wli60krWi0d1Amwv2xmsHUpoVe5bxXwWV9Hx71zR/RM=;
        b=wkUL8zz2UL8qyHwVcxdDa7Z2J5W/zNSNbXF0S9DvHSeq6AH93KdpKY6VFZvdCspJD/
         OQWkm/j1a2HmbK/CdeZMLzbQNIfNyf64r08K5EfyYO2VzTD/VZEbRoVtx0vsLSh91a3a
         Ap4Z0OQfkkcdW369NeHHXMs82mrmeBoztE2EuXTDL3JyX6dAbV2BmKzlHnhUTYdxp5Py
         xs9AEARnf1UL8n9wg5l1LUqaWNc72g/OnNOMw5Z7YNlOgxcwn2g9XyZ5VK2SKhiXTXdD
         k4W9ATChkzAFLXEWpoUjSGUXvqf7ID16SWTVLECKbIUQVbqilHxhxTg+wg7B3jj8Xf/k
         76KA==
X-Forwarded-Encrypted: i=1; AL+hErGGIyWj9nbbAzX8foAr5avGtUB07NQPpKg/Fq1DVq5AAwdUHtVg6XHDR7EtKQaFwQduac5cuWeXQ8d7@vger.kernel.org
X-Gm-Message-State: APuU4Z/Yov4ZmBx81A9x1qMDt+kPlniOMoHG1ItsRTn2I4wmJOTLApgI
	wXNWyvWbY56VN6ychlzCuctXptO6sLK1YUZcePMNWc5h90QQTJgRA6Wn
X-Gm-Gg: AZFdTZfL6vSRPtVv5E2u9VMgJeborR94opgh1kqxJdsvyjXIwn+5I4/h0IhiUtvfYKk
	y7p1mcKHSG4SeykG6+xmcpoi4o7jfvKagfpCGzjuK9l/PV4EXI/QfQfatQgbxBBEugTl8Ndmh8a
	IGiJgHzFFeL55J0SCJcWZT7WmGydahsvJBbrYnH183MCQwn1z+SM/NS9aJ8J4/k7KzadWWQjal9
	DfSTPvGkoPgNInJw4igYhrrnnpL483i81SkGRkm4DsRuwKcNLFrunQ/3ADxknuB6T4KSGBpIUkp
	eIinFn8iRwUyyhNPJQVO3JlrA/v2Y/WbU/GBj3wTu5kd2TzUoELyC/4X/IDb0f8Pef0q5EPx7Wv
	Vdbmxe1dl/X327kuG80QA98mvaiZQSw7klVJ+wAClHUz07NCwkbm0shVBOBCoFm4AFiiJoYkADN
	zDwMsDGKt9OVac/KK8+BfvPgwk00fiyu111O6vk0T48bOHrZRF/aayuk5OvlHKuRAkivsVZRdjT
	IlghEajaBWyd35ivLxw6ghCdsPzJXxKrl7KLGUScqC50mI3zageRwj2619PM4fS+/Fz+sMo/H/0
	aqZmITAatkg5IuxeQyD9YkmgW525YIknBNKy0HPHQROcwQcQ+HNLe1V53zUFas4IMRr7CnTFce2
	JxFuUCgI/5A==
X-Received: by 2002:a05:6512:238f:b0:5bf:b999:91ad with SMTP id 2adb3069b0e04-5c1bc807481mr9562492e87.20.1796024138889;
        Sun, 29 Nov 2026 23:35:38 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c34b0683aesm1498949e87.75.2026.11.29.23.35.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:35:38 -0800 (PST)
Message-ID: <3426b316-060d-44c2-8aeb-ee9243a55d28@gmail.com>
Date: Mon, 30 Nov 2026 09:35:37 +0200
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
Subject: Re: [PATCH v3 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
To: Jonathan Cameron <jic23@kernel.org>,
 Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Cc: robertijtsma@gmail.com, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127-iio-tcs3430-v3-0-e191a40a4ae9@gmail.com>
 <20261127-iio-tcs3430-v3-2-e191a40a4ae9@gmail.com>
 <20261128014214.1541d7ee@jic23-hlaptop>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261128014214.1541d7ee@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 28/11/2026 03:42, Jonathan Cameron wrote:
> On Fri, 27 Nov 2026 09:12:50 +0100
> Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org> wrote:
> 
>> From: Robert Ijtsma <robertijtsma@gmail.com>
>>
>> Add an IIO driver for the ams OSRAM TCS3430 ambient light and CIE 1931
>> XYZ tristimulus color sensor (found at I2C address 0x39 on devices such
>> as the Microsoft Surface Pro X).
>>
>> Unlike the older TAOS RGBC drivers (tcs3414, tcs3472) that use the 0x80
>> COMMAND-bit SMBus protocol and RGBC channels, and unlike the banked
>> MAZeT/JENCOLOR as73211 driver, the TCS3430 uses ams's direct-addressed
>> 0x80..0xdd register map and exposes Z, Y, IR1, and X tristimulus channels.
>>
>> The driver exposes:
>> - Illuminance (photopic Y channel) with raw counts and lux scale
>> - Modified intensity channels for X, Y, Z, and IR1
>> - Selectable scale and integration time via the IIO GTS helper across
>>    1x/4x/16x/64x/128x gain and 50.04/100.08/200.16/400.32 ms integration
>>    time settings
>> - Regulator management and system sleep suspend/resume support
>>
>> Tested on Microsoft Surface Pro X SQ2 (SC8180X).
>>
>> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> Looking good.
> 
> Only significant remaining question I had is over scaling of the
> channels other than the illuminance one.
> 
> I'm not sure how easy it is to make the gts helper deal with the
> different scales (it was written much more recently than when I last
> touched a light sensor and I haven't used it myself yet as a result!)
> 
> +CC Matti for input on this.

Disclaimer: This is just a very quick reply, and I am not sure I 
understood the problem correctly. Take my words with a grain of salt :)

Anyways, if different channels have different scaling factors, then one 
probably can add more than one "struct gts" to support this. I think I 
did this with the bu27008. This IC got cancelled and I removed the 
driver for it from the kernel tree almos immediately after it got merged 
(after all the hard work reviewers put to it). :/

Anyways, git history still has it:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/iio/light/rohm-bu27008.c?h=v6.12-rc1#n386

Please, let me know if I misunderstood the question :)

(Oh, and I haven't really worked with a light sensor since bu27008 
either, so I am not too fresh on them either - but I help where I can.)

Yours,
   -- Matti

> Thanks,
> 
> Jonathan
> 
>> diff --git a/drivers/iio/light/tcs3430.c b/drivers/iio/light/tcs3430.c
>> new file mode 100644
>> index 0000000000000000000000000000000000000000..06e5ecd91f6502a1d8c99de4707e590dac4f5beb
>> --- /dev/null
>> +++ b/drivers/iio/light/tcs3430.c
>> @@ -0,0 +1,521 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/*
>> + * ams OSRAM TCS3430 ambient light and CIE 1931 XYZ sensor driver
>> + *
>> + * Copyright (C) 2026 Robert Ijtsma <robertijtsma@gmail.com>
>> + *
>> + * Datasheet:
>> + *   https://look.ams-osram.com/m/43d518b4cd81e3f2/original/TCS3430-DS000539.pdf
>> + */
>> +
>> +#include <linux/array_size.h>
>> +#include <linux/bitfield.h>
>> +#include <linux/bits.h>
>> +#include <linux/cleanup.h>
>> +#include <linux/device.h>
> 
> I didn't check, but do we need device.h itself or can we use
> more specific headers like dev_printk.h?
> 
>> +#include <linux/err.h>
>> +#include <linux/i2c.h>
>> +#include <linux/module.h>
>> +#include <linux/mutex.h>
>> +#include <linux/pm.h>
>> +#include <linux/regmap.h>
>> +#include <linux/regulator/consumer.h>
>> +#include <linux/types.h>
>> +
>> +#include <asm/byteorder.h>
> 
>> +
>> +/*
>> + * Photopic Y channel typical sensitivity from datasheet optical characteristics:
>> + * ~0.537 counts/lux at AGAIN = 16x and ATIME = 100 ms (36 cycles), giving:
>> + *   lux/count = 2980 / (gain * integration_time_ms)
>> + *
>> + * At minimum gain (1x) and shortest integration time (50.04 ms, 18 cycles):
>> + *   max_scale = 2980 / 50.04 = 59.552358113 lux/count
>> + */
>> +#define TCS3430_MAX_SCALE_INT		59
>> +#define TCS3430_MAX_SCALE_NANO		552358113
> 
> 
>> +static int tcs3430_apply_itime(struct tcs3430_data *data, u8 atime)
>> +{
>> +	int ret;
>> +
>> +	ret = regmap_write(data->regmap, TCS3430_REG_ATIME, atime);
>> +	if (ret)
>> +		return ret;
>> +
>> +	data->atime = atime;
> 
> Trivial but slightly preference for a blank line before simple
> returns of 0 for success like these.  Just makes them stand out a tiny
> bit more as being the good path.
> 
>> +	return 0;
>> +}
> 
>> +
>> +#define TCS3430_INTENSITY_CHANNEL(_mod, _addr) {			\
>> +	.type = IIO_INTENSITY,						\
>> +	.modified = 1,							\
>> +	.channel2 = (_mod),						\
>> +	.address = (_addr),						\
>> +	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),			\
>> +	.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_INT_TIME),		\
>> +	.info_mask_shared_by_all_available =				\
>> +		BIT(IIO_CHAN_INFO_INT_TIME),				\
>> +}
>> +
>> +static const struct iio_chan_spec tcs3430_channels[] = {
>> +	{
>> +		.type = IIO_LIGHT,
>> +		.address = TCS3430_REG_CH1DATAL,
>> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
>> +				      BIT(IIO_CHAN_INFO_SCALE),
>> +		.info_mask_separate_available = BIT(IIO_CHAN_INFO_SCALE),
> 
> Scale is a bit of a weird concept for the various intensity channels
> but I'd still expect that if we change this scale, they would be affected
> (if it modifies AGAIN rather than the integration time that you are exposing).
> Hence I'm a little surprised to see it only here.
> 
> The actual scaling doesn't matter for intensity channels because they are
> normally poorly defined though for CIE XYZ we are in a better state than
> normal so if the gain doubles they should double.  I'd expect the same
> for the IR channel. Or am I missing something?
> 
> Upshot, I think this is either shared_by_all or separate but for
> each element with appropriate additional scale factors rolled in
> I played with an LLM and it thinks the values are a bit wrong for the
> listed 2700K white test relecting perhaps a small channel specific scaling?
> 
> I'm not immediately sure how we do that with the gts code.

I think that'd require multiple gts instances with different set of 
scales. I think it should be doable but can't say how complex it'd look 
like.

> Perhaps just keeping the one simple scaling control is the right option
> but I think we do need to expose it for all channels.
> 
> 
> 
>> +		.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_INT_TIME),
>> +		.info_mask_shared_by_all_available =
>> +			BIT(IIO_CHAN_INFO_INT_TIME),
>> +	},
>> +	TCS3430_INTENSITY_CHANNEL(IIO_MOD_Z, TCS3430_REG_CH0DATAL),
>> +	TCS3430_INTENSITY_CHANNEL(IIO_MOD_Y, TCS3430_REG_CH1DATAL),
>> +	TCS3430_INTENSITY_CHANNEL(IIO_MOD_LIGHT_IR, TCS3430_REG_CH2DATAL),
>> +	TCS3430_INTENSITY_CHANNEL(IIO_MOD_X, TCS3430_REG_CH3DATAL),
>> +};
> 

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
