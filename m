Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315351;
	b=P/qswfYSWVapkxYUFm9hXgSWfAnG46fbep1OAso/E/sx0RmBQ9yyszhDLha///9e88q8
	 eYLGsfUF3V646dcxXjW994KZMvnrHPFZL1zcyJCqe7Ayqg5ZDLTuFalY1ptSU3Q//X5nI
	 sq+YKeXbxrv7KMi4DpqeJAZFcltDDEjZgpSQavO/XhB12yFMtgcFlnOCGEYJmrQ281paq
	 SGMz5PnAKKQl0JwNCVcARIRAAVrQ6CiO1pQsdjDnD+wOhFLD5N/mTKzNtdsS2srX+FfN6
	 Jfx4MX93plPrbnfPKSHsaYGoXyx6eMDMWHczVG80/2m/s+P35bZLPAm8F5VstO48Sfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CEKwoUlDo74zvlWeyC+2Mn6N1lqv2MYXZUsUUsgJtuQ=;
	b=Zb6WMIxHEwTRn0tXvUGog/RAd7CnuGABjDBxQLHt+bJ7O5nIZY63xcYWoflEMt132Z7m
	 +gLP7FVJU6kEH9rAkyaXmgp6NI9oFJpxp02UJQCY2R80iA3Xa58tRZAjj2VnluWcDnRzH
	 mdF0TgRUm0poLt7T9oDEguiW3GUZzejvL3mz/Igk/k84Cr1KXOzzg06tSFeO44rKc+sIO
	 eGj9WZ3S/XzCmLYSjouJduuPHLYLuFMS5ZSddSPkXrtWjZ1SAtQuO8JpZXQVl33fxcrMC
	 Z3u/Ei0FRNfCKjrpScR6pVMzc0FKQz/V2MoGGkdxwsnGjZiVR8MGCQAemQRheyv5Y/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=pc7lL3Nk;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F9E606A33E
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F9E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=pc7lL3Nk
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ac798b8bbso8586316eaf.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796315350; x=1796920150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CEKwoUlDo74zvlWeyC+2Mn6N1lqv2MYXZUsUUsgJtuQ=;
        b=pc7lL3NkU5dRwlpdMfpjY6nGL/vfNbAAmP+WSHhQFozyjbCDPs3V4p4oeLnRticyS2
         o/QWwC03wj7+pef/cDJCZUqWmb6zAA3VKlz2vZTNpJgcz4E7h8ndvBGc09LTb9SL/svn
         z+Y5RtwRKugFgLtQdsMOoqdWi2gf7rai4EUSOKfGMWFFd8xDz7rj2GMglysO6o1os+mf
         uxXkrpTDdbCr1ODuRo0KA1+5upI/7Ra8qDrWTCmkTEATUCoFpUzm70IeN+nwnhqSSeNh
         iqThfGTixIdBcqeLdOmKw5H1LZLo7tRLQ3l3/2sc17lkFFNoxoUwNIHeOiOnMQg2OAvY
         rGXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315350; x=1796920150;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEKwoUlDo74zvlWeyC+2Mn6N1lqv2MYXZUsUUsgJtuQ=;
        b=SnNgYwl+L0fs5WTOohfPMK2iiBaksGKTnVTxQlzftJX2+vI3EMnqTv3rSk4oVCUoy8
         81BevoZS+e8cCb4hK1rdXkMyWeln1wCCQbRcRmhvhavEa6sJeSidsM75rU5ws7c1ChGA
         H7yVtLYT6O3X+0pzwumMl8bbeS4CJvdCnHvHATysGGgGcxVEHynqam0ricurJzybrsf9
         T9xaO28YfVOvdkbl9LFTvAoz0QJEA/W2i0JASsRVBngjo+BIF0nkREVQCH7lhziLkIUR
         jS/NWW4r4QURJtX0QzCV2lg9vWdONMi9EeWtwpkbKTnSz3r4T7TwdE1/sD7ITd9qh5yJ
         PJrg==
