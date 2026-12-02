Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203321;
	b=SNxFyrybRVTD3ZLzJUqEJNjmfDvU4BVBMV6SK7wO2P0OELdyn5k2SiX5hh2lXXEaSEUZ
	 9YYW87kZGBWaKuLfI2AM4lSGZ3E7+1xOw4mk+pMBjxJhrBgVnjn6J/nsO79JKr8NxJpX7
	 NtRE1KJwNAoQ14KLyomQ6f/IQDJTS/cvzLZYZQL+CyNZEFPVCWLzzo2Mdm7F5MCYYrHGW
	 LTsV5UUC6T15c0p3oKe4zUFTIViILILUoO2hYGG7ezzlWxPFKuc9ciM1f+p5abkRrsvJ3
	 hx78FQrgnFRHDy1lOwfIYJpKeHffz1y2EWzCjUhUqKj5zGkVp/dO7JOLq585NpviBZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=z+zkYtf69u3q8RTVbJ4LgW20NwluExEcchqrjbsePos=;
	b=dRMZcD07LJVZQGx9KY53ip/apLIpPMuDK6FPtSq+MfgNPOXJWPkzrL6PZ1WAkT+m6aJT
	 mpYcdfcx4xJXXO643qd7pikOWTLB1A0qFtATnUA7Z3+xUg94v5tiRUJ/IYdWIJsOx/v/h
	 F0jmezQbPSPUlqK5WQ4lifZOVY8WSfaYqRznQOKnEQQrKEyi5ZNRFfgh6zspxlcxOMwZP
	 Fqzfu9UebVC9rx66Pq5U+qJvBekYC8Gq79eBWguR1g9DnhbxDyF8jWrW6kOwtgiyM1eV7
	 erXrh7hngRpLTUbQ2xGzUaVtruc3E4dO/zLUNBbxjVr0URZ/UJxZJXk3EHEPKtclk5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVvTK13s;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0B8606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B0B8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVvTK13s
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5669026f8f.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203320; x=1796808120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+zkYtf69u3q8RTVbJ4LgW20NwluExEcchqrjbsePos=;
        b=SVvTK13stwJN4dLSE/7XuC0stisfnYWJAED3noZwcGgCLaveLGhpgCJWpHCIzsJhC3
         NwU5LkbisDzKWGOb4ffg92QsBQUJm8zuAcivDmbu/PMzB3zJSTX2q3SMhEeFw40l6Pba
         ylVE/qk1RKFuXQNzgh8qiuh671CmeCBndCE57L6vJoyajF+Imz6UBItvr8KLVLb6RuTj
         cROpQOpJha81ky/rpycvCEbBVdB2SENsimQE1Eych5SHmPZT9Vz6uMthEu9wKnGL0Ptg
         D5no7b5ERksriYHp4FP0zcH8JTSCk6G6iZr/TdtwTfusVnqSsiieqCy198Da7sdqiaU6
         fH4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203320; x=1796808120;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+zkYtf69u3q8RTVbJ4LgW20NwluExEcchqrjbsePos=;
        b=JnjwAAwWv1G8o34pQfXVfxhtPHxBNp9KFGJxEIC7tL/EpxBmBI9qLoM3pXTMeQXDca
         r/XQKAfdx9fZzwPLyJcIIKUDy6GtRTCQqEWWVhak2fqZ7WUGlQ41il618tBuIcJRN7a4
         +KZ4zrTuRt8sLfzyhh6n9CosOoj82f3RDdhXAPU5aw3HY9acpd/lDQEqVLtWT5get5D+
         F38R1De/4FFiwjR017tHDCkD58NTu6MNLOrdf4Eu1N/emdVQvNZnWD9Irwf1AaNbKqfN
         d/e772O5D1ZsnuldB6lsbfmWqefiDpxloyc/dsEH1NMWZnluyuuh5OgkRn49wbTKiLmN
         cr7A==
