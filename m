Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019816;
	b=LL5snw6tnzp0SuaNNKp0Mqgia92rCv3ZZfVSF2b9kruRQW7iG6Lab0ZK9YCpCui4954r
	 vj8/zLBRlUKhhltuFL34utMbOiyOviUxloud/GLAaiDDAf/aC/YXwklHTiHBDmSmD1yuX
	 UtIOPppsHs1goj6dh19SxwOy0KZ+Fq+ZzFDNGsgOoHS+9kfUct7bVgt/grOr3jDj4FS3P
	 wrVZJ7+rzRR1XvLnYSVzw3VtqGThCLU1iOcty2oqAtNRwdevU8S+kaRI39s24tVzKeymL
	 qrkPvA/SrdQAycLIzt3nH4yFvYQpO+oxkWXaiTt70izktEhc5vUBy4H1SlN6rEpW6kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
	b=uMDCdzI5L+Rm/xbyC1CRJnqBe1iHAMuHP+FQBonjZu6wtFQjOvRPxdhwZVRVNduN+lo+
	 SETdRRFHGxTxgdosqfSqsMoVmnMu9BV7ftepM5EC/rpCZO+iKdDgnXKES3+fRRwu7kRki
	 0ZjNGW5WIA9/eX8XD4iJIa3vgF/iFSZfena/itPxUHYLUulvvvkWtWyWgb3DbdzRSMg1j
	 p6/cjEFFWdK4aVHhpTs3cppkZBAf+1SSG0pHbVKKjUY1PPcNFxszC0cmUHfJrjDenz7J7
	 OgOBQCJhLhiHTggyZkEt/+fW5bqXWXQOp55s893u7IqfpGUNeM2WK95ba4udBP/gNiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7q54ZbC;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5389606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5389606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7q54ZbC
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso672083a91.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019815; x=1798624615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
        b=p7q54ZbC9z10yMZdXslMj43mKaeNgvyO3YAViOs4a0Eze7Y3jLtFBQtHLwDdIUPyzI
         cdMZiyUN6EUcdU9cN8sXbR6W/Sdry67yum3slMmJ77hg9+dnu9fSGKJ/jlYLxyDXYbqV
         myrWAb8PxyCRDXP1KElnUutD4ilSl+ZZOnb37W1e7k3WdWmcmh0xuo+XalgHZhxKYxTD
         BYIHQg5FQngBxOKJqN29bSd+3BbA7eUtY+s/CdyOBDvfcCWJZmrahgQJmTXokYNSDVWC
         LgywTgJytpREYbvJn/ITyi/Du9RhkVhMid5NY5WoFCaP8fLlpLgm/jkaSKIz5bXN7Hpx
         ELQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019815; x=1798624615;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
        b=EQVsj7K37V9Bn/Y7b93qUA0Og4MhTia8pEwd7joklw6RtAONkGKkH6AAFh+fCXObsI
         PbwoAaGFXOm+Nc/7ttcdtz0GvZVfxKzb8KT963GFsTZ5VVb2R6d17Z9VK3QQglt7ql0A
         XYCS5Dby8fALqcYiYJmOICd77+6K6gzwKJyb5VGlvo80W/C7KAj4Oo7vPBLnz76mOZAB
         50NTz+PM7Pmtw4EzJ2bD4IT9DKWes5pwtSU20xyTB+5zp0y4wcIUmTaOlwabuXCvGDhW
         LHH3XU8DM8DiIuMunIuV5Bq9mVkZU6Tkiv6l9Wg1qRaAv84cqGKM13G+/odPbRSrp/bm
         ivyA==
X-Forwarded-Encrypted: i=1; AL+hErEzA+Fats5Ae4ObdDtb8guFkNtxDNFYKn/hOrZtDUl7cI1mK6VyODzOaY85yCnZ0oA0creaDP2hx/6+@vger.kernel.org
X-Gm-Message-State: AB4q+uEE5LE4ZHreI7LChdSAEhBZBdkX2Gs85BKIhMgiFtcPd+DBsf9H
	wPBzSeBqJ0ZodhYlr42Wua4L8Cs0S3u9wSbVh9vmPLTvDowJcRVerdxW
X-Gm-Gg: AZFdTZdGY3YGIzvm7vuwFPpvLKVyZ2XI4AzIVSfGrSb9bB9ddb6GOq7AeeWZiZcLa4z
	HlG1nM1cxZAI1Jrl/JhY6KfOaHe5Oi8iqZBaq014t6ItNZLtgQIo0FBRku1jSjSmUwlV54GcUr+
	x65yKDvryxwkWjo+z+ZEhHJYlwfltBaHXaMxANrpEKdwmECVAQOCej7O5sCnhLxUY5y6OGcBdbZ
	mS+yCades4eCoy6XFFvezXFlanyf+4vISx2L3QCD/SjslYme8vRSb11ETVc93oypDsfGjjX6Jy9
	f2w7MYlnww39R4/zV73Ymhey2fn1d69QjU4fk7Zrgjd5CrCXnchGxr0NhSVFiWXDeHTFT4wwmVN
	CZFMypQqnsFwD1H3N4n+SnnWCRRy02DX+zAiAiSiYp/ckffxh1QCHcGAa9NBsFKwuqYSu2ufN21
	kHvJ24q8Y9Uymxo5bmHLO0/SZA3NPkXiCk2rOu4NMPgfeMHi+VjluGSFGAGOD2XWMksnwY7qX3k
	ZsS53ubzg5DWQ7p++QZPRZ4KYhn4/8NDkjg7r3KGlgv+arC8cis+emyq6Zn5Pr+wie+sx/bzEyw
	OwzoexO0iRlQgqRHaIkjvVRwkLOUtSTvKj5VQ/AVYCvPTiA2+xFVCY3C8EFaCkU=
X-Received: by 2002:a17:90b:588d:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bbbb5bf91emr4518964a91.30.1798019815030;
        Wed, 23 Dec 2026 01:56:55 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:56:54 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 0/2] watchdog: mediatek: Fix MT7629 TOPRGU resets
Date: Wed, 23 Dec 2026 18:55:27 +0900
Message-ID: <20261223095529.953352-1-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Patch series [1] added support for the MT7629 TOPRGU reset controller,
which made it incompatible with the mediatek,mt6589-wdt fallback
compatible string.
Additionally, it appears that the DTS patch [2] from that series was
not applied.

Following the same approach as [3], this series fixes the compatible
string in dt-bindings and dts, and adds `#reset-cells = <1>;` to dts.

[1] [PATCH 0/3] Add MT7629 TOPRGU reset support
https://lore.kernel.org/all/20260926-b4-mt7629-toprgu-v1-0-c124bf9ac273@gmail.com/

[2] [PATCH 3/3] ARM: dts: mediatek: expose the MT7629 TOPRGU reset controller
https://lore.kernel.org/all/20260926-b4-mt7629-toprgu-v1-3-c124bf9ac273@gmail.com/

[3] [PATCH 0/3] watchdog: mediatek: fix mt6797
https://lore.kernel.org/all/20261110-6797-wdt-v1-0-7f07755b6074@protonmail.com/

Akari Tsuyukusa (2):
  dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
  arm: dts: mediatek: mt7629: Drop MT6589 wdt fallback and add
    reset-cells

 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml      | 6 ++++--
 arch/arm/boot/dts/mediatek/mt7629.dtsi                      | 4 ++--
 2 files changed, 6 insertions(+), 4 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1