X-Forwarded-Encrypted: i=1; AL+hErEytpJ5JpLXQqktzWVAC0h2F2Ilu4OrHvaanIciQc4PwNx9sScjh3FutdQyhaWWVaTwBu1KCzBL4sOX@vger.kernel.org
X-Gm-Message-State: APuU4Z97w4AFNmVXCr+/aT1PB5N7MbsVuT2fEKWPNapBvgh2pRvykAyk
	+BE1FWQLAjhnFw+5UhOjVnEuPx7gCgABd3Zu11zfz5UcfW/AGt/cIwFBwQB6SdRtcr8=
X-Gm-Gg: AZFdTZe8gxqCeCMjHqBLb4n5ObJ0nG8vV+XeI/HvfOSx09CtG28kh/aDi/xz7Vi4tS7
	VK/XaBSTsKWrp+Je9KFIheDvBZs0VkJCyhmgXgMcJv4K6O1Fop8U6E3N06L+vrwUkEe7uG3nnsD
	H9EsCg8iB1+WQEaiSbCTBgHZrJVZIjJwZNH65uorc+pdJJu05Tjsm41XTW7bsUXq8X4SX+Pfc7q
	RFgbfzDIePuANB/9e+kMlJWEsi90N9ONbajrpMcYUQCPTwoHt6oToXGmazwhfwqRsrQ0RXz8bvS
	QBeLg1qlanNg6pfKaBieGMJoCUPxfxaPwRv1oY4qGkFk7yF/99NQqOuf30tO6ID7cJ5bzVISxyi
	6IQTm3P4g6EbjPLXQqBvnCvbkeVPNw6r7wQKj4aupUsIetCIxid3FTCXrAwQEA2pDiFpKXm06eU
	tLCRYLPFwuBxdMiU0OVX9xGLlfMm5j9GLQ46FsRewD9UBpFmIm65P2iTXmAFKg+yLY8nBrkfrR+
	lxps12052kWehLRKioz+6rDkCH3aSdiANcdjpQVNij3R4WG9LkoVyk35/D7S8ezZMlqq+Sp9Zr2
	Mi6nKM1qeArTMbC6GQ5qtT5mJ1gPEEY=
X-Received: by 2002:a05:6820:618:b0:71b:436b:6f91 with SMTP id 006d021491bc7-71b47fed4bfmr34076560eaf.40.1796315349927;
        Thu, 03 Dec 2026 08:29:09 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm37222eaf.4.2026.12.03.08.29.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:29:09 -0800 (PST)
Message-ID: <e224d6fb-2d42-48b4-9a89-6986bc20dd52@riscstar.com>
Date: Thu, 3 Dec 2026 10:29:08 -0600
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
To: Jerome Brunet <jbrunet@baylibre.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
 <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
 <179630588443.3767986.11954138491151588195.b4-reply@b4>
 <c81b6076e3c9db151c033850df90dbdace78507a.camel@pengutronix.de>
 <179631471105.3767986.8257648807787287380.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179631471105.3767986.8257648807787287380.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/3/26 10:18 AM, Jerome Brunet wrote:
>> If you're fine with this, I won't object. I just got triggered by the
>> optics of a "reset:" patch touching drivers/clk/Kconfig. Because of the
>> shared dependency on patch 1, I expect this patch to go through the
>> clock tree anyway.
> The reset patch shouldn't have touched the clock part, if the order
> had be been right, as I pointed on the cover 😉

I will send the reset driver before the clock driver.
The Kconfig for the reset (RESET_TC9564) will select
AUXILIARY_BUS but will say nothing about the clock
driver Kconfig symbol (COMMON_CLK_TC9564).

The clock driver will follow the reset driver, and its
Kconfig will also select AUXILIARY_BUS, and will
*imply* RESET_TC9564.

That's how I understand what you prefer; if I'm
misunderstanding, please correct me.

Thank you for your quick responses.

					-Alex
