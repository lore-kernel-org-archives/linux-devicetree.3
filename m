Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436789;
	b=jf7ZABWz5LxcW+JN6J+80lgXl2CKQC8XarAG9uFu/xM1sdblKNMgI4uGMwd4eTjkF5sa
	 gzpi9Bo0WWNvvNoH9FwIgAq6NFBcSTuj+Bi6banvFyGs/ZrYWsQGHt+HUjpwmAeNA1CwG
	 XiMBowNYvDm53kZOPZ+mycgNbrZRiDVbzwWIGq2zcG9ub/NTQ9AVqG395IeT2ToXKiL9l
	 3+wL9hsPjrU8GFZj84cVQbggIZVkkgdBgD4/65WizrzGMwOCH7RW9iiAt6lMm87u0ITXF
	 nmrK7BU35uXkIQ7zeqQuc6n1M/eaFHJinMfb3yYHw5f4TkrFrH3ggsXXOtezE6jlvwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
	b=ZK+IU0lvamrT7u2blDUIDJ4uul82701sgkXKM11BWbJV9ofQpXMJawvF+VGym9P8QevW
	 SFDJM30ol9EdgrRr88WjryVgT+NMYEJEACM402HULtOYKW+xC9D/dt24gYJE3OFr8EHSN
	 JUdhnedz/fFebV2NarA6pKh5MLPdNu8Tjz/gfPu5CaEckRqY+N4Qh3bHkcFGv6ZQxLHNS
	 dcZ+SuBAVseeNiIxDaQPgujUXmnNohi9ooD4LzZ2lpsEegDNGRugO2ENAJhTbwvj1ipT/
	 bBFETG3aGUn6I9EGY1BCAL61GwiFaB7FR9/c6dYB//eND4l3ZdSbAGRzXhDhjaTNuWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTvZcuAI;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148DF606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148DF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTvZcuAI
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b00573377eso16884241fa.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436787; x=1798041587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
        b=RTvZcuAIe9nw8eDUJei9WX9g9IsHjYzA4Qjf0u9TB3YtO2EKEx2m0b1EMcAmvSYkpI
         3yI6EYYMjiouWiIt2qC9/ftVkaagx01zjlPoRbtJ9AQJbcv448IiLzE82VYFPEQhL3uY
         pCiyeFLLoHUh+NL4xw9T0hdAcRAKVvJ0AMe7UKPzNl7y1tjo9ya4YGqBv4w985Al3By6
         EWGB6c+8DigYY/UIoPEO55gSmobBH3x/b9mtfN/bCg7Mn026AN38tRXwYMIebHD0XeAA
         ag9ljM4Hhd3u7eoIBj09FeI81wQkHyb3DwHIp1Qq5LXoyibI3qrwVnEx/U9lUi0uQY7X
         cplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436787; x=1798041587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
        b=M4IJG/9PZzkd+xys3PLBpTVsjLAJP2MpgDdZ4ORJ6Ds2qRDQWyqB8pGSU94hHeVclL
         w4NoyV/Yv8cncVmUwgM87bbK6Pj6Ojf4Akd2i4kwAyCLF3dQyRNYCANe/JN6EVm5wq2M
         +UBhUx0WZ4m2O1kAxG0L+KIjVEpkhp1Sv9WAtl9d2gRCLwRVd/h9w1DkZGJ1gGyOrG7E
         NQhKR23JjliyhLmt1GJFJy0I2cRAd4JtiJFSBaxgo3W4RkkelAKNYo26k/I1xKnnW9CI
         G3JMoDe0MkfOxWtUqXw2XWSbQHizUnohaL5Yzu2fXYdQbWEGy7QfMPT/aDXtAWkXqjlu
         +/YQ==
X-Forwarded-Encrypted: i=1; AL+hErEkA+Kh92tf/blGFi8Ga7ZHaRRmeuThAVtlWHj3Gj/lY/59/A+6bvLpTxNCjdVuzP3ZUQ1NYc4lU8Ye@vger.kernel.org
X-Gm-Message-State: AB4q+uGlL3B0RIHFLq1M40AvSMN0LAA9md6Phodw5uUayXsh/WqTS20i
	ZA3+xpA7CUaDd8dWulS6jw2/NJxCR1cZsaDK8NPS8ICb6vzjwB32yk1z7Wy2mw==
