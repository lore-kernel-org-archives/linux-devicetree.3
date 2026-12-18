Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582753;
	b=M8+MbgCBXb8tOeSslCXD/7zusSn6HV/qpm9rTM77+sOL8yINue1Wtw+TOSZyKkpExb8V
	 3FJJodb9nkIzRkUPLM9WzZGvIvdenjwT6HZ/BdyCdoXhvjke8enm9Dt8asFnUrdBrTJuY
	 Adny5/7ywrpThlGCeiMVhCf9dQScgkzODmhNkJo4CCmHgN9WaJZNvaxT3BBlamgjEalxP
	 jmaZHzZ4WnpVtYBJfVnw5LOjkxoyeAboRkpWyqicbHIlCYoKtk5/WORvUAk+6xXPrY/In
	 xJtusTAUTl884rvvdtJ03K1OUrecCOfSOqqMn8T+bIZVv6xo38/LAXp3/9jlTkGP6eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
	b=VYXJWEgCu4OMk1n8x+WQdWveSDjiGn6xf3HpzZA7SyXftUfkbkU/5qCAFODwMUd2zbM6
	 YKWqrxjXV2Hr/5JTuO0SlOaLEBUA3NAhgoe8iz+qlxmXQj9KQ4nTj9+yNxgw3y6ptxmk5
	 Hd58nSY77mbPC515Dpul1Au8vH9xD/MO2EFtTglavuKhK5VKz6Epqt2hSXftGkQiSY9uc
	 6iYMshDW/FSs4OnL84KSYPGccXRSou5Zr4AFlveF8Qy2qs/YvCEB2qmkDWqLQ9vQ8Q8zo
	 uy/HHQNae6eggjgjTKNAcQxn9PaM1R+0ROa0HrHb+Kwh9Kv+KMLJoai+66MMIhsPkqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrlfA1hr;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69D0606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69D0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrlfA1hr
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1061208f8f.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582751; x=1798187551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
        b=CrlfA1hrmPfg1cmVrPEe7VERaANHRH2P1xrzPPOq8m2qy0T04B5GPaD8uw/9dpNfb2
         LIhDAgeHfuMCTBYxRy+HWBbGLjJpcvuHDdVYLbjGnZMRDt34VU7ogNO27Rs+dWDo1IB+
         TYQxPSUA2pyiJddjqWavOvDQMLl6GgwsKRfQPRZm9gyecBzVT1B3z7GVf5CNMdpjxoKR
         KMK6FqQrboIs8wWc73eCMZppFXvccNsCoz5uQ2log+1KK24xAPFCYldJngty5XX6woRZ
         1sLoN+EQNA19/huLH07ukcWEcsUJkmjJV5agNzUz1zLvjXrKYJOGWozcHh/cT9Sx2Hge
         xwTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582751; x=1798187551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
        b=Ptpi6abKefbtwKgli2dqoer9jaS/3uCUAUkXzxtUMUTziKacql73i73PzOHZLe53CG
         jMDzkEq6H/sIKFwmfA7MWRh5/fGq3+7BcjC6iA1pVLh+iVTPRIwG5tQiGwPCZR5pNEYH
         0gpbXLRAtgGyUi+wksyIR21aVlGwrDkspZvrYdqI9zZSxrqAn0yJGyR95MFhv8zRK0Vf
         8KB2czGhtW6kp4DuPykQITw5rLtGVBAz01LAiQSNRElja/o1sGfJ3T6dV5Q80BNL0HII
         3+Ume4KWxGlaJBL+3lPNqhgPFrUODEs8JkO6AyUOQUQhvMwly8RejzgCRRO5fsks3Vf2
         K3BA==
X-Forwarded-Encrypted: i=1; AL+hErEiAFCtfVCPIsJ44jIoWM+3he+Em7igZwKv0PuqOUlybtkAqX0RXf5CYT0mEKtOJK/Edud0oNRLyjh6@vger.kernel.org
X-Gm-Message-State: AB4q+uHkSLnZOrKAPzG9+wLo7Yo9eCAK2+htUJ74+G0lpairYS12pD/H
	rJ6VPyXIqBGFUd1WNnqZWGCWM7dIGjngrqWkvpvyz4kAEc+DrescbCYl
X-Gm-Gg: AZFdTZecPPLzZBVH7XYOfv9/WH3U5Emk8pBCflcoTPQT0vITCo3ZSudd4NqAmJJpH8o
	QbmK7kE5rOLswighySd6NAMgvT3vaeLCzJ9UzMfAmchtQhX4lZaTYhoiFScWE+ku4gOV9cnzCGH
	DuoajgK9Rm6fH/91smG07Eth8qsqsmMywaPubUWIgVkNrWiJ/HDg7Rrx2W+VXhg+tWqER2ud8Ws
	4CRMtpDoWQPtjLWRrS9rGoSWGyEpvPurY+eaxJFHY9uOYLVB+IF1xhS4fqsUiRSTngFYZAoG/Pj
	C1/M2HwbZRDk5CYaY6LGN9WxICEm0RrkABkAZ8S+Dy3uTP80S9xAH4RbsA1/AhCtxQxTiWzrT+W
	4QoXhAwcLjof+FgmeRsxT6VS8y5HNa7Iu4hmDXbKqUlXibMru24OlzjPPCjwcXK8gNsc1bm1gra
	4xtJeaw9yBOT6lHXANXubOgpT0hn+Yb/mBCuB5WgGyz/xvdr/gRJ4oq4QkdG22SAl5Q4yaDK1nJ
	UD7uzgJxJkyPXjTvKxD31Kwirm4QwIiIEiyFqdn+KmT1+OQnIXScydq+1V+xKfGmc0OnB7kEQFh
	oQCpnccFpUp/GLGKz77h6gSmPaMRTE9McOP/XtFw4p/ZXaKxglgMum2znRmm/mZopb612iFO
X-Received: by 2002:a05:600c:4e08:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda5f6a0f7mr18375125e9.26.1797582750933;
        Fri, 18 Dec 2026 00:32:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm31147615e9.1.2026.12.18.00.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:30 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Fri, 18 Dec 2026 09:32:28 +0100
Message-ID: <20261218083228.1748816-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2ba04577-fe7d-4f9d-b859-b3417d3c708a@kernel.org>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com> <20261217100130.2445917-4-angelo.compagnucci@gmail.com> <2ba04577-fe7d-4f9d-b859-b3417d3c708a@kernel.org>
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

On 17/12/2026 14:57, Krzysztof Kozlowski wrote:
> DTS cannot be combined in this patchset and must be split. Don't mix
> patches from independent subsystems when you send something explicitly
> targeting only one subsystem.

I sent this patch again alone, as v3, for the sunxi tree:
https://lore.kernel.org/r/20261218083213.1748415-1-angelo.compagnucci@gmail.com

Patches 1 and 2 are replaced by James Hilliard's v15, now in
tty-testing:
1a0defaa83220 ("dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1")
031a3d6de3fb2 ("serial: 8250_dw: configure the Allwinner D1 UARTs")

So this series can be dropped.
