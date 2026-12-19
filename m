Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712355;
	b=20Uk/HeI6OMx1+J41tYsWCUbzGPx8046rFLFSXuTqfOtvHeHdowPLmtHE/q4nbo/KuOh
	 jMbLT+U1lUK+H+tB15VTHBrcEB1tPSKUMhBUqtUqw6aHT0GUU+uKOFoqDqLHeUF9P1VnG
	 mpy8cghufr8qBJwWgUOzF6RRK4hveShcArvEHUmm5xGRagQHsJ24T2Fwp2N+dH+NRr1FY
	 m8kgzfkikYCMLq5rWxgL/mhyfosJYwwM9u7YJHzuS0exx943e25Dq6ZLkwmVxWpW/Cjgd
	 eTSzXfaniVKnMnP5mPLofz1I/jPobIrmfBtufYlxY0xeIp16jT+gN1zxTjL8Jcx6ZDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
	b=YtNAzumtvyJIHJXU+6YPx4rYkw7qEUP/gJ75rUrRHpB0DGD668JQiKqxxWaFkGkj5BvT
	 wRxeTfqCVRKvCprigkaF+ZD3MuVx5UywcbQdbm9hiKqo3fk0miu2BCO9pKylkGWWjAWxY
	 lHUY0hEholb/r7Fs3d5p6CuHnWu8pFRT4NhVix1f55jXkaeiRfclPjCvDsz88EUS2JSnM
	 Ck3kBcdidPU5xmkMF4+mdxVR9EEgFjREs7Rph822n+xpx3JGEECf5UVACnHjWQ/jTQ0tR
	 6favDTAAj9m1TDuJ9xGWPSlxMIA/K9MryOlfYq0Cmu125nk7j+lRHenDYb6s3e4M3GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTNqBWh1;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02EB7606A336
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 20:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02EB7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTNqBWh1
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2501837f8f.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 12:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712353; x=1798317153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
        b=MTNqBWh1MLQGnN6iZFoWYKmcFuhoKgCPYVMidxid6TQuzleqJKEwQtLdXL2ClVL6bD
         rAGbwnPBmMFDE15vVKMfrk0toyXsoModLnYR5RwsOlCkeAZgI0UtPgcF3gbkcr77AxB/
         bvbr73UrZiNgwawZMKj1cCwyj1Szd8wanCyPQ+el5u0ZEPTFdCe1LfGfLt7S0l8d6YB0
         fvZelPsDcnJ/PJg+omgpunQyvyKltUdf6OPhUhCOJp9mxVcy1Lu67kTI9AhiUbHYL2eQ
         9u9UWeZEKJ+1VKC2gqy5XNrgwe8DBsupSbixES/qzWrYCN7HjRFcsWdATvzc/9ZW9Coo
         ewbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712353; x=1798317153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
        b=XC4KpkflPIqgaL0hUKu5gWTGWNs98mMEwqiJZepXY8aBitAdzJwzLc7SUzSYnLYD4C
         GkU7PsgInqJ3PjLV4aXNyccGRHBPDqDiNVGMx9cfgIKatyBlaGLrTvYuEBIlA8KGu7Bx
         5PBfkuv2o25E5gceKHYDz/WvmcFebMiQIlwlncWdcJkthrnbZa1sNS3Xj6S6RMYKZFh5
         36oD8qnk/UT8O4iQuXNQgiffNjg8j0lto+LTt8dkJlGx/xmCElSStFSK/UigzJqLHjxN
         nCtwLy8VIQRFJXVG8clOuC/8Ax8k+TmqiFWxlvPQlQVqwiPMPF2lPAJYSieZ1LtOW25Z
         +/+A==
X-Forwarded-Encrypted: i=1; AL+hErEqKKHlTbNsP0q90bN4JRXtvufKnhRB9WkxpXIRrLGE2dAee2397i6Cva/OlYXRLCdJNNqsMZyZFSDd@vger.kernel.org
X-Gm-Message-State: AB4q+uGUAzepHe5341BYEZYetQBAkXvO6MHP9e8ipVnxwyVfbQ+WHrk+
	kEgmlTSHknGq8x7/ukrshYSRWpMGA4K62hNMJCLZyzmbzlmqF/CaWBuv
