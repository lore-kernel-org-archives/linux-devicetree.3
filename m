Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202905;
	b=q/k7Kzn7eyxd4yVExBmSofNsf4gCJqdc3VhRRDTBu07NzxZARXzGzZ0NBgBuygtZFdx5
	 sBK0EYKG2/1TO5Ynbcmm3uUCcpksAopkLMTV4gnFKR5Wq4oTH8HHsTFywENsqd0MflHuP
	 ml3I8cBqKCnA6VykWEHNk6KVgT6KPtYw9Q2AzLr2NpBZwdh987ch94n7ya1F4btWrfY4Q
	 BpEf88m5LmgJYzW5EycKCaMG8ezgB2tbj1hVy8DpVV/h08oyn2MY+vBFU4ECB9tDcqZGz
	 d4a8Gx8aU7Nr60OKLUzO7detTCZHI1pdtedtZqHTPn1i3e0tV3inJApWdsz+Z6o6/tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vXq0Y9tbP81Y+ADHCgEH7u8i+/3rqocH02W/HeS6jTk=;
	b=yFcY975RLufGsfWVuYiAaxUac4C//BQLTL+aBIPrXkDOeE5j7uVf/xdHaUHvwy1tsTzg
	 pwLaIl8z98lPE6mwWGxVucz8rJgShCPow2FVEoZ68Ek5b0eRq248rvMKme1kuMRLQLBk+
	 elxMoevf2w9w1pbxyADlABwuM1uj2mCuy8uPWWUcAZH63YSdFeTMt4welYzR5hdQTRiax
	 PN8WnUWWDjeRiOeyBDu5vyfZAivU4/x3ZWpX2kPyl8XNWszZcq2iTlQ6TS+LQx4VCQnEF
	 9lEXDkw4W131pqj9oxHtVVmqCdf2yzIsx9AjNR3qw6ey0+qI7BSmwcNTgNYaCwRQD0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0hBB24xD;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24354606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24354606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0hBB24xD
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so107115105e9.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202903; x=1796807703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vXq0Y9tbP81Y+ADHCgEH7u8i+/3rqocH02W/HeS6jTk=;
        b=0hBB24xDtt1cZWC6A6Zhoo9776ooiHG12jiI6mC/fX3eJUT76df2EhGjh8Bz+wqcbT
         e3qaiW6JIFc+xjybpdcc4560R5xjaATpUeFCDVqS32ueP7MTNk/3VbM/yrmYGGuEzCcG
         Mpl41KNEZ08O7S7xKB498UeVb1JvHVmvV7eqxmMMoMH4goBGRm4gNhkbTyEJgAta9lLD
         P2YrRLqQ4SWmWyqR9zgxlkGRIJ60mIxptngasGaWcdvMlM2U3F1Qi1QYZsuJbYx34NEN
         FE9PzIz90ERH+vVBHCb7+jHkOfK3sbjVEnGbvuUp4twb/ifUnlq4Qsqz655cj3m2xRgO
         ASsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202903; x=1796807703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vXq0Y9tbP81Y+ADHCgEH7u8i+/3rqocH02W/HeS6jTk=;
        b=GVnlmuHQ0lQPAa0z+sddRTYUrD2aYHN/CCWrvM83/VQQAHq5ufQ4ZNv4ce8X+MdVsh
         qjFctPi8enRgZmdRhqJQjrUoUQ6HEE3SoLLkBLOH+NI/TIbTniDHqTUXmO2ddKf25TBK
         NW0WMf9aE69bvKGtDFQrq0KjiO3wYZVVJC8jU9zIKF8aSKnVLBoQklB43JYz0VP1lvmg
         d/hmkbVuJLXWNRzFyCD7Z4aM0K4IxFIZCZF48/ha+hhzZeQON9qMWwsx+Wv4IlN78NCi
         dlgEkSIJZY0AGwiGStlGN15GS7bBp2Yb4mRQvZ8hw0y95pKFU7bB6PdmDGU+9mRQT9dE
         b2lA==
