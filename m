Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682972;
	b=rZ2gHJO/8wLKMQRbZPcP3lWIxQJgB2UOynEljRnnP2vsBr1lOEdNW7MBBfQ7yAMMyMvH
	 nq4q5SJjgMtcPs8FrG6jEZ7twvSPazZLzf0Bk/Mhw9FndAxLvuBDDk+6yy1jZylqG9BmU
	 qVe8Pkd/UObHZoQtGp+8ZvHguLXAKHs2NPxrMmcOh1CXEt2veefdDwjRjXDM6i5QHEZhx
	 6AfzUjADl8kNcfCPpS5+89opgbC8Q9zunXv+n96suz3Xs9Bl9I1JWSztMrc4b2oyr7ZO1
	 gTuDM6xwgWy5jEo9IWE0syZe7OqfqKGkixk0VSGtjdWaqp6Ibh052czlpwDgcD1HfUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682972;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=TZTRA4+XhBaMb0dUYgRB0kiubgBPCvwygMHoozIOz0o=;
	b=kChRVW8IcGe7uw4OwAIqrgLkWMuKg2nvD2MulH2IFW8wDoSqNX90B4FXNPkT3EYA/ZkB
	 v+Az4ghHXOgnbRDXKwKlxPYDIh3XuV+XVHhW+Iw/BOyJ50ECKU0TxCJ2c3+LC/V1vmSgr
	 EHKfUsK8ADbclnCOZqM0iqOh7Ur9pl+6kjpaysa07jqvh3XLt+GYZzONi05BqdkfslPIm
	 ek/BweIzEOjDxVlgJzuInQ3CJzng8DAaIRg7FRzTNDsPkT6FvlzBTAeDmhH39VLbMqn53
	 AOm1dYuujsKoakBhfuW+nRSxmvSNu1eqmSPmkljYiXJDQTgRNvUHAy5ml0NOfFR272w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TQSeackI;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8739B606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8739B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TQSeackI
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1634830a91.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:36:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682971; x=1797287771;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TZTRA4+XhBaMb0dUYgRB0kiubgBPCvwygMHoozIOz0o=;
        b=Q6R0dE6b1cU9ocHus2xMMxKYPzsAzzy9kfq/Drcs/xqP8nSeXFMVW3iDD3HtW8nNeN
         iBttjEt9abec3ptftUdsE52Aebka++Mc+INAy58al6o+jhx2XnPpCx54p/LeVXGjimRp
         6e8jl8hQGYbSSkC8NKGZJcnyYGdlr+nTrj8vT1LoDCJy7yPdYniHt2QHgTIpeF14WFFW
         zFXx3aJeoSdoRC+vyRPTtVwylEdZdTaHQWEzpjSQTgxunzW0q9+gWZHKyrU4PndDxG8i
         +F3R3nXdj2zS31KnxVCw9pdi/W9DMTWkxKtLF9gLht/IM9LH5hnLZ9WDKEbUSVmZbgjk
         teVQ==
X-Forwarded-Encrypted: i=1; AL+hErG8eUP+2vuM5Q26DKyFtI4X4Ky2fp1RqCAHgf5N6dEn+ENVDzkYBa5YcFA2vmUn4kJNwHduwxo8lIHq@vger.kernel.org
X-Gm-Message-State: AB4q+uF6ivfzejxSMfhidDploj8JhV9Rq8zNgFoG8JiwjCMHaqoXsVF9
	WEjf1N29gV9L6kTS6eNS/yETgyKCVaM21S7jb/UfO5TdmzsCdFgNNYGynGuzqzRuqUlUYbr/j0G
	is1VEeg9za6W5eTXj68iWlvQEsz6pMTIQNtq4ytrnERKOYJu9hen3HNKkzgxXPMLqLUMGoCgaRu
	bpww/cc/QCEMBqgORA00WEVvfJCJ618T6UsN6pJW46bD+3Rsib1g352a7x4qo+oY/LEKfUNSJXy
	AfO50wHhZ7gldUtceW/Ww==
