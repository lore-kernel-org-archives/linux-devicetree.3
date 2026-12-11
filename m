Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996288;
	b=YSHIiUW+urNfKJAAWBADw9DjKPSsGjsrsqygi38uGuj0bz04AVkktW1L0G70rskaib7k
	 mKsPpPDUZvEo4xuOxX4bzeaosBX1g8MXO6+pcCZYK0l2jpNwzvyAUPaxWeSDkIIJdw4mv
	 hJYjr/fJRhE3thJWb93pM2Ru42vkCTlJlKoKTqnDPBWw1HWg14dgrCjWPOpTwNmpZkxfA
	 ppYyYs/ZEUempvW89vbUKm3UU+kjicr4Ab1Ta+h2owb140UN0GGv/xFAFNsQqx9fWlYEa
	 xp9AiXEvdBb28MGIx79ZLpYiXu088e0JgBTAsnr6P7VLBXxXOnwmbFKsPIsm70ZU39w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
	b=x5jN/v3wkdA1BtQ2L8Fs0ej93X+SazF8s7Ep/Y2qP5rpvX6RcrCiM9xof5O6Ax/J+0Iv
	 gHzmRZ+yi6Qr4xA5jByldQXT8z/LJlq1cRnE1c5ha5nq9IH0NnHF0MWmjlfuyw5bjjhWB
	 fuVUV9Jiov3gufQs4utVf9JPEmgA6AFN3PbWh0lSIIpNHK00Tu07QTwY/lVyZjmtJn3fw
	 X2CqU2xkB4Nx07iPQKUla+jOYk2SqKu3M4HF3y7odfyquPo0QH+fEAzbVXm+L/YLAyTmN
	 ob4jJ9zzoY0Ewf6Y8kY6ozlFhC83n6TOp8WXeH3Jebd9K0X1Xjb/R2lAHWWOAoORCpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNvoE89W;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7D3606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7D3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNvoE89W
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1525052a1so323936a12.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996288; x=1797601088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
        b=sNvoE89WzZsunfWWqc2ZrPNS4ucMJpZ+N/bvaT1VIC474qf2poZ3kxANUCBd+y2v0y
         z8x4peDHHhFgcX5U+aT0kadRr0JFpj6ONG40vsFsuCKxjy2ht4YiRA2LUvl60LkLKFpV
         MwFMjm6c8fp3d8vyXvepJZDkOyaHVGo9miMsOME2OHAbMuuku+O7mvqMfqZENl9pws1+
         ez5Naq9vXkz5aGGXzctlm1GGf8NdtoHwQLJks45uoWLigMUq//JB2OX4kQoWAPMHX5Xx
         Ta0GvyuZ4+GKJ+urBsfMKnLOBFw2szPxPhar53lrGDJHPw33dQh+hW6z72mVoTyGD+ct
         Sf1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996288; x=1797601088;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
        b=GREEN8sSY7MKSkb+JdHKp+N9GEhjSfhn2hGIxeFlvK/Dp9IuvXgq3CAbvglzbYSYdZ
         BRQoQSa3El3vBjbmUvZe2j6oKhurfj/Ea904N6qB57J8sGayjNozUWWEYtakLVHJ8cF6
         Jkt+P+L6A1H0oJmYCvSD/+7h4b4qZmG/72OxRbRa0QBXImWxFLfMdSs5C+P0XlA2mtK8
         SR99Kjv/TIzm4CqDeuZJvMvK3X1MP7kgyjwg5h7BDG+OGULHN02uCbZdERIjqevdaFeG
         Emugw0Pe19oetMZbX5NAPyuMvXExZSIJGMQ26KxJ7afK9HMq7K1rRcdHW7sR4UZkw4JQ
         y2jQ==
