Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374444;
	b=md5CsMWHPMCtPKhq61i//RbOIHJtIDEULRqSfRVmrcAa7ZFSk0K2akd3O3GvrKSod3Vc
	 WJKugFOMuJift/KO2eXKyvtIB0auhvjvfeMYVOZnKUTrK4UzNnevz/v6NCw0fcF7XLU3r
	 Wnv7qaZLSzwEXKw2FSvLbY/xPS2W0O7uYEwZtG3EDCtpQMSlfkLYVxUW9tWxxT6YgMCTb
	 QaKjsbR+4lAy/ZaEaG3KJWJ7pTkrHXmM7mtp6jCnu2zfBJ0wZjozvx3xmuXnkR40HDME9
	 i6iAMHMd0C4fc0MfFVpW4BUriBEqKSa09kMFFKShSe4NJuCf5mo0tpEoRlo55hXp6LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374444;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pEHtIfeDO94++EgIxejcIjvagV3ZgSErriaPZGzPtHo=;
	b=OhRZy2P2VAVTGmcbv+AIxw3yZBF9bkkvAYVP2cQioITFCFBNA9roRi2HbL0WPk/b+jFO
	 jqiB1165Y2XhNZ8Szl86tODICoC8AZIfkb5hN3xvbGn94yhWJ9kvg2Zq7RA0MfQidHRq9
	 qe504kfPk5Onsmd+nnN9YtHtiWcsmMNd1BR3vBiXYupdQtVq3HKeYpj00ifO3UCIXfH89
	 s0SxbrYV0iSg6ayLMihvpLmwc8stJSKRj2rPYIBNHU3RlgcKLEzUG+egJ4wXZKYqZAf4s
	 cxo1Dsp5bFRpRaYYCPaTtba/r84HWqt+V2W96mE4bphSC+37m+DVa2+J5Qj9XIOozFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA67606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA67606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1089904f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:40:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374442; x=1797979242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEHtIfeDO94++EgIxejcIjvagV3ZgSErriaPZGzPtHo=;
        b=h7qr00tSRnjla/qXl+rJLPLRx7+DpxCkQkcsAtvSOKgFv+0gSa6O5CvaaOe8oE5jgp
         iuFwfGUNaXStVht7gDfh5A+S6qNQovqIpgduonZp1qc0LvA4hjhDO4+G9z3L4yDi/yt6
         piD9vnTJGxLA+fLNmPSZqtSnWdTnoHQK6cRkbITjlGxv3yExxHY5hIeC+OLG13N1sNtT
         m+a+el4oGgbVEd6huQc2T4IDNgBv4dQyrvOK5CV+8FAoOYJjYbFYFqsknQ0j1MnGgbkH
         b1NIGJS93iT7SsAekTQMlT1bzux7LC9snCcChlxdwTdodi58bufMuFHqplmw3nERtGMK
         /RVg==
X-Forwarded-Encrypted: i=1; AL+hErEuoqjDBLZSBkwpOLBnVZBoWmxTIyZVUe/mEYyfYuyjxYtlmeTPY4OiBEdMbtHqAbKDQ43sI8je21t/@vger.kernel.org
X-Gm-Message-State: AB4q+uEiKG0wWCaFJe7hVCGUqaP02/M6RZA+Jwr5QcNgZ2Et2VdZjYmw
	Ylpo/WrCIX/RFi3Lhd4ETc6NCckkFa0fgT+xkqI+sBqWlXtDtvXZdjFw
