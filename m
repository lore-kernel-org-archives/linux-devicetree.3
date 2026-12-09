Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830610;
	b=CO74tq/4gtDztyafqEBWeCMBFPbjK9bWoyaUFEHjefHPPWpBi+rlEq413qtLhpDsa6XV
	 R1ikU+rfbPCXafwDIe/bLiKfoZezUMn3daXCvL+3SlLJJIy4lbVgZx6fdV/PMd7SdSE6x
	 R2Ow2jm4ydKPvl0h2l6gvv0G7d6ODQmtAYjYx35lqNiAEQI5Yf2fFnQmWsBqbDgRUiPj+
	 g38Kzp6p/TgUjXEuGTDfcRf+PbhN2lAtDPCZFCFj2KeS293n0gVslt/5c/IpjueEzrUxc
	 S5/CU6RdygNeSckckzQU6QOjdcxp2qXrJm1HZqkcxM9n8/E2M/fux14lcJ+sGGffblg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JMXqfjTwX9Tj3hJhDe7zJqii1Rob7QhcJPBx7ruOY94=;
	b=3yrTSy4pHuRxh/uapiBncSrjYZ5RtWx86ZJ/B03LGZHL0sq48C2XjyCVGUrVIe+3KFfK
	 Ni9WwD/xflu/Io9Hc29v9ahtrsCtyS4jmvbduhekkU/A5+enXf+dXwyOshP70hnmwBsJd
	 IFIHA6dGHktfUza1VIChuWvqjhCooW9HYnLarF+Od1sCURfjHciJIroYyeGCoT95eTohg
	 1bDkQryoDeCjwklUFv4rEgfYE6lPABPl2qVdiaJRDXjMzSA1KM03F/G6ZaRg10r7Bfo4u
	 JzKHBFQ0oTMx1uVBpYbXcfFSMkLZhUj/agLYF6Gy9Foj4Wm5ZbxMBpmAgm/LTpKcPeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTdOZpTd;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B2F606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B2F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTdOZpTd
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso13268505e9.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830607; x=1797435407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JMXqfjTwX9Tj3hJhDe7zJqii1Rob7QhcJPBx7ruOY94=;
        b=JTdOZpTdvJjh7/J4EkhgEQENG69brwIvfNN8cSU6jPGjfJxvggSxcTvsfi6HQQSYi0
         RidapcCFhxtQX1fHeqXbGNan/FTLnWTUsR5MbEA4TiZQrYfx9Pe2mKYy3OTnZnqwq1K9
         BLsQz6H089rcrNYcu48EHdS/GV8J+pPaiIh4mFKH5meSHGW7E8xQRvugOI77oBerlmkF
         SaQ1gVYaBwZi28m/EgXObrUfuVc/R+byomhFlkRxio4GhcRZlq/IocSMzAYare1lP+0u
         G8x+DF/zcB3EEffwZmu8wo3iVbqVcEhZcDqWWMz39sLk2cByChKuDys9sNRK9bVkSPhD
         NjAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830607; x=1797435407;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JMXqfjTwX9Tj3hJhDe7zJqii1Rob7QhcJPBx7ruOY94=;
        b=0+5rbWmtsG9Y71YuqKB9phPYG1OxzXOT502n3TFjzB141rnJYW36xUuGLeJDCatJPp
         qLIgSMm9hXY+8QAgNreOHjLndBjpffub5O0rRXlxLAaFLunklzmngctJDyuPa6YLsoCU
         VeLNXGboob774WVoOC/WgIysET1fS8t9jMKzZzXfF4UKNp0/ekkc1E9cPIDbu9YT09bi
         ph+XOJ6KsszA/x4By8RhDRSePSZkzj6rDaW+LeIzSFUQAbZ98i0nd2mEHUYcREgqANZZ
         RqSchmEN8nkCheZP/KQH8O9UROas/N+kyHbfuzTXoapL1q0MnY4pZNOallZNRLM3I26O
         U8KQ==
X-Forwarded-Encrypted: i=1; AL+hErEQDDoqKo04M+y9jCE+h+W9gITbUG+yVjg0AAtHBCR4UA05ANgjjKndBVDXWdYHloVtRFQGHOgeChWg@vger.kernel.org
X-Gm-Message-State: APuU4Z+oYJJP+yf4rtbghEi714APKlL1Jan3b7lhU/7oNjLVSCUIn67t
	jMwrnBr/Ax/8OgWrLWGLTUZjS5yACobwet2i9x5aEUl3Jau3DvqWmHPM
