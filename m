Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512617;
	b=iV/QeVtpl83wsRkAr5rONVKoyo0FowIIyWRWBLqy5ZoWtGY1rIMy30wEUthQKZlgSgIb
	 87RocfRsz4qVe6p9E878JZCHJ01dDHqFGXEGV6bdYorC07vSFkFLIbUyDpux063U6b3Cp
	 1OAWxHjUhFdtaPq8mdi4J6zE6H1VPcYLSrBrgmhwjP0xBvcd5Bw3nfREdEzmiPK/pO7nC
	 N/mCK33tusoByC1KrbdXkj4q1iM1m6o6icNQHzSWv73XPWXNq2FTansndaKc2IaQ44BOe
	 GIMJSCavVlZTYdjpRVay1BQEIpkkL9Nased6QzHixlfIRzs5r4abn666oOfzxrONBng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=czsgLwVtgJcgiwNSdUwwcb/6J9x1TIEZ4CCmk0r1WuQ=;
	b=bQjmfDfKw8A8BLyL9oP05ety4r25jG94PgI2FTABtZmqUcfnKrXuIo9iFFw4H97+RCMd
	 f9leCAXwi+PfACdqOwEOmUIrPZfa3f5ijz999/3+5GuFhX2t72yQx6Vkb3+gTnWaFTQH1
	 1zlLSzKQuhHXn5U293JGsWUg1DUcgCTyQr3s7Pdoljf9eOs4RhD4kXzUv1wIw5lo7qOKO
	 x1jugcJ5W4xdsGWzWc6/IbggHewhqvMbKd/ADSpi2V/L1VYZOVEB1onoxZPspb/ic/lAZ
	 jIxFIgoTIRUiYHgbjrr81HCrsqGgSViujF1uFltYtF9MmY0iazwL2QoDhaxE6jm/ufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=p7MZ7EzW;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65C3606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C65C3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=p7MZ7EzW
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-843b6f8e2c7so460181a34.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797512615; x=1798117415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czsgLwVtgJcgiwNSdUwwcb/6J9x1TIEZ4CCmk0r1WuQ=;
        b=p7MZ7EzW49j2fBrXCg/q1W1//gY/kw+l/Cc8EiRQshrUM3CCWIMpqvLuWCbzvz07gE
         jN6BQQSarXSoHs0WHgNgHjYo6yQfRsgfNmzTwMJBI9jqI9y5XT/YsOO5KUjs3shwDD8E
         lnfFdKkWOsIDi8+JGoVXpBQD4p/9F2HtXd7iYGdobb/DmpIS1SdH2wJiDifxqg7ql22I
         EhWt01u1nmdae779k/OIIErkfI8gcanCaJ3EHfKm1uue12NYLjKSw+rSK+qWpET4S6Rp
         BihpFJxb3+8YEnPRB+F+XmupKzGWZajX4jTVTbpuu5NemElUlG3PHU1l6wx/4VYrd3Ew
         S9og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512615; x=1798117415;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=czsgLwVtgJcgiwNSdUwwcb/6J9x1TIEZ4CCmk0r1WuQ=;
        b=C/zkqfS4C/7UO1mr2eES7lh5nsy8qfB1nSf4ETUfv9PQgoMMzcQJGZvTzeLC5BKvHZ
         /X9qO0/IEOGV4gcMdPqtOeGl5M/2EUTVzbvcQAgNyskPfJzDzwxjk63puwpGyMRdKATj
         nIyiys+ba5N5a/qxqqHaVtSYcgxoXxZxfSIl/sOBlg+/pCV0R47gd2EZu/f3XPOxekeY
         hZ4sIUhhu/WXMs2ygatfgTrKrd+CixlsLcYz3hFkwHyMlbJVVVKkzR/lgYdwBlEaLFNU
         iqyYmE8OoUKtFzCRzH/jFxPuX8MVpL4qu/77dl56PhizX5hdr6kJBwb4Bp7OvKMYkabq
         /gWg==
