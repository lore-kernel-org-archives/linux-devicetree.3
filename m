Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551668;
	b=dWTmbPJi1nDb+wnLJjT9T8v79MnAdJGyJC8j793sjj8iL2/JR3ghL+sakjGfiurJpXFb
	 xNqlILrglWiquI/fpLKVKGL2Hm1F736Uc7tXwOgcliM6dAXdI0qOAPWijE2VhI7h5S7q5
	 TBTP/ubIaByZQVMw2UMANK+aBeG6bgo86ROXkOhuFj0QLxo4DFUCss2NH0PGecgc66JYA
	 eZ84rOmfQPOQYSgPMXultc8Qney0m/crJ4fpOsNo34U8tb/Hd3g3Gi4f5mLYXrZqpJ+CC
	 PJ6CJHpVfnIFPzR9hMFsPFDVvkBPaZqgRgaqFud94Bg/mBST2Rg0xwK2ozlr/FAGmMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=ZwR/p4wOydpl94zonLVT2ByDf3oLt4KjzKOb1tzJjfE=;
	b=NtNwMrzvrkAoWchL/mPZx6983UMZLfrmRi6uBP2qLRAhDQbjm8QovYmyKG5bmIyZq3Q2
	 WhIocI/6fGk+GJg/8Yw6ibkS2SXPCDmZdYaD1DpeiIsCKjLd+lYo3VPfFdB7ByvuhvZya
	 AKunN81dMTIfgDLzaBNONobmorlISiBT+TY6D3H7C8beK7C7Z/8bNQ2UMiQhq/UD2aoXW
	 kGinDzcLcjcwTHRy5ljT4jGd4DwFBCE1DWj+0VNSNEeJYymBKP0ecO+OU7wOExY2Bdmjb
	 WjYl1Wfi9gDaUWVH6BdpGSQiGLKehle61Ra5zG50fhtUvQnKglhGKXXwzZgD1o9IC8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oLkpnq23;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69431606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69431606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oLkpnq23
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so10350427eec.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798551667; x=1799156467; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZwR/p4wOydpl94zonLVT2ByDf3oLt4KjzKOb1tzJjfE=;
        b=oLkpnq23n9k1P3+uNfdkOCZhxXp4eoO1nA1agC9qHuvKpNv2SVatvWWzwzYkJ3KVpO
         L6vwHukDTJN1+JZP+joTwh3TJzOr6XmQwhLS1d8vRTeHB20BImAZdjDlaa0yhPdzt3GS
         bb21A8YSff2OA+n9hmqHnM1nRWv8uEh8Mxv+CzjsjblABP5v99bS0F1hPjPHeSWKuTUy
         MznNkoHhL7v5GnQxi5/6s9+8wxIMkOCatbHpgglvU3ovBZuGPmw8gg2fR4IqwtCVjmuX
         0F8PFqUACnMbcd8GvtiXUFjfMjgW3HbVGVN7C5MIOVu5xRAeUjTM0cvtVLZGJ8qfiF17
         0hxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551667; x=1799156467;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZwR/p4wOydpl94zonLVT2ByDf3oLt4KjzKOb1tzJjfE=;
        b=q6YIHH/kXm7ff2LS3UXVkRWWVPZotA3gKiivYhnSHum4UI4T6mR2SBUOnB6lLdrcRz
         g0hU4JK3ucLScjr5Yoj/xZRylBEfTh9e1ag1z53O99cDR5gW7601FQKIsWwbQ42j/Sn4
         QUW6kPoFeSw+SjNPZOWM1vM937LX0vosRUNa4mjVLYvePKpp37wyJI5J2OYM/gN2xaGy
         cHoIdDdBramp9KcZsiLHieSh9ulgHPKENKELRREOY6AjhR6AV88GYGfNJre8iWnNtZTo
         oeH/lC4cnhctziPF41MDDZSOrXMClWKjPugWJYoq/3MH6Y3lRj5Q4asuUU9uh2FDfty8
         /RNA==