X-Gm-Gg: AZFdTZd6gBbDebuQqLkvmSPBzkJp7CBUD2cDl/oG16Vrj/Ilte1MORBuYkB9DtWw2FF
	iWt8mpfhQpyK+MLUJb/zZg4Bc8Rq/1rVoCz0SfaYlPrdld7u9z0d9hOymq4gSHU50nF1PHM3d/f
	ERueHkXpSIz1/D9xVafXGiqaZY5ZBy0Ym+Fed8RUkFX3OKemC2s3ktiq4RMpUTRZs74cQRgRxXV
	d7/HCtEhRCduymHzCBNDsmrMwjQFuhup/w6EeN5aNkkA6gGS2yCDTCM7tWCCfbLIuhS94lr6O2A
	HhCZDe/Xa09Arqc6D7p3Zblz1KZ+yPc++gcNISOW85YHhlgWY1EvZjtWyL6HfTszCwOLPRkviT+
	FHrJTb0Om71llf9BlIErfyABmhbcEOHujEzZgWvSff0yWdpAyvNDF9fQLkGkPRC/dbBtEn170fV
	xkte8x1arlzxREYPIujtFK/6g74RnKxImHAN6Uvxe6
X-Received: by 2002:a17:90b:2784:b0:3ab:31e6:12fc with SMTP id 98e67ed59e1d1-3b5e04680demr11520547a91.0.1796682970848;
        Mon, 07 Dec 2026 14:36:10 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd0437bsm502901a91.2.2026.12.07.14.36.10
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:36:10 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so3534259a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796682969; x=1797287769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TZTRA4+XhBaMb0dUYgRB0kiubgBPCvwygMHoozIOz0o=;
        b=TQSeackIsX0azwF+rZhTqxTNzQJ5iCvyn6sR+N9OWd+Cnmv1B4vYNRVkNLcycZOwFh
         KSvwc330oU3Yw2tkexEtF/evOPcIyCel1oWo2SO6isBp/kqtuixLwXbzFz98Y3ZxpXYx
         BQnueFbxPTWdTNyD3wvZ+p3f+1F1ePpYkE+rc=
X-Forwarded-Encrypted: i=1; AL+hErE5bzlm9G0cbrV3+5SVvbApNZKtRS/i8rexpZwkvDQgg1vf3nu1kFaob/B3A4+jn7VvQOImHP/bS6iG@vger.kernel.org
X-Received: by 2002:a17:90b:4f8f:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b5e0537856mr10219235a91.7.1796682968931;
        Mon, 07 Dec 2026 14:36:08 -0800 (PST)
X-Received: by 2002:a17:90b:4f8f:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b5e0537856mr10219220a91.7.1796682968474;
        Mon, 07 Dec 2026 14:36:08 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca88sm1082471a91.3.2026.12.07.14.36.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:36:08 -0800 (PST)
Message-ID: <b92038c4-b688-4734-b26d-ddf20c0ef9f2@broadcom.com>
Date: Mon, 7 Dec 2026 14:36:06 -0800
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
Subject: Re: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for
 2.5G
