Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313571;
	b=ZuDzMktPVwZLZCaLABw+k9M83N32Qx2jueF9VxsF/kg3kCoquplNmz1hMvz3PKmzf6z8
	 g2lSt/YtNtVpM0ELLKHmzbabKr0eWWAHipwPgp+ky6USV6WUZNGKG2zRjaHgmONyqnuZw
	 ZWCru79tt9W1T366fEB2ENY+uETON5pUaEat6POLAc25LnQhmnkfVFq9rvk+w3jpJgh5J
	 cFWYXVyDYZtilTxNx370A7NUTkhDkZSMZREdLriaLsS74+8dZ1k7QdMSN9xRlo6KBKx7v
	 u0U1hp9GpnzdFPOuGYh0SnV7k9QhhYNLxElwjEclZZdW+9QfVbH8D6F16ilP7lFJR3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=X5ND2Z9RCKqqYqcY5L2cqeSyy/gwVlw2L7+IxuCQg1Q=;
	b=jEJNxNV72/HRG8c/K2zieIe1mxXRJLohmV9s369ijJwKAUiIzLM7L0xcJarO7k1Elv15
	 ncIq0tqw3n3rARcl8/+2rZFnwgWTY+wmut4JvPeHfVuJmuGseIzx2AHoervNLAiC+fJJw
	 VyIv0qhDoGdhWGgyuE3/e8WMAhgGK8PT8djeW8WI3RHn+0IPUf3BS+uVRz2jr9kNexe/2
	 YZT+hosXC8dn8Rn35W8KfcWMPqgiLAJ4kH6by9b/RP+uHDl+ElYt+kf5m2VNRQjUpLdEk
	 kf8nlea+zKdjA0Z+lEwwubBzEzllI59AqXCBwXB1mpuU4RSKOXlvI202Nf6tzMM78XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=W1E7K+le;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A08606A330
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A08606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=W1E7K+le
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-845788309b4so9494a34.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796313570; x=1796918370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5ND2Z9RCKqqYqcY5L2cqeSyy/gwVlw2L7+IxuCQg1Q=;
        b=W1E7K+le/28plAJJOlflXHQGVLLkTfBgY0ViPvSbaqalDQBk1Evxg2SskxeQllf4ZO
         AyE0Pk0wtbkGZRLjvlkfQNsIWM2uyKx72gJ0tM9gy7SPimCGeuX6D5q0IkqVOCiCG+wE
         ASEVdS9QdyRWZatkRtGk3SBmDSiskDfcJ010XRMIVsa+MpgC4UVkCLDoiDIQ/odR9IKF
         5JERv0V2+MFNtP45kIwVakaqleTdi87FUgk6rW81FuMnt2H+xdK18ZzCGeeSb5G9Xz2l
         j0ifYuTJm/qxzkSmHxOuibs2XaxeoU5no8VKr/mRootI1i/rVPNgM9COO0iABYSQngpp
         gRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313570; x=1796918370;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5ND2Z9RCKqqYqcY5L2cqeSyy/gwVlw2L7+IxuCQg1Q=;
        b=xe0ZQt7q3wNMpVjPj+j3ik+g7+kSWUGEKP4ukNAigi0RTHI3ETW+vI0gykUMyr6WRG
         kfmVWLJdGM+AJIvm8zeZIUTnoO+kypY96v7oB5j3tKUAprlSuyf7dEnYuM/Ka1bagBvh
         QRYiNf1tai7TynZRVPZknsfR5O1bd/wCsJBNASD6dcXIbdDmGxXci4U0vhb+eoqnIHNK
         QmMQ1mHxPFJ5tmnKnfxdzk47jxWyY0hWRP6RaUMZk4st5pBvoZ7kU7ac0w9W5H8WIgaK
         ialxVYPyD+pySG/RA+6Px9auA8STREdBmc/mVkDO5Qy6cdrv4qPz73A4s4DqRuEyrgKt
         b/hw==
X-Forwarded-Encrypted: i=1; AL+hErE0INWxxFQTLw82oOjBht77I9gdkseru2gLMt7HCeU5AbeMfrfuyyflbU5YXC5PGXkuHcJM86K7HjYl@vger.kernel.org
X-Gm-Message-State: APuU4Z9NCboKcKk2EdFqTXa4SxXjmyrvxObWAwH0pMmjf3bE6KZnjINX
	VnXP559HwGBHx11FWDvlahK1q2vz58eSUvD6Nw0tCSHRb2RDTdpmR1WMt9cdUmbHxcY=
X-Gm-Gg: AZFdTZf8g+YGe70GWQGggD6Pkb+gVpIdwjgy1HptSDYeCBHY9RJ+7ySSxPQ/S+UufvJ
	urPiH2lwi8MCCaSGc0QDgdjG5B5BG//ZQ4PXe4Z4AO5ioMAQ+eGYknAA9DuO/TfHBIIg2QmA/x1
	c56VWzEy4xwypBY4RMxgc5TVsn3LRaEXsodbivw/KyTGe8OarjweLCXw6181u0tpkMFCoJtOvba
	G+fJiMoOm6CJsA4ZrBmfM+ZkUs/l9P1dYRwFX3H9z1p1JnwhzCBhiz68mVUrBQxbW7K7HB7BQ/r
	L4Eb7JslTYkvJd1Y/0MgiZdDdJn7nnfFt5s88bqDULjKd6Q2Fp0EYvv+41aqIyVT5Z8gtSpcWDD
	u541d17ticdMXk0ImO8R33+LRm8/nnA0FrtU3c/WlMCZ/anO5nvArsCcGfLgOwuLyghSwMN+U+X
	mFlAZDYGLbhv9C+kSWJLhkNSZuba/mcvqibbLXoOeyZbd7Kx8964W6W3YAFUeBP24wgbSag9bzE
	QUCqC9hcXpRmmLOMV7zmQkIF918ZZ/ALsVPtsnNyXdgs8JCP9ziPfA8si1dR6EX80SXji6pULv2
	tYSQ7bE749Zc8Ys/wlh+k2pIx3cdKXg=