X-Forwarded-Encrypted: i=1; AL+hErE8O4c4qeeGbazwVTV7zQ2OPu8FduM0n2S/20XSLsrQR8CnsUOr6g9fvEKxRrTuGbB49Fn9fQIm9o+1@vger.kernel.org
X-Gm-Message-State: APuU4Z8e4OlW0zdpGcjid8ZUc2pnkPHtV46eCyEhMLGnEXcQK7LoxCJV
	GT/Uge6Ipi8tbjzhKtLrtX4+msq7dClWZk1DW/xZJ9kjaQRBqJ1XMPcQ
X-Gm-Gg: AZFdTZdiQtdr4vycPBhGaF0A9eKFa8Ejcwfb4RE2odOzcClZDOYLV2rQxhtbnREwGow
	cfOjuXbVhmIHLlMMa7JcvoG+EgYrTvtnX+Co22ujA62uUOf+actBAeOkfQRkkRkHsqtXRWtuSFa
	RocLlw+b0gHlgJSfxD2pI6r96gurnMgGNPL3jdG8J3yTLtba4qhrRk5yIL9w1cAkoxciSA7FMHu
	0zFVyGFX97FbMe1jtqVojH+EJvVBGrjCQ1UcIhulYgyMWVZZbRHHed/W2eGhmOdrhT2m3BuEK4H
	sUKBvdHpZj+2xhP2gsT8Q/LO3rEQuqGqjkSKimqVPpUtOfokRPpBR9pP9+UzcX+BiLfM/Rvr4Dg
	5NyENlykzoibdHmHhwQFaRBAQtco1+B2kRljH4fwlZuh6Ty9PbSw22ihiQaiuspDvdzFBIljla0
	yPBcFwp6PmFc3XonJgnq79zwdvKOsNFKdhal9wBF0yetQxJYbdJfrtTkVh90I+LuSu2CHgxg9PH
	fRYPcfWzy42P6YF5YtxDiz+8WTasU9FHPTPa3mIryx43sKTRpkxqb7ykKozlsJLsA271bX1dS+A
	/FhYODFSRx5XN+7z+tRQ7KHM8cHIk5bmFc5gMw9DWehb3aunoNwFCd6wxo99M8AHtG4hU7rvH8n
	ddZ95LCm8wQjsdkPyS7vcJKuHjRE4
X-Received: by 2002:a05:6a21:328c:b0:3e2:7030:9080 with SMTP id adf61e73a8af0-41f31e89eb7mr2742867637.47.1796996287687;
        Fri, 11 Dec 2026 05:38:07 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:07 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v2 0/3] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Fri, 11 Dec 2026 19:07:40 +0530
Message-ID: <20261211133756.18950-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

This series adds initial support for Google Tarkin Chromebook, which is
 an ASUS Chromebook (CM1405,CM1406) based on Google's MT8189 (Kompanio 540) Skywalker platform.

This series adds Skywalker platform dtsi and tarkin board dts, and ChromeOS hardware prober for its
second source trackpad.

Tested on an ASUS Chromebook CM1405

This series is based on next-20261210 and depends on the Genio
520/720-EVK series v4 [1] and its prerequisites.

Changes in v2:
- Rebased on the Genio 520/720-EVK v4 series, which now has the SPI
  nodes and the watchdog label, so those two patches are dropped
  (Louis-Alexis)
- The SPI binding was sent on its own and is now applied (Mark)
- Picked up Rob's Acked-by on the Tarkin binding
- Link to v1: https://lore.kernel.org/r/20261128141443.13065-1-sinha.aryan03@gmail.com

Aryan Sinha (3):
  dt-bindings: arm: mediatek: Add Google Tarkin
  arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin
  platform/chrome: of_hw_prober: Support trackpad probing on Tarkin

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../dts/mediatek/mt8189-skywalker-tarkin.dts  |  62 +++
 .../boot/dts/mediatek/mt8189-skywalker.dtsi   | 453 ++++++++++++++++++
 .../platform/chrome/chromeos_of_hw_prober.c   |   4 +
 5 files changed, 524 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi

-- 
2.46.0

