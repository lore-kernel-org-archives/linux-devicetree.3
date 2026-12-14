Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283516;
	b=L6F+O/FZJfSCjvnDYYSIfH2uwgR7aZZsMC+Ft/x3WWgp8ppIfo9aGc1x8SlVcpKnidQv
	 zElN2xDO/mK7L48jyXn8gCpn8e8C2vV+zlLbvrPTf181iUVqbv+nAWDrHhFa4OsTNAzii
	 +eCqALxCX/soTJCzJK5vP40b7sCPRzCK1x5zNqO4A3fcPjzoBoiTZBNNVh0SJorDrB/HW
	 GcyXsNjHPpXf5NoHwLfZScVV224/nNnyydHxCzns+jtwogV+f53+4XouO8FmOt0LEj+H9
	 hA+anUUe085NlL0vtt350Meaz05K8x8CF+UQunoK0bsoDP+2eadYQRhGMpVXgW8ZcEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
	b=4yJDplB5JbEDnbTXLHBfPx3sUEUpUPCB7uTGlXM6YOC4tpmGYCoGkLQLC5XG2/IgNYYn
	 zhbB2TFR6AkUuLkgr0yoPtEgwbBnQIqDQjwRKUTARQZyXVFYkTs+dHwzrDUZjrKL0PHnf
	 ebsZrFvzVsznkBtn7gCc8ci7/C4aaTGPSKEKxSPyYK/sPlHl1/mldka+gksw3JT5Mf219
	 Wo/gswGqP+jQjONFnJLGA966l9dTkI51HBwAzNYhIwBKBXY2eGKpyIlM3CJdrsmfiK3tb
	 adG902H5+DXQ+QT6Q4gfKzd2KjxXHnFZK/rwKRKsgoj4ExGxd/k5y5potY4owNDfalg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr9vz1IX;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B008606A322
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 21:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B008606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr9vz1IX
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so8277000eec.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283515; x=1797888315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
        b=Pr9vz1IXR6AUZq2hIGyQm0WOXtXUQu+6Pco+e2RzOhJt0gO3AQrS0LxuXpBW/iTdab
         uX+20FjZDuZPiRgs9ONFaoAv/4XG5CbeOR2NtCmWRVV68lmrVRLH3h6EpuNM5Ce+vyEL
         mUscsbO+Sa7wGvZ6GRKqG4urw9WY9di0U857hR29dD+Pvlmwe+/UbRLYppU4vQkMBhzn
         LDzHO06NwKviAVk2a6WvRlNqe/VvgKL/rpuZFyYEp2ysi7/tZv3db9oVEaa2YZiAXFHQ
         T4SA/oNvBQ8eCAPZd2xmSi41ndP5Mj24i0u4gS2ZtyqqcZpb3tUbeTfWiROYgUzX6J24
         BoDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283515; x=1797888315;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
        b=oT/vQ6f4PB1dvp79s+vP++j3ZkIk9R7gFxSUjPd9wgF4w9fr2JQZfLB4DnOafGdFpd
         /9zT1jv3okZtsH3JHiub/9SPeyG1aNOzMLOGIDWELFZeiI5MqjJpmVnOL6hz7R0e9qvB
         VV+eu1aajOZ9+gEskh+bEzUj2ddwQc8wuEBmHUGOVcPsROYuBf2TzPHmiTZ5BPIs0+0Q
         Gx2LNLsSpj0Ax9JvwEDRpJgrR+D52iKJqPFvcgCOltjkRBG2FAy6h21NnspQ/0w5oI76
         bazjWrVwjq24NrHEUVjsg0McO0eF5tF7YVlk7cv947deuVzXMYK/yUPQlJsduv/cpU+C
         WstA==
