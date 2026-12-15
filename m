Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374442;
	b=rk2NLNOP6ZXt88wiCowBrtJU1jcXL2JPssXBokZ8hxfhhWy5q/uigAMjzrf/QBapycb6
	 Oc7R0iXQKbB4kMOKTQC5CaCKXNJErOB2JSvyv5THmFK6KIwDVI99zU6PAxXDPSpFb4rf/
	 NxlFbWxBhOxy07q4sTZXcajOsMX9culXJ+PnCKBwoKTBeeZnl1glIQpiFGgfizLcfqpLW
	 n50kfqhnqPY/4WNMFAzseqbgCof3oGLMT7jge+9+GjDIkDc9Y+EnfihAsOAV2XCzzfSaM
	 lfekOPs/AKCt1O8KLBsh/9wvIQ0+ZhMYQ/XFDExopDTAyD+01UYdFeOPK/Bd6WyZfCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374442;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hzinG0haioFkGZaZJTZ5pd/0prV4U8tf6DLDsbqio2Y=;
	b=onnCqc/4IVJDr41V4zTNbWpW+grLKDT8L7ZtbAEFMp4R4IIpdY3kI9Wq8JYvqrRa1J+n
	 xun7A9N4axwh4HjEeKLq8Xgxr0enetrE/UHner4po3Y8b48nMST39N6tm80VXtmsNT3y1
	 lO80icSBXRtjk3a1bE5DSvpWUZqgC09QrTjPQe95fFzrnEt1uw4E2JbHMfg3TLmn0XxTi
	 UmGQqmkAJqb17ycM3EjeFxg6cCTm7QLY+LRgcq3cXeo/DT60ZJy+PsWbrtfbzMG+9yU4K
	 /M48+idz2yh1yEXn70AVmhf4SCWp6LXQ/dbzno7MFWhB9bapNXY45VwRu4Z5l4l+QoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FC0606A68B
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45FC0606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so9886815e9.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:40:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374441; x=1797979241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzinG0haioFkGZaZJTZ5pd/0prV4U8tf6DLDsbqio2Y=;
        b=UYfoGQNi9npuH7Zpvrr+KRjY/eIPeYn8Nh5QDPwA9gPxrd37gPbwpagqkvjWB3gN3/
         v9GaXNn2SS4cRm7syrmZgCe7yD4rEI+O7lVBAI7rtNltL10c8XX6s5vxoirCA41xxuSw
         WuSK/wYlf0pr05VKh5NxK9c2qI99b5QIeMJm34B6SQu2deGpizLRA9lWuaSIWSkZeXu9
         6CQPAQ03O4jL4x3OF8K62u760aNqLoGocSoqW+OmOgfrTd8RFViqJYQRifQw5VwPNru7
         9B/74buFS6+9jVA9nEU8GQ1j5kB9yBE0fddHenIUPs4+otOALs3HrRroKtilbDXJ3OhM
         J93A==
X-Forwarded-Encrypted: i=1; AL+hErEDm2PTpFh5BgViNH9Hzxn723+cKRCrVi/UATCbCfbvpFhE56cSjF1d2yQTAQnZ83kUWliZSLadLr+1@vger.kernel.org
X-Gm-Message-State: AB4q+uHUtLBAH0NtQgejFvkKJPEgVVJTLt6d3z+J81KpSQwLbnh2u8IN
	Mt0TTS3832fQNp95y4eo566Fn7PTvYmPN6I+CUcThxdnyQFv6iICpcUF
X-Gm-Gg: AZFdTZfhITEsZQkkHLEWC69uEZle0UB1X5EbTLzL6kRzQWR1b5jdfYW4qo8mWHglHUI
	LyFHaxlorDP83Gs6/4595XFwySMoUypu5kuUcIRapDPaY2skNxPcr8hvADXOLYVKRmWlHc3ewMi
	OYpFEH9WrcCnOOR507R/NdGNyg3fpYRJpYUU9p+FMfxmDU2SGoObeb48HxpvfAbZzNS3Ri76JNF
	w7+HcEn7FI4PbbbfJzmRsdMrzP5I+TpdBM2T3/fq9czhmxMPIt7rvirzizo6mQuUgBuZl3AWi+s
	ridGVJOEsiYb/5TZ9wm8YKebgihiJbxWKpfFyjtJqDUgjC1jmQQFvkfqSLR8nc9l7ugvKGYLH+G
	7cZFNKrzbpCirHgbinB7GXXrj9Fp3pVGEpLHGM15tmCYMRq72sREup6MW1CZW2jWW9cIgeEAwZY
	FNBvsUpK2suQqNE2qDcIXFSUgllHkxoxhoVVe3dd9r9GR+OZ5IXDt9m/39vFTBgy7MCJ6X5P4C1
	3j0XIWi7qz9nBIpVb9YaTrVT1yzEn3xf3Egl8fx/9UlAnVBRJPvA75P8W4ar+k24EIZeC71Pr7y
	MsYj0XnvQhsCU+qT4j/Zpj5unLVrE1croMlGlSkzCBCoqz3xf805sUUtgem+EBw28mr/x1nIWAO
	UWulQ2ce31AFQ9TmWR7d9Cw4c
X-Received: by 2002:a05:600c:524d:b0:4bd:81b8:d7dd with SMTP id 5b1f17b1804b1-4bd92d30348mr13022075e9.21.1797374440707;
        Tue, 15 Dec 2026 14:40:40 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:40 -0800 (PST)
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
Subject: [PATCH 3/5] mmc: meson-gx: tune the CMD delay for HS400 on the T7
Date: Tue, 15 Dec 2026 22:40:29 +0000
Message-ID: <20261215224031.292008-4-tanure@linux.com>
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

