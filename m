Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576272;
	b=oTn1lzX28zLI3PzLFkJgLDKUUbs80sI++mrkO4tqkmoOeFO7D514I4/FvlSxRbz2x2Yd
	 I3/yVz5QGBXWJvxagZdCkdVDGHpfPJGC2/iW1//W2Du+WLp1CAAl+KMKLG7IHccwIMWT/
	 R880NVFIl3bJZs24oVkKvjvqXe/WPVbyXTVoM7fQiK61j0dYoCEFyz++OVCGRq80/V5rb
	 1OUK5FSoWP+myfvfab7SNrzgbwGK/2f8kfeuZfDoQ8gbEUKbxcE6lKsw6MN1PQ+miD2gq
	 ClexIlGIb2klOq2no8zlrKOUM9ywMLP+7dpDwTlmfOpRFcC8sb/yIJvFhRm4oH2+aiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oNEw0D1T41IUt9womQGHSegUN7AnaRA4UV3BlbkoALY=;
	b=h3O+IW2fON/rYxk2S2OXX6tlhgIz3wgBEaCc0QZ47S2n0q5JJGmkWUrEbnFD23zGJLeB
	 kkJDGg2beo7IH27RZCp0jKDhMDznm5FfUMw+ofy/LyoyBeo1+JWsuLpmZpHLugFX4f9dZ
	 CixTk55rZrb5bB++Cc1na9tNoPKlom7JsM86D3nC0cWm2MH/gJfpIjwtZqPY4hJqfprkF
	 +1ERXvNmjSY2VepFpVF7Hk0BVvcyI9/LWTYny/lTN7ZfmJlpin4D2igzt/yii13z9AU9I
	 7GRVxcrLxJ+bhjoUkEd4W+5053SMryZTq0z60kFiPX88xsjfshmNdy0KXxiCAgBl14g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYqHnOMi;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DE360A260C
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DE360A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYqHnOMi
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so26328185e9.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 08:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576270; x=1797181070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oNEw0D1T41IUt9womQGHSegUN7AnaRA4UV3BlbkoALY=;
        b=zYqHnOMi+w8Bp8Dt5+voXO4Cq8dCTvXZTsbJ0W4eNNbWBneGRR4ECeVOxliaXzDBtm
         j8OHz4r/Agi6XQPcfxyYXeNNAswCzAptsSYT2kY0l0owYecJCcJm+Bg2DOQusgOLRJ8M
         7pJdfHxR/J/NLPrXWrM++YqJph8Q2wZc6rAvJkldaljl5vfkrkEP392lU8hJpC8wFBAM
         jelL2bwDY96M1vFItaeloO1jZsgJwRg2ycGq5dlrJP6gzeGN9jWiqiLsskfX9hQx+dv6
         3VR4HvYGIQcFUMVLCg4D7Uf2Y3eWjdAh42VlWoznHeiliYoq6ZmzvNUQNrIuigAIXq4p
         nrWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576270; x=1797181070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oNEw0D1T41IUt9womQGHSegUN7AnaRA4UV3BlbkoALY=;
        b=koDD159hQr1oi22i+QxqRxJkdMXvRsNScKZJ3bm1B2mMwbLQkal0FQf7/YqfWRTwUC
         M3O4+gCC7/fH8ZsqxxwlmCLYT9rvueoYdOh0YRTjqOhZdYbvC/0ax0Ol+0afijhuIzj3
         Q0ZRgnPcasqa00cTgF2wXgNmVKZ63ElhefKX1tkEiCVbj3Uh2h7M10rV8vICycEFpZ7K
         rLru1w926KGbDqhTHlQ8XR7yjuUqFNvVp48FA3aiQUPifNAyeU7WmdFnRZZYLS+dtgiZ
         pB9RELlDLbA40+pAjluTp8BqNJuRB8nJY/X0OWFI/aw1bAQvrHVZ8QVyfZdXnHzWQZjQ
         RMxw==
X-Forwarded-Encrypted: i=1; AL+hErGhvmEj4v2XdKiXY9ius4G+tz2dZVNcYHJSUqhKV8QfKaaIf162HykK6p9H8C2t3lX4ItVywCxtAh3M@vger.kernel.org
X-Gm-Message-State: APuU4Z+F1GmAOaQI9I+XyIgFYd2aE8XEZOYVOcxeLOtQXWwL6Lz71CBt
	kGz1y3T8FIGWF3VJdvcaU6YkrChobeEleDYeelWf5dMiTMil80EiMXTslViny2D6
X-Gm-Gg: AZFdTZeJPWEH4JtSLcQEkX6zhE88uTR7sBD1HdKlFPGAWPuUg/xwkMII+SWlYy3yjXz
	0SHQYB2jUtndJgMtydu12cLl0E5P31KCcRvjDP8qVaYk/naAMOO7VOw7qbxZJUurA9jQgcjNy3N
	nMxeBYp2MrxtHcEoH/lQEnHXHRAIqZfpl6evutahN9XoBWct9WOvSVYFiuvDp7TiRtudfOThlEY
	N3onDukl7nflS4YIWD5n0dwIhDCpO4h6wtL9qmgbHbE8zi3V38QN89uCoBbd0w24cyL9I9St52V
	riYOVcRam65+dQil8SV2xEbd5gXelgLVi7YdIPWRgrlP8jI7DmHRnbvPYZhgAnsviBfAETQXfFZ
	V/XkOzRmq5x2jpZwOndq0tk2Lo7094uV7f3/xDTMo4eT5DsRvMn3QvaHgAV0VN+khnSff8C3r4X
	rHOtXYCX91+KtNhAFtRdaMH3jqrbAOxkR7LInj9SoCOPg7GEHAEkDPDZD2Y6uvgTymqEGCTHGio
	D/7QVK+Dy43Q964NcdEYmcWIgWEPMH13ydkqv5P/fvbGEXcP5vRE5cNVot7zNMZEQsJ0vBNVhIA
	0cNBZD4NsJeCfNgawFJ+1Y/EwhyWZixheAqOw7ZwkfoYESGxAw0JnRrzgHb6HYTihVVZShHqhw=
	=
X-Received: by 2002:a05:600c:1d8e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bbeb89ba77mr165361865e9.19.1796576270452;
        Sun, 06 Dec 2026 08:57:50 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm18472648f8f.18.2026.12.06.08.57.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:50 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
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
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 17:57:44 +0100
Message-ID: <20261206165745.71153-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5d62463a-0a8e-497c-92d1-12b8d513c110@broadcom.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <5d62463a-0a8e-497c-92d1-12b8d513c110@broadcom.com>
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

On 12/4/26 19:22, Florian Fainelli wrote:
> A separate driver makes sense here, bcmsysport.c is an older version of
> the block which does not have all of the features and the register
> layout is different. We could consider creating a sort of UniMAC library
> at some point to serve all of our drivers: genet, bcmsysport, asp2,
> bcm4908_enet, and bcmbca_sysport.

Thanks. A common UniMAC library sounds good, I can help with it when
this driver is in.

> Are you going to add support for the Archer data path as well?

Not in this series. I would like to look at it later, but I cannot
promise it now. The Archer parts (classifier, SPE, TM) are only binary
objects in the GPL sources, so I would need to reverse engineer them.
I think upstream this would be nf_flowtable offload like mtk_ppe, and
that makes sense only after the LAN switch (BCM53134) works. This is my
next step.

If there is some documentation for the classifier and SPE that Broadcom
can share, this would help a lot.

Thanks,
Wadim
