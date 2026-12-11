Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028423;
	b=ow13JBn5IU/qkbu6eKAk+EVGTojfRjgZeEoM8mNP8PPBozj1x6AyWsuZ6Q0vhZ8Sj6qr
	 b3t56F1ZsJwaP0unonCUDHYey/8/m7YRnfo5V32v/g49nO5whzFXno9AWjEgQVOs6xlF4
	 ONEoEkK4hmSxhcOKASh1wCzqoDa14oY3Qh1q29qpX+DSMSHUIL4U/aZmMfHJdAZtbvGzg
	 tkMZrmW0RLpOjIFDx1BnIrIYVAkQGiPaBks8hD9zHe6sxV2sBckZpx4hlfBiE+5+zXAtl
	 K8vnpqTeKuIWFVgh/1M8ZGYa619PMzxW4/lCytiiVOmZR3v/wNG9Ea8by9JwMOSFuAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
	b=BmiEyrNgI1mluUC/btivIDyjoLFKKsgwLODbRz8N7rr0QajrKrUbv+n5gi+inKZv4Y+j
	 jvzOVnJ+LGlBHadak8+UtdBm+tNT+q5ljAXYS2YizRRIAtRjoa4mCvlSa/GRkdTDL2w1k
	 STXovkA6XM2kLdtCdgFW4qS2sDmVTbf1BcQRr8lFiZyZ7XCNVMotuSl1bVJxQV1+EXZIJ
	 0J2vsUzVfu5F7mBrtbcUJkp/Bv22jAm3rLD/Wuyqfy57eocBXe/OBa8I5AA57FoWa7bN7
	 InDyAqGjO9DMywRtZPKCUagD1hq+kZJotDjrJXmLrf9mT4bs2lFZljrq3qjazO/GYMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHQRMAAZ;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D8E606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D8E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHQRMAAZ
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0213202fdso8856905ad.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028422; x=1797633222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=RHQRMAAZnLUA3L5HCgYCnqHm9O8JW+cHAqmO8mUhZPoMYxsTzGbQK7gMgjt3C5yZoR
         NYH1rl/LHINiFzzgs3IgNtAM9AmV6SQlB+tZP5lXlGs1B6EYWsne4T2Bg13dVv57YNzX
         /0HrtdQKxO3OX4JLLAiv9pTH+icmpMLzB7W50fY0sIqkiDN2z6SzcBz6/Y3yH3ev8VH4
         jjh2j4LA1tAQFtW2VoLEL4naLbRr290WrY+eMhHiqeqZpz8mpKjAjhiP35riFkx3AwI7
         yhfHr7Oldf3vbLb/cG2hvQ0mK9sKonu8M73PexPmgpFLRB2f2kx4a0avO62V/hZ/cPoo
         H6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028422; x=1797633222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=QsBimemaey4IdomLZvWYAAZncC3Gck3W1WixhOUAPB7+cU2yNOS4WTyLh1kTOFDTaJ
         E31EIv2hb7cgLYjGCkxuZn3DRJlFZFN6C4LNKrmdswTeoYrhZoH6rzYlSszRMmQJGD3R
         lIV428wygmx/Iq3midtEwxDE5THn1q7UUskSnw6Kc2pINb+CQZGregG3SJB2eEyUi0nU
         SWLrnA8m49EL8cX6nEekKVtSnQ8G6LPGu1YgShG3moXCAc1f/Y6HCZ+WHxqxaYv3sMmn
         vNFPiArsSYQb8CiiMJD2yDcQIMYQkocGXkO+aSjYs6kllhRKcGWddYu+IY4YVLVEwK1w
         Zjxg==