X-Forwarded-Encrypted: i=1; AL+hErFTNrnyQn4nYclj4JTGkrix18EzAJKdz0kGKo426dt1dci3UDZtNkfFKb2P4MnhzPTeNzxGx0uxyQe8@vger.kernel.org
X-Gm-Message-State: APuU4Z+K/h+IX+64SJEgpoRl10bLxRIBIYfDNxhfFE5jYO/zB4A1d4cO
	uWpPPVNfJl8VO35n0tf6Dfinge14US4QovZBW5C/LMgZg7i8KIBEgrxy
X-Gm-Gg: AZFdTZfDUIiar7TTmsFijZ6AGJI1K5genLQAPlgyYfQ31HrEj1H8EydM9B3tG2onF1U
	u+XeXVvCRutkE4tZ33lVFz+sbx9bDo4v9imbCNEtMmyCSPPn6CXSxDTkmr/qbfRtq3TjqBVWFxP
	/x1K+D5atKjaY1/nq/liKCJvZmrTGBuRg1W6cRqYswoNHf1dmA5fF7UBieEx+23AM8mheG2hhyo
	RKa9e4mOuDPBmcFWrQJfpFdwhv8JwuGSPmL910/t1FbQRsItazod/7Z91cy3G1MZBCqfFDGxxfu
	cP2j+AOXtmZE8353tAAzNk6OxLS4kmfzRafT2qvBSSmwY7xPCErye3TC2ylgIjL7pPsIyNKM9iL
	mZ9NPxn7h8+LDIPaLg3keSwUSjm47JIY52U+L+SGxWsdHvZ2maEqcxrkJCNHjZO+IdtTkSSeAUP
	47QeeFyzlTHR+AreUBlksX37rDaDS/wCAmR1kaso4olU86pYN4IJjAQbH7dlRQaj19qVbXL1qje
	dT6ZSyhFqKATdfrzt9wCZJe3OO5GYsRpbB0wcH4aGvh2vFjHWi2GDIYLXRcjqcqzuxg11EpGis5
	2gMsbaiQ/ZNlMSGndTqyJYyhIbu+HzS1VsIt9Tq4uU19A2YNtzPfDqQ+rzzCD43lvrtPm5HlnlV
	4P59Dk6yjcaEMVeuL
X-Received: by 2002:a05:6000:310f:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4cdce7d10c3mr468141f8f.9.1796203319585;
        Wed, 02 Dec 2026 01:21:59 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm64109381f8f.46.2026.12.02.01.21.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:21:59 -0800 (PST)
Message-ID: <93d0f8f0-7a0f-49d6-a956-b66d75c4167d@gmail.com>
Date: Wed, 2 Dec 2026 10:21:57 +0100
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
Subject: Re: [PATCH v3 15/22] ARM: dts: BCM5301X: WZR-900DHP: specify switch
To: Rosen Penev <rosenp@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <20261121002603.25254-16-rosenp@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261121002603.25254-16-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> Add labels to clarify which port is what.
> 
> Use port 5 (gmac0) as the CPU port. No MAC address is described for the
> board, so gmac2 would get the SPROM fallback et2macaddr, which these
> boards do not set, while gmac0 gets et0macaddr.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>   .../broadcom/bcm47081-buffalo-wzr-900dhp.dts  | 38 +++++++++++++++++++
>   1 file changed, 38 insertions(+)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
> index 7655e4ff2d1c..6cb27ea2dd94 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
> @@ -107,3 +107,41 @@ button-restart {
>   &usb3_phy {
>   	status = "okay";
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
> +		};
> +
> +		port@5 {
> +			label = "cpu";
> +		};

This is incorrect, please see commit 2cb156debfa4 ("ARM: dts: BCM5301X: drop pointless "cpu" labels from switch CPU ports").


> +
> +		port@7 {
> +			status = "disabled";
> +		};
> +
> +		port@8 {
> +			status = "disabled";
> +		};

Same issue as in my reply to PATCH 1/22.


> +	};
> +};

