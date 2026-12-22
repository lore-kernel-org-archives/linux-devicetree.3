Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797955791;
	b=xepHZh/uwiMqU00Wzt+Ni3j1L7RKwCa5OeOcOAGh+BHYael/fTFE/+8XnQ4chgTtw0bp
	 veK+DV0GslHhYAjWjlfBq1o3Jb8AgYwXZjmhOr0iOoePzxstcxXHw7qUJ5w8FilHJwpnx
	 RNlwW95l0PoDZJcGZmGjtcDNSIZ+tXEfbnWRv53+RETTHk2eVNkO+PxQM/fbnk/uO4hIU
	 6zRhRzFMP7h/i2i+adsOVyGx5NpwguzcFe8Xc5+Z8VNMQrJvf4xZVw6PskUA2RnGihMu2
	 TnO/kMAcQFdFpw0Z9Sg2MTtMO9wfYvFHtkVk9IjZFos4qG37ZhwLW6lTMbsEU9fPBjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
	b=kfe7NEYYk8AsPpcpfQmS0H01ytJYmQfSrWE2dmM7qc3anOhNCqPrfAlI3e2iOZqtsH6o
	 XdkM7JGrmE8b5bKnNOwIRZZui+9Xgrjx8PeJ0PZjIro0rqhrJNB5T8aGESF+k781/vWRs
	 hal4JcR94N1kafgjE8SA7ZYo/28MGBH65VTRjj3L7FjI7tutvslElJhVNbXx6tvRjKAr4
	 0VFIYvhChzXvSoCi3vbQUo3V5UOTdt3jYPebqKx79MtAWWcProryoK4ww+ttujuj0lcEq
	 7KowuiS2mWkrljJKxQR095gFCU8ZfHYK1v8Im+ttCYp8YpP7QCH0vbvNXda3o/6vLdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW49wG0y;
	arc=fail smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26D8606A6B9
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26D8606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW49wG0y
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-518a783d3ebso117186fac.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:09:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955790; cv=none;
        d=google.com; s=arc-20260327;
        b=ApAh3NbLRDugHVaiD+q285j+xZ+eh2KtznN6DvFwppBUxm2lW2TDAEhqEilluweP/s
         MWyAA4mYwuLkeygX3at/VRaNjtU3LWe0PKtbOnwAuClFzC6LSJOf5IIqgsgKX440r3e/
         Ce4WSJcp+EfK2HEkSRiCmswb/HQ6Yt0IuJ52zkBsNWXumV/iPFKYpa3Z8Jqy7yBeR79g
         zbgLQy1GnY2tLKHHidIp3dmWoFmkfRlQKm1JgPtGakJdZClaL9FCem0lNt39C3mVoojC
         fl7XmDUAHW7VYyjn/EyqdOZnFK3uNxy0wMVOZk9ApwPOXxct6RF41s2uT076Oy6TkNW9
         GMYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        fh=G7fICoHwvgSqOh7OGnVodnEwTJrEZuD4U8qjcjD6vmE=;
        b=DeZ0EHvgOFHo19UyMy2zxYQARx0wZCn1BPLp2wyZh3lJ85RKYRYLNOqTGlCOFzhxLT
         tnDl3V5SoEH6h2IgDWAdUlBCzES/1y1gpbZ2CxF1Opd20nVSXF3GpI2SuuyvvdVJHREW
         el/mAyP3SFaxL/MMirCJZAZgCdoJXROZ5rrI/X/7MXV5DjBkktiW206VoD8g1djEO3xf
         VKRzbAo+Fw/V8cmjjhddWK1j+ThbRwosGbNiA46+Hg77X5xKk8vzotmUV9OrAR/Mh8ve
         QcNw9QjsxykwRaMavXY79FE6ypgGQ/En1RtGSsPdKU6/qLJxPQh11J9VJLZqE8sAloGp
         lJZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955790; x=1798560590; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        b=aW49wG0y8xMQnPt8g3fUWUZXTQMFYbuK2ehsV+q7pPIW6EQT03k8niqeZ9Yg6OZzUR
         VDTNVZQle+Ytw7ScNe6YmbB/lmNAz3Z6Nij+XQtCrwGCqDWStS09hZuRmwjXcQNHqCl+
         O19OU7bFfix/k9tZgu6NsJj0y4WMp9sBXzWMjg3T+40iPFuXqC51rmIfMwd+U9xjUTzV
         Q9hs3iPdZ3hiaCvLtbxB9M35tc4O/GDAu9PUDIduIycfQpp9MRNhvGTkqHjmOy/P1wqk
         LasfPMy51adj3ovCzDUd7b3YZ2RHKI+EXkOhDeRsdTjeY+/pVFD3oTsdiLuxW2+DS0uQ
         jH2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955790; x=1798560590;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        b=Txgile2YCdgRO1Xyl8xFtvbdqFZAftXYimv0b6ovIRU8+mLkuepFBY+6lM1UZhlb/R
         fSYR3ZhYda3tNqXypocB8WFoEXdMtOnx7aUq3OrRqecFGVqx3jpaVK4tj4zuC9rlg4uu
         eX2dEzoCRiQAsktQIp+CMDV8VBBAofHd8vM8fVjmOPm5L0LcQdDm97/XS1wUwYxxP3s+
         iYWRVtmc0XXRRy/42vrT3tga+aZ2FylnDaDhyPE07G7bE1ct1fS4fuwS5ubIr0ctE6rn
         IWfS1FGDBVqHUb0fUFRgTS0un69Cz9JUG95Igz8cwpcfVUd2iHS6itYv11UP/aCyJZ/P
         B0wg==
