Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571182;
	b=EW6CzCspEnBd+sVbUT8OmU8MbXpclC9Bs650tVaMv2QoWdbLBmj3lyxuqka/LGS5UOjn
	 mYZn76h4hQbSIGyzVeUR9Ar8jEKL/Dmuo4f8+yKkKq00eY+5Ab9Ia39MUKUTiV5xzB0Ak
	 qwrLSZnKNvG78bfMsOUvOpU1SMX27OllfCxLWvWbNM2WfelHBF/3mdzPYdwU3FrsDHsWv
	 iDmPFEI5XpQnWz3pW7me8880SKSJHlwXA2HrHWIfv0LEovHQunM+y6rNL539RF2wJitZU
	 OkqipKEXRR0SAe0kswLOjOQjTgebzfoDiD0Lh3Jzl8u6TgTFkVYyy6Cmxh5IWe4qkSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h8eiMWDkOaRyay39jem0ehkD7FwRBXKPJL5uPYNdlRg=;
	b=DBeA9EU2TZD2WjWtzptomoaVlmpUGw0O/LJ/BpPod+KbCD/jyROOSDhZxB/cXQQRINIT
	 v0Tj0ypJmw0C8rpB11IUgRQMqXCV6wxTq+jBdyw0CL6Ncd8grOe5DeOjQgjUGDJgN454h
	 9iuPakA7KmzfIlYugOcJb0UG8ec0TZA9MTBouFICKgT0ODTi75yIr4wmz2/qv9mcCKSEO
	 l88ReDUHDW3l6WPawbIb1mCSPNmQ0FzCJcUI5bTFrKy222QW3w1UsPpiVqub712FzYHQV
	 pPHqrg3ZCPIYw2U8PCbquU5s/mpBxTf3KRQqPbMs4FpuHK4pR0RdzWvRxDBBYZ/FL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmDAZ7zE;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD737606A689
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 19:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD737606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmDAZ7zE
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso15817775e9.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571180; x=1799175980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h8eiMWDkOaRyay39jem0ehkD7FwRBXKPJL5uPYNdlRg=;
        b=AmDAZ7zEYLYb8/cX+HmCugllKaeZv9zknptsbciz4+wO1Itc+Sv2Vc+M6wwXJD8VVq
         4vlW1EoLQn2+6buSNj/FQ8NxOg92qUhKmASQlpyDrCKpNHURJ4XhYmLS/6J9bUtMIRUz
         MqsRvfk6j2hvgC1iq879cd+Nj8ZJEIcKw2fPcgAGM4RsEDnM+tGz6A9y+oCiPJTAq0WM
         XR+Zrq5O2OtXsDZ2NvnIuxNLs0t52+Jrd/2GGhN6zylBpiS4ik0pJ/EYnXzzl2W8uKgm
         zt3TOBNuxa2OlAyjm1vW8b18PeKejNid6RnPo/p6GKMsHic9rUofSv4RlTRemS7HnsQ1
         yjVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571180; x=1799175980;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h8eiMWDkOaRyay39jem0ehkD7FwRBXKPJL5uPYNdlRg=;
        b=fx81XV24Wkeylw4rfXf6olPFyspS5nFRXZvDqG/iN6HERuiWMRvC4IIBfizuX+fni/
         ywKWN+kME+LK98+KgX881DNwpuxhC41qyoHN3ph4K7BZq8m/rJVphEj/a8FO9gOixvbS
         7ukoVgnJ7AnDjAE09UWn3RCawXHgZLXGCm64CPA0AdgfjPpMR3HJX/BWw80EXQ8ptl+i
         7wKgXsKO37phaYVmQI5KKWGDWkoByTx0KahFQybySqFFx76T3DnwLN6OHjSJXEmMvK8c
         8jR6lonp2DXTJYRgFLexheX4BF3He9F5UbFQs8kVxRVibTfwhQCdGzyFhShTQnOv8WgQ
         khiQ==
X-Forwarded-Encrypted: i=1; AL+hErHuk6eTzx6zWL/P/MlBklvZW+Ltchz5ci94F23BdR0vWpmxPo+OeLg5afABOlk0mDbC0AN6j0TKPKfd@vger.kernel.org
X-Gm-Message-State: AB4q+uEe6cVUzoDV+DKmz3oY1fKDqmUjy+ajrMZuYer3LVVXIZq+XRav
	XlTTE0XaLKy0lBINP4jBkSMHVD4nEUg/gCUT2/rKKBTRP2TFSMXvQJ29
