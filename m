Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639111;
	b=5XTx71DodVwNUZ92NffwVYpfDTjNbfOc5LzNK8k8sCU2GVtfcQVmd8x7dBC4e0KRFTLQ
	 9F0oOoxfiitturTTXY9WnPoAnFy59gkY0BzoXLvb5CGPp12vYnP0Mv3S150op9uv2aKuP
	 7Gvzoc2qhrB2vVEm8lURBlHZflzeJY6vYa9Pthx0+J9Vw8E+6p6v8NxzyIwUhjD8xv/gm
	 Qe8rO6YItvO1uSEStHjT2/dN7f8LprdjizhntXB3XR6GbwsdleHbfYtYU0J+b8In2Kgig
	 UoIVDFvJDAV2uvzQvf+kamH/QU80Hl2aNrqoQBS3z0IzC7j01Ni22kHcPdZv+cDZnLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jsif6vuRDuKPcatbn/NJ73XoEwznnhCJxbegcVl1V8w=;
	b=S7jI4oUu3ogCRo96tifgVag4VyklLL6ll/mVltgYmNqeYSlq+Y83KDOcu8GGAuWKUp9y
	 7qX6AVB0LuHTuvFuh1Ib7TMEw+bdQY6zzLdUvL6nDsHD5IrPFS7Um26CLUD1J+XTpRn/6
	 2yVK6/0NuDcyfw+l9PEsvVOJ9UqnXJ+mZNf0sVa49bCBQbCoiD6zjBuCPCiZzGDR1w58a
	 7S9aaKr4998QRbDTwj6CthKfyUlaaJulbRB2QoOlD6BYTy3+5rZ7qGwjLQ+Xr3eEePx7X
	 jFwRv7UOpwO8y3Mk6caP3cFthtjuOTKP4FLwvRLR596vNUZiGgkgKiqQIhanqbEExYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtgzdcXp;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E84606A32E
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 00:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E84606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtgzdcXp
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5604f82e240so26109361cf.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797639110; x=1798243910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsif6vuRDuKPcatbn/NJ73XoEwznnhCJxbegcVl1V8w=;
        b=DtgzdcXpQBd1NQ47sx/BCqjjchiNm+ouAKDpx1yACbcZMHf8Gw/jZuOb2KraKefvOa
         jFYojzn33N+sZBLqMttoUZj9SsuAxuaXVhIg19967PIPbAwJqIv85jO6xX9plQ7bwSzs
         oSuoH2+EtegTOfod0CJQB/AT/mwe6qSI9zdGcIb2TZr0dmYLWTpDKS2njwIdHBw1IbKy
         +29xTd3B/++jYIhk/Ytil6v9F1T0Ozw3bdcW3Mupn1rSqMXI9dQZtvSP3YAY5cbkX75c
         dhaEXuJsV2uvJFcWms1ZKNsIoftbzt9Q4yc2BywbIXA3Dx0ZGTaXimlqCTGTy7ue6lDE
         N11A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639110; x=1798243910;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsif6vuRDuKPcatbn/NJ73XoEwznnhCJxbegcVl1V8w=;
        b=AP84aI6cpldJNwd74YnQZKuW85SD6/VzVqCrLHmsYCCU+g7L4Hg7TZtu83Bewcd9xQ
         C5Ta3So3T0qYXTSyZtfyJSG3BXdfuONXru6RHxft9rH3dQGtoTMS1dKARIODuroiGh6I
         7d5/jID3nahStmWlIYMEMQ6fJV2dOjLq0Bw9jxPrbNV7FrwUExnx1qPoMGfE+XzsUh0V
         XK9g5fnutPIy+t1qXnhCrIcUpJ+vXAoM6FVdkE4Ebu3Z0QMckZRhE+xHa/jF70IRR7vK
         uf4nqXNN6fJ8V9NpPjwsp+ne2Xs6i+4YgMgNvhzmqXtOH2H582FKgS7ztBdEJVYc7h4t
         dspw==
X-Forwarded-Encrypted: i=1; AL+hErF2U6vaDJorfXhG7PbohM6bRxLMoF5O5KvMYpxZAfTopUrJ5NmusXrohveYpdkwZ7KDmtWNPiGTxZan@vger.kernel.org
X-Gm-Message-State: AB4q+uE1gYugPK7XIbsJ/s/FkRa9XR2NMGtNgTTclEpc0gdKjkOz+lZC
	fwMuCaG5vY2e+wGcJ8PAXg6bJd7N5pXCzcDufivHFE5WYYgA+n71rEZf
