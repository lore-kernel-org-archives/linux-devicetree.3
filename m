Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407282;
	b=wGb+InUUANuZwg7MQQEptjsBlcwqJ1WtRkNi0g30/M9QcM/1VWgtfVdeJdbvLHcTAyOL
	 tyVxRnVLFqHQNV+CSCC4XsVG2Tgl8so8F8W8AyFeVd+LQEqCqAUmCLR61hPUOwzGCBnzH
	 veUOPyw5oTlaHiK+aPoTnrtdVn1g4qKCXJ1sYb3+Gd251I3GdAYfBKyHAjHrpB3kPcfLE
	 cEOw9G0nh/skdJPEX5Md2KJttO2gtnUWKhElgrW0DJMTQvLem1Fn99MJ5i7Lws8QUtQ8W
	 uUZMp/B1+0rXNg5tDCSWPZFxTCTS9G965S+inUc1cVtj3o006hJFCD3VG5xWuDz1LtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407282;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=HwOQuGvuSuvZ3xQX56k+3chmtQM4PHJqiS2AhbQejVA=;
	b=MJOfaVJ68Tf1F6y75MXi12UyLgxxsoU5XjAEY++Hqx+g5Jk4W39V7suUr36v/8zKMKCv
	 PHN6YhlZdIotyz7nqWmx57QTrGHTQSfcFQNldaOaGqbjLbv3sns/J/Nd1pd9VVp6Gbb4x
	 MmNjq14PXh3XLF2/Tkr5kdALG0McvjOlcckNRXqCn6OUlEJXMvILRzT/cbAGcdEtVhlDG
	 sbsMvWGAlIB1n52GxwS6K+5QXt/O8SF9TrvwLzLtj57VCys0cNXIbue0eGCweAOGfu3ei
	 fa+EiCncsOor7oDN8C3SCal0wPbbhF80qoPtYNfWJxbVV4h42uzdgW/yhNLFmuT7ljQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HshibgUU;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D224C606A6B0
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 18:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D224C606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HshibgUU
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f045b921caso9055155ad.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 10:01:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407281; x=1797012081;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HwOQuGvuSuvZ3xQX56k+3chmtQM4PHJqiS2AhbQejVA=;
        b=z8scFjBbmhjqB9+Fn3bqFVOEKn92EJKDSSlwCKodge9tlCKalQ9BiQhUFNgdmQ3AN8
         RPT8bQ/B6dorCzw6TK640m3NK3FgBgJdcoumzqNtR0H3oEQwYLujgOOW63P+yUBI3kFz
         PSXUtn+tkWqPWyeXhBBrLNGQ5kGeNbIHpROOY9KK4UALLf+RdCYRE4gV3GM37Xq4yTQR
         6bnK2je9OCl/OdafWg0yXh7OBK9VILmQyxuXzfgUUyfP/66e6xn7XV7SnsrYLIJ94aG6
         1TwgzNWlQPlnPOvcvBbKt/+lkJwMF3zR6FY4Aibii0VarjG2b1fzs7S1egsmyGBVf2rq
         UAmw==
X-Forwarded-Encrypted: i=1; AL+hErEIJl8KxqqyzLsyEa7wrY6X3TVxiCTsoLMpDuO32glzx85TKlPXnhnU0WYJPn/WIO600FfXZA8Amcbi@vger.kernel.org
X-Gm-Message-State: AB4q+uF4vkDcQfa69psa2bjxILPisYv6JsIETbt5mwtiR/HamYI68oxG
	FIYr1HSEb+6zfyHvB367MIprBlpKKD5jIN50CDhSRzO4ys7BIKFWiRvQi9kwW+Byp1nrYX37nwW
	ajRgP99t/JpJT/fgW3+Y2i6apBMVG4sS8/P2MNN18loulo/V+8WpR7cd0mhvxmbWJoyk4qL8OJ7
	AnYdmgdKjK9bFNVcKLeCudwU1mAmUZb7c/kO2GimyGl1ZlB1t4kx3jgXbJWHNSCOgS7WcvTD2m3
	CywCZin9WMkrvyK1gs31Q==