To: Wadim Mueller <wafgo01@gmail.com>, netdev@vger.kernel.org,
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207221352.64396-1-wafgo01@gmail.com>
 <20261207221352.64396-5-wafgo01@gmail.com>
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
In-Reply-To: <20261207221352.64396-5-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/7/26 14:13, Wadim Mueller wrote:
> The IMP port of BCM53134 is a SerDes. Until now it worked only
> because CFE did set it up. After a switch reset it is in default
> mode and no traffic passes.
> 
> Do the same setup as the vendor driver: enable the IMP SerDes, put
> it in fiber mode and force 2.5G.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>   drivers/net/dsa/b53/b53_common.c | 29 +++++++++++++++++++++++++++++
>   drivers/net/dsa/b53/b53_regs.h   |  7 +++++++
>   2 files changed, 36 insertions(+)
> 
> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index 2a18a6393103..3b2ea282d00e 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1519,6 +1519,30 @@ static void b53_adjust_63xx_rgmii(struct dsa_switch *ds, int port,
>   		phy_modes(interface));
>   }
>   
> +static void b53_53134_serdes_write(struct b53_device *dev, u16 reg, u16 val)
> +{
> +	b53_write16(dev, B53_53134_SERDES_PAGE, B53_53134_SERDES_BLKADDR,
> +		    reg & 0xfff0);
> +	b53_write16(dev, B53_53134_SERDES_PAGE, 0x20 + (reg & 0xf) * 2, val);
> +}
> +
> +/* Force the IMP SerDes to 2.5G, sequence from the vendor driver */
> +static void b53_adjust_53134_serdes(struct b53_device *dev)
> +{
> +	b53_write8(dev, B53_53134_SGMII_CTRL_PAGE, B53_53134_SGMII_CTRL,
> +		   B53_53134_SGMII_IMP_EN);
> +
> +	b53_53134_serdes_write(dev, 0x8000, 0x0c2f);	/* stop PLL sequencer */
> +	b53_53134_serdes_write(dev, 0x8300, 0x010d);	/* fiber mode */
> +	b53_53134_serdes_write(dev, 0x8308, 0xc010);	/* force 2.5G */
> +	b53_53134_serdes_write(dev, 0x834a, 0x0001);	/* os2 mode */
> +	b53_write16(dev, B53_53134_SERDES_PAGE, B53_53134_SERDES_BLKADDR,
> +		    0x8000);
> +	b53_write16(dev, B53_53134_SERDES_PAGE, MII_BMCR * 2,
> +		    BMCR_FULLDPLX | BMCR_SPEED1000);
> +	b53_53134_serdes_write(dev, 0x8000, 0x2c2f);	/* start PLL sequencer */

I think you can use a few more checks here:

SGMII_STATUS (page 0xe6, offset 0x40) has PLL_LOCK, SPD_2P5G and 
LNK_STAT, but the patch never checks them.

> +}
> +
>   static void b53_adjust_531x5_rgmii(struct dsa_switch *ds, int port,
>   				   phy_interface_t interface)
>   {
> @@ -1678,6 +1702,11 @@ static void b53_phylink_mac_config(struct phylink_config *config,
>   		if (is531x5(dev) && phy_interface_mode_is_rgmii(interface))
>   			b53_adjust_531x5_rgmii(ds, port, interface);
>   
> +		if (dev->chip_id == BCM53134_DEVICE_ID &&
> +		    port == B53_CPU_PORT &&
> +		    interface == PHY_INTERFACE_MODE_2500BASEX)
> +			b53_adjust_53134_serdes(dev);
> +
>   		/* configure MII port if necessary */
>   		if (is5325(dev))
>   			b53_adjust_5325_mii(ds, port);
> diff --git a/drivers/net/dsa/b53/b53_regs.h b/drivers/net/dsa/b53/b53_regs.h
> index ee049927a63a..33ffc5903083 100644
> --- a/drivers/net/dsa/b53/b53_regs.h
> +++ b/drivers/net/dsa/b53/b53_regs.h
> @@ -60,6 +60,13 @@
>   /* CFP Configuration Registers Page */
>   #define B53_CFP_PAGE			0xa1
>   
> +/* BCM53134 IMP SerDes, MII registers at 2 * reg */
> +#define B53_53134_SERDES_PAGE		0x14

0x14 would be port 4's MII registers

> +#define  B53_53134_SERDES_BLKADDR	0x3e
> +#define B53_53134_SGMII_CTRL_PAGE	0xe6
> +#define  B53_53134_SGMII_CTRL		0x00
> +#define   B53_53134_SGMII_IMP_EN	BIT(0)

The datasheet calls this DETECT2P5_CTRL, a 32-bit register, bits 7:0 
DETECT2P5_CTRL_VALUE. There is no "SGMII IMP enable" bit. The patch does 
an 8-bit write of 1, so the macro names are misleading.
-- 
Florian
