Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313577;
	b=Ms3zqSBe40wTXfHb97M0cAi51gK71UvChTGEwerfHXArB9E8XfgiEAwHHia+DCsB8S+l
	 HI66eAc/s57iLZ3tUSCAvRViAogBLmPKN2r20yJE2NiFMXXZsknvtwPLXv+87rmDOQkpm
	 gYKyYK8IWfg0NG04XvHbmlLCQN6aKZH2kRPBVM/05ABt8tRYFJoAX6T1L4RGUG4cTjfMN
	 nxCrQKAhzcI4Nv0t0h+J0bSvvm9KVYkXnP+bkdLXNs8Fpqbo9C/VrFhrq/r2N4S26q+ry
	 V3Oaa0l89IixsL59OqBBd+COtEMmljC/inUBdWu2Q15UnqvGCj61Muxh7iOWvahbtJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KHPXOqy0r60IjBdv1Oca7co6zFFckV+iCVuhMRfZEZI=;
	b=e/AGIE9dcn0cCwiQPG8/D1YLeXIH/A0r108uK5yA9YR42/quK0N+7kVX2XXnW1pPJ2Rq
	 N2xfONeQVbhoNJ4/1zZzXTAqSlxIWxDtooAhcJATTrTuAvsHuY9cNVqdoS/fmFyd1eFJT
	 HQTjXh4q58jt6QA787P6VfEPaM1qJx4smVYkVebiLW6vKpKmJs2TZt+apVXR6bFC4YEwh
	 /LStxX0ZcYnB8BGsuK+9OWon0r0vmrr0ODTgwq3eS0j5m+tFIa1oEItyNr4k2t+xY90YX
	 8C731UyDNm9sb29DwKYHD/D04yB9tjc85OwIOM/Rjjtl/BNlljL0gt/t1NzgwVms6lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=si7Zf5bO;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAFF606A6A3
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAFF606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=si7Zf5bO
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-845788309b4so9548a34.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796313576; x=1796918376; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KHPXOqy0r60IjBdv1Oca7co6zFFckV+iCVuhMRfZEZI=;
        b=si7Zf5bOlKx3DIuWzurlrDT7mWYJpfDu3vqGtsFX0eezSLMjiQn8bwtuVUDqNwHULF
         K+z7GK1D7V9gEK7acfZ7mAhJp81LVgpsirQZWdoP5svg3Ci5KtSgEdvtjO2u6+ITMVjP
         6a3XyfnJQM5PD/MWq/70IkXl5xqcMkie1SiEjuskCN2PHyCblwgX3VA65s3Ah1zbw5ug
         Gv/228lGLscxB3QkxLzZ9rusUMyFUOTK5nc8wSczfME5VcLiGjSWxNoO4xCDFm9sQTNS
         nt0X7AOJ8G81mtcLyQRCc8pOpsDOZut0IRn3dAnT/WGe2KMy21hpndiMwbUUkHgh1q6q
         rmJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313576; x=1796918376;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KHPXOqy0r60IjBdv1Oca7co6zFFckV+iCVuhMRfZEZI=;
        b=ra0QuPe+BXSyIjZlgnKKfCB2m/ErDdr9/qhsBSsMtEof+mxbjbidT5hIAsFKBWc0OI
         9eWP6npoOTMbhWMrNC4arcM/DXO7Sh5hdtsYdyIZRbQ2C+R6MrVdxlGw4rl0HmLc9DN+
         XRU8OY/UIiyjmM6HCs7ipultaveFgjw921ke4KZMMCMJThnSjd1E4QXdiMeR8D2zCeEl
         KPwZcyJiGyxxGnfG7dvMBqdywcP8IYrntEOYsQNI3KpZxt5ojXq5kUWE8QXPNkfe5skM
         iW5FUPw/RnuQLBYpBwMWBLkpfCsmffW7gDTz9XsBdlPvhrseHM4qN4yOGfmI+nMr2xIT
         uFyg==
X-Forwarded-Encrypted: i=1; AL+hErGbnSa+ntVtkXxqbyammdQcpAjQ0M1Bz2vsXytEBxP+DTQvEo5Y83lV7All4AXXBW5t8mbA2tzkkP/U@vger.kernel.org
X-Gm-Message-State: APuU4Z+PsoMcmSCq7ChEzamBmTHwIQ2KD7cX03PFEAGtaYUTXtRzkKJJ
	20bk2zkkMrJjg4SHQvYB9bDJCtteF1u4s+KVPnM/BfQ4MIZmLDS7xWDMJ6/4sVb5PdM=
X-Gm-Gg: AZFdTZch2brpa4Fjr+27ABSv9oDQzT+jq1MkL0U/WXfoZVH/fb05piht3pKlg2Ank/R
	EENV7mIf7UyRCs/wsSRwwXSW4P1siqFCFy6XkpfqQhw28yZvo6A+CwPEDjYjbNtdFZyo+VFhFv7
	k2f2Whsx8fIL5+2dHkFnSz4a23DyM4Y0pri7ZQfQXm+xgWQrR6PBf3qMxzOw8JRaTUuZ+nDGF1P
	5ujRESTZdnpxczmu7IoMAWiCUBnTmnJ6PylZZtpZh9mC8GNxwAZjeBdDeuaqcBNn/0tisQ3WtII
	KfkdiyCc25WnYGtTIGMM6M5Sie0aYUjLpFXm92cPXHqa6iEr9QkyRiJSBO/ToCIIi2kkwLNTm3a
	rPvWLF4C+NxLv8gRsOLa2FLr+Abz/ot5M7Dyg3YWlZUWgR3QKmAWXoGCno+Cczdfjm3WW8hoVST
	O7PsNcYzPjvs74sv2/gzhmLJp1bxsS2/vroZHZGM94nYE/altxIa7osFIPSFkAf8GynO7vxEsiN
	bGrHQlQJZycSGE8a2SjA8nnLtOOoCLf9zTkFz6joj33az6xRDFdQ/l6VuPFLyGm042YvY9Ip7KR
	cbpI4fFInNRtyn1ckxPnqOgFb07Vhqo=