X-Received: by 2002:a05:6830:2e07:b0:862:ef64:cbe with SMTP id 46e09a7af769-86315ae393cmr63790285a34.31.1796313570464;
        Thu, 03 Dec 2026 07:59:30 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm16687448a34.24.2026.12.03.07.59.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:59:30 -0800 (PST)
Message-ID: <3c272e50-2cc2-4b75-99c7-c4efc02d8201@riscstar.com>
Date: Thu, 3 Dec 2026 09:59:28 -0600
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
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179630588443.3767986.11954138491151588195.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 7:51 AM, Jerome Brunet wrote:
> On 2026-12-01 18:11:39+01:00, Philipp Zabel wrote:
>> On Di, 2026-12-01 at 10:08 -0600, Alex Elder wrote:
>>
>>> Define a new auxiliary device driver that manages resets implemented
>>> by the Toshiba TC9564 SoC.  The TC9564 clock driver creates the reset
>>> device, which will bind to this driver.
>>>
>>> The reset controller uses two registers to control a set of 13 resets
>>> that can be asserted or deasserted.  Only a subset of the resets can
>>> currently be managed.  The I2C and PCIE resets treated as CRITICAL,
>>> meaning their state should never change (and any attempt to do so
>>> results in a warning).
>>>
>>> The MMIO region containing the two control registers is mapped by
>>> the clock controller driver, and passed via the auxiliary device's
>>> platform data.
>>>
>>> The reset driver should normally be present whenever the TC9564 clock
>>> driver is enabled, so have the COMMON_CLK_TC9564 config option *imply*
>>> the reset driver's config option, RESET_TC9564.
>>>
>>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>>> Signed-off-by: Alex Elder <elder@riscstar.com>
>>> ---
>>> v4: - This is a new patch containing a new auxiliary driver for the
>>>        reset device.  This code was previously included in the clock
>>>        driver.
>>>      - Checking for attempts to update "critical" resets is no longer
>>>        done at assert/deassert time.  Instead, the reset controller
>>>        defines a new fwnode_xlate callback to check it at "get" time.
>>>      - The spinlock used to wrap read/modify/write updates to the
>>>        reset control registers is now handled by guard().
>>>
>>>   MAINTAINERS                  |   1 +
>>>   drivers/clk/Kconfig          |   1 +
>>>   drivers/reset/Kconfig        |   7 ++
>>>   drivers/reset/Makefile       |   1 +
>>>   drivers/reset/reset-tc9564.c | 190 +++++++++++++++++++++++++++++++++++
>>>   5 files changed, 200 insertions(+)
>>>   create mode 100644 drivers/reset/reset-tc9564.c
>>>
>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>> index aa52ede9a1aa3..8fe319f72eace 100644
>>> --- a/MAINTAINERS
>>> +++ b/MAINTAINERS
>>> @@ -28744,6 +28744,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>>>   M:	Alex Elder <elder@kernel.org>
>>>   M:	Daniel Thompson <danielt@kernel.org>
>>>   S:	Maintained
>>> +F:	drivers/reset/reset-tc9564.c
>>>   F:	include/dt-bindings/reset/toshiba,tc9564.h
>>>   
>>>   TOSHIBA WMI HOTKEYS DRIVER
>>> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
>>> index a3d89c55f17a5..c78c5a817adec 100644
>>> --- a/drivers/clk/Kconfig
>>> +++ b/drivers/clk/Kconfig
>>> @@ -187,6 +187,7 @@ config COMMON_CLK_CDCE706
>>>   
>>>   config COMMON_CLK_TC9564
>>>   	tristate "Toshiba TC9564 clock support"
>>> +	imply RESET_TC9564
>>
>> I'd make RESET_TC9564 default COMMON_CLK_TC9564 instead.
> 
> That was my suggestion Philipp. Both are Ok Kconfig wise
> The idea with imply is both reference are on single side
> Both Kconfig and driver string are on the clock side.

Are you saying that it's because the clock driver incorporates
the name of the reset driver, so the clock driver config is
the one whose Kconfig should imply that the reset driver gets
enabled?

> With default, the Kconfig ref in in reset while aux driver
> reference is still in clock. It feels a little less neat to me

So just to be crystal clear... you're saying you prefer the
"imply" rather than doing what Philipp suggested above.

> The reset needs to select the AUX BUS though
Yes, that was pointed out by Sashiko earlier, for both clock
and reset.  (I built with defconfig for arm64, arm, riscv,
loongarch, arc, and mips, and *all* of them already had
AUXILIARY_BUS enabled, so this problem was not flagged.)

					-Alex
