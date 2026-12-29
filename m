Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565265;
	b=iX1OMUidB///rNJ8IFtBrH8IW2/wlhAdoT97t1wxmpBelMygFUQs1UeG6wgFaGhg9XoT
	 KqBrQu0s03Xk3HZ2sgy4vIChbgKeoK4CEoerbgSMWXLNpR6+l7nWCXeGeUxBS1cN0V2nV
	 DtYe631/6Lk4GrJ03SaSa7VGOTBS7BlaHlKoNvui80XlVlzeK4+YAs0w02ChAoqe7bXKu
	 2MCH2Roy15kAkpnux/piOqwhACJ3oqd0FW98v5iU8Kz0IEIddyuuMFPfcLs4BwvZGCAVr
	 Fxx/5bo8ahifEM7YDzgVSjYjlEwjvtYSQ/xF/SxksJX3O36zRljg+mRt1yZESYCpSEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565265;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
	b=jbVp0/EPhETIKKAYfh14+32aRAmt1WuIuOIJAiZayxRmMkwj08qFl4Z2GeMJEx1V8snw
	 hpiZSkNtCeO9nl5KU5qqybJby45PcH27nZuAb0EWEz9a10sC0SzyUfAMTs6NEc4a31OKT
	 OxaNdbejHJyfpNjRDM3+zLt/Yw2gtFEAv+XBa6miNneH4kAdw8fJ8SHjFlxSMGiV9r5gU
	 JZEB+Ge3USLB/dFLUWCpSv1MiT8i5icAXOVv0FV4UnwQjMNjQ3sYdRIocao8FzUTaVJcl
	 WeNUcSxVjYXVYRDmofefpTwBCVWJPIRFuOeqZ/HPwR6lwu7ZsdprsxPe8InPC3JA+aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hif1nXCx;
	arc=none smtp.remote-ip=209.85.222.99
Received: from mail-ua1-f99.google.com (mail-ua1-f99.google.com [209.85.222.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5554606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5554606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hif1nXCx
Received: by mail-ua1-f99.google.com with SMTP id a1e0cc1a2514c-9a3e43a8a63so567541241.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:27:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565264; x=1799170064;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
        b=Vb/DX1sQtrcDazehct/339hobIT1MOGMcy0X1YTWYR6zveOXXeiFMUvh9jy8pM9QZn
         fGvBrinxEnxZZfFpqf5ftjmIJf5K8oKwy7OrEHb0w609Dh+1PeCZ9+q0/LfdHToNfsdu
         meDXMkmnQRM7YTZXwNdflSnUMzbPM2hobtZZUFeIzy1m73fewoIMgKqYYSrng/5cNjtH
         kbIlvrHhOyJJ7kbIbcawz1sGIkGhWdWjYKziIMIf/yykAYXvgWlweCB7SNUcKckukU1E
         ntqXbpQ8EvymOctwnLVYkEym0piOu6AuXIW0v6KZVs7+pxYmuphYZBN8vuOalTG8VL7H
         HNOA==
X-Forwarded-Encrypted: i=1; AL+hErEInNaREdLTkZ9asHe3SV0etmGYS4r5XsUmtaaMen9MaoAdA0+WmsKJXyBiu0jr2ikBqaJGAfCWgjW+@vger.kernel.org
X-Gm-Message-State: AB4q+uFZoQwDrUs9ns2drCQ5WJfZFDmwQWBv2TuOLBRbLNSMvl1w8xs2
	MYxhAQdHMraDfU8e48yvFbkiW8kuQ7eXjkOCqAkDUtmPyQdaE9uf5/aCEFtbZnErUCnNZq6EwDU
	zV691gNU+BDB55r1am2PxGhMIXh1+bp+FuHCx2al7qqRe3DjQCGw/3S95ta8+FHH8NnRBY4DIPv
	29q1uQ4Ivmf46ZzfZPh46KT2HcC0pz5uJQ98roglRIMmFMOIRgi561SA+yTh4CVF1E1BTNd3t8k
	jRdRGWmqA+Z+Stfp1XeTA==
X-Gm-Gg: AZFdTZdGmGXHIOURxAeUC0yikpUrVj8TMRLN9/uKpL7+gXrh4wLV6a84M0175Lm1ycl
	vtx/96TONUvCxhdV5CMs1SgrcBhPu+mhsULnZQHG4MvxOQ2iZsv0rZYk0onzl5rSf0R+seRomhq
	qKU2eRRG/bWlanjfHERQ32f+wCjhXKHWjD2Onsztwy0Qf8lqClXyLmKbUiIz5XQDFscsUTAGFDR
	z4q9tQcXvgOt76XfrWWKZlms+SvSJRpPIjGB6ZLbrvXCzg5KcTJ6J56Gegceqx9pbg3hJPPkAQR
	5Cbrk/DeAR0K0VAyWeBRDMFKRFUusOiCrNuuCL96QLvrvb/On8aNfIBK7k/eZG8DlKkDaHOY1wN
	QMbb7UjgdTvx/dCHL3BUQl/M0bgxgYIMGsK9+xf1MaEsMs7Z585lcik4EqFczXbFowIzZFl+JRE
	OqUhCP2Kv2rmL205bUYLKWYiWaAB7RCIMLXErE1aDSq6ZQJOYLeY1RDA==
X-Received: by 2002:a05:6102:f89:b0:7db:2005:4c14 with SMTP id ada2fe7eead31-7ddc00a2d19mr6471227137.33.1798565263525;
        Tue, 29 Dec 2026 09:27:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a35909bab0sm1717052241.0.2026.12.29.09.27.43
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso9174102eec.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565262; x=1799170062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
        b=hif1nXCxIoXModHHc0kuc3IcxQvUV3c8UlRxTzuQ3CwlUlndQ1QgbrwNF/BWqWfdyw
         jgBapFofA2IvHgPcj+28Rz3m3XXpg/UpDPSRhkXKump0w024vhyy8Y3RRcwCH+lOAz1e
         zG5cYJKVBwmbaZBiDb0K29NTd7/Za3TzkIzjo=
X-Forwarded-Encrypted: i=1; AL+hErH42bnn63B54fzbeFeFR+966VlKw4y40OPeDQ9FvvU2jwCTPmhjj8vSgxBus+dvubt1NCkp907qJnyL@vger.kernel.org
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr33446871eec.28.1798565262222;
        Tue, 29 Dec 2026 09:27:42 -0800 (PST)
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr33446821eec.28.1798565261491;
        Tue, 29 Dec 2026 09:27:41 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79041007eec.15.2026.12.29.09.27.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:40 -0800 (PST)
Message-ID: <a5443e01-c444-4437-ab02-729f94488006@broadcom.com>
Date: Tue, 29 Dec 2026 09:27:38 -0800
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
Subject: Re: [PATCH 6/7] hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
To: Ho Jie Feng <hjf3108@gmail.com>, Lee Jones <lee@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-7-hjf3108@gmail.com>
Content-Language: en-US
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
In-Reply-To: <20261224073316.285601-7-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Move the bus and device numbers to match data and
> add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

