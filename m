Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576266;
	b=oK2JkmHyVOltNFhT4zOxnoerqnyjcijuuO67jGUh8RNio0OQDTi5ScRkbgtaArFzquew
	 7aSdZOvWeAIMi8i/p2Iut+nk/+zZyh+kA2qXp5v2asIRh3L7LPhwMu/y2FDVv/0CUpImK
	 Kq5qk1u1vg3HcRy5zgmaR6JKKpN2UClGJYKRrUPBSn+Tvvjq9/RFUeQVNwvKauh9rQZBY
	 4kL4RuwlawpMdZ7o4CK6BtaOInQKDQ2YEuZm1hReCu5yayEH25Jby2yBLafkSG3N5MHCs
	 PhrX+LHX1c1W9mc3ONuAalfnt7/jXvTxeYsZolwoOwQwTq3oGM4LXInA/6dSN22Cy6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kvSkOUSRFrGWbeFSDZWIsoDiPyDzoSDBkze2rRTo7PM=;
	b=Sbcw9GwdUm9EOS1bANtUdiQkzw2/MnVeAxKgsjwPSgRhW3u4iNMR/bp9oYjGdqae2Mm5
	 IqZErC4vfR1HELkY6on0c8YLNjaNxHpA+B64vU/wCesy2It021F3EcuyIVe7jbwLDcO/6
	 6KSzAn0aTqBnsSvNwVcufYV4ZYutv8REM1R7bAuV4lanI3UHKjLPdq57BiOjOaes1aABQ
	 krTeodSkAeLJDd+ASEUXU5s1EuMSzlOpZ4N2A3FXLmpzbYvnAT8PW3P+zy0fNzqUzugGY
	 CZIvo+kq3VyfMZ9FSvkMpOIeTJkScezz9oqkVK1Ga95vNoIoyXlD0blrfnlyVTlCZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dppRMfzI;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A0D606A326
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A0D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dppRMfzI
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so25786175e9.2
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 08:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576264; x=1797181064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvSkOUSRFrGWbeFSDZWIsoDiPyDzoSDBkze2rRTo7PM=;
        b=dppRMfzIwx4/vVlx6egkLj9PrTQ9uyePqTUlcRoxOuQxVmbFwcG/zot+zyVYi8UzhJ
         tk7fnelfvLpial5B1whEss2JkECLmeRfBbYx9i2sApJ83gjqFCDKPPe2D2Xd/710YsbI
         udXNPAaclSDBjv9yERigkRhjbz23NbI1cNRsX/udxektxuhcqKkUdk0qkrtFtOrsUyb9
         ammcyJZM8sDt0Zye8QBEuDh1GtmIgauI6dtvCBSpn7EHN89+AlpMHjGl6Io5YxSPI0i1
         b9U9ZwYl0uck4RIdJn4oS3TN4yA1CxDkTzX+xIHIoyK6gLGHKswoowfu68e1evzFXChL
         1lVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576264; x=1797181064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kvSkOUSRFrGWbeFSDZWIsoDiPyDzoSDBkze2rRTo7PM=;
        b=h7Wp7dL4ek/kzS2V9eZwbWQ0Fk88mG+k20H3Txm/a3XFwLDK6OgVe9BADvAmVmNPZd
         9C1iRhyQxG+MaH1XwzuDnAaHz9/TEPXHUGM2lJ2Wnqf6wmskBH1i9+3Lp/bvCGtQKr8J
         5pY6bDsZ2NQl0fCf79KlI+WJDkzCcYQW7usovrE0+dc8tIK8mfFvrg30pPZQKuOXAFPB
         o82sOlEoQ8RjISo7UnvOZZWJnVmpWiGFhcTmhM6xp3+TqO/fS3nO8jDOvaIF9Jw4pYGS
         lkFK6+GXlBXb7/xJ4rHQLQWlqDp7BmwFS6LPjKqFIVTMAY2I4hGwLS910ylu1ygMbMNQ
         SVQw==
