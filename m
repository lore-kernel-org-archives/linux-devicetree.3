Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492685;
	b=1rZIgYNdQSaqt4dbmo68KbjtES3L/30UJjQ7lEfnWYBQNgeSgSv/V6r52uvuTJGgTML3
	 rkDv7l+IbXKvuvelxrIGjJ/GaPTLoEYpEiUvueUMp7cy42Thgc7lbQJcGCBxxDAPTf9d9
	 w5lx2MhyLOn4nWpuPEcDyU5eFyvQ/JWcLZ59F3J4oB5svl8MnPmRKLuCALJ9JT0jCl5LK
	 FVQzlEJVE2VnHrwKsRTtDgXvGrU1KQccIx8lNg1lezdGZ1qjGOSu7bVBoNkX8bIticPM+
	 B1G0orY0lDdrjSTuuikJWj1aa2/oZ+dTIEwdUUI6G/svMqEJfO/XLfMl5hiBe9BiS2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
	b=h/4QhDXQg2sTkFyrFBiWHAvCFuGkLRANjrHWdM4+2y+vfNHHxmqWSyA/eo6mdlXAe4dS
	 fgOLmQiAH0OoZ3USCVUDjona0IdAmm1l2A0Pheh+ULgXinXb78dVuEI86iIW7abO42klL
	 GY/BLcs7t/hRLzvFXFFR+Qg7QzZklFCswxEkDpqhot0nNDoK7qd/Nx9AWKUeyQK+XJDQS
	 EcTzLaxcw2TkZxa58NwST4GQyOGxpaUHLgxjgmuVYVnXgvBLrN4ecubewpY+LDBV56Z2Z
	 arpIZ4oR+u6YiPgdk7mt4sqRANa7/1kDeiuJdXr7jDHVajP4PKWB0mwsY1zyjteJGQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWHE+4gA;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4849606A335
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 21:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4849606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWHE+4gA
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bdd39802fbso13472705e9.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492683; x=1799097483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
        b=hWHE+4gAqfb43athrVRb/VKVKUrF/TEzBvO405fonau9dL2Mn2zEgeJulur8COE4/o
         u+66i2k78c3Qrhehs2aHZvWW7z+LBxft9F41WuHMHULHgaVFcsogvhxYrXK0ZQyxRyUr
         g65YKrVnAvq1Di55AdBc/rTUan7DV1wDCLd5bPaJ80JZM7foEJ/LFvVLRIcDrHqLb4QA
         O3qFuo4oZ8YSdyUBeXyNHo5Kzj9DVeETqJhTIAZafvmezBxrvjDEZQg8Egb5oU9wHPVB
         zUHLl74YRoARr+iWD28K4cCXRweD3DmAstoIb2ssW+B+tjrWIz3t1IA8H7tkqcoDoXM2
         bvgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492683; x=1799097483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
        b=wZlfVgjiY/iwnmKvRkPK2Hzzn+miDCUlmRKGNc3O2xZxw81EvOmOxg+FJNHYHKKj82
         1kv3U8ALM1lKiLWSwNObzB6fWC4VKy+Rhi0GIOWWbB4jglNg+Ro/fVGI3Pn6SNTfbFdX
         PLogajyckjk91siQQIYvI0xGDs9mE+HrRkF8DpmyAXi6UJK9fz8YYmUfH1aX+7E1UIAb
         kxTHG3Axu+Ii6jro7AiAgfnzkXC+FIIMheks42upZrvKGNa52DuOlTaJR8baNt57XYcf
         Xx6Mx/ngCz1Fve1fcOEHiJ0FgIxOIP82/qMnbmAqBSW79ZqzeMrfvIWZsK73WgFiywMJ
         krFw==
X-Forwarded-Encrypted: i=1; AL+hErERP2SsxZHqGf8eevYTuWXRgOHzMC0lVaJdmo2B8PJXoPkMXJI02W20IJy1EO3po+ZyJ/lgOdrLcJHZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGDE5TgOY6WCj6aMnC3FHaz0z2mht0LvNgG/7TdptpDP27xums0
	hwyobSxHEdaXenNkO/bVC1aTlw3sSYaZ/IlImIYAbMkQAFuaeTK4Wbgl
X-Gm-Gg: AZFdTZdp4xnXQWC28D1JKVIFcrXtJmwoap+Hpw+MgPdv9k67Wt4sCfbDKj34+UBOrNN
	r55cX4iNK2MY7wLtNm/IxD1VVIlI67/J8OF/AFX3c5/iL+yD6EVGNINLb5DTJjgqMsohvtqCqY4
	Smsg7nGIqpyQ5e1u7NadSsb8EHgYiJ2WI+K0xcJmhm3o0aagvhDALFonmHgY+htWK5ejjvTvPRA
	exnzoKPG5Rbc/QGhWZRMNPrdTWJ7oDuXh7iqotjbDqts/WwC75ugrMwyLBQ6chXdXJxluklV3/q
	CtdnkbEKt1zX87UwcsIy2yQ3C9H5kML+qp0OWm+/lk3qMi4DT8DYQhgbu4k6mjP8gZxVAsGt70h
	8VM+yMBWG6xjOfBBUpg/18CyzUHZ0YRVyI1AsHLMCT2NwU1S2jkZWPslTddBujzHpvYqKdG66Yh
	YJJaUPkXRypA3Y7WewreXWNflp3EXMCfeDtzq7BATWF0FM+HAAQunu/XgLNv4ZTGc/q+/7VONs1
	4zXC07jYxjkM+wIsJxMg9VZH7xa+NIkAQ5ZJlMKi0Y0RE6+pp+lIGzLS5GSsF/gR91dNnFHHqwp
	VY/LqzICfyuXZ8QdzXvUuVTQFHLK/Ga68M7H9uhL5r0APEXRQFfrCyEXk3GaULpUMIpbbo6QwbC
	OEJCtqHlF1UeXN/7NC/RfLBgKl59IS2pBuHVVB6n6Utr17myOmU7O2g==
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdcf8c0573mr310945735e9.32.1798492683080;
        Mon, 28 Dec 2026 13:18:03 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm394346515e9.4.2026.12.28.13.18.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:02 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: tien.nguyenminh@embeddedlinux.blog
Cc: wilken.gottwalt@posteo.net,
	andersson@kernel.org,
	baolin.wang@linux.alibaba.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	andre.przywara@arm.com,
	bage@debian.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] hwspinlock: sun6i: Get the clock and the reset without names
Date: Mon, 28 Dec 2026 23:17:59 +0200
Message-ID: <20261228211759.467573-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260927025626.69614-2-tien.nguyenminh@embeddedlinux.blog>
References: <20260927025626.69614-2-tien.nguyenminh@embeddedlinux.blog>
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

Hi,

this is needed and works on the Allwinner A733 too (Orange Pi 4 Pro). I had
made the same two-line change there, the patch id is identical to yours. The
node is in my local device tree, the A733 isn't described in mainline yet.

The driver probes and finds 32 locks. On each of them a lock taken through the
hwspinlock API reads back as taken and shows up in the status register, and one
taken directly in the register is refused by hwspin_trylock().

The API also takes a software lock, so for contention I used the lock register
directly: all eight cores (A55 and A76) added 1 to a shared counter 200000
times each. With the lock the total was exact, without it over 80% of the
updates were lost. I didn't test against the other processors on the chip.

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
