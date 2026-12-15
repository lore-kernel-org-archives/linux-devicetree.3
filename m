Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343943;
	b=3g4VwhKke3hR9svtkcvKAoG+v0sxwZbdqyrr8W044LoK6hOdRtAN7630rOZJQUwDlgVJ
	 OBo0/co/dSWettUWhzzZYB2cFAZ8MnyXhzbo3Ztw/r8dO+U661Ca6KYrGOAJr+1HsihD8
	 pAPLldbaCBgAyMwviiU510t/tlV+UdLjRzhCB711yroWzPVfilJVHTiWamR67w40JmnHM
	 XemV2wug03ELne5TKnFu2BOrsDrqjwQ00YeIK3lIAezH3TC6QcQodUYSuA+sepVeY+YfX
	 /z2QHq03lWFA2uS1TYzrv+rpEbfZXgOZqNmKkmUAetULuu/7q1zNbT0phuxnTGuDp4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n6TcxnEQhxIoSHhyf5RxM7G4lqOLm44sRJGh6JelG8M=;
	b=CbHdGyPtqBnQEHksvgiesJdg9Zb/A5YZUdPdb5YyT3A4W2EhQ8zcnRPq377AzaojCXIW
	 hFp57UgEWFPSO676ATFh3qoM5gExzuRZrid91CTeB6ItnNjPEKJ8AmBVuVPiotd4l2sum
	 htE/Gcx086w9IVG+J4BJqi9uhFS734TF5k1s2Twv7aELSQAVrbUVCRyx76BXySVJ1r42c
	 pL8kbBPbvLeNbBNNI6yATwxjOwQVIu2WUu0cl81qfCW0zp+jwwDNK3Q+jZ1hB4Ms42TVO
	 VPM8pIHRNLqlBjWD7Uw4fAQjftcAybTxvjbz1bCo8eA0OU68sxyKYJZsDSTWNCX4Quw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHALDFFc;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7829C606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7829C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHALDFFc
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so421989a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343943; x=1797948743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n6TcxnEQhxIoSHhyf5RxM7G4lqOLm44sRJGh6JelG8M=;
        b=nHALDFFcRIb4YGewJVydz2+MWsM/IJeyqrPjjouTyCPBTqsDaNTQtj+vqFYlF+GxAK
         AF01vtbW0fjC3WC+TVBKYz1Ea+Yl8HKPk2S3S61QvAXmK0qkTnuXsS0xSZVaVjZwypGz
         4X/wfFV4+p7pIa7hpzBIsAmaC/e42Z3trsUETD1UtprQyIEjWUAY+vrgDJ9/qkNR5xph
         cVANdnKDlZsLoaF34PWWakEA7Qz+c6uXdgrYvFrYeW8w64K1srL5k9WthJVI5J+NFg41
         Im4Dj8UZQtM0pwCkfWQHsQj+32dVY3kkQ0OicRY4JI0n7Zum1DNep1g5/JH0oGqNnzSA
         HqxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343943; x=1797948743;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6TcxnEQhxIoSHhyf5RxM7G4lqOLm44sRJGh6JelG8M=;
        b=kURvGs03d2Q43wOddgJE09CiEl97Ul/0JkiF/aU95MZ4AUFv1Buq5g/b0hhVCEIbs+
         NZbcOC1QUcWBObCaXA/PaoVLpS8vh+CTlu4UZPkiHrjR+KNu3fl8irFOJwPhRWcWYWn6
         mwehwV+41nQRLwUKP21YeGmmff4WyvPby+zrgrMAXA9TQao7HiJP7xZgyYGR+ya5RA+W
         tF4+To5P0pZnr2UC0yz1Ogpkhgq92TxNNhYCPFSzz/OlhhA40/dofIatQ4OfuwD8odTC
         FMxguQT383/f01Y+ErFw4+V9rvWp/boi6/Q/hhsB1V8OPgbGG8YIdZRbPYIpPmqz6EO2
         +gtg==
X-Forwarded-Encrypted: i=1; AL+hErHvVife2+G1hZUNAclde1wUVK8FH8C5s/N0T1Zfng+D5Yj449sHXj3yrWGUNqUcGHUI9s/mC/QBCWIW@vger.kernel.org
X-Gm-Message-State: AB4q+uHVdkhzuXiQu6/9cQGnKu5MFBCokXb66uYY9cq3th3fJFMxAE4o
	bA7LiBoQg3zBiG8q7gwl07I3EfKrA0P7wUycGJ6wNm5Xqvpypt2I0loS
X-Gm-Gg: AZFdTZeqdlcs18GG5hWoafgD5fpIw0cbG1hPII+eI7RWUNCLbi0omdZSXnOMW+vQLqb
	4bY5Vq+0EfRKBU6DmQb/PWbaKv+sAEhPAriIWyZSilO297c8Q/IBTHkD705EXRXVsWvPAOXsdfb
	uC4bns5NL5OQDoDxPhiGCNZVhhA3Qrh4F8uBB3di6u+6sWTyTNPdSQwiCISqupibESUvoM9zgj9
	/DCQehcAOFiwfFw2QoS+PZ8TmB2EtWr/I4q1afsP5599Jq/pA0s58i4Ayy5JmZH33/RL6Dqf/Cl
	NwXkgucwllZ63FtHRnzo5kB5/ZmpLTAqoofuCVMCIkVuEeGpaHd5i5VtoF7VmZHGIveLExHwLtm
	/124bT1yltBfMRUyaYhMPOJncmEJLWFKkyKk78Peu6J4o6ulJwf9YKkt5VdTjEInqqnpWS1NNdg
	/dmVwjNLOS/N2CuG+mdrgvHLG+mEJGv4NAyNN+ZCjQGqvttY6HTQCEJ9qzweiH0F3DXlvjdXB8M
	sH4IFICxMbw/QBwk/UmH3wyMtV4mHPiOZ/t8Z5FlpQv6ytt4KaYv8/yAfJl0QTZgYIeMYswpUKT
	G2SFeN6DkdqjToX/2F77A2tNyWCbcWtPBVj95pBMiA6x0krUC3WaNPh2gqCgapM9SjpO6MeNF5e
	yyA==
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr7496822a91.33.1797343942643;
        Tue, 15 Dec 2026 06:12:22 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:22 -0800 (PST)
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
Subject: [PATCH v3 0/8] mfd: bq257xx: Add support for the Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 22:12:01 +0800
Message-ID: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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
 drivers/power/supply/bq257xx_charger.c        |  75 ++++++-
 drivers/regulator/bq257xx-regulator.c         | 210 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  33 +++
 6 files changed, 426 insertions(+), 4 deletions(-)

