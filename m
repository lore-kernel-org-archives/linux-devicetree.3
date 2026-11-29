Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916883;
	b=cdauAVhM2j/rR4tbd2dRqC2CHUtPgulvcIPD+0P/fe9sSJQIOsVEzksgV8FrLe+f6AS9
	 qoja3x+olujrjXqO+QYF472rURCKhbfmJ3bCafih4vct74xKIyANv0B7pGXwR8LORMIap
	 RFLzLdv2GoO0Ogq13HGagaylsp8R551kKkx8p65A5Pwm1+N/8FR0d6luh/2MIumBNyNFy
	 pIGEQ02tsbGUiw8jwFDUi2sF3l6gCjSSjZFMaxNkDPTyAxZu+2cTUo0rbTWkKef1PGzNO
	 8xlN3OIpYJKRSmtTHpCWHcvloyo/mqDT/ySCCzOeke3t1ddux0Hhkm/l8n0ZBEntUzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nyzk0IRDoTb5j4l62eTGL7mARQNA5JkN0oNN2yG9B04=;
	b=uchpxueHUNtf7zkJw3Atv3ANfhUvxl3fHDu6CKiYrWmFn3NP/MICYWd4W3MTGL0U/7d6
	 NLmt5BDUeAeR0arGUA7cmYrI6TgqP+m2WybalgqQPLUABwWshDglMJ5tk0uazbTV1W08/
	 hAW7OoswI2NH7zetWPO7kN5mRVrVvcgq/OiPZOreiP/fW0ENLlDNcV6b/w7K3yi4syrAH
	 cEqzdNcA7p6O1POWI7FuGhHaniKV8P0yJaI44PwPU6DDCsOD/jIaf77d/ipHTLj2Hk0f8
	 H9BWLAv1iDuld+dfzeXjfZT8+UOQGDaUWORw/tQiGjuCxhmDicEdiFin5LjDq7an/vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1p1Sq7x;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446D4606A333
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 446D4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1p1Sq7x
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3866a784546so13041057eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916881; x=1796521681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nyzk0IRDoTb5j4l62eTGL7mARQNA5JkN0oNN2yG9B04=;
        b=y1p1Sq7xt62CmQVs4C7UxQdb6GGFzztE0i96ly92xzeRmMvy5HPk6I/5IdyvzO8kkp
         xUnku2tN28sxwdQWVNnvmeh6CVLzVWG+lgr2zlJqObS4aeI/cl/ai85d4GS/2Y5dhs+W
         wFWwcAAS+JRT6btyfcouxWN4gubiqikGATSNlCB6SpIciHjmLNN9saiPtWlQhuS749cw
         CF0FoDiiRwHVbewmK0+XGJs+wqR9WcTIFW8HQ+PGWPOYCQYn+oYihs9Q1xB+XA/zOBq6
         o4UJ6kcoWYVnFq35exRhVsfumXVswnGOVwETFz20oFSi+FqIprEAt8u9jADpXaCipTKM
         56tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916881; x=1796521681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nyzk0IRDoTb5j4l62eTGL7mARQNA5JkN0oNN2yG9B04=;
        b=Rw6JWpXi2v4Ypz/yCq3X69mBhkpbOwU31fkZSWWWGSAIvauyevAmH3lhBqaujM91l8
         29G13NiVDGITcNp0Se33RBFKlTy+B4CGLqgHmH4x/MI98bYs1BRcw34lnshBwbmIq9Y5
         2QRNd9c1+9AzW6Axvc8Oci4BKIbTyD4IB7KYQC3C2jW4Gxz11AiS3Mdu5ax4C9NO4lN9
         pfJZXNPhTBpZtfouuWB2py7IGxUoT/PA4GNhj2CdU+rdL4a5D+jomgcpDv88y+oCJGYS
         uO9vBMn0pp/7iZ/mvri3BHclBki19o9UV374RB1t3O//Kj0ATxSScdpj/32AINBpwusX
         1asw==
X-Forwarded-Encrypted: i=1; AL+hErFmOU8NjFMVPUCbdFqUqzmAztKznrRxMmIZgj0Yz93wO7cYjOxfVfT+iZe7kPU6nn1MIy4bqz5I/G3f@vger.kernel.org
X-Gm-Message-State: APuU4Z87vwwEhU0HsuflpRIz88rQ57w22b5OhUP5pU/v8mPL1KbAeeS1
	BFbo8NiVPbvSLnA+lhl4WDoOWlPYYInA0wKDkKKXYroNhH91ECjZ5MhG
