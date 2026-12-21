Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860695;
	b=q5j/8/o2gt6Lkpv+MzA4FWgIoYPbfct+vI4YqbVLCq4b4Hz/g1MYRK3UMocuPzJBx25P
	 BUqCZwBbn4VanyjoaPAiAvZO5BAUN6zER3h58IUrhx4Qna77qdwl6HagTQFf8WD0q645b
	 clzLsGDPQrK/6U9CPpf1DLkyTWPFewEABTjFDrI0n9vfUp4n8d5razjC99YMC51fuakH2
	 JWrHvFL3yczTxkP61mWQiJJpdPg69kolCud3rhd2PbE+wnwvVRkzP6qkded6dDUv0NVpL
	 9wq/UElLO0zAx3jQLw8WEqvftovDfCmrEQIL7Fidkprx2J7bLr9dkmoN0qxieSIe3Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cMt5r6LD7EBhjpeWj8OGKV0iHqcR2ky72/bNj9e6o7c=;
	b=Nm2NLesL0O1F7DOG+R46QRRNb5MV/MjNp6UbQLs0Q+mTW8NkLQ0gwZ/52wCLgu/FVQa/
	 PMXjsoKtQPIhTPPtu2oGAOqp174eUNrNCcEaB2dz069+rnk941vyFDR6YXcA5QYVhQEbm
	 S38ZdYLCxYtIdyWHWhI2G7CJdCkcAQwE8K6C11iejbhEhMnsSHRslbAM4CfV9VlbS5qec
	 Vlo6uMJQ/wPoakCJ+7hCuAqWxM+lzYVvB4EhvfJUci5ei2oMyxHnzs0/fvaNeFenkcFdf
	 O6/ypxn3P3U5piv+WV7s67kC8WFG1wHn5AU1naXPWnawWCH5S8ILJK9zSK97E55sVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGAUjw9J;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F65606A69F
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F65606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGAUjw9J
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so13027782eec.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860694; x=1798465494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cMt5r6LD7EBhjpeWj8OGKV0iHqcR2ky72/bNj9e6o7c=;
        b=iGAUjw9JF1YKWJ0oy+Vj4q9bb7MkVm5Hi/lU0t0seyRaKFWWafWcHlL3r+NU5HR9Lq
         b2cBhvZ5NqFIwqVdpQr3u3RwUbm8OHkjB0vciiePNZAaDiRZf2ZpgBELqFQEiPdfxUM3
         D+RyZVMWk7h4y/quK6igIjKIj50MuHtZD5V0wlYQY+oTlh0ioHC7nuWORjzUr/FNkucf
         yMYqsomqseI+ur/RsCuRJL6bbova0O6288V68ZVc6rFSRuO4NHZEN1pmiZPLbG0FcoJp
         HXCQsdMZmbVoLPYGg6mAfED37UxKcK82fwCd2v8KSZm77QZcwPVY7KbuIAGZsFVAWp7L
         Qvyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860694; x=1798465494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cMt5r6LD7EBhjpeWj8OGKV0iHqcR2ky72/bNj9e6o7c=;
        b=e9RxviS2Y1BOValqBI6lbP4TBWgNnB25NGl/7B5XWZPBt5+4nRThmu2gTDilARQDu/
         odglOAXL2EvIgLzoxNzMSpB3Lef5WHqCXdMM4tKkNFTwzEF2v3XUCqFfoXY9vuS+R9bw
         crVoLQvWzZ1evffmorJqSJKW1UpxtzzxBprAP9t+tGT0jgw+8vUpaTCSS1SDy2XoucTR
         klyFhyk1ayBWdZDoM+BOuYXFMu9tilKr6PfayslYUwYPIMqwZ3FVaDrk091+5qxVuOnp
         hM/ERsIWhhuq1uUY+mQ5bLfwBQR8gL7xQ/Lm0G9RhQdIK+KpKCz33QTsvhnVWQLkVUwB
         JHfw==
