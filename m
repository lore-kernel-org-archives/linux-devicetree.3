Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206254;
	b=JN3llPtHfdB5YrrpG6DbybvKMY8ztJSUMeKDzhTjzXA1VLyGyI9j9U6OLSuLWEVXjog6
	 zpKVZPvLgJ0APjKiHBVEX9yKTeoalWE3otE7X+2pfynhDNIvI/QSOgRzghKke/DU00yyv
	 F6dVubG3wD6MQm0MOITU4phtky5Dbu+eUN61c9ssLyxXg2WNPGO/JrXWG5BWokoMie8ms
	 y67H+0PahVcMwPBfKXFlhHsraT/U2ngODBHB0o+VdQP79W+b/zRH+8hTfO9BqG6lEkTwZ
	 dLwOAqRYqEnogVObAoZTWrYrRf3mzUqz7cxGyXODs01ZvI7nD/9WOvgYtaD9lzLQWAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
	b=zfUTcXgov5B43t3DsjymuoiM9JHIoKgX1jKdjmoiIfgPTPrzc3D4bOFCPI+Zbqt8wYBD
	 VHkAM/B+ZoNC2SNcIK/RiysQYfKwXc5uPi+PPQMWTfNYah/sOmfVTX1doqtOFR4aJ96iR
	 xQxEto8xqStaajI6wY4FVaxWsD++JxgnvAX56pGzz0YtTkppyypesT5QeHdYtsLSGlXaN
	 7XOVd6ZOFwkCP7Xy2kWj6n7RS3DgU0FbWe+TB2EK3miLvcOutapel8LzoIi46XB6sQbWE
	 49rj+hyIZ3szWIdWG78gba36zjOQ71K34sS6J/EyDzaowHLELnPVbYYy/syAHggVEfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="clGme/KL";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D72606A69B
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D72606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clGme/KL
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so119671335e9.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206251; x=1796811051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
        b=clGme/KLSDqU4cXp/84rBfeesZeM3sVKyj+YuFOF1tFekpDtp8Dlb/NwupBdFj8Zcb
         Ke9RILfIz1/mQGq32csXRNPGcGp0ZTUF5UlcWlAjqiNZVFcrNB7qDOGVLkYAcwyWwNag
         asAgugTX97UgdUOaEo2S5HK001J2lgiLl2kf7E9DgvouClcmJyXWUYE3W4hKqd5zZ+so
         7+j6syL0kvU+4wqApRvFS17RZkIb44xmoBqjrSqDPXigYKjz3rO+mLxI47oAddr/2AkS
         eM2+wOE6GOfF0rdBdYiocuyHzvnvK5Bsy+1eNO7qgFi1ZeuWsHimk9whnSy029oxVeb3
         khGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206251; x=1796811051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
        b=t9pxs3NrFgUHppaBx/bXG2ofWfMQLiXkAxzBpkEF9fEH8hVQ4XsyVeCuSlHxBPvnMo
         aR5nGj6u5lDhRHoEjmuAzvVrpunfkX6Kdgl+Ibuir76/mK91o4eOK2t634HNhQpObXje
         VPHuQC1cmGAoXFUXhqEAn7z5VGVybCdtTeMfus7N4Gr0gY5wiFGveGBsLebPYPBWj1Sr
         LhJoZ1kYmw5apWSIliR1fLL5kfgwduk1XRDNCHXqy5jtpgQCzePve+h2Go3SWlxnEzet
         QfrQoJt0LR09qqPh4n/kjNO4vXmXIIeM4eX/o+506lvNCRRHRo05oscfjN8RfGBmc3Pf
         cvzA==
X-Forwarded-Encrypted: i=1; AL+hErFfyJAtwgasW6AgBSnE9lZPTvIb5o29bSK77mGHiIS7gk95mUgMBk0ec897EiwgayyH5+GxYV9muNYF@vger.kernel.org
X-Gm-Message-State: APuU4Z/2vpHuzXoZ7L4lgivp4Pum3aarFwf8M8VYE6uSErgXg+Defbcy
	mKCE48aMWsjxCGofPegR6gToAHVFPq+78Ppk3AiNO30DGIuwqssBf380
X-Gm-Gg: AZFdTZfk6MaZRsThG7YjStfQSc9Fo7jPoPXkoJEVELiDs1uYQ7t0hOkmtQex8tcHeSo
	mT1mHWTrnxRaHHNN5LPERPfXLVnNV7SoKmMz6RoJq0ktorIriIHfQHWnuPURRh1oOfKqLEjJpD/
	81jpsjOCbVC1wlkls2xo8FBNgZQ0Yy86xIoU8ZOSkkHvJvCmU6IAwQKB2U/Vm0D+FCPBXTVyjCB
	m6x7AOxiAdMz8U+pA9QPSkTUq58TkbtxBTOI8eHqSnc/1F5sHsvDfIkNOeEkwLgn697F3yp4Hb0
	nLdAyfLQl5KgXfpcywB8StwfDz7tWCUubtQC+DZRRM9l5P6YK0y7TzhMC0Vy/lLTpws3bwKhw1c
	cj83Y3tEt6lqZyS2Bh+haT4O9hioxLFbrKqgTYzZmrOwbrP1gBdStBItBk7XXUMJY7uGqvlpka/
	jp+WJVNeHNQ861P1yyTQHsxKB78BoKMrbkxu1zSj8RrwFQ6+3OYSbQaYWf5WKFWPex29xiWlq+U
	ECWrQyCghnscEwPoPvWpDgp6N/DHnpzZwr55e5nyQp8YPpNDe0gfSrm3JqFJywVYFhI9q11D1LC
	UDBpUyTCAhV5frBt0tv/TzzBp21N/UoXStNY9OeProeuvg==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr829181645e9.31.1796206251468;
        Wed, 02 Dec 2026 02:10:51 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:50 -0800 (PST)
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
Subject: [PATCH v15 25/35] arm64: dts: amlogic: axg: add crypto node
Date: Wed,  2 Dec 2026 11:10:26 +0100
Message-ID: <20261202101036.116145-5-jnieto.alaber@gmail.com>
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

This patch adds a crypto node declaration. With the
Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-axg.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-axg.dtsi b/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
index 5b8ef98f6d03..e755a019b384 100644
--- a/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
@@ -321,6 +321,13 @@ ethmac: ethernet@ff3f0000 {
 			status = "disabled";
 		};
 
+		crypto: crypto@ff63e000 {
+			compatible = "amlogic,axg-crypto";
+			reg = <0x0 0xff63e000 0x0 0x48>;
+			interrupts = <GIC_SPI 180 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc CLKID_CLK81>;
+		};
+
 		pcie_phy: phy@ff644000 {
 			compatible = "amlogic,axg-pcie-phy";
 			reg = <0x0 0xff644000 0x0 0x1c>;
-- 
2.47.3

