Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206262;
	b=Jq0xQg2Hag3Mpig1rcFxZDmsA5+ckFoei8X9QZL66l7d22a0zuHHti4N3DoUY+fLNaZ9
	 GekXRFnuGlPv+wdKe0tvHC4qP7nQSC6UqqFi00Bd8ZSldZoEJ/MRkuBASDyOqJV/6leN5
	 CS994ciAJAavmUNDDCZ7osy96t2gH+cLykaDTC6+Wy0BuN1Dm/WrBH7j/iZM3DXDRw939
	 PL7Ixh0K+K2maOGol42Bo5W6odTFfTwp6mSZgPwwzH2FGk/XaVtPF+xpjFJBhgn6VqrGr
	 LkxwRj6mXdt6eqtFKWLnLLYcj9i89/Xwl6o+6MV7uj/RdPaq5oA2qaRzJtHPSw4+DlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
	b=MpZYxAZpgUdtzY2iLtrZpMRyVKWFt2WQIpU/+TCUBEH+Jwqf2iSw+qToxNcFzmasubCm
	 nxRBAwKcU8q7C6ORVg4Bysit7GGPwzqvZqwr7bvD6m0jX0LQCkbaZLVCnNIcZj14CGrej
	 AkwmKgwEwdsBj+kChpFfqTajx2wM2YWZU3c7rQui3W8KABeZRNpVVMioCQkRcTI91vVeT
	 G5dxPNPpg1Ck3prgx/kQZzLJho90VVoNYFkYy7FPV/kXpEsBNXh3UFmepRynFWuZrLdy1
	 APihabq2uoW0q8fEZ/BexQd+4ML1SeIXvEOxtx1/Eps/3zsZZVM4c6Kh1rwfx1Mbr5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sx0dXTnS;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00495606A697
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00495606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sx0dXTnS
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so17247082a12.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206260; x=1796811060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
        b=sx0dXTnSs1e40zNMv1xYnKiTTRqwKUrD4OhZkwHJSOotyiX4MuFsHJHNuQVl06qZpL
         7xeJ4a2Uxw9JuJ+tVDQWToKon+BrfbImq81LcON3uDkhj2L93oHblx6nmmkbS9TFSwfC
         S33BqCXQD+mr04564qaOka3nX0C9PLrItHjzwZmWUuy1yagReWcspQIOlt8oCmJ4nTaF
         g9dGRXKWeVX2805xr3jFNypbFFmmWLGo/wwFZV3e9rF0c+bFjDTodmX2MjAAbc4NTlLm
         kFj2DsPltUMIV8OV4cqHuy0qrwMzW9TksGstLIoT/1FPUHqWxsWMAqVlezNl86CqZ/IU
         cstg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206260; x=1796811060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
        b=BZ1eW8jP+YrrcL7O6agQwmGRiJ0l+wVPBCSCT3B7wazXK1maZ5oUbNWZMNtdxQtLaT
         iFNAkHREK2QuE1lfkTr6DIPTT5P+CDk6KXdANIRP2QHhPuBB/tNfas5PeImbSJKc6vh/
         wfWneC3Esyug0PwDO5DFUIvhmTyGhbz03KiT020qxnQ8NWOwM8Mw1QbO0KPN66WY/mr3
         AIcvkdg+r5n67OUPThDqBy38VCbUgG1jlemnNoAaP2qXcsFgY6/aNum14Hzi0wAbygpM
         lLl4/8cKSh+DABhja1Nj1ltIK3wSVl03n5xOh+GG4bfUfBrvxEJLnkbG6/K8ooTrqjXl
         RS4w==
X-Forwarded-Encrypted: i=1; AL+hErHY1Wjp7oVrETY5PWVhkE02ZwcEoBU75kLaPulZ+RSEypm+C8/e/rCp+EREBK7mR2eh49JBD45GujDW@vger.kernel.org
X-Gm-Message-State: APuU4Z+3/717H+1xuV8MuFEO7jMWKtPBuyLRcdi1OxripTqgyUrJHHWN
	bH/4V044zLwUR7tpp4xHtqXDOu/I45SPHcwIvnoX1BhCV7vfku/eLz1b
X-Gm-Gg: AZFdTZeOleqVJUEN2BarG6DTlzrfL3i5pdw0446wF73je1IUXG4CEVWAFthWdWXNrN8
	QmFRg/aP7J7EePqksKhS3zLzQnFLvveV+FU60giUMeMLaqeNjheHSOScBX+yFSIPcTKLQ3oyyaK
	WL45q6xy2Gr0OL/BNP37rNl1HMDpZKrgDKfrd9uXZf9XU89ljQsZa2pJe5yXCQR0bTiAGSszws4
	ZNgdhT53JvYIVTeMPvM+SeJWq5k554iXgsvTdxi5TH5Dr5SahSFNa97pEqb7WHXk0P2l038sY3U
	O0VrtSkY6ckI86ifXa63iQWXELeJfI11fzRk7xT1l0D4ew3X+KBbMm2LBnSBBTthBJ7epqQjajZ
	zxRp2eDeDihZPz6jJ4fdzy5QNb4R7Wma8o1W9zSGlBD1+V3+5jv2F4KunYOKF7w9t/Ur7ri4grv
	axh/KAhv0vRKoNW+Cr6uIlSMCnBU9TEGjV5CAZhpJHZiTySN6NxzORABQuIFf0fPwzEd0JzF0lM
	uWc+UiDWk1JizRkUr28IS8IDtNBtYoNfZajIMeNq8JVOx5Wpn8+G6HBWCi0I+Ro/R+7p9Hr8Cm2
	bVpGAf04yAOldSyWiDP0oLQ37FJRXSTTYOcWYU8qakyYrQ==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr822567665e9.24.1796206247843;
        Wed, 02 Dec 2026 02:10:47 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:45 -0800 (PST)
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
Subject: [PATCH v15 23/35] arm64: dts: amlogic: s4: add crypto node
Date: Wed,  2 Dec 2026 11:10:24 +0100
Message-ID: <20261202101036.116145-3-jnieto.alaber@gmail.com>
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

This patch adds a crypto node declaration for Amlogic S4-series.
With the Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
index 2a6fbd530836..de173f40e15e 100644
--- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
@@ -71,6 +71,12 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
+	clk81: clk81 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <166000000>;
+	};
+
 	firmware {
 		sm: secure-monitor {
 			compatible = "amlogic,meson-gxbb-sm";
@@ -621,6 +627,13 @@ mux {
 
 			};
 
+			crypto: crypto@440400 {
+				compatible = "amlogic,s4-crypto", "amlogic,a1-crypto";
+				reg = <0x0 0x440400 0x0 0x48>;
+				interrupts = <GIC_SPI 24 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clk81>;
+			};
+
 			gpio_intc: interrupt-controller@4080 {
 				compatible = "amlogic,meson-s4-gpio-intc",
 					     "amlogic,meson-gpio-intc";
-- 
2.47.3