X-Forwarded-Encrypted: i=1; AL+hErE63oka95xD7qMWU4a/dMiyQwl0sOVcwUQmXfRG1zF2BN8lwliYPpfLXsws7vvvaR6/pwfob0qdw2dh@vger.kernel.org
X-Gm-Message-State: AB4q+uG5/o0YiJUsfTAjjDU2tdMcMXpK2alL7/EGWim6IBOgIUto1Y2Y
	d0P3lwzsdXGhUp0CnHZ6ox8kMwBCnqjLFMwGwBSSK6qXPnh6LUK3G0cBXNONc/ekQsTbDLQuW/D
	R2aqHGsxqfnuw6XyuVYKsu8Dzg3oIbdI=
X-Gm-Gg: AZFdTZf6C9ZfiMCrwuPfAUr1LC9nWmOoFZjqtmhYY3a7AOallJNY6g8Zl5liz/9H18q
	d+zkiAWTQK94OvleypvmBqLTdmdJzGNlBJAOfC6WZ2u8BNWw+Rkzj9NUN2pZYmtyF5FuMtMf4gw
	4a6W5sAay1bnS8OKnWI1/+JJAKiKnl+D9PjvAsZgDmax5adIWOsnzedNyyluN+DFuHoMJx6H05w
	HhwkG+IlqihM12IVW7kXXs+FeMN15GMTwExaZuok7fDoBp8uXcnPEqkxZemok15orssRw957xYn
	gFxX2XLCCqMlgdK1WsE89jN7h4PrQgmK/Qp8xlLK87chVwGVXfoQjH1OJuf14bxyrsE7hLoVNYb
	DF9OrN8wTHKz6DY9F6LciwyDv3Qw9DFcutEkBALNsH0n0CC1P/z7GrcJOeA==
X-Received: by 2002:a05:6870:c49:b0:519:92ce:7814 with SMTP id
 586e51a60fabf-51a79a87899mr2183516fac.57.1797955789720; Tue, 22 Dec 2026
 08:09:49 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:49 -0800
In-Reply-To: <20261221-therapeutic-amphibian-quokka-f5349e@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com> <20261221-therapeutic-amphibian-quokka-f5349e@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:49 -0800
X-Gm-Features: Aa3M54oh8jbjJxPL1FrLJU5nwPnjN819ToWCsnHPIlNetXECTf1lU9Fm6hxVsEc
Message-ID: <CANiBRxfy6OV2x_axsYo=QWq45tKWxCQSxwwGNAS=U-oiW5rnJg@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You should provide all the data of regmap or just re-use existing one.

I reused the S2DOS05 configuration in v4, but that left a duplicate
of the uncached S2MPU05 configuration and no upper bound. In my
local draft I kept both existing configurations intact. S2MPB02
has its own 8-bit regmap through LDO_DSCH3 (0x32), the end of the
common register range [1]. The entry at 0x65 is variant-specific.
INT1 at 0x01 is marked precious to avoid incidental reads.

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/include/linux/mfd/s2mpb02-private.h#L26-L81

Best regards,
Jiang Tianyou