X-Gm-Gg: AZFdTZeorcZ2Oam/jHG0ixWDFjU+wZhYkee4Q2tbSoFmc9Ff6xQfdudSoVal4WbTLJ0
	r/risSEYivw/raC1LPJE+kloT5edaVH20CJ79aAutxcx5esUmQ7A/zpMqQhxJeLXhRPyTJrWN/y
	XRmesAR0gMQJAoTJ3D+TxzR2AZ1F1icLfLLpHTVcJUmzfcMOq7R5VHcfRp+9wFyrpl+hHMViBq8
	r5oQsOFx2J/Mb/hhfj1U0mU1HU6q+d4OmexL1oAzW1Y7Anq8Z8fHmpr+Im0oagzzSsNpXFoCwUg
	Hi5fMKwzgR+mxgPRZ9CwnDYRemrg5ffQDEEP6/95lkQroQUhlhrWe3atZnhb7VzKwuywrfZu/Dc
	xVYrTZCbfvHugZX9XfVN6VJbgXFnr7RGY2eW+xTxr6a3rMKNIKnsTZEYBFgWoqB0XZ/u5fm34Rs
	cSQ8divpDhMB3v9hTN4pMmi1phIvX9aW6+lpnW0qUX
X-Received: by 2002:a17:90b:4c86:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b5e067ebeemr2260478a91.27.1796407280849;
        Fri, 04 Dec 2026 10:01:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddc55a3bsm1902896a91.8.2026.12.04.10.01.20
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:01:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a75bc3ba8so181849385a.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 10:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796407279; x=1797012079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwOQuGvuSuvZ3xQX56k+3chmtQM4PHJqiS2AhbQejVA=;
        b=HshibgUU1O/g1GX3eibQXqv41tuDFXnKVa4nPK7mAN2YQQYmNAtBpM7QNi7dt8KCCq
         v4y7llh+EmAk0LD40Ty9HhbNw9dXmnbRXUwjsCrD6v3yzSZbzxHT3JAye9osUas9yHOD
         iuMlkKfwD/UG338c+2VZLO8e0v0hvRN4e3FEY=
X-Forwarded-Encrypted: i=1; AL+hErEHhySmQsc78k2i938jlttgYwaBesaIPHwv2jypU3OPJJWjYRNmD0/GuMlGuyGt8Y5OLnvoCq4kLPIF@vger.kernel.org
X-Received: by 2002:a05:620a:4010:b0:949:7bf4:3b47 with SMTP id af79cd13be357-94a82790e7cmr488854985a.27.1796407279163;
        Fri, 04 Dec 2026 10:01:19 -0800 (PST)
X-Received: by 2002:a05:620a:4010:b0:949:7bf4:3b47 with SMTP id af79cd13be357-94a82790e7cmr488845285a.27.1796407278477;
        Fri, 04 Dec 2026 10:01:18 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47cd33sm285976385a.11.2026.12.04.10.01.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:01:17 -0800 (PST)
Message-ID: <aadc4ebe-04e3-40d5-89c1-7ff9a948c036@broadcom.com>
Date: Fri, 4 Dec 2026 10:01:14 -0800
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
Subject: Re: [RFC PATCH 6/6] ARM: dts: broadcom: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>, linux-arm-kernel@lists.infradead.org,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>,
 Russell King <linux@armlinux.org.uk>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261204151052.393800-1-wafgo01@gmail.com>
 <20261204151052.393800-7-wafgo01@gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261204151052.393800-7-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/4/26 07:10, Wadim Mueller wrote:
> BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.
> 
> Working: serial, 4 CPUs, watchdog, reboot, NAND (read-only, stock
> layout) and the WAN port.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---

[snip]

> +/* WAN, internal GPHY */
> +&sysport0 {
> +	phy-handle = <&wan_phy>;
> +	phy-mode = "internal";
> +	local-mac-address = [7c 10 c9 e2 3a b0];

You will need to figure out a scheme to assign the proper MAC address. 
Can you use a NVMEM provider like what BCM5301X does?

> +	status = "okay";
> +};
> +
> +&nand_controller {
> +	brcm,wp-not-connected;
> +	status = "okay";
> +};
> +
> +&nandcs {
> +	brcm,nand-ecc-use-strap;
> +
> +	/* stock layout */
> +	partitions {
> +		compatible = "fixed-partitions";

At some point we will want a dynamically parsed partition list, does 
bcm63xx_part not work here?

-- 
Florian
