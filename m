Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274805;
	b=D2uwa6qzkyKR3nUcuXhSq6UmL8RfI0NJiemkXdXyOHzAMD0BPHNscmQU1oWAXnjgtcOQ
	 mX4R36qECx0d0S/dH6LW8PZUXXTAy0reXlbWkoQ4/7NqMUXjbwI/0LsMB5/+y9/dJ9CBu
	 PhdkelUd/yMPjQh8C5XazpQ5JmIslSnozEUZx2obNk9d690vQKTyS6UY0BlNzjBagugoX
	 kUuyC2ZBzMGZV6WCA1zq/lhXpJMfHPtoIMywsmV9OHGiQOr/JFSwtDSinHEiOldYBZGkD
	 vOCPt9MLDRTtM3i0dwKRfiHIc6KgFgnZyNohxGSxjsEQNY7r8tJPxE573IGMVYmQcSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
	b=v8YCDtT6OMNZwQUII2Yqo7MbeBr4xNRPtxdz6hkgkZAUvaxf2y1joEK6HHS8OZ2lyCrw
	 Q2JYFvWcwJetEUtMUsiLv+qhfOGMd9ZiMiko2i882fhkG/UDM05CGog7/1uTPolyrMTaR
	 u5IPfXm5WUfnTPdJAppddDAIo2SFGxtq7WL+2653olvG6H9swF70DpcXAWUgoc5/ezIis
	 yKiVajcAN3R9snCu53G0tjrXC5Oo/7pc6vTafdSgUICdDp0/EEQVF19bBTwza11cuK74O
	 6OozUeRbmtUtfqT6X4NGbZk9vzF2vSv4Aj7RNVHF9TW58VL3MjvKbfZGW/C0lhY/0gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZCH+OHy;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DA9606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3DA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZCH+OHy
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so1154399f8f.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274803; x=1798879603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
        b=fZCH+OHyWIjlia1N0KhXRTqDPoNYgOFZqW7QyfTcD7EPsRyl3JMRpSC7B4ILnNri0G
         ohRsCQje8aSO1ioaoXq9R+PKz73RnP43+yKZ0lTil0pviB7eW5zyFBjUBR81RYqCDHwa
         Nnu10W+JE+S9p6hYgczNGeZP5JWsdsybMQHejyAXNOyAC8kXSo9bWcABp1mfFVbIZxo5
         JZCG2RoedHvIXyC2gKN7Tx0VcF6CDgIhh6o8HUwJM3bvoRtmzsJR9dTZ6GhMWq4TtHyV
         EouBTWS1Hcf4/tW2jOHUrRu9d3fwFD677EgF98nC04HtnCsUFYdWj36fsFJg/Tmhbo8N
         RVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274803; x=1798879603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
        b=ayQk5Z9O1pIy+Kz5BMMc8uafVwWgl9CnHhwrkOiWLX+WiAQUgZaKa8fQeyhoWm9BHu
         QR8DQpTbHcn0T0rumZfP3b2hW/qFxKvolgpyEG+VqrTYF3cRNNviMqRsB7VKaGyY0jft
         4I/kGZZ3Iv1acLKMmZ1UQyBKPC2XBP68EUtHAeJ2ryGd+L1U4q5mlwe5ORy8veANq3oS
         WcNcvGBHyeQGi9Jx1LqTW0B5kmD0+WZZv6YgIq74lUJMsOjEQPXt9XEM4y+mhnXMQtdv
         vF2n08neqYy4CAkkAopuOXrIuUNDMRzKblW4OEvcdTteMBx7tZA+p3xEOzjKPCP4prVV
         7z3g==
X-Forwarded-Encrypted: i=1; AL+hErFHxkjO4cFVngr8HOBdi6cuysv0ZbCC5PwjakxXtKH+ggHFnfWyr4EV2xrr08JFusucqdR1AQiazl0W@vger.kernel.org
X-Gm-Message-State: AB4q+uF8Ns98M3pB0i0DekFBPVHYWdBHUUoO1V8w3zJatS6R8YI4sIU2
	G3lmzvyiJU6FCFmJjEYiNdp/tcyVHFYVnwQRczqGexsR1qbX3OvAD3tM
