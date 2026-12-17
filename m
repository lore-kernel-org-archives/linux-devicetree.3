Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465895;
	b=ubcmPPHiFMaXy7j9Mqh8BAHiBep5QlL6hFUxUOgZhvN0vbTBOr9bZlCVto4ujgG+4Lus
	 NYnR2MU5x1SoGyjCNbFE+AEMe5rXxr+1kt/q3RJvdQdVhg12sGdfcvJIH/vHGjHJsttLs
	 39/xuyPfr8kX0jmRZRDoPA/3kV04L5dbFIMOxoDb3vcwjZzGCM5zCNUMiI5fZ0Vvgsvzj
	 3GMJ6jf1Jrlq3+O9nMkXRM2dMH2CY0+acZbQglb+ImoywHCp4DxTQqpZfK1idoyrXN6jP
	 GQZSHb2o0wrhwvCKp8NR1k9CT+wz8XNfPlMZbAPZ4Hlhl6jq00oihw2+GZ6MgVlaRDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kPorqdI4WqdzGe6NcpPuZ/4Yd3uaCjohm4dVWyj9vG4=;
	b=fwS7ip72k4fCyM90DuwM6K1oFJXaw/jNpLcMB2j5X4V7YYyD4F7Vah0wn3VLpApKPXSO
	 LU+F9xQotDgh1VSJ3HAw8HYYMHSPZogY1T03SaYrfog1pf6NJeaDVjrPLOE2mi+ipv1gc
	 SiCRKFzliLkiOPgKW/oYGKmZZlfdWEhJYfE5qZfqKDC7zT9bqoX2Q/Ef/+0CznTPwCglk
	 F50rhd0KXBgbV6z0UnRCbXln3PM8j99MX0IyY5eMKc+rTjBe2VPbx3kEbkIhvebGxaDpD
	 McGCRRFQSUusIvb7TBwCWTZWFgoc1i0w231IaVLmuE+bjagHOTOAJD+/PkQSwi6KhMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=ZboGY564;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F401B606A322
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F401B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=ZboGY564
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-845788309b4so48487a34.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797465893; x=1798070693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kPorqdI4WqdzGe6NcpPuZ/4Yd3uaCjohm4dVWyj9vG4=;
        b=ZboGY564/wcrVRZWDX0xTiNaHiwSq8uKwljeo4oG3xvXw/S1GP8BH4Uz1cGnrEplEt
         R7cwx7/62DF4qczOl4ZjQ9BJaYAp9IshK7BdmGLprkhE2vSDZlafI992x25rhrPOWCYx
         Al+wlGKBhqcFa0G8XieFecN6q18coLDIqCTOfpQfDPPD7HSmc7ZAKV9TjafwYfqj56UW
         OY0L40oL5oHOHPbtMvhAzzvusfQUCMF2S9AvMmvoADzGcqMsc3sPeutIUh/w5COKFVna
         QHM7qqY2R3VoG577Nl4EWfcPy9OK54xhQ/ARQxQ4jUv7T8Vcs4N/EA+Cf1COJ1d8zukx
         U1gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465893; x=1798070693;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kPorqdI4WqdzGe6NcpPuZ/4Yd3uaCjohm4dVWyj9vG4=;
        b=xclSUa0AUNzeoBLi+ahqfyV+sXMxhNphDo9UEgGf0b291Pv7xdGPaZ0Fc40h8cqHu/
         hZHNvdvmTwdbPo2/89PnKbxxyByrr3olsu3JLCyqa1+X4aebEfKjIxNzKbM+GojQFrV3
         z25fKdqVuOspv3oXMeQbZAS/UBH01ofqMcZVcQrns1vZfpLRylmot/NdKHtlfHJuU8OX
         wuOmTeEsPrZeTpN4gvM1kr/XfkHhTEyyDbX/bVUFnF9K3ARlq2oHKk9NmEK57FfKCNdB
         Bz3wpdF4lJNC5WT+oyMmjCW2fZJMvQ0iaijwM01YKPss84JGSgTiLlsh4uGzqIXlwXZS
         THqA==
X-Forwarded-Encrypted: i=1; AL+hErH7nDMLDPImJFMrn/bafkNO4pScNsGQMI0v3qHfZiqscb0sZlZggbnsOo0nD6dHrqUwgKzZzAnbhykj@vger.kernel.org
X-Gm-Message-State: AB4q+uHHWclcYjQo5jO4esEftH3ZDOorudaHlNa3bbXwkviRBQ8bh2qu
	UHRTv70F7OqBvUDiPdn6XYMWdqx7RG1Lr8XXT+Fl0JuAOg3YRwlSn7LeOidNncWnYC8=
