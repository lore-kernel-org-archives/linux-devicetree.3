Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203172;
	b=wDGIrx58x6umulATSBvzNrlLpGPdS9tuO9X0zIikrETiJhyWLxgpoOjSIc0hzlulMGBT
	 GxR7B8JMUcmcSDx07Iis+g/Xs8wPI0iSusuTA/iNQlqmKvUhpXba7c6ULHHHxjIliiQ5W
	 zvtkmDKO7nwDx0cMQdzxUP5u/9jsbwKXOQVgkxqUEH56qMJUa1k8oXMbO4SN3C5vGfM1c
	 yRwG4PNlpqWZ5/VOy5QsxHxYXctc+zixtA50FaTPWw9Pblz8FWvY1813Ku8aPtNg5wRmf
	 x2mD/y7zVkvLOxMGyBA1ZAa9I2zVa8W268VWctNJ6jngVUhKQsqv76K+NKtywIx1LbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2WfkqifdLm1DORBeEQZJeTsav7u8aZ9ngJbAjTovy0U=;
	b=IzDxIMe8w1337VChWydu8KvMvdnYuWFtXRO64gC9tEaJt9NflXC6Shxlr+U2xso4DDoh
	 rZW/mJ96g1nVjhbRcr0WegHqQQjDqOafVGeBCBWzuZFHA5TsCHD3ANUrjxY7llEK7iB3E
	 yfe99cLdzZVO9TaLmFoZZ5kQ9Fu1cNuFZDQIohUmt+9/D3LnEUCPSBjZQ5bMUwVIHy2rU
	 jG+mOFmhwHLjJWr4g5Pglgn//z63AfoYUeEp6HeOTPCkE286FD52D2zao0gWLLsBMUHpJ
	 TJlSjs4D6snOCx+Fr2l98DkdzNqDSBrtUJfDhFom8nV9SqNh81ROdPjcoWdNGzebA1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+G4PVlb;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BEA606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BEA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+G4PVlb
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so18225775e9.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203170; x=1796807970; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2WfkqifdLm1DORBeEQZJeTsav7u8aZ9ngJbAjTovy0U=;
        b=J+G4PVlbTkIX9hyh2QsI8sEoOjjheceEE5QqNBmnveavlcgA2S2ocCkJI8EPpRs80l
         xXV3M0oQope2VcEXlRlyp9dE8ilFoUXX+75RlH86C5fA/NPshiKzLBOQ8NhzeGyFwN8o
         GWFJEcxYxVOAFtKooaqWrLZtCjrm/1MsSz8TtuOr+1+JVYzFiW/JQBlM2x2MKHObQZVY
         MrSBM0p+ERsNtWY0I4Ovrm2qfJw4lpjwvQ6ysXZpoY/5Ao2SXLzvOBlPZ3kWvPdNhcKJ
         m8f6J9m+LLCh6AZV8uxZVQq1IDmDpsl2U3Y7kj3ZDr4Eot9j4crMJwJNpXWACiwqDXyj
         SJwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203170; x=1796807970;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WfkqifdLm1DORBeEQZJeTsav7u8aZ9ngJbAjTovy0U=;
        b=zcbgkHPEkJvVSCrZylglFe9FAW3njzKJkDMwludFP/FIpbHwqquJuJU/ssbrGe4duK
         Wx07EHKSZlsuap/Ka94ASsGJgN3vDu4ziIBwQj2a4jxUKG4MGyHa8qjuzwCiqreXmLtp
         jlt/DhiuPvrQWecbiCzytg9zf1ztkN7SCab6Ga820Qffht8p14AcwwMtjOyXdOp33Jn0
         5bD4my7kMx0/RQAbOSDHU8pHfBnTbRrCM/dqbW/JuTw1+0fOVgoPVfXE+bgeTK7xjljW
         s5bgHnV51fNWFOmf0+8WhSpb6eKwsljBzgBXjtG7XsZL+Nan9Xp+lrvciIvoKAcYnIx8
         aeDQ==
