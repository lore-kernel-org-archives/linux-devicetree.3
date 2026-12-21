Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860699;
	b=bD49zckOEN7YQoENCRErmpbw+7kEsOK3ab1eMwX+WDqNFY6gqtzHrS7RVpnU99AA7XfN
	 L/l56/FYqHWJNi7PH194VPk0SqFDuLxNiFfBI4IHFSftLGHSDYSpF3oVZuX46SgkUBfDH
	 wsgujfWVZ8oB9JlYWaPVF7GzoCmjBBnQCYVMsk1rC7Q8aYJkiFkldOWoqmqxkcvQeHVF0
	 HOEwCwg1bwR9dZ7/WPqRcQEdjm0xjkJxHTaJkbWomY8siqL3dqlL24nrNiS9WHGhr4EOW
	 F8j1AW36IUZp5S0dS20r9OW3PeEegEOSntv/2eRlAnM7Xi6KQPmC6cVM+MlvhsfFk7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
	b=OuZyNWK5nw17YEkN4X8IkaQ9GwCvrzHO/jLHn1o57ORcHgOCP7+27e2z3Fy1k1IY5Oi6
	 62dx4oVT+FZnLLRqaq6pXqZcBKhhkbn/BLQR511z/9EUMDu/CFSgm75mzkAK6svdvhsUj
	 khVoLoEBjeJO+pF+QkQoSFEuPZFZAZN+2SJ6rV2xRhjzU30BpY2Lx+FHcKSEseHC5nhqo
	 erTAVu2xoc1gCgQLIcU3Whyz+H6ZKLGJRQc2Vh0CGPaa54wIgnSMJPweERMy4kdJnlnEU
	 jrmMMqnvh6JBqAvkiLIk/wXZItuW4cPb/E83IQg+8XXOvrzkD93PcmffL1T7ozkurNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5OiNptt;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2113E606A681
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2113E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5OiNptt
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso10323242eec.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:44:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860698; x=1798465498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
        b=W5OiNptt2Mc7bGJ5vZprFlSB116ZRWENE23EytucQL/ldey1VePrd94FuDKeSb+3gu
         Me5lsZSd6G4lt1A56bOuoFQ2Q0Sd+tuxYkucAdz01RUAvHvWlrLo0vGcBLIPYlHHMoed
         AxHGyGmvpZPtBvEtNTlPd+ugoxgIL7nxyIRnylC0k/S+NXud+ygHNJRQEVDakUcuBWrK
         P7RSJnc+jonKE0NhDfshTiXWjkcREopup27+LFjBdaDcG/lYLeMryUfcjdry52q6+eU9
         oO8M2j3RKIBuz1i8+22c1VIA9di66dypcASEGywKTXcEsTwZfcdnQBqO48Fl2PPY7nhX
         LhGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860698; x=1798465498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
        b=AvhnQyN1w3WNS5f8mKCLFx8WKdEsSlNEYFJ0dw8HEztmcyNUvPI4+4QNTA8OgVwk0p
         PzoAyCHkg9AwoLrglFRoVQwflHZGSBia4FCIKaIMDkiuso4Nhz3BtFYHAHgvDqyBW4mP
         7MTmgCndgHvMA2xVQ3ZqXMTrTfREvqb5GKNJXKIrctnoZQL4ldLgHtUfHrOxuAptG1lp
         sAoiK2ts2VI5ERB2Bkc0OyfPEuxScikOgLNbLkdGhhjCEdbAgBDUlm4oEQngIXMjAykx
         Hgaj70Sp67oylCYEAWL0Ak9TDSTb1+5ub/kZjO8nbCXBPavAOHFs+HFCaaCfrwZn2+tw
         6oYQ==
X-Forwarded-Encrypted: i=1; AL+hErHVIuKg+h0LLQtPiRSYEtqCeOj/ieweFcb1fXrRC++xRRoKxVBt8FKNwebcFzWtgSMzGxD7nlYlWHWO@vger.kernel.org
X-Gm-Message-State: AB4q+uEHaPj9P/Oy4K4Y8GT4oTP/VAgKWfq58tk7JkckyPm5I6yxlqhn
	J+Lv/zfzAq45RwKlZQ50XLmFWs89pukR4Bjt2KgKdJkVzcEXikM8zk0E