X-Gm-Gg: AZFdTZfaQsRQvcistBV2oqgaFc0wRkXVuNxiQcyidRwhA0VJ9qJ0NY1UuL8Dw3h4LQz
	St3bcMU+TQlltaMHF6hvbItBqZT1rsWZFupJEntSWXNFf+8O91/zuL2h0bQSm1iHdUxmrhEwjHa
	lxnPtNfloen7NlnscRvvTmKWIs4LPDMZkX70CVPasqpgl6TMYlGvqt7HRKxA7FbnnDMjHv6HvqG
	8+Hs+BGHdPUNVsHqhbsVEQRrUEFoiA6e1Lp6Pr/ULg/8Xz0IEGJKP6yiv8Z36g9WKuSEu74sUA6
	kMJlOcTSVfYzbvftLewUMYAgui3hX+8r7A3mIBPtL1i0A6GU3JjBMnLI4sAMiOZnM4jL1MgB8GB
	UHHDItWpbBMghQeauxcThhSbFz0h8NC+ch7zE7UmdI6o8Nf8zmtTd688PwBje+6cYwYpLtd5vHZ
	YDk1mI4+yto/08tSVQebEelRM04z10Q6mgiPalzpYMgpZj9VqCjdT7R/0V6TH/+ELCoP8cWQM/S
	MJ0dIO1Gflimo3yHamHJHw6xpV6IwsNG+yokrM27FBARK3EoDHQ18hktqzKZ4mddrhp8qjhFAXm
	S2NOTR3ipUpd+dT+vXtOXnG8McwGnxLzn97THAZUPnYWSaor6rPjw9jJhFz9A5cIcNUTRfxZ
X-Received: by 2002:a05:6000:3104:b0:4f1:44bf:fa8e with SMTP id ffacd0b85a97d-4f144bffce3mr15470451f8f.18.1798274803073;
        Sat, 26 Dec 2026 00:46:43 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:42 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 0/2] ARM: allwinner: t113s: Add CPU frequency scaling
Date: Sat, 26 Dec 2026 09:46:37 +0100
Message-ID: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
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

The T113-S3 dtsi has CPU cooling maps but no OPP table, so cpufreq
does not run. This series adds the OPP table.

The first patch prepares the clock driver. It has no notifiers for the
Cortex-A7 cpux clock: cpufreq would change PLL_CPUX while the CPUs run
from it. The patch moves cpux to PLL_PERI(1X) during the change and
locks the PLL again, as the T113 user manual asks. The OPP table must
not be applied without it.

Changes in v3:
- clk: the D1 and D1s already change PLL_CPUX today. Fix the commit
  message and add the Fixes tag [Sashiko]
- dts: the T113-S3 boards in mainline all use 0.88 V, fix the commit
  message
- No code changes.

The Sashiko review of v2 had two more remarks on the first patch. I
left both as they are, because all the sunxi-ng drivers with these
notifiers work the same way:
- the return value of the notifier registration is not checked.
- the clocks are available before the notifiers are registered.

Changes in v2:
- New patch "clk: sunxi-ng: d1: reparent CPUX during PLL changes".
  The Sashiko review of v1 found the missing notifiers.
- "ARM: dts: allwinner: t113s: Add CPU OPP table" is unchanged.

Both patches were tested together on a T113-S3 board at a fixed
0.9 V: 1 hour with the maximum frequency changed at random every
5 to 55 ms between the five OPPs (30020 changes), with md5sum and
gzip checksum loops on both cores. No errors. Not tested on a D1.

Link to v2: https://lore.kernel.org/all/20261219171015.1332043-1-angelo.compagnucci@gmail.com/
Link to v1: https://lore.kernel.org/all/20261218194924.2943690-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  clk: sunxi-ng: d1: reparent CPUX during PLL changes
  ARM: dts: allwinner: t113s: Add CPU OPP table

 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c         | 23 +++++++++++-
 2 files changed, 59 insertions(+), 1 deletion(-)


base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0

