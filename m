Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149374;
	b=PEjTEpCwJN+AGS2jElZnGUSfmTnQo8AWf/lV3MTBMrZEws9XwTpJGU18cfz9CUCUQ9ea
	 oSWG6EGf+B84R3SIj9AHzwgSWdZZOQxtIIXTmD9wv4zWzzpwhl2/uzJXggqNUwDrZk/pt
	 9/Ctm+9Ma/Fli8U3BbFpWdkbzEF3q0C9AlGnXuLNqBiwMI/HjMyFiR1bUdTTLSayLsjxw
	 qxD3pNESWzufg6nKuN6e6ZDDOd/5zy1mz30wsk6CCpdWIRMNMViyhP8SnWEEXBHJ8MxRR
	 hDKM6/zXt5g6g61mugqjmRABd5/+dpK7tC4orSI85BX5miONP6U4mpMKtWKkEzoT4lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QZ9LfOYL7RQfYo22sQWOeV8wzzIpThUXutI1ADaDVLc=;
	b=Dp2xfGgCUE9XwuPsxT4b1uDAqw2zhFY9kDghBTks2rX1jCJInbO8DhUCt7sNTC/aLi2R
	 9IpdEyrUdtZ4H1Z1NziPwsCM3LAzZeOtTL6oUTsLKHwC8s5clWGGw/zEECSJTIqTm858k
	 O2ngU44tc9OaxofD7lBODEyQ0OY+/5i5q2ce/c0cvbHyk5Xrr6y5t+QWrHBFHVbxcvSR9
	 YB1CJ2BT4+2ljKvLYw9ryXsB0cSnwBMFGP6EhXntvuu4kEMBgFaF1EDKfOgwkez9sBFoo
	 eB8NzB2lY58zHU7Z8s0CmA74gYmHo9/JBX75EM42sPX61dsEk7fzgVDxMemChnmI3Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KFGd3bz4;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125F7606A682
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 18:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 125F7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KFGd3bz4
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-53dbe9b8d6eso8523497b6e.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 10:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796149373; x=1796754173; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QZ9LfOYL7RQfYo22sQWOeV8wzzIpThUXutI1ADaDVLc=;
        b=KFGd3bz4JrbC8fBkhe2lfPNabO6g9JuiNW93rgXZdL8bfT79o4xmgSCKONt3kK+onh
         7DpiDIepp9524o0iCyoP7EygNUXsCdzmBvb1UpS/tOwJVXp5l6Q6zqojxFkDy9otOFa8
         icvGdhlrHg4G9XDki9Q9MeGXVbpYEVce47P6WPXRe/AlRXwWrwSxXwoQhI5U3fpDdFnC
         k/3fzmYO+wRTl2waM2fBBpcJD8SOP2FCW8PvpetUxcPbfw5ovfvrG6dY7QuP1qtq0nGb
         Kq+pqNCAFSB+5SObTngTjvWo4GbGqU3TJ8NRAlofYIoVArMnoCBtSxrUQR8VayJ4BBqu
         y84w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149373; x=1796754173;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QZ9LfOYL7RQfYo22sQWOeV8wzzIpThUXutI1ADaDVLc=;
        b=ZCrnEkk7YG5iXViuu582opbEfJJ7kwWhoI034HldNaqkJbeFVWaMPHSePwFMxQyhBr
         tAJmL2KPPjY+aGmT3JU7cn6HoKShHk85K/MbCLoqWzE1E3w4Z0j8fpKkzxbbFUJ53yVC
         BdKPAoLwYMVdWqWYSblroFKoLo6tnBtuUKxFtFmtIUwAi3La6HKyWWiSzh62ivag9zi4
         +6KS/TMWry3zIzOJmaUC1oOT9EKBaeM6m7RR3U0VKuJ4qlhrsMcvt/f08/zCBvEIED+j
         VwW/HzVFXMihF1YXTV6J45OYKZDY3A9lwqYzDS1GHvNO1rZmn0qepnfGAySzqyG5eBgV
         Sgyg==