X-Gm-Gg: AZFdTZcJwoGd2/34IaDbNlDu49FBJWVDPcfadIaQ9jlOz3KJFaHace9p/uyVSYD3dXo
	ZE+n1PViLUBc4l/oq6DG0E9wl4qrSyMI3Iz8URZrDTvsSlexnhtkqZOuKorgkIIAywrBzdLcMw5
	uk5ppvyGh8zyQ7K+39q+ohfcMV21LIN1j9fMRRCRa6h65nBVSygz/MTIaIjL6fTnQVuG/53WiUD
	fMBLLukGN6Br7rJ+2EcdcuM0w494CX3l9IOHRCaap5bCHwSi3AEB3emczVMnuO98xDazDZkBeuW
	qh9lKhmzBhISCyxSUecPs5xJOM0NgKiTPmBlrHsX69XXlEilRmXdcKTvoMXmTQZiLrUPo7UFYSx
	tCL0yDOlDmoWfXHqjsKqve6Oq+VfbASz4x4tRCYg2dhlbJFScDd4qHg7NSq4A1iinjaz49mwF2u
	/Zt2uQ7iGK/VwCDtW+Y8xgiXHYtw1ATpLpqyFarCU/JlW/pZmu3cdxGKGd7EXmggEr2f7mZCE5W
	v+7/a8QtE8B9kjSEf0I0X0m1esoM4azpwNHFQugchvwe04oqTW2fjDe8he9Q9iCCDtZgybkuOW5
	vBRYf+2RpH5G7q6rdxj0nFKrzLNnzfq9p2nibOzIpfEFB8tzmJYwpr6FYk0CurUj76K68XSB7sS
	bUO8MmqynujQ8LwaJ4krnF4TAOxuUDt2GelcqnD2InGI=
X-Received: by 2002:a05:600c:a085:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bdb256837fmr46497355e9.22.1797712353074;
        Sat, 19 Dec 2026 12:32:33 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:32 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Subject: [PATCH 0/6] Add Allwinner A100/A133 audio codec support
Date: Sat, 19 Dec 2026 21:32:03 +0100
Message-ID: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

This series adds support for the audio codec embedded in the Allwinner A100
and A133 SoCs and enables it on the Baijie HelperBoard A133.

The codec contains its own playback and capture FIFOs, so the driver
registers a single component with two DAIs, the FIFO interface and the
analog codec, which a simple-audio-card links together. It supports
playback at 8 kHz to 192 kHz and capture at 8 kHz to 48 kHz, the headphone
output, the line output, both microphone inputs, runtime PM and the DAC/ADC
high-pass filters. Jack detection and the DRC block are not supported yet.

The line output can be wired single-ended or as a differential pair. In
single-ended mode the line out volume and mute controls only act on
LINEOUTLP, while LINEOUTLN keeps carrying the unattenuated, inverted
signal, which matters for boards using both pins. The HelperBoard A133 sums
both pins at its speaker amplifier input, so its speaker volume has to be
set with the DAC volume.

Patches 1 and 3 are for the ASoC tree. Patch 2 is for the sunxi clk tree
and is independent of the other patches. Patches 4-6 are for the sunxi tree
and depend on the binding in patch 1.

Tested on the Baijie HelperBoard A133: playback through the headphones and
the speaker, and capture from both onboard and headset microphones.

Alexander Sverdlin (6):
  ASoC: dt-bindings: Add Allwinner A100 audio codec
  clk: sunxi-ng: a100: Allow audio codec clocks to set parent rate
  ASoC: sunxi: Add Allwinner A100 audio codec driver
  arm64: dts: allwinner: a100: Add audio codec node
  arm64: dts: allwinner: a133: helperboard: Enable audio
  arm64: defconfig: Enable Allwinner A100 audio codec as module

 .../sound/allwinner,sun50i-a100-codec.yaml    | 125 +++
 .../arm64/boot/dts/allwinner/sun50i-a100.dtsi |  29 +
 .../sun50i-a133-helperboard-core.dtsi         |   5 +
 .../dts/allwinner/sun50i-a133-helperboard.dts |  31 +
 arch/arm64/configs/defconfig                  |   1 +
 drivers/clk/sunxi-ng/ccu-sun50i-a100.c        |   4 +-
 sound/soc/sunxi/Kconfig                       |  12 +
 sound/soc/sunxi/Makefile                      |   1 +
 sound/soc/sunxi/sun50i-a100-codec.c           | 816 ++++++++++++++++++
 9 files changed, 1022 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
 create mode 100644 sound/soc/sunxi/sun50i-a100-codec.c


base-commit: 649e54c0362dfeaec1a2cd8d41331ffc93a471d4
-- 
2.56.1