X-Forwarded-Encrypted: i=1; AL+hErESwwtMDCBlEzP0jq4Ix/wGn7fl1CIhzYz0/LWQh8PimyYJBclBkrLKwtIDiUJdrL2s4LXVUZQeRBg6@vger.kernel.org
X-Gm-Message-State: AB4q+uEhpGvA/GsWq9kp+2++RoXaBo9qCHCIqwDsOkpVR8W+3aXMeZwM
	80v8HT48SKdQjIeUBz6FqW1iDk20uGYIOSrMon0+gRCBBNnupH/LoOaY
X-Gm-Gg: AZFdTZcFduunoenoBtAoTIISpuB72yziCcy4nYlikQ+12kjXvgru7NFQJIwCMxA5WOX
	tsBITcAGxmyPZ52JzyigDf0CC96vDbG6XlqRULMSnpNdB0IUdhrUqQn0S1PyE1cx2c1otvVhyv1
	VIokzkGi68yGiWRveJKAsTfNAaScNjWLsEDOH5LRkNq27pWNfi+N2UWhUUo7IetmfBAfdhFFw6X
	AZySlxEZQm6fNJ7zJVcerAg5aX90h1HNLYo+LVUBtXr5zG5QCrPJirqnfdmne1/xcV41hslbofn
	7QkX5TcehHfvjnYWkrN92Eirkm1Q1/ETu57nniBbnXEgmu++Zrs5uEbktuK+itUG7wwrZ/CUEZ5
	53LYMdB6khGa0drDNjWDSJ84BE2yZamN0moifjyjaxdLljD/6ox9AMw8TKirMHAOWXn2C6wvj6M
	lQII+V1IEsnzGXA82u7bY8R2tIGo4AzkEXp3fS7DLMNV2w2wJFiJdZOo68GB62yeTa6zsoAi9KF
	nkuPgAaAnGty+BGZZUd5op44fuIza8w3HVfdWp35gGIxMHeHrLvpoNvLwljsf/hzbHK4ls2XFxc
	VW/v8oOqs2zxQ8y/mAQKj77Er4mzORxM1zkmgdwo13KJDN6r+jOBXvlQHTSScmU=
X-Received: by 2002:a05:7301:1f10:b0:387:6345:48b0 with SMTP id 5a478bee46e88-38a9a0dbeb0mr9627600eec.31.1797860694049;
        Mon, 21 Dec 2026 05:44:54 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:53 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 08/18] clk: mediatek: mt7986: Keep mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:52 +0900
Message-ID: <20261221134402.3672780-9-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

The topckgen and infracfg mux descriptors reference parent-name arrays
marked __initconst. Although CCF copies the names during clock
registration, the descriptors are retained and may be used again if the
provider is probed after init memory is freed.

Keep the parent-name arrays in permanent memory to avoid dereferencing
freed init memory on a subsequent probe.

Fixes: ec97d23c8e22 ("clk: mediatek: add mt7986 clock support")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt7986-infracfg.c |  10 +-
 drivers/clk/mediatek/clk-mt7986-topckgen.c | 124 ++++++++++++---------
 2 files changed, 74 insertions(+), 60 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt7986-infracfg.c b/drivers/clk/mediatek/clk-mt7986-infracfg.c
index 8e479ca6be7e..b56c288adb4a 100644
--- a/drivers/clk/mediatek/clk-mt7986-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt7986-infracfg.c
@@ -20,17 +20,15 @@ static const struct mtk_fixed_factor infra_divs[] = {
 	FACTOR(CLK_INFRA_SYSAXI_D2, "infra_sysaxi_d2", "sysaxi_sel", 1, 2),
 };
 
-static const char *const infra_uart_parent[] __initconst = { "csw_f26m_sel",
-							     "uart_sel" };
+static const char *const infra_uart_parent[] = { "csw_f26m_sel", "uart_sel" };
 
-static const char *const infra_spi_parents[] __initconst = { "i2c_sel",
-							     "spi_sel" };
+static const char *const infra_spi_parents[] = { "i2c_sel", "spi_sel" };
 