X-Gm-Gg: AZFdTZcEYcOhXs9bZfZeAU5zSYQi8vZWlOBMzHqdqaWkTWGT/HSw/hLPhyrGsBfJNzm
	zDWwSZydnbt0VoThSbeYug2DYzJnIa406yrdgWJ1DuVWuENGUjvNiLdhkICYpPsZ7Z1TPMDNgOu
	OaGN7NLOgrt1ZE5xWPslMVqhvVAoSE29pxFjUmXvdl5mvgysRjVGVmCsrY/kuo0Ob1eWNYhdHxx
	dZT14GrizYPLM0hJHDxcaSoDQwSKoasVsZhm7Pj8fF5d/ZQ/y3JDoYyJOYhtMLD3nn94wZCeLP3
	P9kUG6qw4NU//7Q6lmxL5CVloAbyXJGUqJHx/ZyPryDr3zd5cDscRDbCgEbCP3uoG14uSviv4up
	nU/TNZFnks7bFilhvarwYbJvNpnxp51Nwnn76nRppa8E1n9/hsR8bmtrmU0fLu1hE9lvNvo/sth
	mf06dKOmef0AXXukHCH3uViskBpy8bmJWYeNTpchDZ0vuSQBz85M/pr+oUZwkvtzRVNDLpDvtMZ
	/1AyZYm8/pdaCrCXJuwhPNr2xh0DwB9u9CcdHhQ3HeZi+16ZJzzHyUHLPTf3nCK6COs9ogdZ3ZH
	Mivo+JiDIq15SERNfx5Fg1M+05KEc0LRZRf+bcLbG/Cxel/PiihegU7O6p78ngGcbNwH/ByIvpZ
	j+/IPohN3NiqSY0+E+PldMXOtMQ==
X-Received: by 2002:a05:6000:2310:b0:4e1:419c:c1c0 with SMTP id ffacd0b85a97d-4ea83b8465dmr470053f8f.22.1797374442208;
        Tue, 15 Dec 2026 14:40:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:41 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 4/5] mmc: meson-gx: run HS400 at 200 MHz on the T7
Date: Tue, 15 Dec 2026 22:40:30 +0000
Message-ID: <20261215224031.292008-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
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

HS400 needs a controller clock of twice the bus clock. From the
1000 MHz input the integer divider gives 166 MHz, not 200 MHz. In
HS400 only, run the first input at 800 MHz. Other modes keep the
crystal, as their tuning needs a divider above one.

On the Khadas VIM4 reads go from 172 MB/s to 184 MB/s.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/mmc/host/meson-gx-mmc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-mmc.c
index a0655e04e028..bccc84fbdef7 100644
--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -147,6 +147,7 @@ struct meson_mmc_data {
 	unsigned int always_on;
 	unsigned int adjust;
 	unsigned int irq_sdio_sleep;
+	unsigned long hs400_clkin0_rate;
 	bool has_pipeline_clk;
 	bool has_hs400;
 };
@@ -167,6 +168,8 @@ struct meson_host {
 	void __iomem *regs;
 	struct clk *mux_clk;
 	struct clk *mmc_clk;
+	struct clk *clkin0;
+	unsigned long clkin0_rate;
 	unsigned long req_rate;
 	bool ddr;
 	bool hs400;
@@ -410,6 +413,14 @@ static int meson_mmc_clk_set(struct meson_host *host, unsigned long rate,
 	writel(cfg, host->regs + SD_EMMC_CFG);
 	host->ddr = ddr;
 
+	if (host->data->hs400_clkin0_rate) {
+		ret = clk_set_rate(host->clkin0, host->hs400 ?
+				   host->data->hs400_clkin0_rate :
+				   host->clkin0_rate);
+		if (ret)
+			return ret;
+	}
+
 	ret = clk_set_rate(host->mmc_clk, rate);
 	if (ret) {
 		dev_err(host->dev, "Unable to set cfg_div_clk to %lu. ret=%d\n",
@@ -474,6 +485,10 @@ static int meson_mmc_clk_init(struct meson_host *host)
 					     "Missing clock %s\n", name);
 
 		mux_parent_names[i] = __clk_get_name(clk);
+		if (!i) {
+			host->clkin0 = clk;
+			host->clkin0_rate = clk_get_rate(clk);
+		}
 	}
 
 	/* create the mux */
@@ -1505,6 +1520,7 @@ static const struct meson_mmc_data meson_t7_data = {
 	.always_on	= CLK_V3_ALWAYS_ON,
 	.adjust		= SD_EMMC_V3_ADJUST,
 	.irq_sdio_sleep	= CLK_V3_IRQ_SDIO_SLEEP,
+	.hs400_clkin0_rate = 800000000,
 	.has_pipeline_clk = true,
 	.has_hs400	= true,
 };
-- 
2.56.1

