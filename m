Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545524;
	b=lruLc/hrTZZdupfRlm3GXRItII2TqWC3Zvv1u7rKaF4MiRpKg5j7YTC+VHTbpgsadWls
	 uUu9IquvlDlBXTHMH+vzrqgQKdIvohnlsc0MMZbKGKYoghCaa8Aofx27UQwJ4MQB/MyYr
	 oVPENHNtGboOD4lpXeINQPNY7l00dAunz+VWBroKBE7t56YwfRGUblLJcgjDZ+9fc2Uve
	 AsZEtTcP8qnuMqapCRUNy4YOu25YHOQKbfhDFRNK5z5Bq5DKt93/WYuPZab0CPa8lvYRQ
	 MD+P1wLc3/xkmvdswy8jjzqeLe0Iwu1hlUM5Hy05Ut8O8ZI+lcQCZhasbcBjoj4ognQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=69IWSSJRHeSJr3K6WvdRCFJ42UqThjDNAKSbCalMgUY=;
	b=JIpD3FiKAnZA4pnPD4hvAKreLkpePHAny30dUp6174VQqnWjQMxd0fXfc8tDfIp84zwF
	 dsMQYY+Bc2uTDG2NjcjAA0RpaUHhIEE2YN35FuLyvkuAO/KFMQfRzAnDpHtfinQ1fFFzL
	 5Te5onRjX8HoweQLIASIWat8oCFMaAFKy1XRT+PUXNB9JdeYKN+drfs0TkPK0P3CRfibe
	 j7p03i/nawNVQ8+VHb7XomSIpRULP1ShiD6cBhDXsM9md2JrxNsxpMp/vr7nS9EU0Be4/
	 uP86saKMi9RiDERhrcbP/o7gYiG+800ol1lNiBYMNBsPsAJ7TgSSDCjUg4AprmtXJWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJcK18C+;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AA7606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 08:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJcK18C+
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4605589c88.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 00:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545523; x=1797150323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=69IWSSJRHeSJr3K6WvdRCFJ42UqThjDNAKSbCalMgUY=;
        b=JJcK18C+WqtDD5wKgCOvQ364FSJ8ykMaQlw7enk34Y6LMfO1BoaYmrNXd4FrQT7ptP
         qPutwsQa6CYvzBT+EgFGOoQlWBZdQDKlgbUHOMIMSEt0U9zBYQnnG5XNthPg+ZgarLha
         JBu40UrAgWhbkBn0t49iS5WPWqJqwSUir7lNhOlmHifkv+PmPIn3D2hbtDgx/GXinJy1
         nZtMo0EvCIu1VKThaj3waVz7b+2tFf8JsLDqdZ99MYdLqf68/cYT/tO/doMCW4A7PN8m
         +iMhG6PigN2P7XlT8lCFMHMU4K3eemv1Y51Ybgi/h1lDjLIccD5fZlVGDplsqdva5qfK
         UL2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545523; x=1797150323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=69IWSSJRHeSJr3K6WvdRCFJ42UqThjDNAKSbCalMgUY=;
        b=1dK0p0hE0iHV+AefGA3YrkkiyoB24ip9V9PCyzn64c/nS3h0Oy1p3I3IVKpc/rc1i9
         heoGf9EV3juX4ZppVPCESYL4vX3r298iycLjdreo7js6XbK17Brb89wbmH+SFv2JlE00
         61QcGmvfs1WtRRUFuxyQd7SIrb+VY14kYy8XXyTc4VkMJ3xGy6nVrUgesGWLZ5QK3oyY
         bNAUBJQHHAyIlguar5sAbyOFqywLJNwpm4T687csBZUZXUs4aVohSLfVBYBwD8s050pK
         /IHmPeu9XaSk/AGtPi404qn4x+Z0GFO+CIn0UWFk+eC+r8xXlnarVmpBkusem43PAYCd
         kryw==
X-Forwarded-Encrypted: i=1; AL+hErEfSUu/Ysz/0l5KStk/YDgVeqGGiGdxH/J0aPCW5voduD/u0j1/bRmQgLhXOngxgTefPMdhug8Bagxq@vger.kernel.org
X-Gm-Message-State: APuU4Z9KQQ7VawEGwMKIna3UDjxJqdSTYlG9NcrwHwastQHnmOWXk/hX
	jfHmJ6GFX6jjoKlbEvMwl4DgFW6lzINkeNV9t1b6xjbIALZjtNcvq077TBvPVABy
