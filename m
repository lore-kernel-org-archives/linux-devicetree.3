Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736638;
	b=s4PZpVwNBJ+5KVgOhIxe6L7OVhI6Go9RJG7GPu9AXdqzbFCeK/s2AVgxs1w9A7nSupBa
	 QnlYplieVh4iyp51pUz59JAKkxwtoqOKriiRE2vNaFyIAQoQsy89FCY1ZtsHcB0JJELGw
	 MFkyG797zNQg9ueOeYkYFlJ4s+GDMpiGDO53VkR7HMpVoIgedWK5HNXqICZ2aBvXqmj2/
	 ahiAGpgrSU63FkSGEoHbiRY3St8w6vGFfqAuE06r4YieJF+WaEkdvh3RCKed5eXzV/XLy
	 rhX8e9unpjFt/4/G5l5twqXbs+K2ODo4hoef74ErIWqXH6MtNkb0E+F6AbMCJmesybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UZ5x2jklMxCqpowp8cUMo+e5y+5QrNdwu111aPXE3ho=;
	b=z2h5/kDwlhcK0sEYJtx31lGdWF96mdexmUF2BlWWcDiFkXS3m1oi64Ch364pKwry1Ew4
	 GwamVETPaHAuwVEArbMb9SIpwOQoAlLm7JlTN7Vxsud8afemKobvMxApk843L1DHc3tbd
	 vE3CS2Eck5LYsUpIP72glHuYgG7pVYxCLBvTFqKgYdUbHQ3BSM8Zm/c/LV3x/kac/Fjcl
	 I+e73f398Kmo4lGCf4qu/evLY8/w0rZqjlGCAgJGd/ZbRaQ5nd4XrEp1ILd2JRKCl1FoE
	 o1Ns1kw8ljhnH60NuzoTrtGv/q+AHjvYp666zDpzIuMuqZJBd9i4jOHFZq2/RHhswNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMlhylj2;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FCE606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9FCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMlhylj2
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso44008965e9.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736636; x=1797341436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UZ5x2jklMxCqpowp8cUMo+e5y+5QrNdwu111aPXE3ho=;
        b=pMlhylj2HPIs4Iw76qg2FdX7gqcRR4z94DmRlxfgCXiCSGu1FOQLg8Yqy1/duB1Qpk
         neFiEkzgZShG0/OzisXIytTTRZrdaUwVvIrUsNgESnrrk/Q8XJT+CrRDIXtm4XXK54Bx
         CpRsiWoViWKHLNduh+6fUhh4wKmck+19CQbG+z0hrrGPXeHsfiVdvl0cIhbC2ZGZtEK7
         b1r3Q8ut86PH2d6xqvg9l2uMDoLCRvgNpCnE6d74YOnFdJ5JYdakdgEIC0LnkCAs/j4t
         r8cr/x4hbycCs9Jd6i/8TvGoQdywoaWVBnjL32SyQLfGywrXbXCm+M+8itHDNl5B+n3v
         /G7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736636; x=1797341436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UZ5x2jklMxCqpowp8cUMo+e5y+5QrNdwu111aPXE3ho=;
        b=chZ9cOq2LZPxBD5/wTb0e5ZYKnFloAcc4yyJrvb0u45qG7yhQ7XryOBsXev/tU8+m0
         GFtRlczLuQn3Ja+iPcwTLItbHhl4K9fPqhY6Snn6EfnosTXvY3o7Ua5pnlthX9NqdUny
         ctL8Q07d3V/nEwarX4fs7VOhGfeal7TrcRsnQjoYcgjEohFf2FQmzVCigL8ZlK3rGo0A
         SZhex3mY9CXglUYYq6VJDNT5kagOeTeSfmE0XQoqFGOpIF8P4QxmP2jeRkjgwlWJJEI2
         d8D2shSQjZfpvkSsXJPJ32XYKKX8pTUJDidCR0KtY3HlM4qBY+9FQVuyn4WYIhRI1cV6
         qWZA==
X-Forwarded-Encrypted: i=1; AL+hErEYgNAjd95FFtiwnjESqKj6uFwjfGYDRGTAC1eR7UBLddlQYyig7rvi5fNwLloFwG5cfjcBqFzg9FZx@vger.kernel.org
X-Gm-Message-State: APuU4Z8aRiOci9zGCiAYySCDXt44geTMS2X0+iKECUzp6yDyI2I3w/K4
	VgYKEsIaXErK/8ChA6PvrzJHIBrUmoWiDhFhjSei1uLJ4wHZ63kKCish
X-Gm-Gg: AZFdTZcoQ/GzUE3OpcZuRXeoOkW3MTa2jz7dW7XvtQ0+XTPRZtSBqOha9aCQhDCyN1j
	RC3XXyx3ILEb6TZBBZ9hHKdHzRp/9Rs46UN6StLWjqgyjsD2x5iGziYebDv6ehDmO53SWeTg2yL
	p5glV3NxeH/WqDu+XqidC1KzcY00aZXP4bev3ejs8707R3bj31k8f5giia2cJpf9SWgsijLOgU6
	y3CZzxaZ8uhGJLVVDw7xoMwP2X69CJF6X24WqmcaW+HJGgZ1V9+a/tqeqzxM3YChoovSlzBQccX
	WII58jNi86p9prZr6SX0LS6c5PF6n45Fd+sxeiO+Gd2599MzLqro7BhZ5m483csX+CEdvJGuxp2
	9b18U6F5jJmbqTyoVA8Ero1d1ZCskbDSr3sOoyVC+XZ2IQ9F2piiDh3YhVqVN+1RqCskQs91pWy
	v7v6hejQossSIhPVMeIIIl6uiT6YXpY4F5aS3/acqbbhryEjT2iXXGQjiDl6KyFzkPj6VhWKd42
	9iK0DTNfvAQE5QkJm3QoWXSOquqjEEGO53T1etLfHWEyRaeoyWWWQdosFudv6trPjNxqj3aK3R+
	5zOmEpzjcgH6WKHrBhds51vHx8MzwAtzT7zcJ3raiJabxMzrgINgdqZCslfr05BjR/4wGHBd
X-Received: by 2002:a05:600c:34cc:b0:4bc:8dd:dafc with SMTP id 5b1f17b1804b1-4bc08dddc4fmr36808795e9.25.1796736636206;
        Tue, 08 Dec 2026 05:30:36 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf5325sm48626485e9.1.2026.12.08.05.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:30:35 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
Date: Tue,  8 Dec 2026 14:30:33 +0100
Message-ID: <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203145959.700574-1-weihong.guan@gmail.com>
References: <20260729133609.3465563-1-sjg@chromium.org> <20261203145959.700574-1-weihong.guan@gmail.com>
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

Hi Weihong,

On Thu, Dec 3, 2026 at 14:59, Weihong Guan wrote:
> If you don't have time for a v4, would you mind if I carried the
> remaining patches on, keeping your authorship, with Jonas's review and
> the timer addressed? Either way I'm happy to test and review.

I'd be glad to see a v4, from you or from Simon.

I have a Luckfox Pico Mini B on my bench. It runs this series on 7.3,
with U-Boot from Simon's U-Boot series, booting from the SPI NAND. I
also use it as a Pico Mini A: with the SPI NAND erased, it boots from
the microSD card.

I can test your v4 on the Mini B, from the SPI NAND and from the
microSD card, and give my Tested-by. I'll check the timer issue on my
board too.

The Pico Mini A only differs from the B by the SPI NAND. I have its
binding and devicetree ready, and I'll send them on top of your v4.