X-Received: by 2002:a05:6830:6e4f:b0:863:a0e2:39b2 with SMTP id 46e09a7af769-863a0e23b21mr19436797a34.3.1796313576230;
        Thu, 03 Dec 2026 07:59:36 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm16687448a34.24.2026.12.03.07.59.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:59:35 -0800 (PST)
Message-ID: <6810ccef-042e-4e5b-a0a6-2a0696583b3a@riscstar.com>
Date: Thu, 3 Dec 2026 09:59:34 -0600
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
To: Philipp Zabel <p.zabel@pengutronix.de>,
 Jerome Brunet <jbrunet@baylibre.com>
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
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <c81b6076e3c9db151c033850df90dbdace78507a.camel@pengutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 8:56 AM, Philipp Zabel wrote:
> On Do, 2026-12-03 at 14:51 +0100, Jerome Brunet wrote:
>> On 2026-12-01 18:11:39+01:00, Philipp Zabel wrote:
>>> On Di, 2026-12-01 at 10:08 -0600, Alex Elder wrote:
>>>
>>>> Define a new auxiliary device driver that manages resets implemented
>>>> by the Toshiba TC9564 SoC.  The TC9564 clock driver creates the reset
>>>> device, which will bind to this driver.
>>>>
>>>> The reset controller uses two registers to control a set of 13 resets
>>>> that can be asserted or deasserted.  Only a subset of the resets can
>>>> currently be managed.  The I2C and PCIE resets treated as CRITICAL,
>>>> meaning their state should never change (and any attempt to do so
>>>> results in a warning).
>>>>
>>>> The MMIO region containing the two control registers is mapped by
>>>> the clock controller driver, and passed via the auxiliary device's
>>>> platform data.
>>>>
>>>> The reset driver should normally be present whenever the TC9564 clock
>>>> driver is enabled, so have the COMMON_CLK_TC9564 config option *imply*
>>>> the reset driver's config option, RESET_TC9564.
>>>>
>>>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>>>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>>>> Signed-off-by: Alex Elder <elder@riscstar.com>
>>>> ---
>>>> v4: - This is a new patch containing a new auxiliary driver for the
>>>>        reset device.  This code was previously included in the clock
>>>>        driver.
>>>>      - Checking for attempts to update "critical" resets is no longer
>>>>        done at assert/deassert time.  Instead, the reset controller
>>>>        defines a new fwnode_xlate callback to check it at "get" time.
>>>>      - The spinlock used to wrap read/modify/write updates to the
>>>>        reset control registers is now handled by guard().
>>>>
>>>>   MAINTAINERS                  |   1 +
>>>>   drivers/clk/Kconfig          |   1 +
>>>>   drivers/reset/Kconfig        |   7 ++
>>>>   drivers/reset/Makefile       |   1 +
>>>>   drivers/reset/reset-tc9564.c | 190 +++++++++++++++++++++++++++++++++++
>>>>   5 files changed, 200 insertions(+)
>>>>   create mode 100644 drivers/reset/reset-tc9564.c
>>>>
>>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>>> index aa52ede9a1aa3..8fe319f72eace 100644
>>>> --- a/MAINTAINERS
>>>> +++ b/MAINTAINERS
>>>> @@ -28744,6 +28744,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>>>>   M:	Alex Elder <elder@kernel.org>
>>>>   M:	Daniel Thompson <danielt@kernel.org>
>>>>   S:	Maintained
>>>> +F:	drivers/reset/reset-tc9564.c
>>>>   F:	include/dt-bindings/reset/toshiba,tc9564.h
>>>>   
>>>>   TOSHIBA WMI HOTKEYS DRIVER
>>>> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
>>>> index a3d89c55f17a5..c78c5a817adec 100644
>>>> --- a/drivers/clk/Kconfig
>>>> +++ b/drivers/clk/Kconfig
>>>> @@ -187,6 +187,7 @@ config COMMON_CLK_CDCE706
>>>>   
>>>>   config COMMON_CLK_TC9564
>>>>   	tristate "Toshiba TC9564 clock support"
>>>> +	imply RESET_TC9564
>>>
>>> I'd make RESET_TC9564 default COMMON_CLK_TC9564 instead.
>>
>> That was my suggestion Philipp. Both are Ok Kconfig wise
>> The idea with imply is both reference are on single side
>> Both Kconfig and driver string are on the clock side.
>>
>> With default, the Kconfig ref in in reset while aux driver
>> reference is still in clock. It feels a little less neat to me
> 
> If you're fine with this, I won't object. I just got triggered by the
> optics of a "reset:" patch touching drivers/clk/Kconfig. Because of the
> shared dependency on patch 1, I expect this patch to go through the
> clock tree anyway.

I can do it either way, but the way I currently understand
this, Jerome is suggesting using "imply" as originally done,
so that's what I plan to do.

					-Alex

> 
>> The reset needs to select the AUX BUS though
> 
> Agreed.
> 
> regards
> Philipp

