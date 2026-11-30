Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078967;
	b=NOHFyLv0kjIQIKYgKaRExvlPYy/3uhZxTWMSDXmX8HvrWuVurvoOFQVRnVsWG2rizM+G
	 FHIh0PKA+4KRKvctch5MJsiMA+nDChOoYzsZ4Gk7kGrjNCvs5838prVK/JaRlTm/2NOFM
	 5sWNNzLmGyLBY+YCv+bq3ne7uZBQYiuFdUOOkdjqB70zgXr8tU70t6i9NSgW+R2VhKN0K
	 SoGWZozRneZ4hnedDBa+IS66uH0dKN+JwTbQbSRXxh720zAPNlbnvf3yzk4CF1B3O5LEJ
	 +vqj33U18wE/kNyUaaDz6f3Y7pIBnwA8kFGXZ8UisP9c9AtJvPF0QZbaxxspdsL6Lrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1/MR5IFBb6YN7AmDTmxbnBQJzz5IVoj2psD3TEwXvG4=;
	b=hOQgEw1FSBx074ew8oTcQ5vTuEWxmUAIgx029OmrCwldHx8JLqOYn7378aTY8W6bK+yE
	 wYR4f79CK7YvrXqZDbD3J4lLoGDnJRe2fourh28BAjcQsj01gM4r4DJ0sY9rcxU5+Z79m
	 yBiS2mVjfkrqs7b2Kr0G/A1TLi2Fuk84BzQ3r/hHDVDEjmcGz7f1JE4xG/um4wvi/Bt1u
	 stqMrlDAETIoE4bg/DHvFqpFuezxBtP6SfGnYzGqSjz87hOPSmt52O6FVpMW0Vxi3jUWn
	 c2F7/uLgUrpKyNWp3BEHMKDotKbq/UUepx5nRgUFra/pSfcj0Sv2DcsptmaQFfOqdPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fazdOPgP;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10D8606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10D8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fazdOPgP
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so4773537a12.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796078966; x=1796683766; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1/MR5IFBb6YN7AmDTmxbnBQJzz5IVoj2psD3TEwXvG4=;
        b=fazdOPgPLRTRXYa1Q1RjO96G+yZCq75yC2u86A977/HAW87lkQrazYXiS0avJx77sJ
         EFrcoehbuJTvqZa92XSqKp2jZmuzv7dLv9Sy/AZj4uGIZ08buCiRkf3adohBA/fcW21j
         DnR1L2juHzemaik51nJZ/zVnp8mNOVYq6lpnn4f97DkXABQw4c4zwYPQLn0+cAai4dN/
         XiMgje8VIpsbr+g4tvYE1ld3B1iMK7rkXQ5IjDcRWpkMduRW05GtfhuE4YYXIczqB0mB
         8FPv2ANC2ziWEkIBIAz0B9kgTzws1ASVWhF3Eu4u2ck66nA5m9BSirmmsYcVncYKxAr/
         kyQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078966; x=1796683766;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/MR5IFBb6YN7AmDTmxbnBQJzz5IVoj2psD3TEwXvG4=;
        b=Zi4NonvXR8uKEUpachbLjniWPWSasih5HFn5b5xx/t8Rd7Mg/awP8OwNbM8XbnoCOb
         Bm6dpAmm174/H6EVzxcr8inOT0QEzJZqtHklKhG1t0VvKYtoxMjI2gZtPt2tHYICDpv7
         Arl7JTanx4mP4NJF7riFNjZp7Bh2y3OxNPZMmzJQQ1m6Z1CHh1YC3TB21cK+PjOkvVA3
         Ogshw19HH0sQT3grxawET4U4/lkF0SZimFu7v12z6JyfjPTMtEmRmyzfT9HIFFc7GTxR
         eSXqTNZBm4Yx7JujOqNSa1VtcfyCyJ9o2r7cXPjGoJvOSzb14ygTMiOTrGYKoxuErahd
         +xSQ==
