Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916580;
	b=fB7rSxvwq+7mpPb6MCsFbCKXExDZkzgDg8QtHYd5kMRaxw5QWwDWpdvf1836SEIiSJbB
	 0EslCLB70+hnNBdkdAFlUpwDsR/a5b60FwxlUK6wgw1Fjh0OqTnWedx7UKWf6uLANZ1Au
	 I88en/+TqlM4ITDcbt8piUSGSAYnY5297poA3W0u6/LwZkQk/bULfGsHDDs0p8urzD1Ji
	 YYBvKb9mF0/BHBDnYh2p3HBDY+4Ad4XfHXr7ebw6h7KTSIaIYLuJrQr1qbQAxv98BvPUh
	 hPtmVzrK3GiSS4s98qwxhPpj0MS4Z7gmWhYbMwRzPsIrCJnJkwj6TOsJE2LErXCTzWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
	b=VIQ1Bh/Yxssl2VBlfEaUzv4YLRtWY9ZyNjB96UZ+CIaP23Wkz31chh1GuZ/aWIL4oU5q
	 OBn23O3Ykm6yAqR/jS6mT7jhLp/bGp8LCS0EkCtq6bSUp3pRRDMVWhmOyekbAwibN0Kep
	 LnxasuQ6bjkRDKx+FdDrfezGR9HX0GWs1iMZxOBjh6Yqd07FTABAIh9/q3B7XhcUBUyny
	 0Av4f0h7wY8q67e+53m19ssVlMtk2MwlAhWQ58mrY6pwFqASqpleAgzTvNJ2skT9BWj4C
	 2Z5mmcbGmB+TKzLpa62TQzQpEoUGEKFlODBMkKwMSZ7q26w2elrgd+mpa7HeJNh2x/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyavpsHR;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA2C606A331
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA2C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyavpsHR
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so9086095e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916578; x=1797521378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
        b=GyavpsHR+GJ+/Hxm5IzTUVeTAKS44zTbhVeVfMsKF83rne9zV0cekYfutVoxWZhJ1R
         kjZVGyWCyulWay9syqFLV8htwTQq9yQbBKZQNyYyu/Ii6DLs7/PC6OzIGlv/87kkbg3l
         2UtsmrQnyd3C8w8vXg81k+qdbSYRi05Il/lziCbay3lE2cpI0EBVHC6r/FVUDGakL/+C
         YPXE7qn/6vBRnbD2nNXwf2iRTXupXezrqfedw+Vown3yKqInMdcsWhml2rSveNZPJyhr
         0n0iIVWApMdkrtfb6fNmez0gfHPVAkOUMy6DVkCTv21wbb7jME5JzefIaUDfrov5eDvx
         fyHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916578; x=1797521378;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
        b=ZMpb85PJRODTVOJxgL7S7qLmMGN598T9F5LTG578TJy+KX38YnIRVAknu+hRYQFxCu
         Jqvbdle0WAM48OwdPRKgBihWlEtuCJc0h8GT70VJinriXuoncSDKIGAGRsYiZro3nYH1
         MX6De60paAXu7ACZuUx6WVTLDxwxmlqwaIezsqGj6qq3xhY4Dx7xSlZ1PZFW6hhqXINl
         LS/TV6GzUEBvwPSQ7Zxu28eu9T4A9sBCH/Bui4NbvWo5UD7Hctn6CheizdME6pWcNGDG
         Uq+SVTcz0dys5FaVfo/wScj15zqJ5wcAFn8giiid3DFyQiQFtG0duojiVD+s6zTXuuXi
         fr1g==
X-Forwarded-Encrypted: i=1; AL+hErHt74PMIbi6mB1usS6ooxz9xPv1qb/DLDV77j5n/woooxPQI24OTmbmwaPdbyiARm0QqOTNUiid09eu@vger.kernel.org
X-Gm-Message-State: APuU4Z8lHqyR3vb+UXRjqcZVBKZNeXvP+TsZvwo57ZPE6uvbvsUU/Cmm
	5Sd0g4usYLgRB6NWo/OgYz307zjZocsCVivOxlQ0utz4KEZcJGZDso3J
X-Gm-Gg: AZFdTZfHkczWt0cuSo1EIiTIUj5nDCPmYyuKDbh8wI2dxcF9nfEabyKerW9/ziuX4Ky
	lzRLQgzxIhMBurMQSwtOA3Dhrf3MxRkOKW5RDq/e8fc1GVsrl+bqhLR35PZH+ggCYe5y57Ny07s
	34Oze6iZ6S9y772lKAsVTWTh780Ppi8v7yIcRvCR0iQG4rAIaKS9dsWOMCTqNY7fbAr35EOu1Kr
	9o2iISD9jC4duO8x4LqKmWnXul/7R6wGuAlYimqJHIpODfyVrOKdPK5RwqBQGBTVQ7tMEIiWTZr
	k1KH1OrAnsy+Y2t7McPPPTGVuqw7eJmqA6yAz/5i/HtTOw+0dMPbIrpOt9R9SisU+3si0WLLqQw
	QCgCcyEYUNlv7kUZ51v12vsMP0lsmRs7S8h7jci813O3yWwlseW+pyzEJl8wKZMXCd8/gaHLsv+
	I3cvuYJHtj+DUaiVoG0LrXnz77pC5FZ+YXabWhtDrFm+ZFbiH8d4XTVBaO0YRXbVrnem2qZoKbW
	QrWohFq3FAwipq2G4IP95vC6Fn5ib8vHU72izC0IVI59zqtbSlzgWQWkmun4rKHth/Spm/LrM+j
	bDspGJyoAEei4bp38wegf3PYkra32KEMArPrkoIbfh8OxzpjlyV6QiTbDhwbesDpEI92mOxO7X+
	U
X-Received: by 2002:a05:600d:3:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc155dbf70mr58381795e9.26.1796916578046;
        Thu, 10 Dec 2026 07:29:38 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:37 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 15:29:23 +0000
Message-ID: <20261210152926.355111-1-pmazzini@gmail.com>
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

The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
around that, the A733 would need the same, and on both PK is written
past the end of irq_array.

Number the IRQ banks from the first one that has IRQs, map them to the
hardware with irq_bank_map on the A523 and A733, and drop the PA
interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
PD, PF and PG) then needs no made-up interrupt.

v5:
- rebased on the pinctrl for-next branch (Andre), keeping the V861
  irq_reg_base in 1/3 and its minItems: 1 in 2/3
- 1/3: add Fixes tags and Andre's tags

v4:
- rebased on the pinctrl fixes branch, where the A733 no longer sets
  irq_read_needs_mux
- 1/3: only start counting the IRQ banks at -1, comment the A523 and
  A733 maps, and explain both in the commit message (Andre)
- 2/3, 3/3: add Fixes tags, reword 3/3 (Andre)
- add the review and test tags

v3 RESEND:
- rebased on v7.4-rc1, no changes
- add Rob's ack on 2/3

v3:
- apply irq_bank_map to the A733 register layout too (Sashiko)

v2:
- give the A523 and A733 an irq_bank_map, and drop the PA interrupt
  from the binding and the A523 DT

Pablo Mazzini (3):
  pinctrl: sunxi: dt: number the IRQ banks from the first one that has
    IRQs
  dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
  arm64: dts: allwinner: a523: drop the PA GPIO interrupt

 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi            | 3 +--
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c                  | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 6 ++++--
 6 files changed, 21 insertions(+), 12 deletions(-)


base-commit: 1f6b42ff9a6d50b4fdc385a5b0ad2c7581b50fa4
-- 
2.53.1

