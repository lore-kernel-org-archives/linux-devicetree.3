Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607241;
	b=DeoPxkO3ggTcDpQYdJqLHQ40nfDmwLU3gk9YWEMHd8y3cMUgPXPB3Mi7YkIuwrssuUgk
	 pkVbIr4acLyQ5Q1pWdu2Jpp98gF9iEha3y3JSw/qbJcbicxSLeXyCLMTJvQ9QQ/7+YFUI
	 JTUyUI5YMz4mRr9nqAgEtyUvDjHrgdRbJ3scNCp4cH6c34GYRfW2DgcLJo8r6QR0C/5hY
	 CcAsjoWJJpsyzczcSNEJbCohOTV03SYFAi0kjSU5/wOGRPMbKDm8PqC4s9KfZRDpHrMW1
	 dJG6rPf7eWd9Vs3bU/BEoXVYtGVVFJjmbEmWDRDMdeNyrXRtrw1G56rGSVJc798hEjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mwM64OxjPfzf2zUwuAKFVLgzmmjY2X07Sb1vQca99c8=;
	b=tm+YV7c9tVc0hjyuirs/mwQixIepguX78rZlYoyoOo2yo9vfphuXzeoD89K59gtTQ+wB
	 Cf9v7wfnQXhWQB1nO9l3yDBxcX8+LVF2c7rrt7XtF5Zsd3hbdqLUzotWUgCZUAIEuoege
	 u1iTxT6ynw5YHfWyOblyJLlJMgxWu8auMvFs/kg0cNyL2lg9lpvPeNV56Aohh1yNk87Mm
	 6C9fva33LBt4C/1haQBd2gp2xmgmc75YAzG+a4wljwhuqdvqRr9+g7GPHMs3XZmDQGKac
	 UEpbI7FPeMXkvxkcbOGwbpx5/BSUPtVldxmhK7LfUCILMnpgnxQrzYa5nB0bMsYorWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u94a2+ML;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A46606A698
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A46606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u94a2+ML
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f052ae3c86so11176385ad.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607239; x=1798212039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mwM64OxjPfzf2zUwuAKFVLgzmmjY2X07Sb1vQca99c8=;
        b=u94a2+ML4IffK58WYslt5QpCRm/Edey/UYIExIAKeg8qhWev+MYQdNbdDc1vVkLzlq
         ZLTPXHQ1FcsFSopSOfLpcj2VgTGnPyn8tDR0Lc+SKX/Q2yHsKcdLAt0DxWKZAzT32e2M
         muk7MfCMY/tntuaWXYa52JW8vyPKELGu5OQ1nLNkgXfX3TJB+Xrn1MfBz9biam6FhHPI
         clc4Ro98Uei1W6uZmzXCPHFvMVJTuJoTQCMwcE0RO6pl652hjSqAxnHI/1WsIySwP/Ai
         wre7mzDOzTFUEUnQeUYI36vazUMd8IBaHi75LyI82Ten1fkHgxJGcZ6LgGFBU5m2VBaB
         hRMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607239; x=1798212039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mwM64OxjPfzf2zUwuAKFVLgzmmjY2X07Sb1vQca99c8=;
        b=UiJU7QuRK5Qa1ru7SRJTbVBzKqipUzLkwhvmSw3DU71Zm39xXjCeS2eTkzjfocby+o
         hdjSDKJ5F8J/tF6pvwHDA0DqsCmIZJ491qgAey3XNCkehOYPenRq9+PcQKEE3OBGKvLT
         5WxWi+xWHvm9i/YFT/GDBIQuN1FauCJ9lewIw4RWDkipcKggfbstT8SwgKt2C0xCV47X
         m/urF16hFzSGu6UaW2uQ2lpC+YSXf7KqG/EE4+mqoakTHeaKwdlwxg3DiHX4OQ/sBItD
         RlbnhWsj+dom224CgJA4bK/KWz3OalgEDcM201snvJT/k6PT6basEvUfHjdfM3z2R/+G
         S+kQ==
X-Forwarded-Encrypted: i=1; AL+hErGk9eQm8lkdLOETNA+li0IYIR//MLvCqiFuHZfLS8OdkNv+pM2oU2IqRO/JjSkb9Pryh61aFK0x5eN2@vger.kernel.org
X-Gm-Message-State: AB4q+uFlxp1AdVASEjBLuS4wDEwnOCGvHz3i1rdAbjsajOW+lgDklrLM
	KJyHwABx7enEHQ67j0ZpXcNjpNvBHTFHI6A3fXTDTrrgVURv5XHSkKEP
