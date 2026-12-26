Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271562;
	b=xL8LEqW0eNtXEBPesmst0QJyXg5T823MJ1E1I+jqYHiiD4SQPJf6kZK/6drEp/dHoOOE
	 ytDCs8nqut45pZrXEJBbIllN4BacgK2Mfv0lDCZdNSsCzD6GOqe7Urdx0BGhCWCjk+aKy
	 4ivJ6zaxjp9A7HdFo5nW+9wZCGvtgCrjoTzE8zTgA55lL+YLLNLrMWAS67ncd4NDDeKQ9
	 yAWB/wSn6KN+CedJEwVz0Uv7SgA90MnE1O1T1MVETs0bRm/bOwWXvaxvKARlW1CeNWPLH
	 lLlUTkbJNm0LAlve3ecewdCLkgeRkzc81C4dJAjnMHI8ZbWPjvs9MIRQdyFT1iWf2JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TI0mXcGtSKoXVlxyFqoH0YNvQjpdY9gO5S07RmihjMk=;
	b=kypxUjRxuVpnpUu4jb5AdLD7PlVasAXWIHz382mrw9C7tfJp6/67A+3OZEhm7lxOwkrq
	 IAWqepq/zSgrV5ERiOvdVfbVMJ+LkFEIGH+MhAOfCM42egsC8W6kjvbyA+eZVpX1H4pw3
	 vKS/lVTcZYzu2Iq7vzuQw8bAubG0HoPKGNKZDBEOGcL/A1IStEuWYpVoCnkjB5/a75VAh
	 n/TDBpJ9XBy7zUrwwG4H3Mq7BVZmVs0jVXljG9cGKR4PW5J2AXIhFApwBPVWzn+o8oP+o
	 z9wX39rWDstrBVN1l6LmDnhBKyrCRwRjkosja6KnHwGZrZkx74SPuV7Pp8Tvid1G9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p11+vAa5;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54405606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 07:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54405606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p11+vAa5
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so3333189a12.3
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 23:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271561; x=1798876361; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TI0mXcGtSKoXVlxyFqoH0YNvQjpdY9gO5S07RmihjMk=;
        b=p11+vAa5QuH+5A+5ShNeXH/fxUcfVNwHmw97iC83B5E0MuQIvMe04Do9ebBfnjS4//
         K2KWm5iT3WN3Tuh5MwlJFd+GOyZRzb1/OOzyAhoYK4xyTrGXOJV7H9reYPFABbh9MUuV
         6KDeD6eF9nFCoXA1CkKfU0XRgC5dInsf7pjVT0DtynHrYQNhLDn4im10VdfLTTM5J+SB
         LzufhsQACZDgybN57ACVTQcX0PZr27LCmCIc2k6TpV/cWgGb3sbMR9twcJNBMASkrYp4
         Lw90teishMjTj6NS0vJT3VEuprBE7pAAPc67lHubYpcx4ZMpRuOJQQ0Sqt+1t/Ildg+T
         ZOBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271561; x=1798876361;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TI0mXcGtSKoXVlxyFqoH0YNvQjpdY9gO5S07RmihjMk=;
        b=zjvItrKsRsBzNJ8tIBLJ/JB8o74y8xFFGIDBE0wruwYAjB0xfrri/TurbNLWTdKED6
         zWfxE5QjUaPWwWN9fkcKhH5yfjD3VDmlC/EFzlTyHPDxctREf7WlXJapqVEcq73MLZ8Q
         D5ripsYPaYVV9AIyEfyXWTv26JAVRizDDvNf1Aana8zBfOlcNf8mHGaMW/5X9MOPvpJe
         3z1iq5sEgo5oDEYn2Xv5J6kcMs7tgqr+9zOwXtVcW0kFJeuVL8w0B0/pZ5NDCAokaKQ1
         BuMMc+nESWqKOJBKzcYUArOPLUAAQtOD5JFpIpiSFnppBApnBunGQaZ74jQIoMUK1cBr
         9Ibg==
X-Gm-Message-State: AB4q+uFYJOJ3+5hscl224EmdtV9VJknmyY8q3hA8RFY1cON6TVMCTWQz
	eG/rtfgVJgPw9eInbahPqdR1ht54VAfQz8FFKlC4cqucs/x0lG6PTvJY
