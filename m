Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519556;
	b=4iQ0/s/41TLznoDdF5GabhdRcoYjgACYsPqbG5apofxWiaSZAMOQjo2ro8X0cbP3s0vx
	 HVm8fdB0Jb2yA38dC3pzxrydjwbxWJHKlxwR/kLNS33WVCU6nJ6hV929npw16yDYas0aI
	 6h0Yo7odWrI76qnLZeXzqr7R689P2vsbqXjNavDEL5EKxAB0zgMSr4YANTAJRfspq540I
	 7ar8B18QxRNf9M5u7N0ziUqlw6vsxIoXOsXBXUoa/foZlfSS+W8dMQ9YNJ4BUfa6WKHTf
	 kSA4A1pw3BzFDidkaXFJjnZIPeBoNM1SIfbO6O6FMLlhHSnINbediYiC19F7XCJCU7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
	b=dpwRQn2hX0xh78eI2psxrLdfbsej2z4I3Y9qS7y+fz2J9jvLpBWQZw+pXQnbvX8rKars
	 CM5PUMuRVMSBme0j0PzFOkU0Qbh7QUJSc/eDu+JmyR/EKXfUPWwwk9/ItgcIE/TgwPu1I
	 Lj5RC45Jem8eKqWED+ttww6bYC62tepF9edqFLL9dvH60Y2EwcKVIYOu4qUJGARePLhA1
	 Qy/DLXthdV3FSyBk/osEIWd6AX+t1PRud/C3uIMmLDgztjzPwO7kDL4TdkMcFH0WfLZB0
	 sySPqf0wvbRGFdhNpITBqP5Xj5H/N2kWU5aRwdEOAs/j/9v0whApPs0/opbzWGKhWPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMdXAXm4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DC4606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76DC4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMdXAXm4
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso7716811fa.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:59:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519555; cv=none;
        d=google.com; s=arc-20260327;
        b=K2voOUj8PghCPgu+X33v+D2djOaKddSvalJYizNul7VMfdbVHH4fC1NO6uHpMOmESa
         iu+H4t128Pwjk2zz+vOUVcWnpko1u60z/OAg9BGt/XS9jFzgiDvZ/IO6HtyC+CY6hx/f
         sd5HE/udSAbNzzrh7ES6UFtm3K7DbXBS3fqO7ZYeI9/Y4JVNjxvr84MoUMlpnpmsozCK
         t+EBq/MgSW/atebgbkPPlqvlr6NDcMkJVCPTZ3BJvlw4n7rSE1tcNM+MH2nK0oqEei/A
         J9V5Lm4UksoIZXVhFjFnyLavIrLOeizlNQBia/KyE5Wj79g1vB4jCqzQUpkyNj66/3+e
         97PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
        fh=Hshi/emKk2uqG0p3iXDc++0dobBx4UEGsdeKEbg9sUg=;
        b=Fn6GxA7cfuZJD+T+s03oSPjkNQD4lYrsf84mxvYltAwX/lqYsEmuB5R/I6pVrcoGRf
         TzL4oTi11+z1a3igFWmTgIYhiU7XpQ5I0PQvhIDpbfi56TvyC4E7EIIoYJ1FLkXqKSlA
         /vH8CispvMs2CeO9LbdztCCCcwyZFTD+wb4eTIA+ypRslFa/SJnihBkXvE44B8RAXsEo
         KdTsO7Q2OmMB2hMPeimWcy0djwTi+yRTVP50dySGN/NAMzEbVORJT5IdECz37Rn6/n7S
         8aW/Cjyb00zjr9Y9CynSl2l/iu+aNircsYMLvTgf3DQszdzrEtEIDfuHw6RDg8DG0OMC
         trjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519555; x=1798124355; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
        b=bMdXAXm4VvrhLxI1NuX37t08/M4rVc7u2MPCIHkzt0pg/tkiVzHjAb64fpYpk+geAF
         FKkf9/enzbcSet9ZC/IjM63CQD0Mg+OvKJI+CX7CchvMUOfOYJkuce9lVqjwOhP0NA+L
         GLzYL/Jn1E75Iinoth7IjppjMzxUIU6d7rIoZ+c2fqFaVOtwLVoCwv8Y4t2vS2H9kP9T
         rTxszLSElFk5f67OWxrDVr0YdQ1RvVZ27VPcR2al0a7WNz/jXTm72pHxB3Xjg8aIH2MM
         uu2qCRwwZySdsv/nHfcptkyiI+rNIKOWFRYWl6QUiM0w34scY8upIKdNWjOTdUFNMt+/
         0Ddw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519555; x=1798124355;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
        b=1ytxdSdSeZfKSbREViKQ7UecThWnqJqdilk2Zbbs/sQ2SYD95ivH/8ct0A4ti2F5Pt
         4BG+G1ooPYJDeOu/IKjgimWBma2yG5zyBkoZ+n3NNqvM+tdTRut0Mlz1HkS5F/au8Gbd
         HQQfhgZ6aJzzf+LqHS+US86lzfDxWeTLHkwJgD/9Ojt7kFfqw8VIEUZUEzYbcada6ZWG
         SX/w6AM3EIErdOC27l5zTHeLIih2i5Xzeo3OpynKxB4eB01kzMZqYfilKpeFGxJdhtEX
         4BE5ByWxhKDn8IMt+RxZXQrSY8oHe7i73hxFWHmHCpJ7V2ITNDINtW/yjLojHBy3OIH0
         igPA==