-static const char *const infra_pwm_bsel_parents[] __initconst = {
+static const char *const infra_pwm_bsel_parents[] = {
 	"top_rtc_32p7k", "csw_f26m_sel", "infra_sysaxi_d2", "pwm_sel"
 };
 
-static const char *const infra_pcie_parents[] __initconst = {
+static const char *const infra_pcie_parents[] = {
 	"top_rtc_32p7k", "csw_f26m_sel", "top_xtal", "pextp_tl_ck_sel"
 };
 
diff --git a/drivers/clk/mediatek/clk-mt7986-topckgen.c b/drivers/clk/mediatek/clk-mt7986-topckgen.c
index 1489fc58bfdf..5e0eca5c1e22 100644
--- a/drivers/clk/mediatek/clk-mt7986-topckgen.c
+++ b/drivers/clk/mediatek/clk-mt7986-topckgen.c
@@ -57,115 +57,131 @@ static const struct mtk_fixed_factor top_divs[] = {
 	       10),
 };
 
-static const char *const nfi1x_parents[] __initconst = { "top_xtal",
-							 "top_mmpll_d8",
-							 "top_net1pll_d8_d2",
-							 "top_net2pll_d3_d2",
-							 "top_mpll_d4",
-							 "top_mmpll_d8_d2",
-							 "top_wedmcupll_d5_d2",
-							 "top_mpll_d8" };
-
-static const char *const spinfi_parents[] __initconst = {
+static const char *const nfi1x_parents[] = {
+	"top_xtal",
+	"top_mmpll_d8",
+	"top_net1pll_d8_d2",
+	"top_net2pll_d3_d2",
+	"top_mpll_d4",
+	"top_mmpll_d8_d2",
+	"top_wedmcupll_d5_d2",
+	"top_mpll_d8"
+};
+
+static const char *const spinfi_parents[] = {
 	"top_xtal_d2",     "top_xtal",	"top_net1pll_d5_d4",
 	"top_mpll_d4",     "top_mmpll_d8_d2", "top_wedmcupll_d5_d2",
 	"top_mmpll_d3_d8", "top_mpll_d8"
 };
 
-static const char *const spi_parents[] __initconst = {
+static const char *const spi_parents[] = {
 	"top_xtal",	  "top_mpll_d2",	"top_mmpll_d8",
 	"top_net1pll_d8_d2", "top_net2pll_d3_d2",  "top_net1pll_d5_d4",
 	"top_mpll_d4",       "top_wedmcupll_d5_d2"
 };
 
-static const char *const uart_parents[] __initconst = { "top_xtal",
-							"top_mpll_d8",
-							"top_mpll_d8_d2" };
+static const char *const uart_parents[] = {
+	"top_xtal", "top_mpll_d8", "top_mpll_d8_d2"
+};
 
-static const char *const pwm_parents[] __initconst = {
+static const char *const pwm_parents[] = {
 	"top_xtal", "top_net1pll_d8_d2", "top_net1pll_d5_d4", "top_mpll_d4"
 };
 
-static const char *const i2c_parents[] __initconst = {
+static const char *const i2c_parents[] = {
 	"top_xtal", "top_net1pll_d5_d4", "top_mpll_d4", "top_net1pll_d8_d4"
 };
 
-static const char *const pextp_tl_ck_parents[] __initconst = {
+static const char *const pextp_tl_ck_parents[] = {
 	"top_xtal", "top_net1pll_d5_d4", "top_net2pll_d4_d2", "top_rtc_32k"
 };
 
-static const char *const emmc_250m_parents[] __initconst = {
+static const char *const emmc_250m_parents[] = {
 	"top_xtal", "top_net1pll_d5_d2"
 };
 
-static const char *const emmc_416m_parents[] __initconst = { "top_xtal",
-							     "mpll" };
+static const char *const emmc_416m_parents[] = {
+	"top_xtal", "mpll"
+};
 
-static const char *const f_26m_adc_parents[] __initconst = { "top_xtal",
-							     "top_mpll_d8_d2" };
+static const char *const f_26m_adc_parents[] = {
+	"top_xtal", "top_mpll_d8_d2"
+};
 
-static const char *const dramc_md32_parents[] __initconst = { "top_xtal",
-							      "top_mpll_d2" };
+static const char *const dramc_md32_parents[] = {
+	"top_xtal", "top_mpll_d2"
+};
 
-static const char *const sysaxi_parents[] __initconst = { "top_xtal",
-							  "top_net1pll_d8_d2",
-							  "top_net2pll_d4" };
+static const char *const sysaxi_parents[] = {
+	"top_xtal", "top_net1pll_d8_d2", "top_net2pll_d4"
+};
 
-static const char *const sysapb_parents[] __initconst = { "top_xtal",
-							  "top_mpll_d3_d2",
-							  "top_net2pll_d4_d2" };
+static const char *const sysapb_parents[] = {
+	"top_xtal", "top_mpll_d3_d2", "top_net2pll_d4_d2"
+};
 
-static const char *const arm_db_main_parents[] __initconst = {
+static const char *const arm_db_main_parents[] = {
 	"top_xtal", "top_net2pll_d3_d2"
 };
 
-static const char *const arm_db_jtsel_parents[] __initconst = { "top_jtag",
-								"top_xtal" };
+static const char *const arm_db_jtsel_parents[] = {
+	"top_jtag", "top_xtal"
+};
 
-static const char *const netsys_parents[] __initconst = { "top_xtal",
-							  "top_mmpll_d4" };
+static const char *const netsys_parents[] = {
+	"top_xtal", "top_mmpll_d4"
+};
 
-static const char *const netsys_500m_parents[] __initconst = {
+static const char *const netsys_500m_parents[] = {
 	"top_xtal", "top_net1pll_d5"
 };
 
-static const char *const netsys_mcu_parents[] __initconst = {
+static const char *const netsys_mcu_parents[] = {
 	"top_xtal", "wedmcupll", "top_mmpll_d2", "top_net1pll_d4",
 	"top_net1pll_d5"
 };
 
-static const char *const netsys_2x_parents[] __initconst = {
+static const char *const netsys_2x_parents[] = {
 	"top_xtal", "net2pll", "wedmcupll", "top_mmpll_d2"
 };
 
-static const char *const sgm_325m_parents[] __initconst = { "top_xtal",
-							    "sgmpll" };
+static const char *const sgm_325m_parents[] = {
+	"top_xtal",
+	"sgmpll"
+};
 
-static const char *const sgm_reg_parents[] __initconst = {
+static const char *const sgm_reg_parents[] = {
 	"top_xtal", "top_net1pll_d8_d4"
 };
 
-static const char *const a1sys_parents[] __initconst = { "top_xtal",
-							 "top_apll2_d4" };
+static const char *const a1sys_parents[] = {
+	"top_xtal",
+	"top_apll2_d4"
+};
 
-static const char *const conn_mcusys_parents[] __initconst = { "top_xtal",
-							       "top_mmpll_d2" };
+static const char *const conn_mcusys_parents[] = {
+	"top_xtal",
+	"top_mmpll_d2"
+};
 
-static const char *const eip_b_parents[] __initconst = { "top_xtal",
-							 "net2pll" };
+static const char *const eip_b_parents[] = {
+	"top_xtal",
+	"net2pll"
+};
 
-static const char *const aud_l_parents[] __initconst = { "top_xtal", "apll2",
-							 "top_mpll_d8_d2" };
+static const char *const aud_l_parents[] = {
+	"top_xtal", "apll2", "top_mpll_d8_d2"
+};
 
-static const char *const a_tuner_parents[] __initconst = { "top_xtal",
-							   "top_apll2_d4",
-							   "top_mpll_d8_d2" };
+static const char *const a_tuner_parents[] = {
+	"top_xtal", "top_apll2_d4", "top_mpll_d8_d2"
+};
 
-static const char *const u2u3_sys_parents[] __initconst = {
+static const char *const u2u3_sys_parents[] = {
 	"top_xtal", "top_net1pll_d5_d4"
 };
 
-static const char *const da_u2_refsel_parents[] __initconst = {
+static const char *const da_u2_refsel_parents[] = {
 	"top_xtal", "top_mmpll_u2phy"
 };
 
-- 
2.56.1

