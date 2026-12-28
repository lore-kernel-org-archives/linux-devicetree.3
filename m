Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479091;
	b=wyaQ2tk2uR3rrRP63aScr0YENC+XbNaN/ry3pV/0HMchanNBVTV1xC0bNnUdW1MWq5Er
	 ybmFt9tw6HOT2ZG0hVi52ETSmeJ+MO8SqQNN0z5LgB944SzLOhqvGEtIkzRx6Kf9WARZs
	 D6cCgnjzcu0oWQERCGHHYbWyBQYPryCsOKazIRy/1kRvXi5mO6YAjHayjkUIFKzyMC6dG
	 8qB/8xEGUuiMTO9kiuWtNyy9DscWfSA9V7zO+TB8Uq+OuOFu4aq2jxiW1esf5Cr+WnQfn
	 bQ5u61Z0EblhEhftOMqjz6VLxII+uR79ewohuf1BVMZUD0AYGrPbXfl/Pz3TnEII5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
	b=xr+8G7TSjR14aYEYD/mKC3KZCJZ7nRrsZKtYPKAu/missgRvzm7X7z4eNrEXIKr0Ri4p
	 pGvBksnUZ2etZcSiVNoM9Y6HINw5tCTT+DmsP49GIQ0y6jDhzCiqLbkFApEH/j2xdwSas
	 CCQz5c53qY6TWgamad/R5VouO2zgCC86fHzFRBKru54Q7aAcs/6uCmMXDN1P804sipw8k
	 7Wv++fMTIq7279LvTSsz38YYqqY5J57lPdFTARIrc9h1WfUNgi7w9Teeeg+f7VeZp+Tzw
	 7fbD1vc4xtiurgkMZl68Y+BL79iOKfETr10SfUAKAnAHJdKqXn2oaqkaN/LrYXmPeOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJyZQjwS;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79490606A686
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79490606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJyZQjwS
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso4078563f8f.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479090; x=1799083890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
        b=AJyZQjwS2n8x0DWFi0EqKjdBlV7CiImjTfFYF8cUMD1WHuPSJe0uYbPTkw9RbtAjkV
         Rs1iR2lefQtTJ6hX6UpXQQgdTNJGKkou6syqMs7zIWBWXh3ezIQgYzADz8zioE1mklIn
         QMtd7t9N8Yyh+AbWftLTSG8To9DiCBZUcD+bZqhoV70oZURsCefa+Pp/e8rjvIYMR0h/
         IMocoWZqrlqmRYlJNWS1ZssrJRjer0f7YypZboDxDW3e2kgeX0N1Yue+BY3M8u6tJzaN
         iYktoal864KmeKzuSBVqatZBbEDKYpoK1mUX8vi7Psdrg0i3Lw/Yu1eabnkjDoVLkWEa
         6XXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479090; x=1799083890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
        b=IZOh5SyHCK14vpsq/FtUt6aUKj/qCy+AgkRq2X6XOhgUzMIWox9Z6Nc6OwzovKlECd
         8jA/8Odu1RYWe+rnCKMDBgvBTQ/OCClrl03oTHCFhTnD3Kr+ZazsFof9y3lf1/LqQmrJ
         c6yUafL3WjODkzLS3VP2hQ5BuQsjhbutyC5afEuITrgbhABKYpv00D+WfGEYzsTqGtl6
         X2p5Q3pmUt3YPvatu4bOxZGAYzZIxa53zTbg5MiZOomezTyJI6aLcKVSXJYl6tiHV9/C
         yr0o6QrW3cRJ+rb+LoDiFH4cZ3s0pgnNkbN1X+AYaa6CkRmrLIxQ2CsxIeVEegqHgw8M
         iW5Q==
X-Forwarded-Encrypted: i=1; AL+hErGvEiS4OQ9PodoP3hOHSD/PRa82dvEdnhEBA/fyFGZ4W4VvNwI6ZevTkaVZB9bmCJYAyNdJ8KniDrqH@vger.kernel.org
X-Gm-Message-State: AB4q+uGaOfjM80cfcF9TQt2e4GSZ+w7j3fLZa1DvvlNwu70HpoBXllWa
	/6p4wk7qJWDZi9EFdWF0Yg+JwIKZ6eTMwPA3qYmxqSzp4eCzqqtsZ35j
X-Gm-Gg: AZFdTZceh3Rhd/6tRfJWGMHWNZLNo3UVXwTK1PbHw2Tu4j2wnmBbYlXEAC3a3yQ2P+G
	CMXM9L2fGuM7tMmLlXvc1oqJK47/KSvbl/0raGGRHIcH3v5C5ZtzroEaVmfBUuOgLR307WNglhG
	eVDSUZTmIR5hnB8dVOCeB949c5ffldHCzRyquHp2DIKKjQPbRJdlBixdjkAanLBLtqGAXDoJ72V
	VTpA1dc55glo+WPrKcllsGD/rSHrlC6al3HG+RgQywj5PH3MUtRT2ZijY5zX9nMVvUVnQUJlKZf
	xz4NbEsBhFd3hHT5tstB8f4GEz3+dpGefWIg6KHoLaGq9MP1RBEakWyZl7xf/xE6Qd4y7FXpWDH
	BNz/W5bhAsR//fSaT20hAnGilhH5cmyBcDbpNQQdJPvcSZsm3l2gXKidgROJoB5taICUu2KNFDB
	py9bSxQvZCQRbpDzZ33EPp0mAZj34bAlhpTFogET3q191mjG6+FDA2FnqBi7CQZSoxCDNdBx5fy
	YuOtzbinVGAGvjuu2JrNlyjMPtVOossLOjrYiHLK1w2Hj5b2FZFkEj662f0Nimi9CNSlOTyKvtV
	re0I6Trwu1m2yCGoCmdlOtJwFdp6zr+3XvenrtAXd+qXOOxuW2nkv7kMKY6wOA0TIUfHJOq13A3
	l1An2BQ8ZQnmkmepFK39p0PIaVtjY1EvRsOaHOwOmuA+2Qllfbgid4uZYiFNC2812GBtupI7/WS
	3ZmghCgBlPpvaPPGVSWEzKKvUS
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr19643931f8f.57.1798479089598;
        Mon, 28 Dec 2026 09:31:29 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm59282957f8f.58.2026.12.28.09.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:31:29 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: krzk@kernel.org
Cc: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
Date: Mon, 28 Dec 2026 18:31:25 +0100
Message-ID: <20261228173125.55896-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209-stalwart-flashy-rottweiler-11be2c@quoll>
References: <20261209-stalwart-flashy-rottweiler-11be2c@quoll>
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

On Wed, Dec 09, 2026 at 10:30:07AM +0100, Krzysztof Kozlowski wrote:
> On Sat, Dec 05, 2026 at 01:51:13AM +0100, Luka Panio wrote:
>> Replace awinic,iled-max-microamp with generic led-max-microamp.
>> awinic,iled-max-microamp is kep as deprecated for existing device trees.
>
> typo: kept
>
> Also, please explain why, e.g. you unify it with other bindings or
> future bindings.

Will fix both in v3. The reason is the one you gave on v1: the vendor
property duplicates the standard led-max-microamp from leds/common.yaml.

Thanks,
Luka