X-Gm-Gg: AZFdTZclqenf731N3qatmLmq1Qgb6xebuVhQVy81bCIkEGOvacuTQRTk+7VdGgMGecc
	aaIv7lShEKoEMIrlkJLo8cUhw0K9WId2fgfmy9O0Wt4UXLfqyHHM8E3pN+SdwowX3exIe/2gxZj
	/CFd8isN02rupLtQwQahDbSrzuBHq8fhk8ovEqLZMW8zEhb5Vru+hdYqLLhVZt+BE9f619Zpo3N
	YZl4My28Pa/rbwMtR3nUPjMIl1gqFdsvX4Kn89+8MRzpWTg+u9nfgwdh1suq5AlSnkw5WRiHQ9X
	ElvmcukbsL1eI8gxIj4K31RjqLNHg0SGi2qBDuUAdX/FI+9kcT65ftUJYJw5kJ6+f3wmcZplMtu
	MAuVCSdmzqHRvupoZtvVOhHt0QPVOMq6LOsnEDrcf9oF54zKfFH6Z56LtsZWglzXLMNiINU8jCE
	YpHq1K/HyTUp0xHKo+jZK8kCGwazULWO6FkMGF7cBqRy4oeGqI8VMLs9lmicogOcmGgQLfEinXR
	jLmKJo1TWNglI6BNeBwjhjc1Z/rdggddyTBEFX0Lp12NT6BMYySyZB5ixdoR9ffr6m56yscOCNo
	nHFIQqddoopmYdGSmzUhzxpnNYJmJHcSPHkXK61UiStiSVzXUhbFi3Y4x8Ids+rPVyEfwLk8SuM
	Wx3DMYMUakcEAoQfa04gmE1MWeB6IBZK9E6L4w7JcfoHM4WYz0BiV7PqeYwQOmHRWK7/MoVNFw9
	z8j2Xs+CGIwaxUZ28imr3i8QCZSZxuTgFfvqHEaMXa
X-Received: by 2002:a05:622a:1390:b0:560:3c3e:3453 with SMTP id d75a77b69052e-5606a63cb90mr4014641cf.72.1797639109689;
        Fri, 18 Dec 2026 16:11:49 -0800 (PST)
Received: from [10.110.1.132] (pool-108-26-173-186.bstnma.fios.verizon.net. [108.26.173.186])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm1444861cf.19.2026.12.18.16.11.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 16:11:48 -0800 (PST)
Message-ID: <a9a96817-cd7e-4e33-aa98-c434373901b0@gmail.com>
Date: Fri, 18 Dec 2026 19:11:47 -0500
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
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: add MT6835 and Motorola Moto
 Pad 2026 (sycamore)
To: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-watchdog@vger.kernel.org
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
 <uVxkJ1daXO59Ijfx6RkVn1sB0MmJF5gIKpwDC-XbWAtZykHkui4Y-WvagOhKJrIg11DdJM2aNlfqVYFHfabZYm4-JXYpF6ev4nngi9wBhB8=@protonmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <uVxkJ1daXO59Ijfx6RkVn1sB0MmJF5gIKpwDC-XbWAtZykHkui4Y-WvagOhKJrIg11DdJM2aNlfqVYFHfabZYm4-JXYpF6ev4nngi9wBhB8=@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 12/18/26 2:52 AM, Roman Vivchar wrote:
> Hi,
> 
> On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org> wrote:
> 
...
> ...
> 
>> Bootloader notes:
>> Lenovo's build of MediaTek LK refuses to boot unless the DTB provides
>> certain nodes it expects (SCP, VCP, empty emicen/emimpu/emiisu nodes,
>> and /product_region). Because those do not describe mainline kernel
>> hardware, they are kept out of this series and merged at test time with
>> fdtoverlay [4], alongside a minimal placeholder dtbo overlay for LK's
>> dtbo partition (details in [5]).
> 
> If you want to stop LK from polluting dtb (with, say, their downstream
> properties or android cmdline parameters) you can replace it or shim
> with uniLoader or U-Boot. It should provide better experience than dtbo.

Thanks for the tip!

> 
>> Testing:
>> This tablet has no accessible UART and the minimal series has no USB or
>> display, so the series was tested headless with a small initramfs that
>> checks at 50 s uptime that:
>> - all 8 CPUs are online;
>> - systimer is the broadcast timer;
>> - both clusters enter the PSCI idle states;
>> - cpufreq exposes both cluster policies;
>> - mtk-wdt is bound;
>> - both PMUs are registered;
>> - sysfs cache topology matches the DT.
>> Then it reboots the (originally Android) tablet into fastboot at 70 s
>> on pass, or later on failure. It was observed that the tablet rebooted
>> into fastboot at 70 s confirming all checks passed (and mtk-wdt was
>> correct or the watchdog set up by LK would have restarted the device at
>> ~31 s).
> 
> That's an interesting way to test things. I wonder if simplefb works
> for this (unless you have a command mode panel).
[...]

Thanks for the suggestion. The panel is in video mode so simplefb does
work, but needs a non-upstreamable patch. LK reserves the framebuffer
as an ordinary reserved-memory region that arm64 refuses to ioremap(),
and LK halts if the DTB adds a nomap reserved-memory node overlapping
its own. So there's a hack early-boot patch to read the range LK passes
in /chosen (atag,videolfb-*) and mark it no-map before the linear map 
is built. All of this is of course not needed when there's a display
driver but that will come as a later series.

The interesting "headless" way to test probably is a remnant from my
frustration where LK kept halting until a specific set of things were
in the DTB and so on, so I asked a LLM work it overnight autonomously
by booting blind and catching the device at preloader to read the LK 
logs, and flash a new boot image to keep trying.

In hindsight, many of these quirks probably were already known, just
not to me :-)

Best regards,
Haipeng

