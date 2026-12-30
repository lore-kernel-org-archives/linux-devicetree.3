Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.129.254.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622309;
	b=bUFer7U6GL5oXD28xHoHmwuFUMy+HcvQU9OiyKbKGUj0WDznCcxmsIhneR2rMmtW6VPN
	 hs4u8oeOzO5KmnkvPIkcWQXFTyv3ebdttGOyv1xBRnIOu1XDduHiFBin/Z8MMKyceLqpe
	 kWy5p12duuyCf46M/YfLYFhnyg5XFswHiwLBQ94vsUlOocyG+WX1ZdvQCsc1gNII1bh++
	 wtddwGUvU/PqzVBWZ7kSL0nO/wRftmLdjbEelOBlOAZ4b9xFnKqZRTbNxccSwiGburzPb
	 j63rKmAfzP4XuyAVq7NkCi3tYaoHBSqq9f5H+WwqxLtpFJSLIozMbANnMZSc6Mckx4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622309;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=fJIGxkV4mUyTF0EZYF9lDZnpH17Ex432cw9L1RC/4hk=;
	b=UAClW2BrLhWw8La8TXd03erefi3ZESkyI6blIyi8020ThGaBflBQKAEO0RS5OXM6wpmO
	 waEEivWn9o1sfoqbNlhKhqxJOFEnOnIRgmIvh6yptdMRqLcAIEyFIsaPbKS26aBB38zSA
	 +SX26prvsurbJJBW+igcdkqMKpQPvp9/UrJ1wEqichR+OwQ1favRxahwUAkdg5ycNL/T0
	 vsNYtAJPu+4dvm85NNrkBGMXa04zGt3JROB6pDeLln5LfJ3xKb71urKS0XC7AAptZUHWj
	 sSZ1//XsRn3LR6Y0b+WnkY7HJe4KiTBcA4oX5GBeA8ksMDy3JdcZrF7sE6HagoBcUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VEI1shtg;
	arc=none smtp.remote-ip=103.129.254.106
Received: from mail-m254106.xmail.ntesmail.com (mail-m254106.xmail.ntesmail.com [103.129.254.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A9A606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A9A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VEI1shtg
Received: from [172.16.12.74] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72bab2adb;
	Wed, 30 Dec 2026 17:18:17 +0800 (GMT+08:00)
Message-ID: <793b211f-3870-4dd6-8778-3b8bf1f8aa6d@rock-chips.com>
Date: Wed, 30 Dec 2026 17:18:17 +0800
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
Subject: Re: [PATCH v1 1/2] dt-bindings: phy: rockchip: usbdp: Add
 rockchip,dp-lane-polarity-inverse
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org,
 neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261230090012.347079-1-damon.ding@rock-chips.com>
 <20261230090012.347079-2-damon.ding@rock-chips.com>
 <sashiko-outbox-292548@kernel.org>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <sashiko-outbox-292548@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2c63e3ead03a8kunma4f9515881580
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGRoaT1ZKQx1NTUhJGU
	0eSkpWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=VEI1shtgivQh3uTP1P8s099wbCGp86IiAkRE1CKAKQKDX+sPkV8HA+nqYSpTqArHPzNPmZYMYHvcg2s56HKl5qtyJNpFSkBU2YCuIemcyEPQHykBgDYGHGjjRUG5PzFnyY59N48mPR2lx/J7dzpmWo4JPB88GDBTr/OMg8oH6l0=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=fJIGxkV4mUyTF0EZYF9lDZnpH17Ex432cw9L1RC/4hk=;
	h=date:mime-version:subject:message-id:from;

On 12/30/2026 5:07 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: phy: rockchip: duplicates generic tx-polarity
>    binding
> --
> 
> commit aa35b18de7aaa319e75ac64b55df7a466500a905
> Author: Damon Ding <damon.ding@rock-chips.com>
> 
> dt-bindings: phy: rockchip: usbdp: Add rockchip,dp-lane-polarity-inverse
> 
> This commit adds the rockchip,dp-lane-polarity-inverse boolean property
> to the Rockchip USBDP PHY binding to invert DisplayPort TX lane
> polarity.
> 
>> diff --git a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> index 89efaf005a7b0..25123b9ecb16f 100644
>> --- a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> +++ b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> @@ -67,6 +67,11 @@ properties:
>>         phy lane1, DP lane2 on Type-C phy lane2, DP lane3 on Type-C phy lane3. If
>>         DP lanes are mapped by DisplayPort Alt mode, this property is not needed.
>>
>> +  rockchip,dp-lane-polarity-inverse:
>> +    type: boolean
>> +    description:
>> +      Invert the polarity of the DisplayPort TX lanes.
>> +
>>     rockchip,u2phy-grf:
>>       $ref: /schemas/types.yaml#/definitions/phandle
>>       description:
> 
> [Severity: Medium]
> Can this use the generic tx-polarity and tx-polarity-names properties
> from Documentation/devicetree/bindings/phy/phy-common-props.yaml instead
> of adding a Rockchip-specific boolean?
> 
> Commit fceb17ac05e7 ("dt-bindings: phy-common-props: RX and TX lane
> polarity inversion") added tx-polarity and tx-polarity-names (including
> "dp") with phy_get_tx_polarity() in drivers/phy/phy-common-props.c.
> Adding a vendor property duplicates it and creates a permanent DT ABI.
> 
> Referencing /schemas/phy/phy-common-props.yaml# here (with
> unevaluatedProperties: false) would let boards use tx-polarity =
> <PHY_POL_INVERT> and tx-polarity-names = "dp" instead.
> 

Oh, right, I wasn't aware of those generic properties. Will fix in v2.

Best regards,
Damon