The next patch runs HS400 at 200 MHz. At that clock every command
response fails its CRC check, so the eMMC is not initialised. Tune the
CMD input delay before the data strobe, as the vendor tree does.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/mmc/host/meson-gx-mmc.c | 81 ++++++++++++++++++++++++++-------
 1 file changed, 64 insertions(+), 17 deletions(-)

diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-mmc.c
index 9c5ace847586..a0655e04e028 100644
--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -63,6 +63,7 @@
 
 #define SD_EMMC_DELAY1 0x4
 #define SD_EMMC_DELAY2 0x8
+#define   DELAY2_CMD_MASK GENMASK(29, 24)
 #define SD_EMMC_V3_ADJUST 0xc
 
 #define SD_EMMC_CALOUT 0x10
@@ -608,6 +609,9 @@ static void meson_mmc_set_hs400(struct meson_host *host, bool enable)
 		val &= ~INTF3_SD_INTF3;
 	writel(val, host->regs + SD_EMMC_INTF3);
 
+	val = readl(host->regs + SD_EMMC_DELAY2);
+	writel(val & ~DELAY2_CMD_MASK, host->regs + SD_EMMC_DELAY2);
+
 	val = readl(host->regs + SD_EMMC_CLOCK);
 	val &= ~(CLK_CORE_PHASE_MASK | CLK_TX_DELAY_MASK(host));
 	if (enable) {
@@ -621,25 +625,53 @@ static void meson_mmc_set_hs400(struct meson_host *host, bool enable)
 	host->hs400 = enable;
 }
 
-static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
-					  struct mmc_card *card)
+static int meson_mmc_hs400_cmd_test(struct mmc_card *card)
+{
+	struct mmc_command cmd = {
+		.opcode = MMC_SEND_STATUS,
+		.arg = card->rca << 16,
+		.flags = MMC_RSP_R1 | MMC_CMD_AC,
+	};
+	int i, err;
+
+	for (i = 0; i < 16; i++) {
+		err = mmc_wait_for_cmd(card->host, &cmd, 0);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
+static int meson_mmc_hs400_data_test(struct mmc_card *card)
 {
-	struct meson_host *host = mmc_priv(mmc);
-	unsigned int best_start = 0, best_len = 0, start = 0, len = 0, i;
 	u8 *ext_csd;
+	int err;
+
+	err = mmc_get_ext_csd(card, &ext_csd);
+	if (!err)
+		kfree(ext_csd);
+
+	return err;
+}
+
+static int meson_mmc_hs400_walk(struct meson_host *host, struct mmc_card *card,
+				unsigned int reg, u32 mask, const char *name,
+				int (*test)(struct mmc_card *card))
+{
+	unsigned int best_start = 0, best_len = 0, start = 0, len = 0, i;
+	int err = 0;
 	u32 val;
 
-	for (i = 0; i <= FIELD_MAX(INTF3_DS_SHT_M_MASK); i++) {
-		val = readl(host->regs + SD_EMMC_INTF3);
-		val &= ~INTF3_DS_SHT_M_MASK;
-		val |= FIELD_PREP(INTF3_DS_SHT_M_MASK, i);
-		writel(val, host->regs + SD_EMMC_INTF3);
+	for (i = 0; i <= mask >> __ffs(mask); i++) {
+		val = readl(host->regs + reg) & ~mask;
+		writel(val | field_prep(mask, i), host->regs + reg);
 
-		if (mmc_get_ext_csd(card, &ext_csd)) {
+		err = test(card);
+		if (err) {
 			len = 0;
 			continue;
 		}
-		kfree(ext_csd);
 
 		if (!len)
 			start = i;
@@ -651,21 +683,36 @@ static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
 	}
 
 	if (!best_len) {
-		dev_err(host->dev, "HS400: no data strobe shift gives good reads\n");
+		dev_err(host->dev, "HS400: no %s delay works, last error %d\n",
+			name, err);
 		return -EIO;
 	}
 
-	val = readl(host->regs + SD_EMMC_INTF3);
-	val &= ~INTF3_DS_SHT_M_MASK;
-	val |= FIELD_PREP(INTF3_DS_SHT_M_MASK, best_start + best_len / 2);
-	writel(val, host->regs + SD_EMMC_INTF3);
+	val = readl(host->regs + reg) & ~mask;
+	writel(val | field_prep(mask, best_start + best_len / 2), host->regs + reg);
 
-	dev_dbg(host->dev, "HS400 data strobe shift %u, window %u to %u\n",
+	dev_dbg(host->dev, "HS400 %s delay %u, window %u to %u\n", name,
 		best_start + best_len / 2, best_start, best_start + best_len - 1);
 
 	return 0;
 }
 
+static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
+					  struct mmc_card *card)
+{
+	struct meson_host *host = mmc_priv(mmc);
+	int ret;
+
+	ret = meson_mmc_hs400_walk(host, card, SD_EMMC_DELAY2, DELAY2_CMD_MASK,
+				   "CMD", meson_mmc_hs400_cmd_test);
+	if (ret)
+		return ret;
+
+	return meson_mmc_hs400_walk(host, card, SD_EMMC_INTF3,
+				    INTF3_DS_SHT_M_MASK, "strobe",
+				    meson_mmc_hs400_data_test);
+}
+
 static int meson_mmc_prepare_ios_clock(struct meson_host *host,
 				       struct mmc_ios *ios)
 {
-- 
2.56.1