X-Forwarded-Encrypted: i=1; AL+hErEIAApUT62Np9jywjJ5zrS+ejgahgB1Vrh7vXcqL+Y1ieBEUbHyZue9yyQChFRYccNDbimKibNbHJME@vger.kernel.org
X-Gm-Message-State: AB4q+uHKitz6uSuHRIH/Hor2CHv4/MmTQl56XqkwaBJW03LKRlOuFCES
	easl8I5GPDa3Vzn1yo5wTVoPnELXjLRUzJ0hYULWO7ocA63uNb7wT29JzH/d3f7kVUo=
X-Gm-Gg: AZFdTZf1+Q2amKFb61R5vLypiz9ktJmVVmufdSkpuU+s7EwG/nben63Gqpw9yv59n7P
	YRQvBVXVl5X/sRglxbUlO619VimvGgJl+UHk5a+NXw6LSDi4QxVdetA8m2jCRmZNRf0MRR7L4SE
	UtWt9QYL78xFGvLeKqvn/QN6H4juNuiiLOGo61mt1A7ciGsP5t5eOikD0ZeYGM7luoKBjBqeeeR
	wStugL+iXXsNs/aTloGmXHko2sYmq9dSjsayYJLcMWkGtA06GUzncFHC5tpfYBX4Wn6TXrdsxKo
	L+cWIdTv0JuRl0EG8wi2dKGe9KjUCoUqQ29mVBVkwh599QVO7QVm/gQX6ECSXy7/hiJQSDbNBka
	cfd3P+ybh7BQkn/pyzoJYN6E3jK5ApiClI7Tiuda4AVKS03QMCATR+wsKkxiPR2ycKsb9VfDflW
	qgUmeys6nm8+Criza/7aQ9Xl1XwsmAqKj+3KGmggZEBi/nwUNK3XTSBOsO0kCL8+eJBeQB8TLt8
	+7O3Cg8asbIX2BQYt2evKoWzXsRdKKocHj6R+l7ukm3rALujrkJVcDJthBSeFaSskekw3k/J3K1
	Az7a2agp/QyWVj9RPwu8r2hTQzS61wL6im7gHclIkHC2H+6cQE1s+VA=
X-Received: by 2002:a05:6830:2708:b0:864:4c58:7c97 with SMTP id 46e09a7af769-866302e232fmr1291011a34.0.1797512615353;
        Thu, 17 Dec 2026 05:03:35 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c87esm8539880a34.11.2026.12.17.05.03.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:03:34 -0800 (PST)
Message-ID: <56330ef2-be6c-4aa9-aa54-81378dde10db@riscstar.com>
Date: Thu, 17 Dec 2026 07:03:33 -0600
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
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hkallweit1@gmail.com, linux@armlinux.org.uk,
 Daniel Thompson <daniel@riscstar.com>, ansuelsmth@gmail.com,
 donggeunyoo.kernel@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
 devicetree@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Maxime Chevallier <maxime.chevallier@bootlin.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
 <ayOGQ7+UwDTlsN6g@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <ayOGQ7+UwDTlsN6g@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 12:50 AM, Mohd Ayaan Anwar wrote:
> On Wed, Dec 16, 2026 at 06:12:47PM -0600, Alex Elder wrote:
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
>> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Co-developed-by: Alex Elder <elder@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v6: - Added Maxime's Reviewed-by tag
>>
>>   drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>>   1 file changed, 29 insertions(+)
>>
>> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
>> index 59084c03e7a95..ec05b77b99542 100644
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
> Nit: should we just do fsleep(23000) here? Since "reset-assert-us" is
> not a required property in the binding.
I do like that better, because the number was derived
from information in the PHY's datasheet (so shouldn't
need to be variable).  The delay also is not what that
devicetree property represents.

I thought about making that change, but thought it might
mean I should drop Maxime's Reviewed-by tag and left it
the way it was, instead.

> I am fine with both approaches, so:

Thank you.  I'm going to give others some time to comment,
but unless someone else objects, I will implement your
suggestion.  Something like:

#define QCA808X_PHY_POST_RESET_DELAY	23000	/* usec */

	if (count)
		fsleep(QCA808X_PHY_POST_RESET_DELAY);

					-Alex

> Reviewed-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> 
> 	Ayaan