X-Gm-Gg: AZFdTZfKUxKDZpG2qwIQkGAO9nUXHDaeBQ4WwrtcVutgCpg0b5N92ATr2Od1umz3xxH
	vXTwIBf31m7rMmDzREitoY48w6zcF4CdGdTjmKeks0IR7VX3dZ7B9J+LCJ12rZybh6pHblT1BKD
	D7+nTQgc33Xb6Lezj2oQVQ7fNx+UxmGhTlwhFtGHW5034MhcKT9cIsoztiMJQb5thIL/Uy1UR2p
	PLc0STqz6wrC6QYUwj756/wqi8Y8uSrIcWTwmSCO8mghnHJM3EhhE2Ud/6kXLXoccXKnmd341k0
	qmfLjDUEQkHGujHqEylPgWswopnaKRFIY8DE63R/iIvMQ66jA604ZcKGuBVcqwvK1C4OgLDkcDS
	CiZwVOr4V7Txk7xNQTyZoabwP64vN2djUq9XVvqNMtri+xeMW5pvnxqKdy6EsxmK4ixTCLuq7zf
	19dcObS0QCqnhXaMYfYP2S1CNmfmUcjYp8Zvo/IaOXbNg+NWwgPGTfpthwsYsdkx/Mg+0jAMzlV
	cGy7pB6pT7HGLn1x7HonMk4KV2RP6E10SPxqtyd57+GbuGAfuKsebMb9Cz4MFSwlUIZiTiJOYqi
	0FEIx5c1cXKcc5pbf7Yn1AGTKg3qp0W0oUh/ALdSln6EoorEc0dKBiMeSndJeX+tmSdRd8+SCEN
	RJ9vINsgRF2g03kY5sxsLIk0wpcofH9fYWvVUwZHm87MyTzy5N5yYitQubf29bUlAY2UKq+Hahw
	7PnYqZ+vwzzdCT
X-Received: by 2002:a05:600c:3f18:b0:4a1:dade:f049 with SMTP id 5b1f17b1804b1-4bc0ed3a273mr54743935e9.15.1796830607134;
        Wed, 09 Dec 2026 07:36:47 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:46 -0800 (PST)
From: Peter Robinson <pbrobinson@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>
Subject: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
Date: Wed,  9 Dec 2026 15:36:20 +0000
Message-ID: <20261209153639.727669-1-pbrobinson@gmail.com>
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

The BCM2712 device trees are organised around the Raspberry Pi 5 with
the C1 stepping of the SoC but that rev of the SoC was only present on
the Model 5B rev 1.0 boards, all 5Bs of 1.1 and later (to date) contain
the D0 stepping, as do the RPi500s and the CM5s.

This series cleans this up to make adding the other devices more
straight forward as it doesn't require overridding various settings.
Finally it adds an initial dts for the RPi500 device.

Other than patch 5, which moves GPIO line names to the bcm2712-rpi-5-b.dtsi
file to share between C1/D0 5Bs there's no change to the generated dtbs
at each step of the process.

Peter Robinson (7):
  arm64: dts: broadcom: Add a common Raspberry Pi 5 series dtsi
  arm64: dts: broadcom: Move RP1 instantiation to common dtsi
  arm64: dts: broadcom: Move rpi 5B description to a dtsi
  arm64: dts: broadcom: Describe the D0 stepping by default
  arm64: dts: broadcom: rpi5: Share the AON GPIO line names
  t-bindings: arm: bcm2835: Document the Raspberry Pi 500
  arm64: dts: broadcom: Add Raspberry Pi 500

 .../devicetree/bindings/arm/bcm/bcm2835.yaml  |   1 +
 arch/arm64/boot/dts/broadcom/Makefile         |   1 +
 .../boot/dts/broadcom/bcm2712-d-rpi-5-b.dts   |  49 +----
 .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     | 138 ++-----------
 ...rpi-5-b-base.dtsi => bcm2712-rpi-5-b.dtsi} | 194 +++++++++---------
 .../boot/dts/broadcom/bcm2712-rpi-500.dts     |  22 ++
 arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi | 164 +++++++++++++++
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi     |  20 +-
 arch/arm64/boot/dts/broadcom/rp1-common.dtsi  |   4 +
 9 files changed, 319 insertions(+), 274 deletions(-)
 rename arch/arm64/boot/dts/broadcom/{bcm2712-rpi-5-b-base.dtsi => bcm2712-rpi-5-b.dtsi} (60%)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcm2712-rpi-500.dts
 create mode 100644 arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi

-- 
2.56.1