X-Forwarded-Encrypted: i=1; AL+hErFIFJl5lPDfggy4hfkXr9/lzQX1Ti6xnHrhnLfpI9gCY+W3I0F6uLnBnWPnMrifZSpJwaxq/SkjsjqX@vger.kernel.org
X-Gm-Message-State: APuU4Z9PF6DgY49VIgkyhJIrgyTIFW1JQZ0iyxhfnm4TeeCpxT2usCyJ
	8J1dHjHdr4gZ5Yj045IizZJ3SuwM13X/UZUPko53rvQNuEZnUoD1cik9
X-Gm-Gg: AZFdTZeljpirkExIFT4/B7o7fsD3zb2bNrU+pCfQQQPe/AH61Sm4+yO+fFckNyJew1a
	kYgWBXApTC+CiXWy/BHmnNfQhNuEiGqgV49GT8Y0RniTe44UM4ixMRT82Ewo8eDaGzwqDriYbMN
	xH0xR6ZcvuaokMSopeKbaZnv3RPD9uqXzeR1CsDWV3nUdQ0pk0kdvARc5ikaxwlkIZKRaQ48qls
	QZn+YwdtlXq0X66WkifeUu051cT05o+OctFN4Ax5qiGZ+vmJ+ddKp3DjNqHMIQPF40sZ6A4Xn3K
	1rPdhGN2nO14d5kdbGwWm6m+vBt6NGqDrfZQWG1orKS+Xp+52yL4pJVPOdAJNFXpO9O/8DqjBRb
	azWJqEM0/eBQOc2mATIrJNO9upO1KRXw/73FBkq3XtGSPoMRjDGIdRuRGpED2SuHPC9RO7x/YHx
	upcLmwByGBfRubYV2OonJvtyrv3rhjCjIYTLcelq+mJaDqcZr0mDXw3+tiigmed9+kRg7d2fMmV
	CzcIHDxLxefIeDvfUo3Luj/Coi3IWgKbqIbHAYuNvT5M8I4ecqNoOExCuAJ7PvebAV9U3bagP8z
	MQHR2b3hCjXuXRDb4C0wXWp6T3ylLm2Q7mLP1doBGKhMFcp9tadQm1DEUFUABz7G5F5mFFdjiZd
	KEUB5BP6zQa3fbK0=
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr772153095e9.3.1796202903178;
        Wed, 02 Dec 2026 01:15:03 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm604287515e9.3.2026.12.02.01.15.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:15:02 -0800 (PST)
Message-ID: <35b78c18-a89b-4489-b69c-e1ffd8b96fdc@gmail.com>
Date: Wed, 2 Dec 2026 10:15:01 +0100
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
Subject: Re: [PATCH v3 01/22] ARM: dts: BCM5301X: AC56U: specify switch
To: Rosen Penev <rosenp@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <20261121002603.25254-2-rosenp@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261121002603.25254-2-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> Add labels to clarify which port is what.
> 
> Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoid
> having to handle this in userspace.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>   .../dts/broadcom/bcm4708-asus-rt-ac56u.dts    | 37 +++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> index 708599f8c4be..574fc4f76e75 100644
> --- a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> @@ -106,3 +106,40 @@ &gmac2 {
>   	nvmem-cells = <&et0macaddr 0>;
>   	nvmem-cell-names = "mac-address";
>   };
> +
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
> +			label = "lan4";
> +		};
> +
> +		port@4 {
> +			label = "wan";
> +
> +			nvmem-cells = <&et0macaddr 1>;
> +			nvmem-cell-names = "mac-address";
> +		};
> +
> +		port@5 {
> +			status = "disabled";
> +		};
> +
> +		port@7 {
> +			status = "disabled";
> +		};

I bet you did this to make Linux use port 8 (that's what we did for
other devices). It's incorrect though as port 5 and 7 are most likely
usable as well. You shouldn't disable those.


> +	};
> +};

