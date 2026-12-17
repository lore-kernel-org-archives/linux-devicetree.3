Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535802;
	b=3ZjyLEtqeTeKcMJY73oMCxoatHYTLMviGE5JuWYvWGAlBOU7i0ueD2Onv3XU+hnDc3hs
	 7VFfmlQ/J6x4qBmHarWNDyuqFGU/qjNm3YX8s/8p814ExyJJb442jrSedcIkRjHG4RNOw
	 gyWt+AB6XWDJ2y0oyGP1Vc3N7qdD+CdWOylVDQAxi3k+qnNpP+iT7gQ5xaYCDUcYvaGh6
	 1wl7PALPcNuMuQ70c/tF8EnjkvIOztRqqTen8iU335MCEe4kb/X6cnIjbOkXksZkbQV4n
	 9Dj+pDPIvPLYd0XvoXqoBou/eaVAnm2wGwFvwCkjRL9uPxVMKPooEkqoXxJR6FXbpBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qX8RCTr+4dUjrwt9JQhTgn01HEUkqyfB3koYkSidaiU=;
	b=2hcJz/sryHdXfEytfwXLiE6lY7XJ5SREQKwLATSTcOmpVuQgLO8afIalxVvr0Sff4JKy
	 zPfO0+uteOntIX3pEPJSgyMvE2uLd+P4RnW4GvP5IMhFSeVMU9twIVVezxmdTT0wb29vo
	 6/R0vDWWvlKu9DGt3Jo4xQ08zhxGelK/TmTodNTdTG68CK6q7lZ7y4zvWnrOZITOjezoI
	 /Vb/4p2e/lhcGcV3bxch+tWNRpuS92TTkX98RQC879JQ7b2iFQvP4Spqr99Dy8HnbPnSU
	 HdT8+SGpXIsV6ZAkZh1QjoRG6hhQp7BN6aOFznXCGzNPLKuTY0dGE/ztfzg7deehwkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chHFnHS7;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3F0606A68A
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B3F0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chHFnHS7
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so1492545a12.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535800; x=1798140600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qX8RCTr+4dUjrwt9JQhTgn01HEUkqyfB3koYkSidaiU=;
        b=chHFnHS7MztOd/NJbJI8WBsjpR4mlIsdeglvZwVvTYnto13TOX7/AVN8fEN82Yp1vg
         B17PVP/KDs49+qmj9fsNDakmAc+SU9rJA4PVIySBsYiBEoELGdyccaZA+h0u5kgXOfo6
         fFQ226GLYx6IAdtqpWYdbb+ZsKgmif4VZWXWK2MEfjkYullIqypX4X9YV5wPE5WdFujg
         +yudru5xiahkUjUY/7zgHVqQTGtF1z0mMlxWYmCCTDJsAk/KL7Utpz1bo0FNEY6CEcEM
         RXy3Znn/WthLqw5luPlGVRxkPAE2ZVjL4XJLWaClEL3hdIUvNimbWhE0n0KPB4sFXIQg
         XciQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535800; x=1798140600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qX8RCTr+4dUjrwt9JQhTgn01HEUkqyfB3koYkSidaiU=;
        b=nTX16MhOs9FqOwXWIJC9Cm4L4SoXXqID9Qp/EobB4ga3nU/G7OdroPvFVuY4T9T3zs
         1gROjRGaTa50wEKE8edCzogkYiM6FuM1RXCjBZlS4vufeyYwnou/DyYA2LHs2eGjjl18
         lYJu1sOC/NzA8Pc0xQKccwgGOSalyyeQ8kJJGDDQlAL/Ienk9uH8GbGG3236gClU0bY7
         2BJCfvxsVjdJwZt+Yj8Qx5xUFAAp6tqLJROCc5baunPs1IDGzAdAdJij/A1AjIW7sfgD
         CmtYnuMr1+I941G6XDXV7oz35skv6QcS0r+hVy5m83T0F9oJYHGO5W3qH4mOuTmIyAdN
         194g==
X-Forwarded-Encrypted: i=1; AL+hErEpW+wqmqMssXaPT64UyEwucnYNByeAHFPawdY+1MkmzopSCjM/ZGIkd2rndA/qKEhmO/MvNb/N+pPc@vger.kernel.org
X-Gm-Message-State: AB4q+uHrMCwpPvcvtLihWuBHOy2EHgETFMgKmXPvjH8fZR81a9178+Pl
	SBoF1sEVWOwcf/d5q3nmyNEydR1bKh/mS9KP1NOAVRrcFkNyfqJMijpE
