Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062386;
	b=jFYsN72nOben9flROgXpSV92ZkM+SJpiN0sd+bZzIJUs7fKpMhmIpBrgYOrUAWx71M43
	 A589TY3EzcjlrsPFLmx19W4KsScZNnY5u4R3k2X6MptrBt/4KTKCliNC9YmBSrIK7pB01
	 JJROVYI2HVbeJ2sUEOrSyvSP0aTnQNJ+/vaa3QqM95fG2nHoQO6muGN8blxAQcD7QKUk5
	 3/SE6GYx3SsCNUtJvbTKny16ht4RgP6mHgxcApVmk41kOlzQUpi71lKfivBYtgGGGfmmz
	 FsT2l17RJ2eHcvGvW4zffNsiBxO7700Ni4dhxbFGvwLgvqgXayqxx928Ji+SIGRN9IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yRMvcT55qpHLyD6UviEjW0Nxvon9BiSnKWA1bF2az2Y=;
	b=rQG6wZY7ksXxR1zULtRHtnYCzJkG4f70NTfATP44De7+jTsYvIKI4JMiRQK/WzkVYpoK
	 JL72UgErgG8xt8QySh5Eq0jKb+FyaGxg4B38tDpCZnSYeAZ8fhKsbGbrzXO8dpG5Cq2tg
	 Xk/XKUagfq9n0ZEPdY+UcSY2H8YiVY3ru8rrVgFe3roG04u2POhNr4NFDuVjFwiW1y8TQ
	 RAvSq473lrA/butPOZpZZ5dv5Ck+XBe9fPtCIGy202OVkVT2kcoC39K/jWiCa1MIE/Pgh
	 kObZP66TAJKSrOTwP8O/2NvuhLc1Ty+RjvUma2grXNSF1QXyw1qncvHFRoPNt5rLdyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DC+SnVFt;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4DE606A334
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D4DE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DC+SnVFt
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso99880415e9.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062384; x=1796667184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yRMvcT55qpHLyD6UviEjW0Nxvon9BiSnKWA1bF2az2Y=;
        b=DC+SnVFtb/f3RqkKRSJW1imlu09sI6PXHb9y/iJIODGd8NlR6sKoRYBjzRQVlVfpuu
         4Q7NDZHE82YPoUipmkNwQF2Vl2RrOUDwT9P+M7HVhvS5kGexmovLjZRui0FQzNIbj0Y7
         o2sevOttb3J6KCwgwLnmObi/TiMbhC7sYKKij9NKLBEuFEsWHhglovJLXZG1JOcGzW2i
         UWh8PvBopnYorSlduH5CFCPFD/JZHlbVh19b4I1U4KPHeMhH+I52q8KNF+/jpue0evqU
         +UO+UGv1hv10EkbBr4NwVxmG4UFc7rnc1wEFAvu/f6+Bs3I+ROWjOffywJYT0rwxpVb2
         itDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062384; x=1796667184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yRMvcT55qpHLyD6UviEjW0Nxvon9BiSnKWA1bF2az2Y=;
        b=zOCGejuFut3EEL622vGu+wZOqlBeq7kcwh/cJjTvld1BnkGSkeDFGSemevU882KCuI
         XCcSmmbUzZL+DHab203Xl9Wd3nV3HKdpZdu9CzwctY1gyyj+UydbtHA0D6wb+1OClqq3
         +ta7wyRhOE1PRqb7HJhvVxl7vfYxQo32KNmF4FWHVkZ/PBt1wT0YRFr/827PZXleU2F7
         FvISeUHhdwiZ2NhKkBVd/G3MffZyZjoy8IIERq9FZY3FvmyZuldXgbeBSbZcrLbRPWFj
         Cav3tqqPKyztPBmExvUdBbnlcpe0RtwzL+xZhSNoBzj1p4c96L51Zs+bKaFoiOyAz4JC
         XLeA==
X-Forwarded-Encrypted: i=1; AL+hErHMFfWL0FwG95qkIUSB+CSZPwHS2qVWSM95ug9FZppViOQPXGdayKO9lz7IJ3YPScJSF0VV5Ln4NR2C@vger.kernel.org
X-Gm-Message-State: APuU4Z+B3rp/GYiPWxlFy0lYE8rwpMxH5WO7TQL0vceK11ZsVM3uwJGx
	2Mo1wUez/BtZwNJby77RB+IVokEf6+2ueKw7bdjDCMq4MpgoBuXj9GHa