X-Forwarded-Encrypted: i=1; AL+hErH9J6Hr/C/9zpJhw+S3Qe1G8+qKxEdGdcAUZtU3xsHJqAX6ZsdW94poGQC7sZhSxFGdygUvu3x6eq1X@vger.kernel.org
X-Gm-Message-State: APuU4Z/6ZoRMpzSOL9ss074ZZH5edPJgVgElEM/1xBzl8TQ/aSOPIhbe
	vrRDAUNVojEAkDS0CVjJvX9HQiEC/et3JnHB7b+F+kq0DTrCSEohGBO7rGjJ+m2fjK0=
X-Gm-Gg: AZFdTZcCJcJr53ZFcSFvEoDtxNawjhicWjdV/jrKSFmae7KE3Grl4oiQQYrpAHrDgz4
	d6YX1QGyD+rOnUI9/5QjsgT7Vuutm7P8YqKYnXqkMaF4xsB3KESZJ3vJIKKCuPPSgF5JLjFsUC9
	iPyySgZ6EExeHojX9z+lBV/kZ8IpNRnhQwVfoQIc/708SWjAd4FhU+Aq9zAovG1n3T2pC+z44A3
	V20u9fd4nIXX8ORdZRTMwKuJmPQbMyMVeprZBKdBTtWpF6YZALxqxDH5sLRQTAkbjKbSYR3bYH+
	ESX21vfpCghBgQ7H4UhPwsHJpMMHatyqEKsE27qWV9B15Ds78ZJWNznP07ux3YPU819FCIT4htU
	OwT69qkz1x2HhS8PUMU8N1t67OdMulD3v1ZLh1wm5UnnNfDNj8Q9xEctwEH2RII1zjA/7taciSm
	mgVEVyqzNxNzn5e7N7Ze6x//GnrDVa1+X3arO7Mectq2TId0BWKnPvm3ckgFehlx36G24qRxdZz
	lMKXlKTbRGPixotWXxs5BKAqV0x+ZbJuIHDQ5xMUdyt8RUX9Jif5Au+WjR6hm+uJtXxP5MAEhbF
	z24EpnLtliyMUlPYfWuvfSpvDjcCxIg=
X-Received: by 2002:a05:6808:4f68:b0:4d6:9133:cff6 with SMTP id 5614622812f47-57a0bb5403dmr31597741b6e.29.1796149373147;
        Tue, 01 Dec 2026 10:22:53 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35655a5bsm28434673b6e.13.2026.12.01.10.22.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:22:52 -0800 (PST)
Message-ID: <93ecbd72-7cde-4399-ada3-e13b1455a6c3@riscstar.com>
Date: Tue, 1 Dec 2026 12:22:52 -0600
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
Subject: Re: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
 <sashiko-outbox-243665@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-243665@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 10:16 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] reset: tc9564: missing select AUXILIARY_BUS in Kconfig causes
>    link failure

Yes, I will fix this in v5 (which I will send in the next day
or so unless I get substantial feedback before then).

> --
> 
> commit ddbbc3eed2e024c35658a17b6bfba3123a686580
> Author: Alex Elder <elder@kernel.org>
> 
> reset: toshiba: introduce a TC9564 reset driver
> 
> This commit introduces an auxiliary device driver for the Toshiba TC9564
> reset controller and adds its Kconfig and Makefile entries.
> 
>> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
>> index 673bca1e594e0..fe46877ea1cda 100644
>> --- a/drivers/reset/Kconfig
>> +++ b/drivers/reset/Kconfig
>> @@ -369,6 +369,13 @@ config RESET_SUNXI
>>   	help
>>   	  This enables the reset driver for Allwinner SoCs.
>>   
>> +config RESET_TC9564
>> +	tristate "Toshiba TC9564 reset controller driver"
>> +	help
>> +	  This enables support for the reset controller embedded in the
>> +	  Toshiba TC9564 SoC.  The device is created by the TC9564 clock
>> +	  controller driver as an auxiliary device.
>> +
> 
> [Severity: Medium]
> Should RESET_TC9564 select AUXILIARY_BUS?
> 
> reset-tc9564.c uses module_auxiliary_driver(), so enabling RESET_TC9564
> without another symbol selecting AUXILIARY_BUS fails to link with
> undefined references to __auxiliary_driver_register() and
> auxiliary_driver_unregister().

Yes, RESET_TC9564 needs to select AUXILIARY_BUS for exactly
the reason stated.  My cross-compile builds using "defconfig"
did not catch this, because AUXILIARY_BUS is already enabled
for arm64, arm, riscv, loongarch, and mips.

					-Alex
