Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234429;
	b=2HiB+BKVwdPgLQo2zfTykbMYBiD5x0JQM52CBs6DYz7e9W9qR3+Z0ulWz5VwojFJawBh
	 a0Crxj9PWycXMdLHEPfqTg8e0GU9aWPy5NW8fBd9UqdGxTVfvSkHL9v/mi37neYMyj0FN
	 70JdfPeHjDKYS9lezkjNA+Z59aSp3h7c4xO8p3AdO5biblhtMgtXLaLvP6fELQD704/Zg
	 xCXFmaCmGQkM5P/ZxF581KNSJUnmeR/ASLGZYUlGBgouVgEV+PKsJbOClwgAyEH7a+dcJ
	 nDZ07zCIWwKy9l1t2TwrZxkCWwa+lDDYDFLFGKQmF4oRm9DrCMMsi8CGdGHtGtecqaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cqaVX7a5vBOAV6aP9ELJ6itcztj7RIrLNccWo3YgYyM=;
	b=E+rhpUFwJUwVkZ8ppqU0F73Y4A4wOytJf5hb1XoES4hXra6vx+e80OxJjgRka90AsoI1
	 2Fou0Tml5Gv42TXukubU4lopt858Fla+RPTJPU/E9Gs9wAOWt4q5J77H5WOuCJMTFfYS0
	 17L220sQ7S/MMrFln+N4OobojlauMK/cldAvOEhngECVn+K6IIbls0L2enh/BqPVzQGou
	 zhl5nMaU0FlsWdImZguelTZ7NheJPjCDHXZb0oYDjaUo58P8vD+Si7pajro8vOst7gWf0
	 rhkwW8rXcpf35JpfYUmCrbHj9qkTs+Lw1BK7QFxOrJz0ImcPCUq4crc9sKc50w8djOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVPnKdFr;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD99606A33E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD99606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVPnKdFr
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso32289175e9.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234428; x=1797839228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cqaVX7a5vBOAV6aP9ELJ6itcztj7RIrLNccWo3YgYyM=;
        b=IVPnKdFrjiDHzYl/qdw8rA99zcsKX+OlU/OxgJC7N7zsEe9Nsvwn3qhczTUACliUdc
         OVz9lD0X6acJ1LgYO8j1AkDj2n1CKzPB8Cw2oa1N1G6SrMwLxr9mSKQPmKf1oeGbMQqG
         HRQCcGIvxGU6X1ERH9X61u5MrbQv8/RJyeosGccYB10m1AvGaP4nTNKnSwjq780mwdgd
         cwhflvud92MrzIy5Pz1B+3iBRpflAHyx+PvbqZLVpAMTBCHlzw1X5U4drM2Bm4L1n8Cn
         mSujjVmU6BqsLLx8vxP2PGAK+l5pW95jgo7SMLqeSNPn+jKcn1+nP31d6paEeyFOLZ/u
         +e7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234428; x=1797839228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cqaVX7a5vBOAV6aP9ELJ6itcztj7RIrLNccWo3YgYyM=;
        b=du1/ng63SjXP+k6jNt9myD4IlaYAOJuvmVnRH1cz83qTvZxvl+0d34bb0PKU4JlNYI
         zsTBb+hjbC61MHAqropjpcauTirG6xDzFtVattDOjIpsvrM0LiZWEW9dNe8AEeRB/hs1
         Me5VjucvFopJ030Vq27VfCFYIaLNK7hLEGedSYEVg4D18cNXULSQ6hIJQruOAe4gFTvf
         bAg6xyo2OIG1o7zsz4tVzI1lvMC9saSHWKlZUk+TKyckI7KfBfAy3tG0TFuofDWCU3IT
         z22yyULxdaDBDLQlT+R2I5kHIp03/bkBjC8W3hDSITggpzJ4zeb4dbb4NM4tmtKrEk7L
         nXrQ==
X-Forwarded-Encrypted: i=1; AL+hErHZEAJDslkhQXxsMAEt+L100B/RY5P7DJtG3lWoiQ9XdEpSNnvkUrsfvtO5T/Yoher3lalusRQ3uIXI@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ji8MQNI21dA6RkWjbqpdV94YpPnkJ59nN44Lx4cHLzNMuW2+V
	Z+s18ETquUS0zrhksUALZbdcHItPB7/QFIP9xcMZTdAOZAmkcT5q334d
