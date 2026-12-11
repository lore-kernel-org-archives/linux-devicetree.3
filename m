Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980060;
	b=WMdzicInqUF+htjrvQxG1KRcyZp6VBXIO/rqmfkzp807FRVPLdFmGV05qa3MxnONC0Ae
	 6qPG4RKGx6flVmfqBPsP0MRcD75j1+RbJIOOV5w/IRGODPGjSkw7FZf8qAsRXblVjZ4yX
	 dyvITuksK/y/INEc/fQNJ1Af+dR4Fy3XFBW5aJQRYOz00Ehm9dJ+yC7fkrmfyvP43lobK
	 5R/r7kXe/1eFYG0WXY6lJZyxbbpdTn1jxpvu1mgKvT9rbSfWDHFfvaVIrzDJDr0oHauQE
	 SCG5xCwNL02AE4O8ViCC/dofLXl5+lU8B5mBbQanbTror6gqLaqYSPL2jSEb5GzynRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
	b=mlVB8bupwTRnq6Wh5KhgURYEtEWAPb3LpzrrgyMw7IgAS4K/I0YzYO5WpiwNWIJCDB7P
	 mpEWvYuu3thx48Q26KPKzhv3E0gn13aqB+PTZu/LZnX1oOpSPOptEKbB8AAuKhi4n8euy
	 509W45x07Rz5ksAbgo5rs86bUDxE7t6NZNxCkSvnFIj5dEWGl/awNl9G938V/lKkfuXN8
	 DP86pedxkH80De8LDSeDZ2gbkQTIa8ji0aQny5YHfSlSVGyLbHUawxaQb1FBZziMI8nTd
	 F3I715jZ1YjjeQpuCZh/TnSeOKGSm4gPoiwWR7f/ViMCrukzy8F1C0Verv1MblTkGZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlFvIqFg;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0ED6606A32F
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0ED6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlFvIqFg
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so581107a12.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980059; x=1797584859; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
        b=WlFvIqFgkbo8g9gflKmb0j3GLe56oE+PKtakZHSLx+DZZRzXlKSGoXsVhGgVO2P96q
         c07uTWtEgJ8V2P3UWvlZh0SWVrSlpNME/ajhTJrfbJlTT0E0pSy9OAJEQVUyDDEmXPDD
         u4zX3yUjy+FKZI5qoWDUspSVcjfL7sQR3x6D8JVHNkXaXu2ucwGb42I45su91iYGorD/
         Y0roC3U1fa16IBOd0ce5als5WGPnh5jf13QFTrcwb6U2fGfE0ZK7yMsB/fnz5hnPvsCm
         F2j/tgjFDPJQeW1jrgx09JFi44LeNxxsiPUbkHONKi91GRDULBh6HitEBA445/oe2S95
         jVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980059; x=1797584859;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
        b=IJgtEA27CDdCTfJKMFgBh1S+UpUtc9Y1PV4HGOblI+gBu1USXoOHdrRwhZQozamsUD
         MX+tf4neZc0xsswGPU9014grUBaRjd3kzIV76+CoIEZ3R4LI7IAI1oJkbb4Nuanv8Xsw
         wBT1ooGObYo8AWXO/yFL2vXLyn9n/LTNzbq3cUPPidX2wQYmkcINR9L3txiPxZuw+KHP
         piiLFFHvZ3hykLgMXAyyrgp4ageriF5UG3g8u1ztS3v2plo3sbiFfNdFHu6Z00TaBCaF
         42Kc847j1ebAgAPbq4CJwxBJRzXE72IlVp0rURdHFLgTK5+CI9iujvBX6To67OgiFa8l
         85fQ==
X-Forwarded-Encrypted: i=1; AL+hErFjG8zzVFbQll4OQTe3HpFsueCpXkfVBpVkqVS99KcXLVQGfJslg+o+WJmjFYPSWXPqnTc9sxBdotZm@vger.kernel.org
X-Gm-Message-State: AB4q+uHQdGCN2SvSSdH78q7pBWmrPhkhu4jPW/hhwDshGt+4NWVf+SmL
	rk0f+tQ+zbr3baeZdpNtX5lzzcGhTt74WmRPugYrM2Fu0cgW6Wn4fK7Q
X-Gm-Gg: AZFdTZcEBVZkLYQ4tWJ2PUWq/xscyM3qJScBDYEb2h3Tu2lt4LT2SGYzdvAZw29dYPV
	dZdCQLNlIatqU0QLfMi/fdVJ5OB+BlBlqG5UxXMk0wa9RyRQ6OG/7LHy9NMs49BhTqI8RFT+Ru3
	wgtBquUHGPNwdtkrJ+BO7OfZy2RNkLbaFG+oOWhzu6q/qh4hNEJXGnyWc3i1sL8OQBHV9xKvOD3
	j5/Mbno9Jfab4gzHYtPjMiR3Ejt7arugO4MJQoL6UzJVbxd8AUKBnLVif//l2+mSi3vkE6PFlfK
	JpI4EPPKiqhq1ZUQKQ3ygd/V2+C1yRglP6G+wtX+jB21XP0Ll9RABt1iFSzRrLhP+4hujUrdeAp
	VMnpswivfL7kv5se3UUSOoqLppWvsUDybHu6Gg9jXrTYt8dc+EQ+zcRdMyQ4IueTc7iay2Mm2dA
	e8t+wg45cVK85/ocGDE2+TsTxbxcRE/yg2MGAkIdzaH38TOXFGZnUwl6RkMIEEr0y4z+pgY6Qa3
	o86ZZG4hG5arvMN7A4cfymohypVestvPl8B3hEy5LaCaazcBfHQr4Qqu/EEX4iPN0EpZ6AHISzc
	q2rTb0I23PL6Pe0CxjlKr4+UUMjCxZw2QmJg0teIGyxOgjMfihHT5Cj8owhjZvYYPxjl/oAbWy1
	aMZB8
X-Received: by 2002:a17:90b:2d07:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b8ba838391mr1741486a91.58.1796980058819;
        Fri, 11 Dec 2026 01:07:38 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm1595012a91.3.2026.12.11.01.07.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:07:38 -0800 (PST)
Message-ID: <998b5d01-bede-4f4c-8278-53515a75e2cc@gmail.com>
Date: Fri, 11 Dec 2026 17:07:33 +0800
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
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
To: Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>,
 Kees Cook <kees@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261210000342.1841100-3-shanchun1218@gmail.com>
 <ec583a98-9e60-43e7-bd30-fbc52d3527fc@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <ec583a98-9e60-43e7-bd30-fbc52d3527fc@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for the review.

On 12/10/2026 5:02 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +static int ma35d1_pdma_probe(struct platform_device *pdev)
>> +{
>> +	int i, ret;
>> +	struct clk *pdma_clk;
>> +	struct reset_control *rst;
>> +	struct device *dev = &pdev->dev;
>> +	struct device_node *node = dev->of_node;
>> +	struct ma35d1_chan *ch;
>> +	struct ma35d1_pdmadev *pdmadev;
>> +	void __iomem *reg_base;
> …
> 
> Would you dare to reduce the scopes for any of these local variables?
I will move "i" and "ch" into the channel init loop in the next version.
> 
> Regards,
> Markus

Regards,
Shan-Chun
