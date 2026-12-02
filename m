Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206251;
	b=s4RAk3XOXLcDDzdBamlf2eE3IWh0HgAdg2Li2zwrz9wY4QMUYCCDn7TaXhXjOc2oXzWo
	 lm63P8daH6h1hhXBAYrxJc2WBkkn8V7wTR2bOe1EcqcYFvpqrW2b3+V1a3Uw68zmZ78F0
	 Pr+MySQJNzJXOJknGkeCjDE8z8+xLU2/HQ8Dtc2Yc7zoDLeVGzZM5AlXmZG0Yl5j93HNb
	 yAcBLp98wqkMfyXkfY+WbHUTDB3tDUigi6YF+dmb5nxPhmSeJT/Gp28gwo7yDeaohQx1b
	 Z5xoTOQBXlndRavcQnst4mXVZRGu4cHB0+npLxO0H46H7t5ba97idFXsT1D1H5vQuFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
	b=R2E8j3Wqp9D/+wbGmCub4ZM9rZvS/OJbn4KyCm+cTJ8lximfyYqF1eRzObxBth6VHoWj
	 CfNei6kkPkgVabO/RL58oKxmfR0NfA54rveHvVJEjtgLg7HcAar0uQL/uLvzX32dze7p1
	 zadDAf8cs2TTIadmLhkaFwXqM9skeyVD+IAjz+qUF2+QseDFEXqos0IG3WajBEBqHKHte
	 Xh9en1+x2TPWOx5ccfYKxwA3T+nU2Z7dXKoyDNIhgFtV+D653DYJiQgPdaAZioStDOSOY
	 wtwBGSjyEZb+wxNzmgXTHerq9rLVGG+xWfLvIOCm+5GhSeLjd+5Y1fb7b1LlrqIr2Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiAxtevR;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3E8606A32F
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C3E8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiAxtevR
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8581693f8f.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206250; x=1796811050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
        b=NiAxtevRh2inW3ty+snErn38eDpvEdYiOaNHzaFIwsicBYzfXupvL4Ed45pdBYVy0w
         g/HdA4pV2hRL6yKj//VJ+4CwjjGwBUP3IKzm6do4kIUjAUeGlCo2TSCo/TGss/KiJa9r
         TMCse35mdNel9EUV0tjT7hb/C0CCHxI+lQgd/Z3nfPOLUZ2tVMEGPZrvF20mUzH50jiM
         s7BgCbxlQiEPiEwH/OPEuxJb1gDAv/32L/IKeFQUWfEenhARMruUo73BOh4eCdndqnEL
         wO8pV9WPDHZrYgtAOpTEtB8onXaJ6dxEtq9ebWO7fZyqTX5Qol/D8E357dizud+XKzcE
         Nc4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206250; x=1796811050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
        b=gC2xYw5c+IDG3bjqfWSTdpDmbquFM4H4Mek094zzk9Z+gjrJEAUPYH73PsZPHtMaze
         wfO+lq/8yj/Pp1mTNvOsZ7BlrCwj2B/dCZpKDWIKjQqfUwz67ZYn93cDNppL/Ja62hKO
         GfCz3fMKUg0cG3VrBoGUKc/frNOlJmPZjegSim16HOQAW/g22bkea6zg19GebP9xmCyV
         ieWIcT1eG/JU0Ca4Q24B7nHCjQawqkpje7KPFBQ8/Nr5a3Emufk9Dq4csIDpDTx3k8T+
         c3kFA2ZrFvCcT6v8SnLeDO3jBOmipepnXG8LMXIR6R9v5lfSg/vDdf3aJ+KWxf32iifz
         BAFQ==
X-Forwarded-Encrypted: i=1; AL+hErH4CVraZQpEHVYYV1suhYD/Zwfy4UIq49ecPWn39CpBagVWjz19oezeMAgZ9xhqc1jSO6AVd/AOSQFa@vger.kernel.org
X-Gm-Message-State: APuU4Z8ba8UcE/Chq8luG3aamnpi5AwU7rcRAIiSBE20O5CvzIX9TrSp
	yfvno3uJj2oDIBGWHGkpQS/odwl10Y/yUJIgreUis6Jm40GoQAPKdNZj
X-Gm-Gg: AZFdTZf/nFWOYFMozJQp40ouThNeFe4P3jO6g4k7JeOgwHuKH9YWDd33KJ8LMqLdWwK
	qfLp8yn9LC2z0cJax9Ngov9bqUgNgjhpM2RmD1jfm1qNmmzTSi/sz3z9UmmAct08DYCDFIX1JXx
	p9OH9FqdZoIWoMzLMprY7ZY13OoBMZZsvZdfoUW7zzjHFTAvcVOqNobMMyJbI620mLrf2+zBe2J
	mzcayzeJfKgUgJdigufS0pP1SgC5wjjNL350HL8QMpKv+7QXsEgPbYquDoyRBlp9xHOKA/SKHgn
	WS/MMJezxDSRT6vqr43NuE0O5oQTOR5VVV0ssVwnt2qF9TX5aybm9iEmiYgiVjygl0EzC/zAeo6
	Jbj3HcI5oYc0SYZ/KL8LjlEKVb1kLEujQzM7+GBRGKCCNpv/8/IyEpuisiOTGWXyeYwg4++wBcn
	iDIgtWzyMI7c+b3OLH1lnEOqLMHDXdCktQ7pLCVaICNqR+/B7pZkyTxioEaGmx4zFJiuj8fYYID
	JFDYggIpmFn++yo8fNf5FYAxNeg6mpIDR8BVGQxp5ZJ1OtkYh1Blaey3GPKzkTMSEJLyN+l+9z+
	c6/B2PzqVaL7CY8GiF0aCf/gmX6H4AwtVQTSYqvNPG7sNg==
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr952199365e9.5.1796206249826;
        Wed, 02 Dec 2026 02:10:49 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:48 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 24/35] arm64: dts: amlogic: g12: add crypto node
Date: Wed,  2 Dec 2026 11:10:25 +0100
Message-ID: <20261202101036.116145-4-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

This patch adds a crypto node declaration for Amlogic G12-series.
With the Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 3135566df880..df1383f86366 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -1742,6 +1742,13 @@ internal_ephy: ethernet-phy@8 {
 					};
 				};
 			};
+
+			crypto: crypto@3e000 {
+				compatible = "amlogic,g12a-crypto";
+				reg = <0x0 0x3e000 0x0 0x48>;
+				interrupts = <GIC_SPI 180 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clkc CLKID_CLK81>;
+			};
 		};
 
 		aobus: bus@ff800000 {
-- 
2.47.3

