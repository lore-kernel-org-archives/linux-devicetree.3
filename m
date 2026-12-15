Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351041;
	b=lX+KCQyg8NW5WeL0VkD5Pgk9jSWlbclZfT3iauaH7011q56kCgTyPgeCQSfNEJlOuMBZ
	 J1fw5NuwvKno8pyOABmlKyPIDfFL/iFdsxvktRLkgft/t8iVfIwjC3l2i8YpwB4905iUG
	 SDN22ITGSZErOO4UzqpXUQpbr57SmPzKtSNUW8dxpaIdtQUpj1s5HHWkTlKdVuW61Cid3
	 exqzD23G9GVL1uDKYxKF5R3AxEUBkMPMNuZUpjdmlZyRQcxUgBHn7jTypK2a1qtQEzJEp
	 JVFG/dL2LgLhotuf336L6GB16H5bA6Xkc3nQnd927kG8kdK5bqiZdk1b6Tb3ZPvC3Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9jkweRuu6IrtqlVtyZVU6MwpCIMopcNtp9DmIQyb7C8=;
	b=ddQ7y4NnacuMUpZ6GdjMvOaPC5nZLkujGIFi0YdHDhGTeLVz9RcCLtoUikOLQQGCQNGZ
	 Du8OQ9PUFz1vKXkYf4CNvAHBoGYANB04Ksj0NBGO/nWJS6vCGFoDODGmBIdEBpoH9YA6K
	 EtdN7s+HHkl3h1tmM3JYLVu0sZEVllfZ6kNmHDelLaireyYDYzpg0YJb2lAr1kxVYfSem
	 j3fjT04TGD7dA8FrDMUdVa7ywiZYP91LJWAMkGW/XLEqxlKNwcCdYXq9KoZcZPq2twLCC
	 JN9HRCht+kZ5HBVzaaSd3qWcovNBn79jdksvITQywEiWVq1vr6AyNhG7wMPy7tcDEqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4w1fR8m;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79097606A32E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79097606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4w1fR8m
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1360352eec.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351041; x=1797955841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jkweRuu6IrtqlVtyZVU6MwpCIMopcNtp9DmIQyb7C8=;
        b=T4w1fR8mFWa4Rk1+JrEt8gqZdg0iPR+bKhgkQkuxJJb0vlCrZ49Z7bk9emqdCOKSkl
         jjwFzaElq6azkPSvMv+i054oBxHfx11nSl2D1yfq6obEbe9Xeu0t7IgczgKaRs12eWK9
         jRNV5ljrVkBuYh9OQ0xexRntKCw3oXQBt91yvJ9MEvk+6O7B9/dg1mJb4Mt/wkaDk34r
         sl0A4ijoH+2KdXs3YX56M5JDONcffXLugpZib8asKnToF3hw38W6d7ddp/eRY5oxSIdQ
         oh0rNJgN01oYJxUdxmH4VOZ8N5PbVTpbgAbUCgk0mWClxGtlsZX0Wt9iPN7U5ld7oVdO
         +4zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351041; x=1797955841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jkweRuu6IrtqlVtyZVU6MwpCIMopcNtp9DmIQyb7C8=;
        b=zkslQ/gr8Sfq31DMWziGOfHmhXimgatlM/wcuTvUgub8Fe74ydqZm9UzOQSmizjoga
         VnePU9IR0JJ/l+nnmLo2vi/DVkP8f7BUxQlxNUqs6yVNE5uAPszQ0NqXpCM90jGVzr0H
         NRRwdTRXbhvBStgeo6EvT70efUJcl4MrW2WFXGK2Ke50g/r5JNav7Fe19me1UA4zgzLu
         3z9jx/p8K/rlzKnq8dlt+P/t6w68StDmSR0gXTX+fRxpkdbCj3KYiSMjJR6qg2CB3qAS
         BJmoPg9QQtYHTpUZbhtifY9vV7klNsW17QwRT+xDwan+loOVaBnv5ot9pmep6FklTqxv
         kpoA==
X-Forwarded-Encrypted: i=1; AL+hErFOvQXfTIr4kpN4fC3frOlD/chpuU54zQZclzPpwWi8bSrUYwJVN/kmii/WeBUOrvGCa6Y/KNcRrsU/@vger.kernel.org
X-Gm-Message-State: AB4q+uHscQqj2ehUT8N7lHmV8m14/K/n5K2Bg748iVoexPUVhMBtrTeA
	ak2RiU7sEf9vxnv1HrcLPeB/WVH7M2mOHSGJdGm050XQDOSrHJP9xfRf
X-Gm-Gg: AZFdTZdnB87Xs3UVX3XKwQzCfJWmulO+xZbEpoA3GXM4vhb7HPjDEr4aLuE+uhG8KHv
	XstBD8FXwXQlRBzD9NjSGMDiXEiC2xagQPu4gN882DHozzWfN5fYcQlwO2EAQ9x2SCt4X6d0mCk
	/+v+aXp8LU/oKTVXiwzL8ATDi0N95gPwIFR3+1VdTS0RFqNNQZfc/QQpZ0QlOkClhlBJfur7kaK
	Kq1y/LD2LFZkjmsWTFK/qtKI8y9HuKYz7dGg5WyoEC+3x+T5q+LamulgM6W9kydTjKYV0BtTY3t
	KuxIf/DjIpTvo4THeIZsLMPgSX6tEYQrQ/LvIbAcg2uEcKBz453p3uin6v7T+LPQjstKvZaB17C
	7qg3Qt+7pBDlpYDc5aH7jsku2Z1nNM1KZM6l60grZVCQ0nV4HfgMleNvABpTc2Oi3un+x57+0/4
	WIM5IQ8ZKFrUxM1eL9VSkMNKaaHJeNpVuTH+SS5qO/nD4k0ZfpIaohMuxTKlyw+qvyU3KnoArLu
	Yn7t2gd7q5M1UpundmyxTZYCpzFJGT0iyHgIke1Q1F964WS3h+pllKXKa1kGEsuhjPl7TPKesTZ
	XGd2tp7Th0MG1EDiXeBtELkF5RBQOeeuk+8tVvq32lvoWj9k0/RGyGsb7anGoCoBVbmxAXq4H5U
	=
X-Received: by 2002:a05:7300:8ba9:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-389fc4bc94fmr11792664eec.0.1797351040525;
        Tue, 15 Dec 2026 08:10:40 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:39 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/8] power: supply: bq257xx: Add SC8886/SC8886S support
Date: Tue, 15 Dec 2026 16:10:16 +0000
Message-ID: <20261215161023.2055073-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-5-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-5-jerrysteve1101@gmail.com>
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

Hi Jun,

On the SC8886: the charger reports "Southchip Semiconductor", and the
charge voltage is set in 8 mV steps (ChargeVoltage, 0x04, = 0x21f8:
8696 mV for the battery's 8.70 V). Details on 6/8.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