X-Gm-Gg: AZFdTZfkLPpETxqWxycSSTKNKFxY2kdaVm7+UzTp20D7HmI5o1sOzYo6ABSfI9sdmEi
	t59ZBzKLeFWXdpWuOOFyvPqhwbV+alGK5synGJlOBZky5nzZpDLnP/w6Xf3wDRaNmvQmh7LvjYe
	1zdnSGdc6LH1aF7g7Wz3qKbZAxkGFbiWnjHKa77Gs7eSNuyCe3zy6pr6w06utwcYhF+YWl11nHK
	LWA1NUSX7qoQaaZSmazj37R187x6SKT5F8gN1RtdgXqzH6kK7vH4SVvCavv5JzjUbhS1/m69mxh
	VF9QAQtlhWsJqmJLvzy98TtLHVpseftC+ZQ2HKjf7JkbiFuRe3Q6XRvrPhkYCnr4DJh7OtNggPJ
	Qf1gHkogWWEFlM6Ez8xDGiBTtyMfuy+ENwCe1w69LoN8wLeUOlrv0jA7sUmT3FlFQvJyJ3KzBUL
	27KOvNvrbkhnq1AO7+ZxSVZ4f+8jX0oUNMFjsNL9xtFlXm9B0rincU8E3bYUJRRdhzlYIl6vVf3
	y+GUIhvUDV/9LtaqTh/u0vZeGBsqkIxGj1tLMb5u/s+nurjb0iLzTWkQgKrXaLmbN6g3typqXWg
	LsDZGO+1pDV/UWfnRikOtlwoUDQFKWLVSAV9Nalh9adm9PRdOnaSVCsVMd0PATaD929x3cwL2bg
	SjoWKmyd4GvkOa+LJ3qG13tZjlYkfaQ/ZMfCZgo4viM5Tal1LWQBt42FAQwO8mjFspy4A8Ovd5/
	dC
X-Received: by 2002:a17:902:d2d2:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f548cb1ebfmr52506455ad.35.1797607238440;
        Fri, 18 Dec 2026 07:20:38 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:37 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v4 0/8] mfd: bq257xx: Add support for the Southchip SC8886/SC8886S
Date: Fri, 18 Dec 2026 23:20:14 +0800
Message-ID: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S are register-compatible with the TI BQ25703A
battery charger, though some registers differ. Their charge voltage DAC
is 12 bits at 8 mV per LSB instead of 11 bits at 16 mV, and their OTG
voltage DAC has a wider range with an extra range-select bit. The two
parts differ in the manufacturer ID (0x01 for the SC8886, 0x03 for the
SC8886S) and OTG voltage range (3.00-20.80 V and 3.00-24.00 V).

The first two patches add the Southchip vendor prefix and the DT binding.
Patch 3 adds the register and type definitions shared by the sub-drivers.
Patches 4 and 5 add the part-specific charger and regulator support.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886 family can be told apart from the BQ25703A. The last two
patches add platform device ID tables so the sub-devices are auto-loaded.

Changes in v4:
- Return -ENOTRECOVERABLE from the OTG getter for out-of-range DAC codes,
  including the 0x00 reset value.
- Correct the range-switch write-order comments and changelog.
- Add Tested-by tags from Weihong Guan and restore Conor Dooley's Acked-by.
- Link to v3: https://lore.kernel.org/mfd/20261215141210.617139-1-jerrysteve1101@gmail.com

Changes in v3:
- Add support for the SC8886 alongside the SC8886S: same charger and DAC
  layout, manufacturer ID 0x01, OTG ranges 3.00-19.52 V (low) and
  4.28-20.80 V (high).
- Name the shared definitions and functions after the SC8886 family.
- Drop the Acked-by from the binding patch, which changed, and request
  review again.
- Link to v2: https://lore.kernel.org/all/20261210150003.853955-1-jerrysteve1101@gmail.com/

Changes in v2:
- Report the OTG output voltage through .get_voltage instead of mapping
  it to a regulator selector.
- Keep the current OTG voltage range where possible, and order the range
  and DAC writes so changing it cannot overshoot VBUS.
- Document that raising the shared maximum voltage does not affect the
  other devices, as each supported compatible defines its own range.
- Add the Acked-by tags from Conor Dooley to the dt-bindings patches.
- Add Fixes and Cc: stable tags to the platform device ID table patches.
- Link to v1: https://lore.kernel.org/all/20261208150146.591931-1-jerrysteve1101@gmail.com/

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Link: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en/SC8886/

Jun Yan (8):
  dt-bindings: vendor-prefixes: Add Southchip prefix
  dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
  mfd: bq257xx: Add SC8886/SC8886S register and type definitions
  power: supply: bq257xx: Add SC8886/SC8886S support
  regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
  mfd: bq257xx: Add support for Southchip SC8886/SC8886S
  power: supply: bq257xx: Add platform device ID table
  regulator: bq257xx: Add platform device ID table

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  58 ++++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  52 +++++
 drivers/power/supply/bq257xx_charger.c        |  75 +++++-
 drivers/regulator/bq257xx-regulator.c         | 221 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  33 +++
 6 files changed, 437 insertions(+), 4 deletions(-)