X-Gm-Gg: AZFdTZcE5lPfi+TLRGc37h5bgan94mpxPn1g99hVxk65gcVh92yTIcQAB1PDEuuWnrY
	57LIQsj1uA8ywSCCy8xU4xCOU5Pt6MAAp82fsMfO95E38vwb0y/BeoYulL1Yoe/ho/TL3WOUxMB
	OmqDriFMsha1lJdFbYYDcVkEX286CEvbf1e/RwfkdwUwuES3iwrt7F3g1CGtxuhE/C9SR6cmZyD
	M3eeuWxpaFry3p+1gwLmG4SkdQe9bteA8IHmx8nrd0AN3tOEj1ifBYPKYfHj6Q+QShisQ5vbotf
	FW3VCHnQ5TDr7P0dRxhXAWAIxmVmcnVkBT0HQy+9Xi+5IMyv/izLkjOd2+a4gPPGDhqQL8145Ku
	I+jeaFtblk7PsZv3CbfA2YAjEGK8JNZiivKzZVyXqVtftu/hkv3I7QZshebyOnDvPlXZW7nqmr2
	V/wcL9AhqSxxPl0B2q6uP5v/F4peAm/p9SGZ1GM3UeZTYK6yQjDwdLMpGWQcFkYhOcWs7KQGsZ2
	6LiY/gY5Kn6sRKnOqgFLqO/u3KGj43cx+ElqzarbL8eByffoHTsDDuEGNQYzC+COy4UUehLHsrV
	IwEVOPT3jy6DI+FwYCfsuyxStn1kElBJ1Lknz8sQP028q8L4IQ==
X-Received: by 2002:a17:90b:3c49:b0:3bb:f5c6:24e1 with SMTP id 98e67ed59e1d1-3bbf5c6251fmr7504317a91.8.1798271561542;
        Fri, 25 Dec 2026 23:52:41 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7cd43009bsm25498495ad.9.2026.12.25.23.52.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:52:41 -0800 (PST)
Date: Sat, 26 Dec 2026 15:52:09 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Joshua Milas <josh.milas@gmail.com>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	sophgo@lists.linux.dev
Subject: Re: [PATCH 1/2] riscv: dts: sophgo: sg2000-milkv-duo-s: Fix pin
 power-source voltages
Message-ID: <ay9xeauoTp0BEVG1@inochi.infowork>
References: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
 <20261226-b4-sg2000-duos-uart4-v1-1-a3468112b067@mailbox.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226-b4-sg2000-duos-uart4-v1-1-a3468112b067@mailbox.org>

On Sat, Dec 26, 2026 at 01:49:40AM +0800, Shuwei Wu wrote:
> Fix the power-source values to match the Milk-V Duo S v1.1 schematic,
> where VDDIO_EMMC and VDDIO_VIVO are 3.3 V and VDDIO_RTC is 1.8 V.
> This avoids a voltage mismatch when probing mmc1.
> 
> Fixes: 66153532fb18 ("riscv64: dts: sophgo: add initial Milk-V Duo S board support")
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
> index 78a257839f6f..99169198b859 100644
> --- a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
> +++ b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
> @@ -40,21 +40,21 @@ emmc-rstn-pins {
>  			pinmux = <PINMUX(PIN_EMMC_RSTN, 0)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  
>  		emmc-clk-pins {
>  			pinmux = <PINMUX(PIN_EMMC_CLK, 0)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  
>  		emmc-cmd-pins {
>  			pinmux = <PINMUX(PIN_EMMC_CMD, 0)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  
>  		emmc-data-pins {
> @@ -64,7 +64,7 @@ emmc-data-pins {
>  				 <PINMUX(PIN_EMMC_DAT3, 0)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  	};
>  
> @@ -74,7 +74,7 @@ i2c4-pins {
>  				 <PINMUX(PIN_VIVO_D0, 7)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <4000>;
> -			power-source = <1800>;
> +			power-source = <3300>;
>  		};
>  	};
>  
> @@ -152,7 +152,7 @@ uart4-data-pins {
>  			pinmux = <PINMUX(PIN_UART2_TX, 5)>,
>  				 <PINMUX(PIN_UART2_RX, 5)>;
>  			drive-strength-microamp = <10800>;
> -			power-source = <3300>;
> +			power-source = <1800>;
>  		};
>  
>  		uart4-control-pins {
> @@ -160,7 +160,7 @@ uart4-control-pins {
>  				 <PINMUX(PIN_UART2_RTS, 5)>;
>  			bias-pull-up;
>  			drive-strength-microamp = <10800>;
> -			power-source = <3300>;
> +			power-source = <1800>;
>  		};
>  	};
>  };
> 
> -- 
> 2.55.0
> 

I think you need an extra check, IIRC 3.3V and 1.8V pin have different
drive strength. This means changing the power-souce may not be enough,
as the same strength value may lead to different hardware strength.
Please do a double check. Thanks.

Regards,
Inochi
