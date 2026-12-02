Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206246;
	b=lJkoCOLokQzVtDlKaH7n4yJrQ/RqaCw5wUZw/L+QfmIoGJxCXbhqAPXzKeN8L6xurirl
	 soQ5GE7+qk8F0omy0u8jmRHTPWjtr2J7pp9u0yvD1Fd0PRrTgEVpHQ6gUfUjGzYLdqpJq
	 tjit433VddjMank8Tyu+9SF/rrLgXmTXmito7w8NAAHeAanr8LYCoqcpT5ZImz2S19jni
	 fzBbr5odJxh/0iaGRKXyp6S2oJZifNiL9sTTxkO2MWOh52nva+QsmamVr5QUec2YjM4ii
	 6HjuolFKge02pSpS/7uNa1E3bbAwhxy2xYY0IM1SCLM4IuFQmia+OfR1FDPkHCDi1VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pyKRH/Wlck9aJwsEtwsvlEooASCStzVymjlED3jQWl4=;
	b=tCmpjDVVJjJClpyHV01nLkgj4C5u7OwDTtEg2Ih75+OKkFm2PjOa206XpaKxSbFVc6BO
	 bSwAnTolJRRT+jbflstI7rIPOQgFKqmDGBft6dY9tPhPkv+v80PczOMO7/9+MAzOxu8YY
	 QDDWodQqhFlIi8zwe9rrQL3wOVS+Hz69J4w/jWZ7g8Dvj6rf1sI9zPk/jvmKv/2tSsx7N
	 l67JWph/inp21W0SuFFuwBWxlQXVii3KMa5lZEZUUMLhqPrHkJ4UKm/QHXGsS+jcW0MoJ
	 +vkBFmRrbLwjaz4Lf16lgI7fyw7MBQBBwEVNtGjWOU9F3zrpkn0tmoRZuR8zeCovkFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZZH4y+Q;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B907606A336
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B907606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZZH4y+Q
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so99580655e9.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206245; x=1796811045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyKRH/Wlck9aJwsEtwsvlEooASCStzVymjlED3jQWl4=;
        b=OZZH4y+Qx/o+ERV4xBuVU3nxYJyAgX9j4v6dTadhN8vgtrpBNHBOztgxXx2E24WxHy
         1VMNZHqKBQxnVYlbKmrt1CubksBHwZ3u1rE0kV1M++0dlI6fnVAnCYU4mQDK/PyxOdLd
         D2Mw1l7k+8C6GoJ8vANt928lrkqvd4TinEG3GpV6F7ErycePWDdNDgrZw0nHJiYENt8H
         dQxFcZwYmZn9vj6nEPVXlxelfSFTcok9Weo7+mTwf1hMuPcxC4EwZfBa5lWZ0805T9s+
         x7++ICMgtStzrBP6swNTkj9npwe1rCePT40HtfGFtCUlmgCz0dnnFQVFP1RLzgEBHPDx
         Vz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206245; x=1796811045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyKRH/Wlck9aJwsEtwsvlEooASCStzVymjlED3jQWl4=;
        b=w5aIgzJy8DOcT4qpFx/W+UtYHziZPdtdr4sr/u4HS2Vm3IWJKUMLZFhZnqelpz+1AQ
         vTqxG189sM1PZevbeq0kwf8h0WwLTkYoFLFyDEMINTSPOpQ/NQbExG2G6Y27EQ+wLmzk
         nV4T/1nkHjcqqkIPUcdKwTko3ms2a0ZhdEJsooMKvMc2sSoX1ME/0by+wbRPzIxVGBK2
         fTFALl15XhQ6fiTlSGC1vvaj6ZJ7jzGu/o+vnXxCL6XyANJCzVUzwpMl8SMqrlIuA9cx
         D3y88Gn7gKwmmxeJKtqxJVjytQQUIZIo8zXR+QEI5vmWmxHfyLiv5KjOtUojv0Hh0mem
         jI2g==
X-Forwarded-Encrypted: i=1; AL+hErHK4lKnw2Fa79pd/pxGTIzbY23nYlNtyQTFiYLokS/CHrtuyAPbtYpiOmPdlPAhMk6GeYM0yi2W+pww@vger.kernel.org
X-Gm-Message-State: APuU4Z8ptNKuP2aU3i+heIKzQt3RxKZuc+AHnFLC4ueQTCUALqS6tK6i
	Pj7fSQ/VpVMXlKITKtEIY3tCVrrJXAp5vV6RvT0r51lOlUEEmGb4uTDOEj4Gw6zny9k=
X-Gm-Gg: AZFdTZdegPcw2i70dhgHoFrMtqlsYHVgfeNC5liGe4cLOqvkYrZzmB7n+PtlJtMtZNf
	MdVrp2QntWXM/W6yCewRXA7PtWsbNjCxTApVsN0LYwbywB4syiQ9RpgHElB7qq0TUvm8HfFMDQA
	+1ZvXqwzdeHLxFlIos+vNMbCAVdUJwfa3DQwjXrAiDd6AT+BtFXbAa7XW2lqugZgKh6t7HKrjRS
	J6OXZ0O2lFa5ESh0Fadi+abpSETA4yX2JmgUrSfqExAJHadrvjwttWF7BFBUIZPjh0b139C3S34
	7igoXBVjH01uNNV09/zVnMGw+GJSCEx8o3w2XAHQUaC6DGdFDE2gKM9BW2W+KkK8bB9lGzz6ei3
	iHg19IMrlAjStEa1m3J6dzTZE6azVF24665LVZ7Ye5RW9jr6gnHbt4Nz0+MYT3VEt3MZzTQwKYG
	80s9nB/hAWSBjmL63cxI896S9GijsicabqaHEE+3xubD6fg+OkQMGu9//8ZRJtYMQ0lUEqzmB41
	v8M8SmZDdm/UhmZiMLOAfRHjUjo4+OtQpMAv8oHtJQdXcdytTwRA+S6SRuaqAqWWFmfg0aAGkcX
	bfn8rIKOhD1BGTcwg0FJ77m42QgP1r+HUpjRH4DBPVB53Q==
X-Received: by 2002:a05:600c:674b:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bb8880f25cmr726583725e9.11.1796206244892;
        Wed, 02 Dec 2026 02:10:44 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:43 -0800 (PST)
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
Subject: [PATCH v15 22/35] arm64: dts: amlogic: a1: add crypto node
Date: Wed,  2 Dec 2026 11:10:23 +0100
Message-ID: <20261202101036.116145-2-jnieto.alaber@gmail.com>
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
 arch/arm64/boot/dts/amlogic/meson-a1.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
index 6f6a6145cba1..396260b7b398 100644
--- a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
@@ -686,6 +686,14 @@ sd_emmc: mmc@10000 {
 				assigned-clocks = <&clkc_periphs CLKID_SD_EMMC>;
 				assigned-clock-rates = <24000000>;
 			};
+
+			crypto: crypto@6000 {
+				compatible = "amlogic,a1-crypto";
+				reg = <0x0 0x6000 0x0 0x48>;
+				interrupts = <GIC_SPI 120 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clk81>;
+				power-domains = <&pwrc PWRC_DMA_ID>;
+			};
 		};
 
 		usb: usb@fe004400 {
@@ -767,4 +775,10 @@ xtal: xtal-clk {
 		clock-output-names = "xtal";
 		#clock-cells = <0>;
 	};
+
+	clk81: clk81 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <64000000>;
+	};
 };
-- 
2.47.3

