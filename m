Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927194;
	b=yphQvRWkBm6dj/lHB965K5MAEfjG9EuBG9T2yUu+IG4vVDdHCFgfFC+9YZ/ZQ3008B0N
	 Nm7we3/1LooH9y/JhCi5Aho44q5phyBPUf6LHVbCg/+K2AqmTChuZHyaMe1StFmxxsYjP
	 WN9cNJahH1p1OTh9+yAM7VcI0/m76MFUmPX9PONCH3TBkLfJ4JxvZtKeN72cr3+oosqjU
	 uTi9vKWWedRNNZRNlNUHA/GUVLfUwbzctzg1nbMyxBh/g1enPpRW5TxXwSdN8CWTsvsCr
	 ttg1DM0ccx4O3FMLYxtUrTJ8/xyMB2bbvNCzNj/yJtRsTOGdgY7SBTYQTnW+UaNTkAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
	b=KX3V7IPUx55nYkvjVdauULojP6w+lRY5Aqwg/pqYMzdzi/86sPbUcwID7yl4XC+HvWxB
	 l0ZkghsLdZTtP93hxVAU7lZdNAJVAWwHjU0jmbiwpccv6aOYeA8q7jhRrxq1VU4dg6Ph9
	 dEcU9x28nq6ACVuvk+ub///NX3b/6HAIzAyiiFAI2x6b4JJnr97r01BAry6k/flnKwjsI
	 sDfLS9vTFS36KFnfQoF1BX3oS/7qkvHTIQxjry98CSTZmjad1cGwF9QiorPjG2UbEAPKB
	 L1KwFZhNPT6a6XRGv/lP7//+71uJDvYzpJAiME2ZV1lSoZuyELsKLv0PCGqePvelqXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtwGVKwA;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FC3606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16FC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtwGVKwA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso32959f8f.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927192; x=1797531992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
        b=vtwGVKwAnkIddyiaR6M1Lam6ecNdxEoYaE7bXB+fvlsFt3AXpHkGaUvPJPGa2IdFmE
         kOTUa74majpBBOM2nP0gY5UJv4+jpYRnQjCXXUn/6FwQX1edfr/JJHG8UiQSSm7V47wX
         fzIpvY/Jn7oKaoRWv0it8DqXF+/YG8fcfPW1EWnrDAdSnsAktnkg7Nb0BUmOiYbsdCtz
         C87E+1L7Z0kq67VFcIj8XvbtBxNT9zV4WsnVHb5PiqqRUOdD7CKVJB12j7p+18VUXnwM
         D8QQ5DZF2jcE2WN1a3zd3zsW85QrycVw0WN6xdNfNewLvPj+LoGOw23okRZxwrAo0g/H
         ApXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927192; x=1797531992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
        b=IY6VzIfVb/N5gXh33VuETpjdBuhubYAjJOXnM4RcsKaaqtgmscNNgbIGO1tA8KJjuW
         B1kLpY5nULsxEnYr7dNNcjxfFWJH2odPLtMMCMgCtbCYzQ08Pp+0+nJXfYUo5yF+jWYN
         MqLzwqMR1F1ZRcokPW2Uyr8aInQv7zOrBGmfs1O1fKJYpkxA1YrGoLsKUDmfW0pN6ZfG
         Vez+uLHnh8ylKti3EYnoiqu2cfkMYUXnSe2V+2luC345x8ix0GElsZL4dqr6WDHcYweG
         +ag0YIs2Q51fV3UZoImm2gh5tp1C3E4YZnZkAWT1qJ4EOAwQcDjqgy8PTulZ27TyuBTS
         Ip8A==
X-Forwarded-Encrypted: i=1; AL+hErGalIP/Ont84k1D06hfdQSoznJbquIXdCR4mwa4rlYE66sO2soRZvWBnKXMEMfwvttN5q9ooxSkHrLJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHBR7Ihy8Gj/2qIaguAFm/hSAGTQju/ggWLto967nmK4GZWa/Qv
	KOCa6UhRyqOI7JZlLpOxXH2eXykNUcehO/M1Ki72Y8gtpxauuR8qlFy+
X-Gm-Gg: AZFdTZdzFX6lNjoOt6VEiq99AcY/CNryImkkYXCMQVc/ofzK/YkARf52vcFQEl5mgE3
	3JWQ6sU2vxIYaeHparLTEEddQZ4YevjCTZ3NMrc37fqfbYlsYsvafazWdezSWSOSnwTkQi+3EvJ
	BRYHiXojZ1E0rD3e3RmyIsh7RpYn2Rcb2ujXWK4FTZ+VT8L98w5leYnB98rtp6NwHr7+Ntx4fc/
	OSWRsHFCYD22xQrQBAx/BlJ0EvyD3eK3BopCpKSrqqVj0Um1LnhEoycuCGiFsqrJ3eRhY3+T43w
	WVBwRvcSUMEQzy3hfcem8lQYUug1S5/pLxtNg8Admf8/pi2wS6eKXK5DbZCPI6z0atA4XSUqSWI
	QY9q5iAMflx+LoJeXIbxq3p0GZotjr/xqeo3oFtLm+BEJ2FxgkBxRoK/0fWETKY6eNEwFYnjDU4
	8C2T4C0iyUtUfy4A/9Mrmi3pn8a3Aa1Nx7ywS0NRj4T+3R0IoOHkT0xS0GkYuU0eHGRkqBQJxFX
	lrA+vV4LTNGu1WzFcNBAfMvkvyDOwRaxYaslaq8sWjcvtrx560SlCalV0Ul570bnVJxlAumE0yL
	CUlQqeA5uMsrYoZamtAr+yu/n9zDgOE7JDcYcAWtImWzdf31T4UBrF8=
X-Received: by 2002:a05:6000:2c12:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4e33acde53amr202208f8f.5.1796927192349;
        Thu, 10 Dec 2026 10:26:32 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:31 -0800 (PST)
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
Subject: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 18:26:16 +0000
Message-ID: <20261210182619.377618-1-pmazzini@gmail.com>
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

v5 RESEND:
- rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
  carry the V861 context
- add Chen-Yu's ack on 3/3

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
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 7 ++++---
 6 files changed, 21 insertions(+), 13 deletions(-)


base-commit: 04b93ac5f0824e34715cd00c05785ecd149cd88d
-- 
2.53.1