X-Forwarded-Encrypted: i=1; AL+hErGca1V/Aexeckd5Jfs/0Eppjx2JqNwRXhjyINId2z4FuoWlvUj/gY/FWMl24mu9585FTnF7B/5FDKks@vger.kernel.org
X-Gm-Message-State: AB4q+uEkSiJQ6Zv/ND1LDoXzR2oQv0m3nT2oDTQn670hb+lgiPzSgyT1
	V40zG/wxb5RmUsp2qH1moH3XLcVOzyH8AC7MYtzSFFa9TGuZcjChf9690yfiRqxXylwyDs2w4P4
	WyuCot54=
X-Gm-Gg: AZFdTZes8c/Sl/kdxnYz4B6t6qzex7ArTulQ9TH5pAraiV9hfkqp99hdLTGkvyUI1C+
	/KAuJzijSYgo0BkOVw/4WR6jodTbeq2ga300LaqNHeWAXsfEfhEqcj2NCvm4u48ez+weP4JCz4I
	HVPJ9MMhjR1jQRcWbBVcgkZhMx+SJwR0fQrO6WeUNDFdbVJMkN1LWeRLBZJWMQQmSPFs/bhWD1I
	vuOQki/2Hq/EkBd/5aIBnMygs7sRvbWWZFoUiuYUJS1YmWDjGrd7J5VObfadvwsZJq3kYaF41vT
	ol3v+9gYpymo+wnx0lNHTjqqrC7nX6mwmTVhQf9Meb46TNsNJz1hklOgGn/20dp0Fu04tiYDO50
	L2jApGSlYdTzf9wNCqRe5uPbUgAwO+3nloefqTYyaKdSd/7R2WDUwhg6nn2/lvmO/bdZsgbOHFg
	XnoeDXntlQXWmP5uhgYOod+Z8EH2M1T7CKwiAutBr06G8fyVVxTjNQHLcjcLnt70/X7yNcCXeG5
	sWaNMJAcc+TRdshopEQ7xb/GzAh/I8eXq/cc2x+DYytQZSfu95angDcx6sw5nSQSDfmD4eo2lBc
	rHjO/QajBBcCC8iCLiekl4wgkMxmI0hnMMSrlnnSs/hxUhrEtCbgr2Ph9GG+PjQY5kkPDl1u2Dc
	F2cM+82r2UA==
X-Received: by 2002:a05:7300:d505:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38b279671a5mr32082601eec.19.1798551667487;
        Tue, 29 Dec 2026 05:41:07 -0800 (PST)
Received: from andrew.office ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm46612076eec.14.2026.12.29.05.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:41:07 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>
Cc: Qin Jian <qinjian@sunmedia.com.cn>,  soc@kernel.org,  Rob Herring
 <robh@kernel.org>,  Krzysztof Kozlowski <krzk+dt@kernel.org>,  Conor
 Dooley <conor+dt@kernel.org>,  Russell King <linux@armlinux.org.uk>,
  linux-arm-kernel@lists.infradead.org,  devicetree@vger.kernel.org
Subject: Re: [PATCH v7 0/6] ARM: sunplus: add Tibbo LTPP3G2 board support
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za> (Andrew Gaylard's
	message of "Tue, 29 Dec 2026 15:03:05 +0200")
References: <20261229130311.189856-1-ag@ffroot.co.za>
User-Agent: mu4e 1.12.14; emacs 30.2
Date: Tue, 29 Dec 2026 15:40:57 +0200
Message-ID: <sa6bj645hna.fsf@andrew.office>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Andrew Gaylard <ag@ffroot.co.za> writes:

> The Tibbo LTPP3G2 is a board based on the Sunplus SP7021 SoC:
> https://tibbo.com/store/tps/ltpp3g2.html
> It is the platform that underpins Tibbo's industrial IoT products.

Huh.  Sashiko's spotted another two wrinkles:

  https://lore.kernel.org/all/sashiko-outbox-291584@kernel.org/
  https://lore.kernel.org/all/sashiko-outbox-291577@kernel.org/
  
Sorry reviewers!  I'll fix them right away and post v8 shortly.

-- 
Andrew