X-Gm-Gg: AZFdTZeGFsiBq37cFsGYwJUtAZ01Qi9tPsnCcm91ySLEc1FR+yW32HmmMoaU38mx/tA
	LhKjLrRhjshlt7F7SN6Mo08MNU1LWhdLHDmB9+AMvO5+Z09MuldlAN08JUQhuplfa4zImVlAHdg
	KPWZ1lGIuoydRB/2xBAjCtmtB8s+ys7jo6VLQZXssXwQFpw+30Neez5pbL6mMa5bdIKtGKXGIgI
	+nPGOipMSHEY6YaZeWpZT+ugVGt2OiB0epR3A8g1AtzJRM3oIV3YW8Q+ep/UI0MolcfuGDQlTWF
	ol2AVQ/NmyO2tyy/JhqtTTx1cg4/IP4KN0fk0sg0iI+zdFZv39T03Z/+o7eGBTJqnH5j1hIefun
	jCr0qohkk6l60u26yvsfUIZvseoMyOPWBzGvd3XfjzbZXQno8Ux8o3I3/jbTEHGR+8Rml5TQMpH
	zY62WtzZGxla4fxvTe5CIGTxUV9CmiQzrmhhgZHPuJwuNc1QT5jishmYsvnh4zaUuyBQyYM/vzM
	uL34aTFjBNZH6cdSj/F7aVNVfZtvgVipIQN4qS1wj/MqVVanZz0IZarD6ytfo00Fn7gsGAr7+mG
	/N7Yy0AlrfY1rH5t0czZ7/U4OSNHOzq2+3VY+Hv4MEb9W+yqTY0TLDPOApVYnw3FQpEZXuWH8u+
	3q6cN0TKVRAGZ2sibU4yllr/OWkSsiQRNcg==
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr782517045e9.10.1796062383420;
        Mon, 30 Nov 2026 10:13:03 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:02 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v17 0/8] clk: add support for Airoha AN7583 clock
Date: Mon, 30 Nov 2026 19:12:45 +0100
Message-ID: <20261130181255.693022-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This small series introduce some cleanup and support for
clock and reset of Airoha AN7583.

The implementation is similar to EN7581 but AN7583 introduce
new reset and more clock divisor support.

Changes v17:
- Check return value of en7581_register_clocks

Changes v16:
- Add num_base_clk extra variable
- Add .set_rate patch
- Use dev_err instead of pr_err
- Use dev_dbg in hot path
- Better organize patch order

Changes v15:
- Fix num_clocks with new implementation for AN7583

Changes v14:
- Fix wrong definition for chip-scu
- Use scoped guard and guard API in reset
- Rework for better num_clocks handling
- Address some forma impovement suggested by Brian

Changes v13:
- Use guard API
- Drop spinlock on read operation
- Use enabled/disabled now that they don't sleep anymore
- Rebase on top of linux-next

Changes v12:
- Fix dereference on pcie early unprepare

Changes v11:
- Move to global spinlock
- Move pci ops to sleepable prepare/unprepare

Changes v10:
- Fix whitespace in include patch
- Add reset and phy cell as required
- Add additional patch for devm variant
- Add additional patch for lock for clock and reset access

Changes v9:
- Fix compilation error for priv (again) (this time fixed)

Changes v8:
- Add ACK tag by Connor
- Fix missing priv->base assign

Changes v7:
- Add further info for DT patch
- Add serdes selection support
- Rebase on top of linux-next
  Link: https://lore.kernel.org/all/20261009070725.13196-1-ansuelsmth@gmail.com/

Changes v6:
- Address bot suggestion for DT patch
- Add further information on chip-scu phandle
- Add dedicated PERSTOUT reset and PCIE_HB reset
  Link: https://lore.kernel.org/all/20260819221458.30040-1-ansuelsmth@gmail.com/

Changes v5:
- Rebase on top of linux-next
- Drop even more patch to reduce patch delta
- Make chip-scu specific to AN7583
  Link: https://lore.kernel.org/all/20260528190000.9164-1-ansuelsmth@gmail.com

Changes v4:
- Add review tag for DT patch
- Fix clock patch to use en7581-chip-scu compatible
- Drop PCIE SCU SSR write

Changes v3:
- Drop .set_rate patch (will be proposed later)
- Drop chip-scu binding and related patch
  Link: https://lore.kernel.org/all/20251106195935.1767696-1-ansuelsmth@gmail.com

Changes v2:
- Add .set_rate support
- Rework DT to EN7581 implementation (clock driver is parent)
- Add additional cleanup patch
- Merge binding with schema patch
- Add chip_scu phandle

Christian Marangi (8):
  dt-bindings: clock: airoha: Document support for AN7583 clock
  clk: en7523: use devm variant for clk_hw_register and fixed clock
  clk: en7523: don't call PCI clk OPs for early unprepare
  clk: en7523: protect concurrent access to reset and PCI register
  clk: en7523: convert to full clk_hw implementation for en7581
  clk: en7523: add support for .set_rate for en7581
  clk: en7523: generalize register clocks function
  clk: en7523: add support for Airoha AN7583 clock

 .../bindings/clock/airoha,en7523-scu.yaml     |  26 +
 drivers/clk/clk-en7523.c                      | 808 ++++++++++++++++--
 include/dt-bindings/clock/en7523-clk.h        |   3 +
 .../dt-bindings/reset/airoha,an7583-reset.h   |  65 ++
 4 files changed, 810 insertions(+), 92 deletions(-)
 create mode 100644 include/dt-bindings/reset/airoha,an7583-reset.h

-- 
2.55.0