X-Forwarded-Encrypted: i=1; AL+hErHRRp3qZALPwcvLIlHdqokupGQCvECMgRCm6LA3OFaiHAcKGQ2Aomxei09/Fwix39b94DCLuTV4XcRt@vger.kernel.org
X-Gm-Message-State: APuU4Z8nGQdHVgwJ4VlW8upwzX4jSnOmJ05Hi1uNYuLoNh/xiTRoCySU
	jyapMCBpCYx9ZXdPdYeNH0kYJuoN2gwxJVIsQSBkk9aWS1T/kp3c+bujknpFpKqJ
X-Gm-Gg: AZFdTZd8d/brCzHsTh1wKHWp4kI8y0p9djvAugxm/MtqoXhiwNZ7H8hWoDVHj2zKKPd
	fqapm7STnfZvpnJOwKm6EdOmCriaPMC8B5Z2Efx3DyErcFST2UZ7OuXYgOVyu4pHz7Qta14Mw4z
	cBmHH2cLtIOKIyarG39FXd585Iy1jawOQ1DzjEwhlWrACVDiXdzKj2v1WqUGac5HOUVDnz+tiGV
	RZPSiYGPp/8iZlGHqL9nfhVPvQfxCt1Q5LRjAV+yWYpfzQBf/5MjFM4dG1LlU/MT5NoN/TqtPu3
	g7NcDk7mG0+ui1VoNtRbuTSQ3/41blM/ggc3p2RTNr2ePVXbmmjzjO8/soqSFNG5mb/e8TOk7BM
	0HaMMxNp0jChbztcFZowHKrXLbq3BZOF/ItghhVjJXzQPvaTF1mgeqzAXzmWErzOt9iay1bjdNr
	ZaFfIxCMWG4KFJbX2b6RG33YUAsTAZJJYoimBseRIWEdBLxupjEx5mzmQlXNaojTTHGPobwoMrL
	bLN/KBhfGrdI6nXrcKRPHvyszWmW+BiOhIknon5xpujJCpp4YGvc8x3CqRYrYRnitIeAhXq2zim
	NnWuam/DqX3NfHhejkbt2bW4KuQGivB/T2ePouK1NPpMPMYf
X-Received: by 2002:a05:600c:8b33:b0:49f:e8bf:8f9b with SMTP id 5b1f17b1804b1-4bbeb6ec9c5mr154081315e9.4.1796576263982;
        Sun, 06 Dec 2026 08:57:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm302538485e9.1.2026.12.06.08.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 6/6] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Sun,  6 Dec 2026 17:57:38 +0100
Message-ID: <20261206165741.71133-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aadc4ebe-04e3-40d5-89c1-7ff9a948c036@broadcom.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-7-wafgo01@gmail.com> <aadc4ebe-04e3-40d5-89c1-7ff9a948c036@broadcom.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Florian,

On 12/4/26 10:01, Florian Fainelli wrote:
> > +	local-mac-address = [7c 10 c9 e2 3a b0];
>
> You will need to figure out a scheme to assign the proper MAC address.
> Can you use a NVMEM provider like what BCM5301X does?

Yes. The MAC is in the CFE NVRAM in the cferom partition, same struct
as on BCM4908. So I can do it like bcm4908-asus-gt-ac5300.dts with a
fixed-layout cell, I will check the offset on the board. The
local-mac-address is already removed in v2.

> At some point we will want a dynamically parsed partition list, does
> bcm63xx_part not work here?

As far as I see bcm63xx_part only handles the CFE imagetag on NOR. This
board has NAND with the same layout as BCM4908 (cferom and two pureubi
firmware partitions), so I think brcm,bcm4908-partitions with
brcm,bcm4908-firmware fits better. It finds the active image from
brcm_blparms, I need to check if CFE gives this on BCM47622 too. For
now I boot only from RAM, so I will try this in the next version.

Thanks,
Wadim