X-Gm-Gg: AZFdTZfGw00NSaU4l69kVfcXwNAq3rmzNHumYavEOV/qm94IDj7TdDY2ksWNr3C5q6A
	puc0+1ZGXcD4Mg6XYEG4fObp3nzd74Ewx23AilQgrt7x4/kGzdq9pATMMoWphOiwUFF2Z9CDbdc
	RJza+m7DB7QsUSFfufIA+PlnEIGxS9XEOoxYjHUPfjcPlnLYY1mvKk7pLsAtpDjLJudyMfJTYyX
	eG1r+MOLMPPjAvIPfqk9j1V6V2IELtqa6oWKMLsCOgJyYvHNXcHnbCBETRgHxku2ANE3dyjbwJM
	6HxQqBJ4v2ZFk74S3oSYTltf2Lx5TW9Ry+MNje8W5pyH5icqlrSaq+JxCzzYXVliCNcfgx6I3ny
	7dfGdE9h9NEG51+1E+D58SAp6IJMr5pTUgJFahzZPRkJ0KwecsYWYzQgDwjt02R91M7UuoTi21s
	ivngbL3jvpkJz/t4AyltSiPtlS9Cdggve6+mrk9cfm34FhYXtMVw0j5aEtfZQXVHZwHnCp6xIou
	K2UJomv7Z6mv2srFpcGV+W9r98NgI1GkhMVKaurJrGGWDgI/gq3iDtrtC9v+2FsqapD6F8tOTmK
	vHYbIsTPJd/jpdtCkG6klO12rf0invpAwFE6jIaaXjK1lpkwQdvkE2Gm8gn0DS0OLgUjFFPEloN
	a7V5uavNxQw==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr415120345e9.31.1798571180027;
        Tue, 29 Dec 2026 11:06:20 -0800 (PST)
Received: from rillian-arch ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm811904285e9.5.2026.12.29.11.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:06:18 -0800 (PST)
From: Rillian Grant <rillian.grant@gmail.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: griffin@kroah.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	koreev.r@gmail.com,
	rva333@protonmail.com,
	sakari.ailus@linux.intel.com,
	andriy.shevchenko@linux.intel.com,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rillian Grant <rillian.grant@gmail.com>
Subject: [PATCH v4 0/2] leds: flash: LM3643 dual LED flash driver
Date: Tue, 29 Dec 2026 19:05:47 +0000
Message-ID: <20261229190601.231571-1-rillian.grant@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds a flash LED driver for the Texas Instruments
LM3643. I wrote it to support the Windows Hello NIR illuminator on my
ThinkPad X9-15 Gen 1, which has a single LED connected to both current
sources. The driver has also been tested by Ruslan Koreev on a ThinkPad
X1 Carbon Gen 14.

On both ThinkPad models the chip is described by ACPI but has no _DSD.
v3 supplied the missing child nodes from a DMI table in the driver. As
suggested in review, those board descriptions will move to ipu-bridge
and be posted separately. Until then the driver will not bind on these
laptops.

1/2 DT binding
2/2 driver

Changes in v4:
- Rebased onto leds/for-leds-next
- Drop 3/4 and 4/4: the board descriptions will be handled by
  ipu-bridge (Sakari Ailus, Andy Shevchenko)
- driver: add lm3643 to the subject prefix
- driver: defer probe when an ACPI device has no LED child nodes to
  support ipu-bridge registration
- driver: fail probe if a required current or timeout limit is missing
- driver: read the fault flags before enabling torch or flash, since
  the datasheet says the chip stays in standby after a fault until
  they are read
- Collect Reviewed-by from Krzysztof Kozlowski and Tested-by from Roman
  Vivchar. Roman tested v3 on an OCP81373, a register-compatible clone,
  with the driver modified to support its device ID

Changes in v3:
- dt-bindings: document the enable-gpios (HWEN), flash-gpios (STROBE)
  and vin-supply (IN) connections (Krzysztof Kozlowski)
- dt-bindings: drop redundant minimum: 0, use led-controller as the node
  name in the example and tidy formatting (Krzysztof Kozlowski)
- driver: enable the optional vin-supply and drive the optional HWEN
  GPIO high at probe
- driver: reject an out-of-range max-brightness rather than clamping after
  registration (previously LED core applied max-brightness exposing sysfs
  before the clamp)
- driver: allow a torch output to be switched off while the device is
  flashing (previously returned -EBUSY)
- driver: take the chip lock when claiming current outputs
- driver: fix indentation in lm3643_torch_get_brightness()
- 3/4, 4/4: use DMI_EXACT_MATCH for the DMI entries
- 3/4: log use of the DMI description with dev_dbg() instead of
  dev_info()

Changes in v2:
- Rebased onto leds/for-leds-next
- dt-bindings: make flash-max-microamp, led-max-microamp and
  flash-max-timeout-us required
- driver: return device to standby state when the last output is
  switched off (squashed fix provided by Ruslan Koreev)
- New 3/4: DMI mechanism and entry for the X1 Carbon developed by
  Ruslan. Plus a minor update to provide a reg property for consistency
  with the DT bindings.
- New 4/4: DMI entry for the X9-15 Gen 1 and update struct names to be
  model-specific.

v3: https://lore.kernel.org/all/20261011191026.149338-1-rillian.grant@gmail.com/
v2: https://lore.kernel.org/all/20260928094302.86966-1-rillian.grant@gmail.com/
v1: https://lore.kernel.org/all/20260821083620.68324-1-rillian.grant@gmail.com/

Rillian Grant (2):
  dt-bindings: leds: Document TI LM3643 dual LED flash driver
  leds: flash: lm3643: Add support for the TI LM3643 dual LED flash
    driver

 .../devicetree/bindings/leds/ti,lm3643.yaml   | 143 +++
 MAINTAINERS                                   |   7 +
 drivers/leds/flash/Kconfig                    |  12 +
 drivers/leds/flash/Makefile                   |   1 +
 drivers/leds/flash/leds-lm3643.c              | 824 ++++++++++++++++++
 5 files changed, 987 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/ti,lm3643.yaml
 create mode 100644 drivers/leds/flash/leds-lm3643.c


base-commit: 811324a0480318c72c662f66b2f895998ded4be7
-- 
2.98.0