X-Forwarded-Encrypted: i=1; AL+hErF+yIafqS0EOeAx5CHKV5TZDRcODAixNQDANo+KsLKtV8znpLNIV9kK2Nqsznfs+8p2GcUCzpmCKfdD@vger.kernel.org
X-Gm-Message-State: APuU4Z9XQyGIILgLIbwd00bw+pZbG6o5QZdH1NJY+HbBSOA0vNYtwjlf
	4ibIJVT7cEXc5mBv8SQH8zKuRGUHYpH9z5PoMLvyQSCExQl0ZwuukHo7
X-Gm-Gg: AZFdTZdiNPlO4KRgbVoA4Xdrke/C3JuPvCcif9CTGnQb+aXczmuDVhC/xcCLDDPjnv2
	XPWr0ykZlX/0iyzZi/eA5Vey7WzY3pM0DkwAp4ttb2/6NbDqQdSHrNbNlqUAN8e1cd/pa3CZi/Y
	Tr6Q7z9HavmCehGadCmZ2HtdfqdOtW7SM9dBtm1ZXj9XdhUvmA/W2mv5Yer9PWMKJ5xVPKcFVRb
	Y+AsFyY32akt5DuQococj4rcoHVzwyDtZZ3HKMzfH8/2C7N/o6Qfz53LCU84YmpGqvUxDy8mJ9J
	SXCpWk3PKckADTqjI0Kedc+9S+bCf7bY2pfvbyaskneZ5F5r2/lORqMyxnAvrfO/d98q+RfzpGV
	RNhz525f5cylzzYtm2uQI1XkZjvUkLqEAmdh4Afloz4gh6U+i4V8H5+2kSE6l3TgifmNTYCpAqj
	TmH4p1fKiSzpngwLIikQxoVXJsa1l2TJM4U8fUiFaRTgKW+FV85aMgHUIWoqSdiFk/vrYwaVeVr
	VFTKd5gGr/R424RQudXdRvNnaHqYZfUJwAeiKDrCYCsBjIhfCrGBF+NGvXkDezoc05G7I9KvP/7
	UkGcpZYFl/u3nbKsTLmXqaQZdw==
X-Received: by 2002:a17:90b:2651:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b55c8aa5f7mr5993576a91.63.1796078965940;
        Mon, 30 Nov 2026 14:49:25 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm57200007a91.16.2026.11.30.14.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:49:25 -0800 (PST)
Date: Tue, 1 Dec 2026 06:49:12 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Han Gao <gaohan@iscas.ac.cn>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, 
	devicetree@vger.kernel.org, sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset
 deassert delay
Message-ID: <aw39YRJIS0Z9AZQQ@inochi.infowork>
References: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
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
In-Reply-To: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>

On Tue, Dec 01, 2026 at 05:21:35AM +0800, Han Gao wrote:
> The YT8531 PHY on SRD3-10 is not always ready 10 ms after its reset is
> released. When phylib configures the RGMII delays at that point, MDIO
> reads can still return 0xffff and the RX delay stays at its reset
> value. After the interface is reopened, the link comes up at 1 Gbit/s
> but received traffic is broken.
> 
> Increase reset-deassert-us to 50 ms so that the PHY is ready before its
> registers are accessed.
> 
> Fixes: 2c7ef3dc129f ("riscv: dts: sophgo: sg2044: Add ethernet control device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
> Give the YT8531 PHY on SRD3-10 50 ms after reset deassertion so that
> phylib can reliably program its RGMII delays.
> ---
>  arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts b/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
> index 88ddc8e793f62b4119b2df92ba6357c8e6e75c46..f80e703356e4df13aa1e755f6fc4dcf3984bd832 100644
> --- a/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
> +++ b/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
> @@ -47,7 +47,7 @@ phy0: phy@0 {
>  			reg = <0>;
>  			reset-gpios = <&porta 28 GPIO_ACTIVE_LOW>;
>  			reset-assert-us = <10000>;
> -			reset-deassert-us = <10000>;
> +			reset-deassert-us = <50000>;
>  			rx-internal-delay-ps = <2050>;
>  		};
>  	};
> 
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261201-srd3-10-phy-reset-5abcc7829d95
> 
> Best regards,
> -- 
> Han Gao <gaohan@iscas.ac.cn>
> 

LGTM.

Reviewed-by: Inochi Amaoto <inochiama@gmail.com>

Regards,
Inochi