X-Gm-Gg: AZFdTZeTBwEOGyHguZOGM+MlJRotCt1+D8h0ue0MI85JA5F9fOc7vjdqqZMadADViSO
	amwfMAbW3akh9OMbryxwgamSJpq/hOk9P+XhSKp5EIuE4vo9t7h5Rw7GSGqDCDGXf6HOiFK94AF
	jxc43z6nPu9+2Sq9uX3gBqIyvVoPH+DW34Aq1wVa6g1JdJ15TwRlrgkS5declq5GkCq2ezZRhS0
	CLHWhWhp80nWJCLni4/WwkebAyJyat8+8YTSmMti5B33bDoZdqwYTDu9Uj2UAMlfX24cU1CEHY3
	zEvGz9I2InsWUZnLsVKCVDctmxUfVeYAcJjyxJV8Qhk4o6SJZg13bhGpPTuiYvsJMhM+iHGOH5C
	1U544H1ulpIBvaHI2rOiYnR5+q0qjWH+XgfAIWk9UL+29cd8zfsba2fPBDreCrh16J9hBQi7+aQ
	RESF1RjA0UFsN/BRSura5XIS41l0WFq4LFy2kkXG2dsCaEnDo6PUkKLRDE2pmQh0BuTuPmdIyU1
	nmRRsbt3ycOxsmvaTCaCefucA44hC8WsMmXRiREpiAKEJqTyyyWarfA5DjaautTCAnuAqegn9BB
	DXPUWugxDM5wyKV1eoTwuyx7xeYdbQrm6UWjqQyjYKG6hGru357aTQ==
X-Received: by 2002:a05:6830:719c:b0:829:2af1:a07d with SMTP id 46e09a7af769-86630491d5emr201088a34.5.1797465892739;
        Wed, 16 Dec 2026 16:04:52 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm7306289a34.18.2026.12.16.16.04.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:04:52 -0800 (PST)
Message-ID: <73e0a4e2-731d-4dff-970c-951ed8a9c790@riscstar.com>
Date: Wed, 16 Dec 2026 18:04:50 -0600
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
Subject: Re: [PATCH net-next v2 2/2] net: phy: qcom: qca808x: Add regulator
 management
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 hkallweit1@gmail.com, linux@armlinux.org.uk
Cc: Daniel Thompson <daniel@riscstar.com>, ansuelsmth@gmail.com,
 donggeunyoo.kernel@gmail.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, devicetree@vger.kernel.org,
 netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261015143849.483339-1-elder@riscstar.com>
 <20261015143849.483339-3-elder@riscstar.com>
 <e5be1492-d646-4233-8845-c0f1b4f2cbd5@bootlin.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <e5be1492-d646-4233-8845-c0f1b4f2cbd5@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/15/26 10:16 AM, Maxime Chevallier wrote:
> Hi,
> 
> On 10/15/26 16:38, Alex Elder wrote:
>> From: Daniel Thompson <daniel@riscstar.com>
>>
>> QCA8081 appears in embedded board designs paired with GPIO controlled
>> regulators for its power rails. Add logic to allow these regulators to
>> be turned on during a probe.
>>
>> In order to avoid the complexity of tracking state for suspend with and
>> without WoL we take a tremendously simple "always-on" approach to
>> regulator management, essentially relying on BMCR_PDOWN to conserve
>> power when the phy device exists.
>>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Co-developed-by: Alex Elder <elder@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>

It's been quite a while but I'll finally be sending v3 of
this series.  It's basically not going to change:
- Adding Krzysztof's Acked-by tag on the first patch
- Adding Maxime's Reviewed-by tag on the second patch

All of the discussion was about the delay that occurs
if any of the optional regulators was enabled:
     fsleep(phydev->mdio.reset_assert_delay);

Maxime thought that value "Kinda makes sense" even though
it might be too short.  I'm going to keep his Reviewed-by
tag, so will not change how the delay period is determined.

Ayaan provided a good summary of what the PHY's datasheet
says for its power-up sequence, and the worst case of
22.2 msec (we'll use 23) should be fine.

So while it won't show up in this series, the DTS file for
the MDIO's PHY node will include this:

     reset-assert-us = <23000>;

					-Alex
>> ---
>>   drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>>   1 file changed, 29 insertions(+)
>>
>> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
>> index bab26e4c61408..4aba513b9a512 100644
>> --- a/drivers/net/phy/qcom/qca808x.c
>> +++ b/drivers/net/phy/qcom/qca808x.c
>> @@ -1,6 +1,7 @@
>>   // SPDX-License-Identifier: GPL-2.0+
>>   
>>   #include <linux/phy.h>
>> +#include <linux/regulator/consumer.h>
>>   #include <linux/module.h>
>>   
>>   #include "qcom.h"
>> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
>>   		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>>   }
>>   
>> +static int qca808x_power_on(struct phy_device *phydev)
>> +{
>> +	static const char * const regulator_names[] = {
>> +		"avdd18", "vdd", "vdd18", "vdd125"
>> +	};
>> +	struct device *dev = &phydev->mdio.dev;
>> +	u32 count = 0;
>> +	int ret;
>> +
>> +	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
>> +		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
>> +		if (!ret)
>> +			count++;
>> +		else if (ret != -ENODEV)
>> +			return ret;
>> +	}
>> +
>> +	if (count)
>> +		fsleep(phydev->mdio.reset_assert_delay);
> 
> Kinda makes sense to use that delay as a basis, it may be too short in
> some odd cases but I guess it's good enough of an approximation here,
> 
>> +
>> +	return 0;
>> +}
>> +
>>   static int qca808x_probe(struct phy_device *phydev)
>>   {
>>   	struct device *dev = &phydev->mdio.dev;
>>   	struct qca808x_priv *priv;
>> +	int ret;
>>   
>>   	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
>>   	if (!priv)
>>   		return -ENOMEM;
>>   
>> +	ret = qca808x_power_on(phydev);
>> +	if (ret)
>> +		return ret;
>> +
>>   	priv->led_polarity_mode = QCA808X_PHY_LED_UNSET;
>>   
>>   	phydev->priv = priv;
> 
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> Maxime