X-Forwarded-Encrypted: i=1; AL+hErGLudNULdaYPkG9coUJOCNKFGGkSqOFnfkArTgp6t3Gwi3LCjl9F3WxRxbyMXG6Bkuxyy37e6LoJwif@vger.kernel.org
X-Gm-Message-State: AB4q+uGCQy1CgykUJ0HeJ8aeXtZo6jyZ2bqBJKxySop8nZQSyR6QxR61
	gQ0DgnwkGtXyFFQ3WY7S5WT6hrBRoFssP4GEqMytMIgpnB9zy3VbquSq
X-Gm-Gg: AZFdTZe1QsyE6rMJkOSVCR9kYCilPhWQH1In6e/iP6uw6p6eA8YqWy38Nu8DhQPilqp
	EbqELyxp9F5AJXTkk7rPaMgZY006dcpwTRKekcx2gE6pxdsX83TxL5h432GvhS+xV3WpWRFqGhb
	d5+dgK2/6oI/nj8uZrwDGKDxiR1NkP5BNmOmS0hZCBXr6EIC0Hx27gY/KMFfc2BTRiQuPK+0QO6
	fx3gDBje0QT/WLZ9+WWPnGvvLZdyssL26j64Iu6V2SnGKdNUcY0PZ2AiZ20g4IQ7xr0/EtWfDcF
	a6aTYi7umDj/GcdR8lpVFa8CsPddNAnSjFl4WqmYrsNYsTjpMHx2hfj7Qcv5SZ7osXyXpFY3Wl2
	pO1aBiDpDZKGuV3fuCWWdlatpLplf01fnTyKL+Hya1lzWnDuPttztTcsxpwR+ismTUHv0MuHv1S
	R3ZQ4jTihukk4HW6L+deB9lZsHfnJYxfhUsf6qeirTxx3f8jqngbJQbtq4Pi6s10sqPaqFd/hg7
	4zRIVwkZc9ov8fR5bNaXXUTMozfpxkfKWNmzYjV5fnTIDb0jhmS5u62SjXgQ5ih3e0bc8tPWs8f
	yYJrPEiz2R/AaAOvuUe5vr+y9P0E/HbvsDp55uZosiYLQJ0EZjs41hLv9g==
X-Received: by 2002:a17:902:f650:b0:2f0:a8b5:431d with SMTP id d9443c01a7336-2f49f579e91mr227105ad.21.1797028421893;
        Fri, 11 Dec 2026 14:33:41 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a40c9sm26709975ad.51.2026.12.11.14.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:33:41 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v3 0/4] watchdog: histb: Add HiSilicon STB watchdog driver
Date: Sat, 12 Dec 2026 06:33:21 +0800
Message-ID: <20261211223329.1541021-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The watchdog integrated on HiSilicon STB SoCs reuses the register layout
of sp805, but deviates from the standard sp805 in several ways that make
the existing sp805 driver unusable on these SoCs. Add a dedicated
platform driver to handle these SoC-specific semantics natively without
regressing generic SP805 users.

v3:
 - drop "hisilicon,histb-wdt" and corresponding descriptions in Kconfig
 - reorder node properties in DT binding
v2: https://lore.kernel.org/r/20261124012755.328774-1-mmyangfl@gmail.com
 - fix issues reported by sashiko
v1: https://lore.kernel.org/r/20261122065549.3265519-1-mmyangfl@gmail.com

David Yang (4):
  dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB
    watchdog
  watchdog: histb: Add HiSilicon STB watchdog driver
  arm64: dts: hisilicon: hi3798cv200: Add watchdog node
  MAINTAINERS: Add HiSilicon STB drivers entry

 .../watchdog/hisilicon,hi3798cv200-wdt.yaml   |  52 +++
 MAINTAINERS                                   |   8 +
 .../arm64/boot/dts/hisilicon/hi3798cv200.dtsi |   8 +
 drivers/watchdog/Kconfig                      |   8 +
 drivers/watchdog/Makefile                     |   1 +
 drivers/watchdog/histb_wdt.c                  | 305 ++++++++++++++++++
 6 files changed, 382 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
 create mode 100644 drivers/watchdog/histb_wdt.c

-- 
2.53.0

