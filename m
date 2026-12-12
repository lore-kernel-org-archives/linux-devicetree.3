Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037845;
	b=bZrMT+Wp9OfJhpyU5w9VShWs5/1ratk/9e25OhupDsmKb+YUMwuQcFzP99kSXJH8t7Bi
	 NqqOPZUkEXANpb885cGuWYtJeXmLQZduK+ZU+12UXFwBW3OnttWMkyw8SdN4RUuefpIGB
	 2dbmpKsPKUY0/jBkbX4HnI2v1BKToyMQrdFjFhMfApdddlNxY5jnXBf+v6IHLuJOcpajn
	 2g8gaBahlB9ernKI0uqC+BFcCkZHhBTox2aW07eeZ/9Ss1VEK/nffWBQGm3w+h150CDqk
	 /bmA6PBEn2x/W+atJQBdZVxMXPi35QGEKt0sFi7OqcYx5XI1f28azQbkFVuxfgzqdhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
	b=vMmOi/tPDQLBcJHJ36aBmmhThMk65BDFeXmP016Z4GgreLPOYdu7AWABedvVO6vJuP6+
	 jM6Usrbg7gqtMlPADeyYZ2UpXpP36S/sWqUic6IAU8mfraurogzfPaHI1QTlyybRaTy12
	 943/JaYVuHb62qzfm4k/bBMHY0D9S7t6oqYpX4U5w9JfCxps9Y4DtsVzong9H0qyGCuXc
	 WFLO9zLShmvxujCCuKAtIOOx6iE+cbnoD+PytMDqJKEimWhv5awcZdRA5nmLDl9sds+xi
	 rsUh2/MnQJeZ2FcDh1ePJpky9oh+PezjK78TU+VepcEgq3W0METbZvhvyck8AikQGHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stJ8ne6U;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69846606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 01:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69846606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stJ8ne6U
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8629ef48703so824611a34.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 17:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037844; x=1797642644; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
        b=stJ8ne6UB0dGQYh8SEn5lCdVU9KvToqiHzHBuAJjAvGiYTMrgPdKdQxP6UTOH1LTtH
         6+JTzl+AlfuTcHtOMAtpO+7wwUom9OTPmVqsxA9KcrMU4Kc8PRJbGlsnuOA1Y8RIBJuO
         2vqNmNIxHfqtV129FT/Y8KRb9Zic0fIN1aTh1zV6/8Bbgj2xyaz3nt2pSmIKv5NhmFmG
         hHQu3nFt7G0Ngm1OCcV/MAELl/bXAch2Z69/LfhXmvaltgXPdTU1N9ryOAY1q3sXFrpA
         p2hfZcHMg6VN8bvD9mFTOejwcMnc5ZdNaD5ySNpzii8OFHFdjC19/IOflWZQreAl9oKA
         iITg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037844; x=1797642644;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C7tAGgDTamJyOo0VCTiRo9uWYSmgakwiq+OtAWg1dCo=;
        b=PEo39JYLxovKB62Y9xLzPsuEFWmGSJ4Le+O+Ud0PH/5chojQnfAQY4lqiYZcTQtN7v
         RfdvRjO7D+BrY+LxhvxOiFf9XjG0eevVlB3DFv8OaHYrnlSprpFj0WEbC54ELoXBVy1Y
         D/qlqIfCFO2bJDa/WfbctnPG6cr8UP+1KsuWqeS4Hs6wnVd6hqbxMM8Ut0nc0TXTZRjc
         Dcc3c1uYQFRC/wpIp5TrMzXh+o9cwe9Fs7LCOOCkyUeTLdspFYlJkHjyr8pFO0Nj2b0K
         zLN2nNoJ49B6xSohvnWRpYgBFFhvKZW8frkrCJ41n5Suwwxmudpw2QwegD/VKmkLDMaB
         oj6g==
X-Forwarded-Encrypted: i=1; AL+hErFsOWx6LDIyOACxbgt7l97ooRnUKXNXACxKdr0H7gF2WZvgwtfCq9V7hY9OiYPoXzWGbqpIoLmfYfxM@vger.kernel.org
X-Gm-Message-State: APuU4Z8WhZgr+5euBe/T5JVNocZH/zVrfGg9vOgRXzH1Ub3tvHl5cPq1
	zLeRoWFYYF2hoFSyq80h4UpEYhnyZnQov1qxULKZhci1CpCfwOkCnfnjkCMk3Qtxeb2tRw==
X-Gm-Gg: AZFdTZfyoziErUau4PpH6tLbQVfKIsPD2QncO8MuRWwVRz7+SO3cyQFRvbeycGDA8Bt
	yK8x/NbYzooljuMxqtoXj4E0L/1M7OxLVugoBBVe0+unxao9PhrGTsBDL58nL9vPDtwI0Eehmi9
	9ShScuVur/bV8V61cBI6gAMibApBn2vpi79KG6pspBADuvb6rKvDg/gfWycSUH8S56ep/ODr+6B
	YEYQgoqZkJOQsj0tY9Et7+XWlyHpgFw6WG5G08l28C5hm2l0nveGnBphvON0jwBApYoL4bkXPcV
	t3dFZwOeS74ICPG/MAu+c32igpEua8Rutwwmi3Os0e47jBf2bgHd0YOX2/nOXEbSCxJAxvefhpR
	Tw5wHXBLqOoOWYf6YYpLGDlMJTlFt+J9+LPyJ8iBOimCGpaPFQQIUgmQ2xfHgVYe4O/gWWs8Itp
	CfxPFhrTKw3ttLj4MOTN2Z+wVPKKDL1GoF3ZYGNgNAVDt2s1eSA1q1QbFQ/HhJsjHAZ/j1ksHFO
	eJeWvoawZvcc7kNwozvkdkswImJlZI8k7bszsPsFUdWghk/lsEKmhW9rWPvaKXMkbvdztwnnLZU
	8NBeZUgG08fLZ453kxaM9jgmZMJoqMsiuttiR2hFAvSwqApw6dnaE8BnlUwD3oblg9NlVx7B1lZ
	5taYKwusLAsw5WVTxWx8E8HGa0PufwkSAxWFv2BihYSYlf7DQy5t8Sjqo9VF5
X-Received: by 2002:a17:90b:5690:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b8ba1c7373mr3917757a91.9.1797037446748;
        Fri, 11 Dec 2026 17:04:06 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2400:2410:bf75:9000:f002:185f:e0ac:bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm4460657a91.2.2026.12.11.17.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:04:06 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: broonie@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 leilk.liu@mediatek.com, me@adomerle.pw, Roman Vivchar <rva333@protonmail.com>,
 devicetree@vger.kernel.org, linux-spi@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible
 for MT6789
In-Reply-To: <20261127030542.11696-1-iasnezhkov@gmail.com>
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
 <20261201-futuristic-complex-koel-37ee1e@quoll> <7OBf8-EX63pSAPtqHY5XnBUbcG6tlajPzw45yI-jcCFLyElAXEW_Q_htwmvm3IEcsqPdThsKP3EabLGgsLIO88SSCwdDVxzrNPLLgB3F-Cc=@protonmail.com>
 <06979e95-93a6-41a9-b1e7-019fdb01d721@collabora.com>
Content-Type: text/plain; charset=utf-8
Date: Sat, 12 Dec 2026 10:04:00 +0900
Message-ID: <179703744063.99178.14380896636830179432@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Hi Mark,

Gentle ping on this v4 binding patch. It has collected Krzysztof's
Acked-by along with Reviewed-by tags from Roman and AngeloGioacchino.
Please let me know if anything else is needed for spi/for-next.

Best,
Ilia
