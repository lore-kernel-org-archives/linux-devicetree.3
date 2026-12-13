Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161120;
	b=yZ6V6rS7G+buWT4qO8um6g70ic6vBLIK5yVGMNORvzagD4w+UDjA5ZTmd6KCyJSDoceV
	 HTiYn3k9sRgOebijYhdovWr+k+aKfUBSQnm5FeFUYXjvMGgu1awvIxaQlNT+YfhgCfH7x
	 hQYw8ewjslT7JegghpOdWThn0iaPa+2XJx8Y0DyEE1pnJgcZl2FxYBd2uBKy8jNge73zW
	 GCO6UupbWTSUIii3GE3r68PAKR861hyhlx7hHVrO52zW1I4WoRud1dtCU0Rak+3/7I4D1
	 rymb7lLAUeYJwEXKaa9JchDUbbiRZpemXSPzxLv/beOHZePuw79g4fQIava8UUYcvAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161120;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QejjYcu5OHLFF9Kd3g5XtIaMErZGUBVF7h/gqY0ikCE=;
	b=2pwEFjGF7pLsU2Xjc9/IjZsZYSavAx4kFWOOWwT+A1q4vPrK53lrdQHjrS0KBNGTgaNl
	 xf5civ2zXMTWW9G5gYkowzzo1NnikanZ4OR+02fM/XPMnYlUaRFlK1JXgbIBuVMa+NrvC
	 ldPY6RADRS+F5dvt7xGH2Sc9iKml0Yrp5A44O2GMA4ErBEFlXBic0uqFeoWkyhGgRrTyH
	 SdUMAg3TBzL9EfcnpOyMsHV4/qCTDw5eNjd8P7+yvDVMXdG5bjC4ri32VWt1/iQKWYsaT
	 5MR41LYwHiT3oObw1SYlihrYQIBJ+/QOVosRFIGg/ktefq+CMm669tijA0UmBQq1YeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8150160A3808
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8150160A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491846221ffso1570394f8f.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:25:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161119; x=1797765919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QejjYcu5OHLFF9Kd3g5XtIaMErZGUBVF7h/gqY0ikCE=;
        b=ksPTAD2TVF+wC5X/Jcrei3VfMgXLVEJ11m1i65MbXY/VPD3qNSytVaqhGt02HmQCGD
         UpN5FWQCDgebWGhbm/iL3Coxk8exQncQy081MSW9At2Y4FRxfJ0Hn4K2cak9CPiAWEAn
         BgpUu9Z64gePU+8zHhYCxovt2TQ8C75GdaXDHd/JcdGX7e+0AejADO9hfd0JrREfd//k
         ztrrJR5ShWrOoqjgjdai4aEjG7BQTAsTf09iKNYTg9Uuwqo4J6JNiTOGO3uymyVd0upL
         09h1qr5dllu3K/aMKMrslw1q63lvPoSk7L2L/3Q2zO9z5gLTSLqfzlw/jnmib4c45+Bn
         KK9w==
X-Forwarded-Encrypted: i=1; AL+hErGUh3mcy38iuRcEyUMjlCwWoDQFpaxBOPjbc7j+gqRUpMoRmpS/25ClyR3jZTRGD6FEJS+xsQqC3urC@vger.kernel.org
X-Gm-Message-State: AB4q+uE5fu14FkIoHMtvVLsCllqk3mBFNc17zRwRqkoUY5wOmuBQrahP
	r8j0JJGVw3ZdTwCIEyouV8HJNG1znVP2x7wM5S7CStcuNqHXStfobP/s
X-Gm-Gg: AZFdTZf1mIB/eX53NtnTjzP+bVskAWt5pGSQ8VwDVvy02PBcjwIzEHLiJuTFk8OpzoZ
	ny14svtFXu8Tresr0okKMJjmgpQrWQYArTmwLT9D2PFyrnyCDx8XU0gZJ1H+PI/wbuk+ffFcyQx
	wFNpkY847Jkl3UOSgJUNCagTVAAcWrS3UD+UCL12P1WNCnBRopkb5e64q0XReUT79517OZcvQA3
	9r4Xjs09VxgVOk3tpwiZf7G1vMTKl0m+B5FZIOB7Dr+zL7tqVEJL7Wly+4wCBaQsGOa1cT6eCop
	eyYm3UEMhhnGCltaCEMCRe7REFX6sKbAeTkBWeqPYIPYGBCYSRuAor1drKgo2knvmy2SPA1Tz5j
	gCqDyV0rnqB8PPt6rUSmxcwcMEtdeHnRxabvsX9D0E72/21JJ1p+azOq8F07HiW3uZ1q+KRTl32
	MmNvsrhH+KUKOwFxZbknAHtWfa3afFZ1+fjw4aYS6U4Rv0BKjFTWaPZjNNs4qvcwgXr15kIuKck
	MqNxpx6AaNGOtqels1/tF1ow7mgJ+XuZ+O+aOyMgjlTVrDwkkE9et/4l3tghzuaNDcjiDzmzh+t
	dkjd70NYwbYH0SjCBS5KQJ5MH4eLaNvDpmogyrrYFJ3Quk8Zokm6NvG0wCLUIWy/Abafg4Xe9Dp
	HfWlV5ypHr3S+sQ0f/qCgKb9Z
X-Received: by 2002:a05:6000:2506:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4e4e54927a9mr7485079f8f.17.1797161118869;
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 09/10] clk: meson: t7: add a rate table to the PCIe PLL
Date: Sun, 13 Dec 2026 11:25:08 +0000
Message-ID: <20261213112510.961141-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

The PCIe PLL of the Amlogic T7 has no list of the rates it supports,
so every request to set its rate, or the rate of a clock below it,
fails. A device tree that asks for the 100MHz PCIe reference clock
with assigned-clock-rates gets an error in the boot log when the
bootloader left the PLL at another rate. When the PLL is off at boot,
the request is ignored without a message.

The PLL runs at a single setting, written when it is enabled.
Describe that setting, as the G12A PCIe PLL does.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-pll.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..029bde5d13ee 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -312,6 +312,12 @@ static const struct reg_sequence t7_pcie_pll_init_regs[] = {
 	{ .reg = PCIEPLL_CTRL2,	.def = 0x00001000 }
 };
 
+/* Keep a single entry table for recalc/round_rate() ops */
+static const struct pll_params_table t7_pcie_pll_table[] = {
+	PLL_PARAMS(200, 1),
+	{0, 0},
+};
+
 static struct clk_regmap t7_pcie_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -339,6 +345,7 @@ static struct clk_regmap t7_pcie_pll_dco = {
 			.shift   = 29,
 			.width   = 1,
 		},
+		.table = t7_pcie_pll_table,
 		.init_regs = t7_pcie_pll_init_regs,
 		.init_count = ARRAY_SIZE(t7_pcie_pll_init_regs),
 	},
-- 
2.56.1