X-Gm-Gg: AZFdTZd+Qc6/ZdMaCIhbgg1krX1oESN5tgNETF/6sY8UiyiLyetEtHAVnS92QeLZC8x
	sJ8M1BkudZ75yf+bgXzus5R0a0CTix2TTsoHVvlo7NHPiGEt/GV/2lRo/oqqQipT37dW3yKdQWi
	ODejCp9lIYix8buBTGe9QUc53Ngy5C/Z+OQao9KgxvkGqxuJLDxPRQ2isP/QPR8LrBvPGW9uwKm
	kRYCNz1A09K/tNwKcsUSpjQK5DABXKlyoA2cvWAOIrfyvTZ9lx3zjmGHpbksondVFQiqeNH45bO
	KAcIeYtfKLbYu6C43RB2d21sJmv2qzPbJm8WieJ8YIyZ9AqdnYClVSTE6dItdD7aQIP8by+Du8l
	ygkF+W4lVu7HVDSxmSb/wCoIrIMsjaLMZ91p3/CiFlMscsa2hFkCEKj5Yz0qBNfnTQj87ixR+gt
	MwOHEIhj87+iCkgZWpfYGHf+SIBKIi57s1GSLJ1rJDOKMo47OC6LBoxmxe+CeQ+ntBszsJyW1Ln
	i4ySlZDEXYQft+v+LWg8u7ZCvsQHmfqCgteZ1QEWnAy7EMJUo/M+LGEqxVE7LN7oS+x9C775uty
	AIFa+VcrtxoCCAq5K+hDk+JHfugG5JdTT4mmQkZIPBoj4wb5fj4CpNNmO1Cg8mlJpOwsjY/qokt
	JQQSxKPwyhvl60/evSPV3bR1eJEGg3+MPNm+i5KqtMNvcl6ywIAeA
X-Received: by 2002:a05:6512:3c90:b0:5c3:98d3:242c with SMTP id 2adb3069b0e04-5c54ba3f6dcmr980516e87.0.1797436787088;
        Wed, 16 Dec 2026 07:59:47 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:45 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v9 0/4] mfd: aat2870: Convert to use OF bindings
Date: Wed, 16 Dec 2026 17:59:27 +0200
Message-ID: <20261216155931.420378-1-clamor95@gmail.com>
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

Document Skyworks AAT2870 into schema, convert existing driver to
use OF bindings and remove platform data, add support for
in-supplies.

---
Changes in v2:
- fixed led-max-microamp scaling
- fixed max_brightness parsing
- fixed regulator init_data and of_node passing
- of_platform_populate > devm_of_platform_populate

Changes in v3:
- removed max-brightness property
- switched from dedicated max_brightness property to dynamically
  calculating brightness steps
- update regulator registration to use mostly core regulator framework

Changes in v4:
- set max_brightness form aat2870_bl->max_current instead pdata->max_current
- switch gpiod_set_value() > gpiod_set_value_cansleep()
- constify aat2870_regulators
- max_current in bl switched from int to u32

Changes in v5:
- drop max_current from aat2870_bl_driver_data entirely
- remove legacy gpio and mfd core headers
- headers in aat2870 sorted alphabetically

Changes in v6:
- led current set to default matching driver behavior
- max_current initialized with same default value as pre conversion

Changes in v7:
- rebased to be applicable on top of devm_kzalloc_obj conversion

Changes in v8:
- removed GPIOLIB_LEGACY dependency

Changes in v9:
- set led-max-microamp  before skyworks,channels in example
- removed MFD_CORE and added depends on OF
- dropped .id_table
- rebased on top of "backlight: aat2870: Initialise driver data before registering backlight"
  https://git.kernel.org/pub/scm/linux/kernel/git/lee/backlight.git/commit/?id=92253b8e7ef7ee6251f149888e1b9b1c31ac4add
- rebased on top of "regulator: aat2870: Duplicate regulator data per device"
  https://lore.kernel.org/lkml/20261213175227.3606620-1-lee@kernel.org/

PATCH DEPENDS ON https://lore.kernel.org/lkml/20261213175227.3606620-1-lee@kernel.org/
DEPENDENCY WAS ACCEPTED BUT NOT YET APPLIED (as for 16.12.2026)!

---

Svyatoslav Ryhel (4):
  dt-bindings: leds: Document Skyworks AAT2870
  backlight: aat2870: Derive brightness steps from max current
  mfd: aat2870: Convert to use OF bindings
  mfd: aat2870: Add support for VIN and IN-LDO power supplies

 .../bindings/leds/skyworks,aat2870.yaml       | 124 +++++++++++++
 drivers/mfd/Kconfig                           |   4 +-
 drivers/mfd/aat2870-core.c                    | 133 ++++----------
 drivers/regulator/aat2870-regulator.c         | 168 +++++++-----------
 drivers/video/backlight/aat2870_bl.c          |  79 ++++----
 include/linux/mfd/aat2870.h                   |  95 +---------
 6 files changed, 263 insertions(+), 340 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

-- 
2.53.0