X-Gm-Gg: AZFdTZd6EIKjbrvLtcujRQMI98eb6WPAYoN3tv+PBUqfmbt7pYxT9bsj/0jhLKXNe85
	7eQqUZ5rJB4oj7d7Sn1G3Tq0LSvYTre8r/z/S1JMZy3FWKLvQtS8pQisKaOlXvp5sy53B6eyL8A
	6p+wjqWqVK21tQSDXDXyMfV1ncMZ2VAZ8QP9fq3m712/GkUosDw7TW6nKKkFuNmGmS7C2D3+WC0
	um2+IyS1b2qK9DG5cMDCnA16PKFEiq62r8wteny7r9V2/O2dXHH/7ThYVFYbkrCHKZX33Zxzpo3
	IofVEQTDEokGVVdIOzdnj5ctVullxMIXe1QD5X/DOFnqBeOYEvCyP7ROev9SzDX6SHsAOAf/Kie
	UoyWlsZJWPzjkBnoXlU0phWbkSqiiwrjYThCZpLavnzFJKgL1kTuMLA+lLihIX9cRXWqD/KltYS
	33k1vqMMBQn3O3BzVXFVg1g2c91zx5Grj5qL6j42rs7oDLotrX3ioB7DA+qjnvIeC1xq4hUO7kC
	l7zBm3QyURMzPWytZBlkTKqo/i5ghoRymKZwmvTEPkEVOyBAdDACeJ0VXl1VdO3vHd/4P0RItAi
	KI/DK3WjFNMXSCCBo07vQMFYW/+ftca+Sl9KJKqoqtKRyd8PiYYeupQDkA==
X-Received: by 2002:a05:701b:2203:b0:1b5:c1c7:6a4a with SMTP id a92af1059eb24-1b5d70ed213mr7090159c88.25.1796545523348;
        Sun, 06 Dec 2026 00:25:23 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.240.170.43])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm23353219c88.7.2026.12.06.00.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:25:22 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: sre@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pali@kernel.org,
	afd@ti.com
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prachoday Sutar <prachodaysutar7@gmail.com>
Subject: [PATCH v3 0/2] Add TI BQ27Z558 fuel gauge support
Date: Sun,  6 Dec 2026 13:54:59 +0530
Message-Id: <20261206082501.10506-1-prachodaysutar7@gmail.com>
X-Mailer: git-send-email 2.25.1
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

The TI BQ27Z558 is a single-cell fuel gauge documented in the same
Technical Reference Manual as the BQ27Z561-R2 (SLUUC54) and is register
compatible with the BQ27Z561.

Patch 1 makes the bq27xxx I2C driver take the chip type from the OF
match data via i2c_get_match_data() and use client->name for the
battery name. Until now, probe always looked up the client name in the
I2C ID table, so a device bound through a fallback compatible got a
NULL ID and crashed.

Patch 2 adds "ti,bq27z558" to the binding with "ti,bq27z561" as the
fallback. With patch 1 applied no BQ27Z558-specific driver change is
needed, and the battery is still named after the exact chip
("bq27z558-N").

Testing:
- Build-tested on x86_64 with W=1, with and without CONFIG_OF.
- dt_binding_check for bq27xxx.yaml and checkpatch --strict are clean.
- Hardware: Kneron KL630-based board with a BQ27Z558, running a vendor
  Linux 4.9 kernel with BQ27Z561 support backported and "bq27z558"
  added to the driver's I2C ID and OF match tables, with only
  "ti,bq27z558" in the DT. Voltage, current, capacity, status and
  temperature read correctly. This shows that the BQ27Z558 works with
  the BQ27Z561 register map; it did not exercise this series or the
  fallback compatible.

Changes in v3:
- Keep "ti,bq27z561" as the fallback compatible (Sebastian).
- New patch 1: add the chip type as .data to all OF match entries and
  use i2c_get_match_data() and client->name instead of
  i2c_client_get_device_id() (suggested by Andrew).
- Drop the v2 patch adding a "bq27z558" I2C device ID; it is no longer
  needed after patch 1.
- Drop the separate "Add BQ27Z558 support" driver patch planned in the
  v2 discussion, for the same reason.
- Put the driver change first, so the fallback binding never exists
  without a driver that can handle it.
- Correct the testing description. The v1 and v2 cover letters wrongly
  said the fallback compatible was tested.

Changes in v2:
- Add a patch with a "bq27z558" I2C device ID. Binding via the fallback
  compatible alone left i2c_client_get_device_id() returning NULL in
  probe (reported by the Sashiko AI review).
- Binding patch: drop the claim that no driver changes are needed.

Link to v2: https://lore.kernel.org/r/20261126201959.28743-1-prachodaysutar7@gmail.com
Link to v1: https://lore.kernel.org/r/20261126191906.25708-1-prachodaysutar7@gmail.com

Prachoday Sutar (2):
  power: supply: bq27xxx: Use i2c_get_match_data()
  dt-bindings: power: supply: bq27xxx: Add BQ27Z558

 .../bindings/power/supply/bq27xxx.yaml        | 72 +++++++++---------
 drivers/power/supply/bq27xxx_battery_i2c.c    | 76 ++++++++++---------
 2 files changed, 78 insertions(+), 70 deletions(-)


base-commit: 7778cfebeb93187a47251df6ad3fbbb5709e6786
-- 
2.25.1