X-Forwarded-Encrypted: i=1; AL+hErED55jKuAYhTF4dhh6eOzzXpjb8C3ZQyG6z9m73TVntBvahFZYVeOu6yi3lkh5iUP9Xk+0wD6ductBI@vger.kernel.org
X-Gm-Message-State: AB4q+uEgGzrH0Oqqd9+eHX5Y8cDz0I9K9HnD+Dst5eRwXlxqK0SdICsp
	zG2QJnlJY6LbLtoSIb/G1tQgHgbcZV2yngjCMPoAddfNl1QBT51LQsaX
X-Gm-Gg: AZFdTZfqm8QDR4dxIdhbl+JyWMULo5b+SJJDW9djUCmzFzgpXZhqOGWSvlLjofd3QiQ
	EGlmWXdouYYmAyaA9YaZBoz1L/C2PKDgcvC3jXDxcf3lQvlBgVM/pMewSk+KedB7w99ZFLl3Qlv
	GIPF4VUbx7NyqKO5J2kyZGRgY4cQUk2F/lJpm+pO/XeXAC5IYURvdKFfm+/DXNV385h8vEu/cRk
	3G9PCUKp2SEMebTEuN0PacqjVt+cl3fAr0PexTNbTlLj0sQ+X+YatPccGqe/kzvtuEru+mw0snU
	ZdmuIDna2UeoaZ/AZ+E8y1PPucMO4Egg+vqXclovYoE9oOuO3SBnY54kvCflF8AiCEWSz9m0ucZ
	CaxlUC7zX/VuDOU1A5lhkxI8/26qvcwii1oX3y2tGQjLbRnW10855aU2RRZFSmM+jsTDVxzm31h
	AMly7juCAtS95gcUcUsEcSHpq39LYX3R71JqIHMyGU+7bM3af+KVK8KyHclcHyxSnnMew2lEe6H
	sUrug6VodpbF3mwBU82IsFNywW66cqwhe9HZLxO3tRKt7SE2BykgkluGLpkVfyFc/tysoGFSuMs
	E7GQeBhiAYM+Cyxtar3QE8ZkroDQnBgWKLDzNgapxxOiLDc0IGn3l0chjtB4x+AjdazzGBd2chz
	i+S1QJ9qBc3OSdvOObCHMlA==
X-Received: by 2002:a05:7301:619c:10b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a3dcd17d2mr440232eec.31.1797283515032;
        Mon, 14 Dec 2026 13:25:15 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm30827605eec.28.2026.12.14.13.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:25:14 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/8] Add Allwinner A733 USB 2.0 host support
Date: Mon, 14 Dec 2026 18:25:13 -0300
Message-ID: <20261214212513.6929-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 13 Dec 2026 12:31:19 +1100, Alastair D'Silva wrote:
> This series adds USB 2.0 host support (EHCI and OHCI) for the Allwinner
> A733 (sun60i-a733) SoC and enables USB1 on the Xunlong OrangePi 4 Pro
> and Radxa Cubie A7A, A7S, and A7Z.

I booted patches 1-4 and 6 on a Radxa Cubie A7A (V1.10), on top of
v7.4-rc6 + sunxi/for-next (c9700803) + Vinicius' sun4i-usb v4 and the
other A733 series this needs.

- A USB 2.0 flash drive in the lower USB-A port enumerates on ehci1 at
  480M, with no enumeration errors on ehci1/ohci1 and no
  clk_ignore_unused, on 3 warm boots.
- 150 ehci1/ohci1 unbind/rebind cycles: the drive came back at 480M
  every time.
- With ehci1 and ohci1 unbound, mbus-msi-lite2 drops to an enable count
  of 0 and usb1-vbus is disabled (PL2 reads low); both come back on
  rebind. So the host controllers do hold the clock, and 6/8 switches
  the port's VBUS.
- PL2 for the lower port matches the board schematic (V1.10, page 14:
  USB0-DRVVBUS -> SGM2576 -> VBUS of the lower USB-A port, whose USB 2.0
  pair is USB1).

Not tested: cold boots, a full/low-speed device on ohci1, and the
A7S/A7Z/OrangePi patches.

For patches 1-4 and 6:
Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7A
