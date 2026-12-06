Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576280;
	b=P7Zicqw+NGEsCT9qYXm5NN0/lL4fJKRJ9A+e/TAlA3lTSfjGJCRfBFvOGp/A/UnTlecd
	 K6zU8KdFMqLey6zcZa4d2dtYbnG8wcbNQ/bu/BXlzkwWP7EpGG8maJATjH3ZjjvihGYR+
	 wkgTJtyaQnU10teruUyu13CmS+bwhrd+PkojH3ad9WP+SMZyfiGceCgYaTso9bZjhVfqo
	 yT3CB6zVrSoErrLxkpOThdvIX22bl8kLQRxZmOPxCHWQB7I4hodD5CAoKh/1rZvRT1kmW
	 Wz+RffqOXiZx4EI882w0wafBwas/SSfqd92JPmW08MTxypVUCMcjieMIxaCa9WyfeRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NXfAL5JgokjlV29Het1vff1KFyJItQJ1TV30bC04ssE=;
	b=NN3UcWiGjpudZN24Pt3Lm2zFWWUgMv2s+aLSqPiS0AwKO7S8XqOS7sCIzd2+xTUwmnyh
	 R+RDpxt4Nvc+gyaxDsdeAGMMGxGxwcW2yxB+s604JtzCPUaQyn00yFqcvjA7m6HSDdej/
	 n/yC1ShrQ/bszihAeYAM6u1bCDs90mcRT2mdl+o0TZa7G08oNCgaP6HSfkZ8dqbJfn15F
	 /SCB9+pHHtUNfEPNIPv3ust3LogLGmu2r8QGPLriKzLx860/5GxDyZVTnQPhRLCTXvt/i
	 nFY7pB6fKMXdGhGZTYdAqiPbzkzyAaD1raPEoKqx+GRHWxeBRv4ugne2DDnvX71DinA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JR3NAkga;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61560606A33F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61560606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JR3NAkga
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so1311476f8f.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 08:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576279; x=1797181079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXfAL5JgokjlV29Het1vff1KFyJItQJ1TV30bC04ssE=;
        b=JR3NAkgaiWFFlDix82XpkolJXJ/lRMtcxWQUMW5XXEiC434d4t8ouIjE1ogqpzWYXN
         So0XCE51Fzzy4jK8xriLh9lG2p7a0pwhxv9kRtk7kF7JMBCOXViE1lmHUmclTlfF5TKk
         quU29ts8ayX6TmJgP/FzXtCkKS4/Iz4o6T7l+qYYnsuJ3k040bAtoMHRPTBull8iAgDb
         X3Y0VVFzH7GeIlqGFdm8JK200AI3PDXrlKFd9QNnciayFeS2k3YtlAliYlxYzm/1nhvF
         9BYD4W7JI+DkmtGAfYHBvVcA7oUg7NK5T2ZVWK40bAk+RVfpmIsIis6eLLShr9CSbV4P
         TJkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576279; x=1797181079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXfAL5JgokjlV29Het1vff1KFyJItQJ1TV30bC04ssE=;
        b=ELN9NRyRSpFQiuJZYktmk5OrBUe5203WGRdSMKEoOcjHAp0Hn91rFXCPqGq4xBpTmQ
         5xc4rhjbC22gnSIUno63+yUtCee+z8ZWyEJM9MFbcjx+Hms6+y083cf6au/ZwSh47L4X
         4q+Jsab8qfiO/Ge1ZLA0qz4CalZ9XjLZqXH7N3n0+f0kZr6D9joka+LUw0qwnZ+G7Gk9
         6X523V9i+B05mGkc29N2XS7sE0qkjYVyylM+GQQbEoBOGSPIQc/IUS6Uq2mOsf4UgNNU
         woeGr30DjqKi4y3qOsVekIIFz9QmN0PQ+DPFlRE2YJg2weiTUg8dfut/b1DTcRGY/lOz
         OQTw==
X-Forwarded-Encrypted: i=1; AL+hErHrb+D40kE4/qHHi5N8rw3f9j09fW23Raiwn5SRkzMnZ2QjWXYDmEVQL31oPLD/Dmpyy12AEvtVFeKk@vger.kernel.org
X-Gm-Message-State: AB4q+uG5y1oHy4FEjh1UbUU6X/20MrPdSzcJZhzg78Q+ca0a+DpeoRGT
	/RO0MP8H4Z0NDSSC1BJlGGmQkEBgke4YuGbudCZ88jxLQPS2YYiU0/cJ
X-Gm-Gg: AZFdTZfs59aiTg72nQ3hD/kU9rIu+0bB3VcFXF6Mhfq/zOqbeyuaIMOv2K51NrlRT6Z
	I27y0yvEP9SUtMm5sNaSzfHYAKNbo7197+2wPPK5NZzcRV62WYeCcCTKmdo/80eo1UlhwDK9JT7
	aQn+5+0+Ov3o2WbnQIS0nNRCMkAZtha8C0RNc9FOtVn2RqzNp7gnLt2Emf8cbfNRJL7+i3XP+Wk
	Zic1pmobz09SpW8V9OxaLL4qx/jPOVSOXuXy0FybvqSHX97smvUTRrx9umoGbpavsQPuhAXHkQ0
	EguIwRmsdvdmmNLouyzBV7K5jH+6Il+sC4XB7o3B/vyHAHUoS+z+y6N0NbARPTJ/+w1CZfBgJAY
	txgcAdgZRmvjAsU/Bc8fYtdX/Dnrug6CYQQphVbk1YCiZ/4yXX5ywtvdFrY1QcPcTIg22uJiE2a
	fMbMscZnKHs9lrMyUSTEIbZHHKT48pH3AxoqzD/Udon8UgI860pPQz/zXjqFnprX6AVKXsRjpqq
	Posa2JEPlIgwlpJnXAzls8cP7flqQNu91y/9CAMXqQCXj7L3naUWSgSCGTQC+pJBhzW2Moj7CVy
	o5LlMgAujBIj4qYFxJVIbBHmRw==
X-Received: by 2002:a5d:6f0e:0:b0:4a7:a7d2:eb45 with SMTP id ffacd0b85a97d-4d1ebd964b4mr15209599f8f.44.1796576278691;
        Sun, 06 Dec 2026 08:57:58 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm17248991f8f.46.2026.12.06.08.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:58 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Sun,  6 Dec 2026 17:57:55 +0100
Message-ID: <20261206165756.71197-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSVZ+NbE62q_3SNxzp1yXk5CH=ODVBk9JmzWukv0WKp0qA@mail.gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <20261204143652.386911-2-wafgo01@gmail.com> <CABOQOSVZ+NbE62q_3SNxzp1yXk5CH=ODVBk9JmzWukv0WKp0qA@mail.gmail.com>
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

Hi Jie,

On Sun, 6 Dec 2026 at 15:22, Jie Feng <hjf3108@gmail.com> wrote:
> The block does have more interrupts like the WoL interrupt. Based on
> vendor sources:
> SYSPORT0: INTRL2_0..4 on SPI 96-100, PHY/WoL line on SPI 101
> SYSPORT1: SPI 102-107
>
> Could be added later when more functionality is added

Thanks for the numbers. I think it is better to describe the hardware
complete from the start, so in v2 I will list all six interrupts in the
binding. The driver will still use only the first two for now.

Also I noticed the example uses <&phy8> without a node for it, dtc does
not like this. I fix it in v2.

Thanks,
Wadim
