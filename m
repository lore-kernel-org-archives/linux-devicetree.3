Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417064;
	b=sfMu+FUwDQcDQkC1f5l7jr9awtdPXHYKE52r5rfttc5ZMQjBx/JiKAvOArNe+khI9RP1
	 k9CHAf6Ku4tvCNkPr7fyT5MPRYc4e5vwjYRZ/Pz88SnSwlWEsR/PWbxQoNxDPT3KVz+IU
	 9g8b913Q+EIir8WF5kE9IFDFnPwX7FKQnHBjMo28p71FEweLJiKVzvsaVcFXAKU7Tw+ld
	 rsIYvu5obLVUXKbEtNAvzC/oaaeoDLMy7PLaDqLxt8svgkDJRdzcw40sFChOqGuCQh51M
	 9zmg6IVsUOpoybi77HFnhkrbv/1Bf+iFUCwsVx1tjsOlcDL54uXApOmHNr4JvPOEOvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417064;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=x1mA7qJ3X6hf6taxYZZM+pe6GezYGAlPyZdC1u3KWTE=;
	b=FqiGW5v6couBBCJTUDiSmtgai5CxPbXkgEsDqCFm9fBerf3a5jj3vNtuhjOxLcs0D+fu
	 s7LBgTU70Opyi2YzMXaZr1Z0RL+BSOVVAsfpHfjA3FxBuFeRQlmHOONhyIFQjh0UYQyXV
	 Zpsvaqfq9uA/k+pumdLaiEli02nLaO45pQlOoH+eWlupcjwWpFhbGOmrNgBWwdQt1oCGo
	 sEhN348ta3sDLT2eGZui1VnRW6iA3u/AgvfX+NCR6GCrh2dIH3Mcy8q3buLl2htiNUmGY
	 SIn/TE/+C4nCxAsDVkx7NUF/xBEcG3xDWIE2EKwKTfLKHSgv/21pQg3boK2nSO73pKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.169
Received: from out28-169.mail.aliyun.com (out28-169.mail.aliyun.com [115.124.28.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B4C606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B4C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07872491|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00213994-0.000120913-0.997739;FP=2842533832278339462|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kPGSTxJ_1797417049;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kPGSTxJ_1797417049 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:30:52 +0800
Message-ID: <6ef3df6f-5e7a-4109-a666-75db43b87e80@motor-comm.com>
Date: Wed, 16 Dec 2026 18:30:48 +0800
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
Subject: Re: [PATCH net-next v19 2/6] net: dsa: motorcomm: use max_ports in
 series for port bounds checking
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-3-kyle.switch@motor-comm.com>
 <sashiko-outbox-272325@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <sashiko-outbox-272325@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/16/26 14:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] net: dsa: motorcomm: yt921x_mbus_int_init() omits claimed
>    priv->ports check
> --
>
> commit 002b632f962a3c30260d96a76b2f6e4e53e272a0
> Author: Kyle Switch <kyle.switch@motor-comm.com>
>
> net: dsa: motorcomm: use max_ports in series for port bounds checking
>
> This commit replaces the hardcoded YT921X_PORT_NUM constant with
> priv->series->max_ports in the internal MDIO bus read/write bounds
> checks and phy_mask setup, adding a range check on max_ports before
> passing it to GENMASK().
>
>> diff --git a/drivers/net/dsa/motorcomm/mdio_bus.c b/drivers/net/dsa/motorcomm/mdio_bus.c
>> index a4062e6b0f000..e4f1f0cb3853a 100644
>> --- a/drivers/net/dsa/motorcomm/mdio_bus.c
>> +++ b/drivers/net/dsa/motorcomm/mdio_bus.c
> [ ... ]
>
>> @@ -167,7 +168,13 @@ int yt921x_mbus_int_init(struct yt921x_priv *priv, struct device_node *mnp)
>>   	mbus->read = yt921x_mbus_int_read;
>>   	mbus->write = yt921x_mbus_int_write;
>>   	mbus->parent = dev;
>> -	mbus->phy_mask = (u32)~GENMASK(YT921X_PORT_NUM - 1, 0);
>> +	max_ports = priv->series->max_ports;
>> +	if (max_ports == 0 || max_ports > BITS_PER_TYPE(mbus->phy_mask)) {
>> +		dev_err(dev, "Invalid max_ports: %u\n", max_ports);
>> +		mdiobus_free(mbus);
>> +		return -EINVAL;
>> +	}
>> +	mbus->phy_mask = (u32)~GENMASK(max_ports - 1, 0);
> [Severity: Low]
> Does this actually validate max_ports against priv->ports as the commit
> message states?
>
> This check only bounds max_ports by BITS_PER_TYPE(mbus->phy_mask) (32),
> while priv->ports[] is sized to YT921X_PORT_NUM (11).
> yt92xx_register_switch() also sets ds->num_ports without checking
> ARRAY_SIZE(priv->ports), and this init only runs with an mdio DT node.
>
> A future switch series with max_ports between 12 and 32 would pass these
> checks and index out of bounds in priv->ports[].  Should the commit
> message drop the priv->ports claim, or should an ARRAY_SIZE(priv->ports)
> check be added in yt92xx_register_switch()?
okay, The next version will be updated to use the size of priv->ports 
for the check.