X-Forwarded-Encrypted: i=1; AL+hErGB1ho8BixtoCxix0mWBpiW9bumws/I638sWYSHEWNo8LEi54Sc8aOvlFFrSEM1KlPInsgvpXdLRHJc@vger.kernel.org
X-Gm-Message-State: APuU4Z/p4GbIbAMoQBb76dFR2VUIH5LWTmdx/zkj56ztGJ3kw2pjsQsC
	T90/T1UGEo0QQXpsjUEJVJUrMD9enF5qMZ/3HUu3EQV0AOLMR0rpBpIc
X-Gm-Gg: AZFdTZeEinnt0ylnOUA8CAMLP0hbvhAncI317V4d1KbPmbKqHSfawpoA/ihRrIK+JKl
	JS3BE5gNLLWcUdmVK7GxQV+gaP7UKT94gUCeD3DI6LFfhxHLqW0f2+Hw/erc6+lfaw9rXVukvPw
	uu/b4tW5HjaNIZMI857U5x9l7KseYwyaS4BYM2kjMVjNamrR6OY8g15ur+0luY+wDaQMnUxtd9o
	aIco03TOL+0hOIZ4UjyohkZbJk2AyE5zHgBf0q9T9e1zlS8FCzg/8nbx+TcKBuWw0glRa++L4aY
	VlOOC/ffULBlIimRTSzupYkBSW3yjTjxJSBhLBXChpsCY9uKBXklfY4r8KLrM38oPZm38YvOEgv
	yfPvX+EeSzH4jBTe/z8fPqnIN5jPbBcFatOHv4vY13Lb4181zDwWmmmD2WqgAqnHzqbFvSfXc+I
	5OYczmRsFTR6MT5fHeIWHyn8iuNDZEQbBiCxOOUdNEy9uWTgpSTIFlyU1k7OjmgWBejkbUnJ2G8
	yWHAXrLJWUe7IYuhi1/dr1sKfMLSrOQuiOuyP2uLa1EWS5q5yPAd7uvY2pmYIYkIVThHkERcbyO
	I6oa3nIYhxFCf5Ggi9JEewXIwJYBPzVjs4/Qxk7EUc7SpakB0bK0Qt3M3ya1HxwDNKqFJVQloYo
	eVvRC9aUdBnFZh8c=
X-Received: by 2002:a05:600c:16c9:b0:4bb:7ad9:311d with SMTP id 5b1f17b1804b1-4bb861692a1mr587923005e9.19.1796203170468;
        Wed, 02 Dec 2026 01:19:30 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm71168029f8f.34.2026.12.02.01.19.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:19:30 -0800 (PST)
Message-ID: <8680adbd-59ec-4c43-8336-971923ef1f4b@gmail.com>
Date: Wed, 2 Dec 2026 10:19:28 +0100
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
Subject: Re: [PATCH v3 08/22] ARM: dts: BCM5301X: phicomm-k3: specify switch
To: Rosen Penev <rosenp@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <20261121002603.25254-9-rosenp@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261121002603.25254-9-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> bcm-ns.dtsi specifies a default layout that is not correct for the
> K3, which has three LAN ports and a WAN port on switch ports 0-3.

bcm-ns.dtsi doesn't say anything about amount of LAN/WAN ports. I don't what part of bcm-ns.dtsi switch description is incorrect for K3.


 > Port 4> is unused, so disable it. Also allows setting the WAN MAC address
> properly.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>   .../boot/dts/broadcom/bcm47094-phicomm-k3.dts | 37 +++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts b/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
> index 5b9250976f13..018faf90fd4d 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
> @@ -52,6 +52,43 @@ &gmac2 {
>   	nvmem-cell-names = "mac-address";
>   };
>   
> +&srab {
> +	status = "okay";
> +
> +	ports {
> +		port@0 {
> +			label = "lan1";
> +		};
> +
> +		port@1 {
> +			label = "lan2";
> +		};
> +
> +		port@2 {
> +			label = "lan3";
> +		};
> +
> +		port@3 {
> +			label = "wan";
> +
> +			nvmem-cells = <&et0macaddr 1>;
> +			nvmem-cell-names = "mac-address";
> +		};
> +
> +		port@4 {
> +			status = "disabled";
> +		};
> +
> +		port@5 {
> +			status = "disabled";
> +		};
> +
> +		port@7 {
> +			status = "disabled";
> +		};
> +	};
> +};
> +
>   &nandcs {
>   	partitions {
>   		compatible = "fixed-partitions";