X-Gm-Gg: AZFdTZc/umqeLj/Whhd9ctsJ/QTbsvsxtShX1pL+CZ88W5D/tOHzc+cJvD3DRDaEo4C
	8iHmzuyKgNrICKu0gjcL2XS19dDfWpeZa5AIW6BjwcW1dNokCTJ9Ypvfnm+PX6P1v77R1BiLudB
	gvXX3hy40UOS34zQzKs5J0fLAr9xFXgO2CNbToBFQEO5wh8Vf0eTLPKeTpMkijC+P5s+py5tv5p
	MD0fwsIhXnx7uyIP/rzSpauxM0CvULrV2YxMk4556ZDf38WdVPsAv2OSflsyUTbFnyJd0GtqYTv
	59srPsSyL8xsRkxDuwJaHxos2s4CmuXcJIpvrMyEv6Nk5xMymCNdImYuETVbmQ84HhYUvsvJLy5
	8Lt2bQYUuU2X3EoWfhQCJ7cCM4CHksODFN9/gabvosaeaOBrIg+rGGrlLbj/1Uau56tR3PAOLpR
	asybhBi1cYuUtr6m6df0atV4Qv74c2pUIB6+JrHlrlfQmYrGNyPRZ884Ea9v8uIjZ8Z3upi9G1r
	w3StdA5b36HV+WaD57+hzjgYQLga0wQ8X1PF86QCZeAS+ajc4l53XrCzSJMlMFkO6sEzjrxRz8U
	XZwWWy/mn09/kZKZFDqXw9MpLkVlMxwdDhwlYH7DdbRN+x5Vfu/YQUxZ5sUJa/nV21Xz11RKt5s
	j5zZqgfL2eJ/0ZYDGsO0/Y9l9zU7u4XHZ2WjdRnn5qF7xcDecjG4ayeN8QCCbjDDiyx3sHTo6uT
	lMAPT7nVXXIcFLXRLj
X-Received: by 2002:a05:600c:4e89:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bc368a6145mr93517895e9.28.1797234427681;
        Sun, 13 Dec 2026 23:47:07 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm220062245e9.15.2026.12.13.23.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:47:07 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	arnd@arndb.de,
	linux@armlinux.org.uk,
	robh@kernel.org,
	krzk@kernel.org
Subject: Re: [PATCH 09/24] gpio: Add ZTE ZX279128S GPIO driver
Date: Mon, 14 Dec 2026 07:47:06 +0000
Message-ID: <20261214074706.1277649-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jL=TeOkPDq+xwGdUHdvJx31VtvGR9X53wJS0r0J9s2yLqw@mail.gmail.com>
References: <20261010130024.177503-1-ghahramani.navid@gmail.com> <20261010130024.177503-10-ghahramani.navid@gmail.com> <aV_PM_GzRW6aLmK6NF7ttw@gmail.com> <CAD++jL=TeOkPDq+xwGdUHdvJx31VtvGR9X53wJS0r0J9s2yLqw@mail.gmail.com>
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

Hi Linus, Stefan,

The interrupt registers of the old zx GPIO driver work on the
zx279128s. I tested it on my H3600 on v7.4-rc1, booted from RAM.

First by hand on all banks. With a level interrupt armed that matches
the current level of a line, its bit shows up in MIS at 0x30 and the
GIC sees the bank's interrupt pending. Banks 0 to 3 are GIC SPI 14 to
17, one interrupt per bank. Writing the bit to IC at 0x34 clears both.
Banks 4 and 5 read as zero and ignore writes, so they do not seem to
exist on this chip.

Then I ported the irq_chip part of gpio-zx.c onto the gpio-generic
based driver, as an immutable irq_chip with the interrupt optional in
the binding. With gpio-keys on interrupts instead of polling, the WPS
and LED buttons on bank 0 and the Wi-Fi button on bank 3 each gave one
press and one release event.

That will be in the GPIO series after the base series, so the next
version of the GPIO driver keeps gpio-generic and adds the interrupts
on top.

Best regards,
Navid
