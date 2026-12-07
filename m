Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658142;
	b=CtPjkyXIpgAEjyJJ5pwZiJdnmzVI+qZCzXo3LyZ33sDM6IKHc7WmXX0NQNK4g2rTR3Hb
	 j9HMWXsSeS9KWF/hUQHkP3gxqUEFTorJfzroFBfYE2aULAe5gnENUG79gvGtwt3EnpAzs
	 tVu3rpfg/GbsSrd+hvShkN1hP/CGFd54yOFLJlpUExSG4GXWb0AHaKzdDvtTRSN7D5jji
	 8rZeCbk9D5SWpxSc8Pvn4wyMNsJxluE0ufPHrFTOQzsHaU1GADzI497F1UxhNozPls1z7
	 w/W9punWuxFNfzlHVjhrfyTt56Ttos+V+ijxxPcS+SSPO9DvCUGuQyn6Wv+jNyF1psQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vVut2unLgAx07kgKHS85raczb7qEREdo2/z+BNJ4gK0=;
	b=muQqFPFi9aHbxVkYdFmGDc6O8hqsUM0mr9xQGKFCKkWJe4zj+4A2de21TO5gv8vFiRhn
	 R+ZomzCU0LuJerWp6wIgWBezIled4UhXBgkBjW5E5LXSL9hWa3ctc4UbRM4+DSsM3b+5R
	 GfIH0GmYK6Vj41uLeC+0rQY2YRn98u8I8BWQHQmAwtlOhINnnjwOSY+7rk47Cr+QK8aU3
	 6V04zgbGUfsNnCsgQVVg/KyJ0J8faeccK8jKmlyFl/YoC8sQN6Xj8Y779dZpTNJ5CBbWA
	 /NeR8ffxC543iY516SYmqhh9jPRHdQEel0yMDjS7tCxcM4g2yu8kLbV1i90iu9ATYmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=dlnZv6vw;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281B7606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 281B7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=dlnZv6vw
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5545be03dcso228264966b.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 07:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796658140; x=1797262940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVut2unLgAx07kgKHS85raczb7qEREdo2/z+BNJ4gK0=;
        b=dlnZv6vw1P62WO4x9kZoVqbYzMbRxvcmLXjtlIF+uO/hzKxUvAMz89JGO9FUYi1M3J
         7y15d1RV+tXijGexvXUD6BmR2PiqjgJ9+AT+aT6Ba42RSoGkLunAopI5PYRDirGpoYY8
         3ByR7xOfept9dwHMEtyVrd27/JhGobC5mVHp1DFZR7XPt6HUuh6wQwzPpyKYyWFisED2
         9ouaJnI11yIhH07ggHgfHAYw8hNwgFhFBk+O9vd/gSHIqoVoECoPZ3sRnJucIPNLXxJq
         jVZ3HDqwI7eKFPZbqmN50t3FnlGlfOQgs6U+K4ZnIeg6GE/bEK63zxlTfF9j2p/GFP63
         jznw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658140; x=1797262940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVut2unLgAx07kgKHS85raczb7qEREdo2/z+BNJ4gK0=;
        b=EzbbhYwaOfs5XZOqFnkRDZXiz5hcDVhTw/UkaBUlZ/7bI+CfQyghjHvBRWKLENh7AW
         8yZMYDDANhHuRLTYXmwTlnhZ5fxFokaatftWJK01Di/bAs/LkRdsOFQ9PFWP6rDNIRyY
         Bcyq/vHIGauakF02TIM1wK6t5PIN2w4tdxQ92iS9A2i16dNbpToAtyX0IgUsjaaf8Z3Q
         N9/z2LQSw+/fV9Wfr+D6ei1BUJE0oGgmb86r3L+wPfrb/AiwMZYhULArsXWDO+AJ9JGE
         eoa8g4KzUP09bxN+Flxlw9l55vse60YAT17jO+vtxHjyoI+z5hrlyC05QT4O7jEKE2N6
         YmVQ==
X-Gm-Message-State: APuU4Z/XII3Hkwn5J98lheDNNsMDM+/Q5z1PyAByOFwn41387DYkFyLO
	KRc6gCM6TO2LtYhk5zqiFF9OyFq95kVCFMmMyVK/o/sqeMGBUx3C4N209vT+kHxaeg==