X-Gm-Gg: AZFdTZeoGORKJrBiLk8FAXjLSlyP2bsRzizTFVx+RGwfw9FkdeZ3Jhy+cLbH/TVpO+8
	LaWOwv7/gnTJC5ygrPzHMTV3GUViFiuNSAYBFm9Ucp7TwH+YxLMmc3OFFlKSfTgESzD7zkTzG8A
	avo8bd2Xa0XJGx2ApK8Okyehv+alSoEP0OSIMgbdQ4cMP1vz4ajbax+JRSeISRSVGGMSG1SsKS/
	hS0JkELHD55d2GKs2JgcYWPeD7ptYwkbwYzTFKPBYq5V/DwudBNzfy1u4m7yv/fyjN2NS72mHXc
	9PToW7azJjWNvwCr0fs5jlZkQXkv+heo0SAbOl4wo2swFz/38+Zedbnz+wu/y2w5TokskxB1ewF
	HtbeNP2OfxJaF6gpUvSJnbX8PNVR1kilryr4hQ4hMpelZlH0dy8S06k2r6MqhHfN6RsUP4XHT2d
	aAQwlVfadaYyGYAWpCjVkBgJtxth7MbehAyQOAIfB6z9b/F8QzsORSG67esEjt7yTT2pk95eU+h
	9+oAWvu3LnU9tfrX5ZYL+fq31ByThPztvSSu3Vw6zNJa9wmSP2ADXxsScVy9pAz3k3EMyKi6Iw0
	6BDF8MBDG4jMY2tAdL1FZ8w4L7siZxcAvrGUIqNmuVIPw3fOXZJEybNwoMZweg==
X-Received: by 2002:a05:7300:2149:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38a9cfa7b94mr11634106eec.20.1797860697682;
        Mon, 21 Dec 2026 05:44:57 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:57 -0800 (PST)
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
Subject: [PATCH v2 09/18] clk: mediatek: mt7988: Keep mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:53 +0900
Message-ID: <20261221134402.3672780-10-akkun11.open@gmail.com>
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

The infracfg mux descriptors reference parent-name arrays marked
__initconst. Although CCF copies the names during clock registration,
the descriptors are retained and may be used again if the provider is
probed after init memory is freed.

Keep the parent-name arrays in permanent memory to avoid dereferencing
freed init memory on a subsequent probe.

Fixes: 4b4719437d85 ("clk: mediatek: add drivers for MT7988 SoC")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt7988-infracfg.c | 37 +++++++++++++---------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt7988-infracfg.c b/drivers/clk/mediatek/clk-mt7988-infracfg.c
index 13ffa9d88e24..938cd65e96b4 100644
--- a/drivers/clk/mediatek/clk-mt7988-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt7988-infracfg.c
@@ -21,36 +21,43 @@
 
 static DEFINE_SPINLOCK(mt7988_clk_lock);
 
-static const char *const infra_mux_uart0_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart0_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_uart1_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart1_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_uart2_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart2_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_spi0_parents[] __initconst = { "i2c_sel", "spi_sel" };
+static const char *const infra_mux_spi0_parents[] = {
+	"i2c_sel", "spi_sel"
+};
 
-static const char *const infra_mux_spi1_parents[] __initconst = { "i2c_sel", "spim_mst_sel" };
+static const char *const infra_mux_spi1_parents[] = {
+	"i2c_sel", "spim_mst_sel"
+};
 
-static const char *const infra_pwm_bck_parents[] __initconst = { "top_rtc_32p7k",
-								 "csw_infra_f26m_sel", "sysaxi_sel",
-								 "pwm_sel" };
+static const char *const infra_pwm_bck_parents[] = {
+	"top_rtc_32p7k", "csw_infra_f26m_sel", "sysaxi_sel", "pwm_sel"
+};
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p0_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p0_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p1_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p1_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p1_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p2_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p2_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p2_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p3_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p3_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p3_sel"
 };
 
-- 
2.56.1