X-Forwarded-Encrypted: i=1; AL+hErFvsDku+GL/OdecCve7IDQn8Hy6Pjz9fOJ2WlLqZvdNStgzVaGn2e2cSIQ1GN1Ac8HPRmU40g6yMtlZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGWpnQ5CxIPF907ioSxvjOP78iTmCWhSpLDegS3kwgpGUF54c5G
	WhJDtPEEf6fP/bzpwnEgwayAmYAkWE2TBwyhP3k3m85z8k+NqCIR8fM1Bwdg5WpzhTDB8gJdF9g
	tjVHchl7+WYTXDs/M+aHdBbXxpbFx5ic=
X-Gm-Gg: AZFdTZfp64u6n9jwqt5XeVHrDoppVwZHJlGnLCIU+lsRj3UqNbsPOtNLCnCRBtl+SAm
	koKt1MzknYDVZB0AV5sjOk6U4FFlOzGZNTD23Vhex4vjKRQoTJtEMM2F8u1iEIY5s1knN9hAVAb
	yfsZwnzFe9ou0Mvw9Uf443vti8/yDixQPQir7Prs52NzP6+p6bXLnLYndMWxPmCURZEUadGh3x8
	febL/zBy3gK/bnJ5LgmE8N7jtp9mgleWTTpZTxZAewLLBYmiC+7b2a+M1KgS2jt54gSj7fASr2N
	cWMLG9Bm96fLFDSpsmRZ7DM6Va/XcdBgQ/hpkvJxCKVsxCjEv2h0/dDa/VXQ8C3MN9Z322w2Ttn
	Ilger5lPqGlVt361IEvmnb+/dtUzboLxssPIbWX1vdwnCoSe84cZAEePChfYJSzmvtBx7j4zeX2
	Gz0OORUiuo+myR6XCNsDQ=
X-Received: by 2002:a05:6512:3b8c:b0:5c5:5c16:db81 with SMTP id
 2adb3069b0e04-5c55c16dce2mr642343e87.25.1797519553359; Thu, 17 Dec 2026
 06:59:13 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-6-jerrysteve1101@gmail.com> <20261215161023.2055073-3-weihong.guan@gmail.com>
 <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk> <20261215170405.2073856-1-weihong.guan@gmail.com>
 <CADOC9A-rHXKKRtWV+it_4CRqdZRXH2eEPypOo6B439EmGZDzgg@mail.gmail.com>
In-Reply-To: <CADOC9A-rHXKKRtWV+it_4CRqdZRXH2eEPypOo6B439EmGZDzgg@mail.gmail.com>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Thu, 17 Dec 2026 22:59:01 +0800
X-Gm-Features: Aa3M54r5B1TC0va30cW_I7RajS-m0biTiST_q-TAYQD8XnnguKXQ-MlHS1PpCwI
Message-ID: <CADOC9A9F=Z51BAxYj3PqHV_6X=O_nN8xj_xKFqpww3dz-h1v1Q@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage
 range support
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Weihong,

> > On Tue, Dec 15, 2026 at 10:12:06PM +0800, Jun Yan wrote:
> > > +     if (option3 & SC8886_OTG_RANGE_LOW)
> > > +             return field * SC8886_OTG_VOLT_STEP_UV;
> > > +
> > > +     return SC8886_OTG_VOLT_OFFSET_UV +
> > > +            field * SC8886_OTG_VOLT_STEP_UV;
> >
> > Hi Jun,
> >
> > On the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators node, OTG
> > never used), with nothing in Linux writing the OTG registers, OTG_VOLT
> > (0x06) is 0x0000 and ChargeOption3 (0x34) is 0x0030. The range bit is
> > clear, so this returns SC8886_OTG_VOLT_OFFSET_UV + 0 steps, and
> > microvolts reads 1.28 V (1280000).
> >
> > That is below both SC8886 ranges (minimums 3.00 V low, 4.28 V high).
> > With "ti,bq25703a" the same register reads as 4.48 V, the bq25703a
> > minimum. What does the datasheet say the output is for OTG_VOLT values
> > below the selected range's minimum? If it clamps, the getter could
> > report that; if not, probe may want to program a valid value. I haven't
> > enabled OTG to measure it. Here it only shows in sysfs: no consumer, no
> > constraints.
> >
>
> You're correct. The SC8886 datasheet states:
>
>     OTG voltage ranges from 3000mV to 20800mV, with 8mV resolution.
>     Any OTG voltage command which is not among 3000mV to 20800mV
>     is ignored.
>
> When the range bit is clear and OTG_VOLT (0x06) is 0x0000,
> we should return 0V in this case.
>

Sorry, my previous reply was wrong.

The register holds an out-of-range DAC command that the hardware ignores,
so the voltage has not been set yet.
include/linux/regulator/driver.h documents .get_voltage as:
    return -ENOTRECOVERABLE if regulator can't be read at bootup and
    hasn't been set yet.

That matches this case, so returning -ENOTRECOVERABLE is more appropriate.
Regulator core then programs a valid voltage from the DT constraints
during probe.

Thanks for testing and catching this.

Regards,
Jun
