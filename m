Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369942;
	b=AKsfL6HQEaigGtO8TOgF4JRkMIdYkuGr7Px7920798KFnTd7cnu8GtS/FgBFpRnOHU3a
	 s7B/nIQkINXKNgYFJnJK9hZsO0ygdFcW6nODKSsewlZ0MhVO4cxIUKyKbsX+lHPARuBgb
	 Th/u2ulGdxnNoKIwgON/WyRLe2afSCHWbNsZzZAIPaKJWjm7r/6clct31fhKmEVcprrbc
	 PVSh6YFAfLA1iriQOCxE1kI3EjH7mmIDV3MrT8G5vXuKt6Etb33HzUj3Bp3nyZzMCFuls
	 0jeBFhlsn6dks7spX9YF+weNhCy3FkcLweUK46QPPXJE+P6edOiBbdre1AvQ8XTJlnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369942;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4j26wPIvplY5NZFAibfGUdl83zvA1X8YJofTGPj2Ic0=;
	b=lye2Z3r6uTZC/e5ztmR/rPrrmwdPUOfAlcM34dcIu7gISfYnBXBJy4+IZSETlWB8BT8F
	 L8VKNiYiwc/xoldS9MYqr3f5HldHoE6bS0Qnj4R1dw3p08Y0hKlz4nMf+0kXbHhZs5gM9
	 3vWd9pFCOk/4PmBQgdXoruvGf+pJWZq1GwuudPT98BDgKNscvmG++hPk4fOWrTAxMZXZH
	 N3hgHrJQNFUW0xU/iUnB3DN1YBFrGWO0nJjeBi0tJ2V2b0VUtqM66ktj+nACS16DD9OXb
	 RLe55JMMnsldS/Bwujo0K7uDFf7b+hdzR3thvDr3/yReIdvu4M2Qhi0zIaATrMxxKpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.1
Received: from out28-1.mail.aliyun.com (out28-1.mail.aliyun.com [115.124.28.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0EE606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 07:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0EE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07941131|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00564348-0.000892558-0.993464;FP=3707899935362518710|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kGV.iPP_1796369929;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kGV.iPP_1796369929 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 15:38:51 +0800
Message-ID: <248157bf-ccb9-401e-a1a8-fdc8da511966@motor-comm.com>
Date: Fri, 4 Dec 2026 15:38:49 +0800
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
Subject: Re: [PATCH net-next v18 1/6] net: dsa: motorcomm: initialize
 dsa_switch based on chipid
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261202084022.3716891-1-kyle.switch@motor-comm.com>
 <20261202084022.3716891-2-kyle.switch@motor-comm.com>
 <sashiko-outbox-247369@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <sashiko-outbox-247369@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/3/26 16:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: dsa: motorcomm: chip ID read before SMI reset in
>    yt92xx_register_switch()
> --
>
> commit 4dd56147d8289334bbc07f03f99e9d097c16b21b
> Author: Kyle Switch <kyle.switch@motor-comm.com>
>
> net: dsa: motorcomm: initialize dsa_switch based on chipid
>
> This commit replaces the hardcoded dsa_switch initialization in
> yt921x_mdio_probe() with a lookup table indexed by the chip's major ID
> read from YT921X_CHIP_ID.
>
>> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
>> index 82f364986aebd..197dadb1046a4 100644
>> --- a/drivers/net/dsa/motorcomm/chip.c
>> +++ b/drivers/net/dsa/motorcomm/chip.c
>> @@ -2699,6 +2699,68 @@ static const struct dsa_switch_ops yt921x_dsa_switch_ops = {
> [ ... ]
>
>> +static int yt92xx_register_switch(struct dsa_switch *ds)
>> +{
>> +	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
>> +	struct device *dev = yt921x_priv_to_device(priv);
>> +	const struct yt92xx_series *series;
>> +	u32 chipid;
>> +	u32 major;
>> +	int res;
>> +
>> +	mutex_lock(&priv->reg_lock);
>> +	res = yt921x_reg_read(priv, YT921X_CHIP_ID, &chipid);
>> +	mutex_unlock(&priv->reg_lock);
>> +	if (res) {
>> +		dev_err(dev, "Failed to read Chip ID with errcode: %d\n", res);
>> +		return res;
>> +	}
>> +
>> +	major = FIELD_GET(YT921X_CHIP_ID_MAJOR, chipid);
>> +	series = yt92xx_series_lookup(major);
>> +	if (!series) {
>> +		dev_err(dev, "Unknown Chip ID: 0x%x, or unknown Major: 0x%x\n",
>> +			chipid, major);
>> +		return -ENODEV;
>> +	}
> [Severity: Medium]
> Does reading YT921X_CHIP_ID here before yt921x_reg_mdio_reset() break
> recovery when the 4-frame SMI slave state machine is out of phase at probe
> time?
>
> Previously, the first register access happened in yt921x_dsa_setup() ->
> yt921x_chip_reset(), right after yt921x_reg_mdio_reset() realigned the SMI
> state machine (added in bc686737f555 ("net: dsa: motorcomm: Resync SMI
> slave before register access")).  With yt92xx_register_switch() running in
> yt921x_mdio_probe() before dsa_register_switch(), a misaligned SMI bus
> causes yt921x_reg_read() to return the 0xdeaddead sentinel (or a stale
> address), so yt92xx_series_lookup() fails with -ENODEV before
> yt921x_chip_reset() is ever reached.

will be fixed, the next version will move the MDIO reset to before

obtaining the chip ID.