X-Gm-Gg: AZFdTZemqZYi/6BuboHofjxQb5eQRn0aYGgJpq1/A4mbTIEU7FK29GV6m7XJb6rzqgC
	WUW40xk/of7/vaHqaZbHRRTZ5cqzpbNy7NsgupLZiSwDt73CNPeu8C/2+mZnbXcq2FPy4ZXXbF+
	4T65ov+jJR5axj8HEC9QVT7mpsZT/Ee5D4NHPG8P/37YYD8HG7KI1Hn7zaL0CTr176iwXZv8BZ5
	Vy+9WUQHf5R5CxEhwHxGFh/rsMQXdmbsAKUPMcvlPItHW3X78YGsJwaGnr4U+sFva1XpKGKmEKQ
	NbT61bmh8UTSQvCXLlmu6Wmg9XXO3lnks2aSshJZK48RCG4HGNK8ZDH0IAYG0zLEPD2O8TJY6bu
	/2SOZDZQnHhs0VY36y49UWbTQQFEZSvVUQkmkb4Dskcks0Y2dgZLnFo8gyJTdnX10BToiBX3hNv
	Fi7p01QlbTJKRm3JxH1qdgvBkb2Yee3MSy/oCzyTOno2CEm20PJ+PJ/NgRgwU2Ch5DRgIyqx2fT
	xkUQcNNxHc12rSh/Hd0ZINVyUJhlxKOWrvlnjjHR+jzKo5azd2KcAYI+jnAghNZa/mD81oUkfFE
	BQkif9HCRf2ebnoSNUJqJnq2mtbIBMjsEbjcBNg6jg==
X-Received: by 2002:a05:693c:6010:b0:385:849b:7899 with SMTP id 5a478bee46e88-385849b7adamr33590617eec.4.1795916881308;
        Sat, 28 Nov 2026 17:48:01 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:01 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 08/33] clk: mediatek: mt8516: Keep clock descriptors alive
Date: Sun, 29 Nov 2026 10:47:20 +0900
Message-ID: <20261129014745.3375923-9-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

The MT8516 clock provider uses the common probe/remove helpers.
Its remove path walks the clock descriptor arrays to unregister the
clocks, so these arrays must remain available after init memory has
been freed.

Fixes: b8390192f275 ("clk: mediatek: mt8516: Convert to platform driver and simple probe")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8516.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt8516.c b/drivers/clk/mediatek/clk-mt8516.c
index b64674559878..7933a0ad5140 100644
--- a/drivers/clk/mediatek/clk-mt8516.c
+++ b/drivers/clk/mediatek/clk-mt8516.c
@@ -20,13 +20,13 @@
 
 static DEFINE_SPINLOCK(mt8516_clk_lock);
 
-static const struct mtk_fixed_clk fixed_clks[] __initconst = {
+static const struct mtk_fixed_clk fixed_clks[] = {
 	FIXED_CLK(CLK_TOP_CLK_NULL, "clk_null", NULL, 0),
 	FIXED_CLK(CLK_TOP_I2S_INFRA_BCK, "i2s_infra_bck", "clk_null", 26000000),
 	FIXED_CLK(CLK_TOP_MEMPLL, "mempll", "clk26m", 800000000),
 };
 
-static const struct mtk_fixed_factor top_divs[] __initconst = {
+static const struct mtk_fixed_factor top_divs[] = {
 	FACTOR(CLK_TOP_DMPLL, "dmpll_ck", "mempll", 1, 1),
 	FACTOR(CLK_TOP_MAINPLL_D2, "mainpll_d2", "mainpll", 1, 2),
 	FACTOR(CLK_TOP_MAINPLL_D4, "mainpll_d4", "mainpll", 1, 4),
@@ -360,7 +360,7 @@ static const char * const nfiecc_parents[] __initconst = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
@@ -453,7 +453,7 @@ static const char * const ifr_i2c0_parents[] __initconst = {
 	"rg_i2c"
 };
 
-static const struct mtk_composite ifr_muxes[] __initconst = {
+static const struct mtk_composite ifr_muxes[] = {
 	MUX(CLK_IFR_MUX1_SEL, "ifr_mux1_sel", ifr_mux1_parents, 0x000,
 		2, 2),
 	MUX(CLK_IFR_ETH_25M_SEL, "ifr_eth_25m_sel", ifr_eth_25m_parents, 0x080,
-- 
2.56.0