X-Gm-Gg: AZFdTZeyuPpPpotD3j4aN08nYtdTpnoMOhD9evA0A1Gbssv/xpDtlMIhQFeNSg1NJJK
	J1g1lbwMIDeIqH70p1UeRyFbvNfZZv31hoqIFtvWR6OhivYBxUDRz+O5GeiDjyYTZzxKCkN/00I
	GmvVwSXZPMWuLc4MQDEkUxTxwh79iOhLtKqsnUVRbX+XqcfXJRzu3fkw4tAsJAG3J4xEC77Z9oo
	nJksJnNpaSsFQV1WqLtBYG3QXH2ZUkT0TV05CcioyNcgoU01kqrPhHi8GqHRFdWGOeUb/MjRxG/
	H2WUHqYB4GFPfZ6BMd9QMrfJM1Ppiw2gjShB//7YellPa0WLFtn9HJdO7rvysgvlXV9IAIYaA90
	h7ZSHs2xY6QtJ6fkj4KF0Av5iE0zh/dYT7palyzv6Ey1y1ZAJfbYR8YXRiYZWrYjB4ViQiBZQnn
	mBiM5VtvkfYz3+LarAD0QRH3B6JSr3lnAttoi0OrcCVQQbjAmsfYLuf3lhP3FRRhBsORE5jp/ne
	Q9TXHbOer3mPcHi0bQ8uzHtDKdQuvsoRcWNeYbfe4GSMEDfo7zeFmcTjLhfKrdxkURPb+Wfe6AZ
	WkiaJpEmTKBo3UgIeFHgi98vh+qy6d/IQjXxotWio38VPwUkeMlokTNvyCmLVnFG8nszXxQAgAB
	Mw0N/BqiGI3OU06LyZYsxuwEZ61DNnObn21PlX5oQdz8FTfpMJYgYOo2Dts//pw==
X-Received: by 2002:a05:6402:c891:20b0:6c4:dcc9:4b97 with SMTP id 4fb4d7f45d1cf-6cb35b4d31dmr1346733a12.45.1797535799669;
        Thu, 17 Dec 2026 11:29:59 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:59 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	"Chester A . Unal" <chester.a.unal@arinc9.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-usb@vger.kernel.org,
	linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 2/2] MIPS: dts: ralink: mt7621: set xHCI imod-interval-ns to 0
Date: Thu, 17 Dec 2026 22:30:26 +0300
Message-ID: <20261217193026.24565-3-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217193026.24565-1-GermanAizek@yandex.ru>
References: <20261217193026.24565-1-GermanAizek@yandex.ru>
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

On MediaTek xHCI controllers, each IMOD counter tick is 8x the xHCI
specification (2000 ns instead of 250 ns), so the driver default
imod_interval of 5000 ns configures IR0_IMOD = 0x14 (20 ticks), imposing
a 40 us hardware delay per interrupt.

For synchronous USB 3.0 Mass Storage (BOT) transfers on MT7621, where
each SCSI command exchanges sequential CBW/Data/CSW phases, interrupt
moderation cannot coalesce interrupts (IRQ count stays identical) and
instead adds latency to every transfer phase.

Setting imod-interval-ns = <0> on the MT7621 xHCI node eliminates this
40 us per-IRQ delay without modifying the driver default for other
MediaTek SoCs.

Measured on a Xiaomi Mi Router 3G v1 (MT7621) with a 64 GB USB 3.1
flash drive (SuperSpeed BOT, O_DIRECT):
  - Raw sequential read (256 MiB, bs=1M): 103.16 -> 107.07 MB/s
  - Direct file read (64 MiB, bs=64k):    59.83 -> 92.21 MB/s (+54%)
  - Direct file read (16 MiB, bs=4k):     8.76 -> 12.51 MB/s (+43%)
  - Direct file write (256 MiB, bs=1M):   58.61 -> 77.00 MB/s (1st, +31%)
  - Direct file write (64 MiB, bs=64k):   9.89 -> 17.52 MB/s (+77%)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 arch/mips/boot/dts/ralink/mt7621.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/boot/dts/ralink/mt7621.dtsi b/arch/mips/boot/dts/ralink/mt7621.dtsi
index 0704eab4a80b..c6ebdeff6571 100644
--- a/arch/mips/boot/dts/ralink/mt7621.dtsi
+++ b/arch/mips/boot/dts/ralink/mt7621.dtsi
@@ -333,6 +333,8 @@ usb: usb@1e1c0000 {
 
 		interrupt-parent = <&gic>;
 		interrupts = <GIC_SHARED 22 IRQ_TYPE_LEVEL_HIGH>;
+
+		imod-interval-ns = <0>;
 	};
 
 	gic: interrupt-controller@1fbc0000 {
-- 
2.55.0