X-Gm-Gg: AZFdTZduZbcZBj+XjwuBo+7Ck/Jbetv+yvxOmIQdt5O5mrwA+fnhPQpKiCqT3zZAoUZ
	Ht0zXTS2hpc5EQGKy2gvvgWOev+ZsQWWGCkvs6lPXQNAONJBCatMxwcjuYDgtivygmcOJKElT0U
	CtpvNRburQPFwVJXJnbFGna1XG1Q8H7SP8A+LOvUpeULDIrw+ujNGSzOgcfzH5l6Uh/S+lbghun
	9FoGaImgntyr95CfzzquD6dA/4KISqZG2cHDoNBOo0az0BmthLG5ST6/ot/1chT2jdUaEdzpcOk
	CgjpK9psDi/ODd/TpctHezGTKMqlDR9gCtsmEPGUaf7+VJj9NvEMixh8eSrZapge0yGSXpw//IB
	r6Oj8WeXkK4eUbtBZfRk9cqiQYURe0IM2c+479ICT6wydDAB9CkBTUj0jXxMDX9yV2IG3e2Xlli
	9/Gmeq6oUqYEEIRP7tuRMOpLH8RmNVlK0CIxnGeTe/bv1RwLgLDxNOYw7UQ4O+3Rh6cok4b16XM
	h5Z75NcOFv+FOSmk//02Q/dWmjoD2tn7Lc4X2m4lYaqM9EsXTDXNiT2fVBsPJ4UYm/T/1K1wpBI
	mCn1DCaBeVxNzpw/i+SUQkJD0t3XqzfcsG896cFFp5BxdKrfEoNWPYuaqyqT9Ky6dICP796f7BU
	JDdL8deeNverWKfs/KJQU0ai4c249KSLxNKEPPOlVf2j2viD9ZzBX3TnvLnizyY42YdWkZSk39N
	PJ
X-Received: by 2002:a17:907:3ea1:b0:c41:21ef:26ef with SMTP id a640c23a62f3a-c5262204ddemr647915166b.20.1796658140552;
        Mon, 07 Dec 2026 07:42:20 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:414c:d22b:ed46:6cc1? (2a02-a466-4d7a-0-414c-d22b-ed46-6cc1.fixed6.kpn.net. [2a02:a466:4d7a:0:414c:d22b:ed46:6cc1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64e0fcsm428765566b.82.2026.12.07.07.42.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:42:20 -0800 (PST)
Message-ID: <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
Date: Mon, 7 Dec 2026 16:42:19 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
 <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Shawn, thanks for the review.

On 07/12/2026 10:41, Shawn Lin wrote:
> 在 2026/12/07 星期一 1:38, Ricardo Pardini via B4 Relay 写道:
>> From: Ricardo Pardini <ricardo@pardini.net>
> ...
>> +
>> +&sdhci {
>> +    bus-width = <8>;
>> +    no-sd;
>> +    no-sdio;
>> +    non-removable;
>> +    mmc-hs200-1_8v;
> 
> This is redundant, as the sdhci driver already reads the supported bus
> speeds from the capability register, except for HS400.

Indeed; this was meant as a "HS400 doesn't work" marker from a while ago. 
I forgot about it until your review.
The vendor kernel (6.1-rkr7.2) works with HS400.

So I investigated a bit; in the vendor kernel, Yifeng Zhao (in ed08d01ec6a94) 
changed the RK3588 HS400 TX DLL tap from 0xA to 0x9. 
That was only a few months before the mainline port, which has 0xA to this day.

I've just tested, and on Blade 3, HS400 works fine with 0x9 in mainline.
Unfortunately, the driver ignores rockchip,txclk-tapnum DT property for HS400.

Do you think I should submit a separate mmc series for those (0x9 by default,
allow for DT override)? I suspect it might help with other boards too, eg,
Armbian has downgrade-to-HS200 patches for Rock 5B and ITX, and I think
Sebastian/Collabora has the same (added him to Cc: here).

Either way, I'll drop the mmc-hs200-1_8v from v2.

> 
>> +    status = "okay";
>> +};
>> +
>> +&sdmmc {
>> +    broken-cd;
> 
> no detect pin?
> 
Me and Kevin Zhuang spent some time on it, as I knew you'd ask. 
I tried to explain it on the cover page:

  The microSD slot uses broken-cd (polling) and no cd-gpios. The
  socket's card detect is a separate mechanical spring contact, and it's
  unreliable. The SDMMC_DET_L wiring itself is fine (GPIO0_A4, external
  100K pull-up, [1] page 24).

Would you rather I added a comment to the DT, or to the DT commit message? 

We've also considered including the cd-gpios + pinctrl _together_ with
broken-cd, but that seemed strange (and the driver would ignore cd-gpios
if broken-cd is set).

Thanks again for the review,
Ricardo

