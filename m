Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370121;
	b=UkRRtgoI3SPnGX9bx6kqrXDalMhwwMeB9Rc+6nXAjZP82iPY9vEtepN5LY6cmPmyCz4v
	 XTboEm/7zeaAQPAlHqbmnrK9MAQcPSiuHtZx73kPiwVRW8AHNcxSGOnHjkkJ/Qjw96Amr
	 qSxkao2+Tu/QD4KUx/TUgLhP+3G2GG1UNLtZFS/65vqZY7sqfhFpx6Ld6FvEhgM620cMy
	 wviqFhQRg+VmYpKcHq+86Qzh4sKEcheKXIorvz8VTAWG52acdkPp0onPkFFLFDU36POvB
	 y/lNH2PRN5Cl7xPY8OalRrv4LAnKfOx2X9IX1EjPad+mKmkuFEXxWRsfubzpbFvZydg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370121;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=j/iYfaBrM9m8YbxpcEnLuQoDc72rXtq2PxwwOIQ7mO8=;
	b=yTX6q6EshboTB98zBurkObsXm4MXFgBZsyrnn4UACBM+4oRatimbrQIayqzcemqQ19TZ
	 PsuTj8T5Mp81sdNHiUqR6ZYeu6alPmAS6wya2NXbvkPBCbJ/+rA8LjpF1wppB9jBSyzDK
	 o9nMSWhu2Mas0R3HfyWZjMZK5qZwoSn2OevRsb1GuJZxTESoiZ26BVMuYfD+kpb8RQWFU
	 ttOarUwB5SAMf0c7NX4yhXErMDYJszSTIXozrLcaSruYzwzaTrIR3dVmTdu8ybn5dHhf+
	 vCtFqDhK0a5ehuvzYG9wa7d60Z+4bI+aCnOTBpNku2/SKEt7ZWu1AUMiXTWsn/VTrAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.73
Received: from out28-73.mail.aliyun.com (out28-73.mail.aliyun.com [115.124.28.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5361C606A680
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 07:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5361C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08234923|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00666303-0.00011061-0.993226;FP=7953842781505062288|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kGQo08i_1796370109;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kGQo08i_1796370109 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 15:41:50 +0800
Message-ID: <28713275-39ef-44cb-a2c3-3e7aca421106@motor-comm.com>
Date: Fri, 4 Dec 2026 15:41:48 +0800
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
Subject: Re: [PATCH net-next v18 4/6] dt-bindings: net: dsa: add Motorcomm
 YT9224
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261202084022.3716891-1-kyle.switch@motor-comm.com>
 <20261202084022.3716891-5-kyle.switch@motor-comm.com>
 <sashiko-outbox-247372@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <sashiko-outbox-247372@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/3/26 16:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] dt-bindings: net: dsa: motorcomm,yt9224.yaml duplicates
>    motorcomm,yt921x.yaml
> - [Low] dt-bindings: net: dsa: missing reset-gpios and unused includes
>    in yt9224
> --
>
> commit 827082185ba0054b4f8cd0011f638e983d5ab730
> Author: Kyle Switch <kyle.switch@motor-comm.com>
>
> dt-bindings: net: dsa: add Motorcomm YT9224
>
> This commit adds a new Device Tree binding schema for the Motorcomm YT9224
> Ethernet switch and adds the schema file to MAINTAINERS.

Considering that these are different series, and currently only 9224

has been added, with 9228 to be added later, a new file will be used.

>> diff --git a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml
>> new file mode 100644
>> index 0000000000000..01b61b47d3726
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml
>> @@ -0,0 +1,142 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/net/dsa/motorcomm,yt9224.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Motorcomm YT9224 Ethernet switch
>> +
>> +maintainers:
>> +  - Kyle Switch <kyle.switch@motor-comm.com>
>> +
>> +description: |
>> +  The Motorcomm YT9224 is a member of the YT922x Ethernet switch family,
>> +  with 4 internal GbE PHYs (Port 4-7) and 2 SerDes ports (Port 0 and 8).
>> +
>> +  Any port can be used as the CPU port.
>> +
>> +properties:
>> +  compatible:
>> +    const: motorcomm,yt9224
>> +
>> +  reg:
>> +    enum: [0x0, 0x1d]
> [Severity: Low]
> Can motorcomm,yt9224 be added to an enum under compatible in
> motorcomm,yt921x.yaml instead of duplicating the binding?
>
> Neither schema enforces port or PHY numbering rules beyond referencing
> dsa.yaml#/$defs/ethernet-ports and /schemas/net/mdio.yaml#, and
> motorcomm,yt921x.yaml already documents several switch variants with
> different port layouts that are handled by the same driver.
>
>> +  mdio:
>> +    $ref: /schemas/net/mdio.yaml#
>> +    unevaluatedProperties: false
>> +    description:
>> +      Internal MDIO bus for the internal GbE PHYs. PHY 4-7 are used for
>> +      Port 4-7 respectively.
>> +
>> +  mdio-external:
>> +    $ref: /schemas/net/mdio.yaml#
>> +    unevaluatedProperties: false
>> +    description:
>> +      External MDIO bus to access external components. External PHYs for
>> +      the SerDes ports (Port 0 and 8) are expected to be connected to the
>> +      external MDIO bus, but that is not a hard limitation from the chip.
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +
>> +allOf:
>> +  - $ref: dsa.yaml#/$defs/ethernet-ports
>> +
>> +unevaluatedProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/gpio/gpio.h>
>> +    #include <dt-bindings/leds/common.h>
> [Severity: Low]
> If this remains a separate schema, should properties include reset-gpios
> (as in motorcomm,yt921x.yaml)?  Because unevaluatedProperties is false,
> omitting reset-gpios causes dtbs_check to reject switch nodes that specify
> a hardware reset line for the MDIO bus core.
>
> Also, dt-bindings/gpio/gpio.h and dt-bindings/leds/common.h are unused in
> the example below.
will be removed. thank you.
>
