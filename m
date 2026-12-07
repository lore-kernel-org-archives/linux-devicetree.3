Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676141;
	b=fFm3zc+V8rbj8st4Y2R8DkaIuU6TpsEPmo6ooOnlbkpxrDjiNQvSXoWSRQDlNlssSgoA
	 W89t5l4A6Gh4jMGngsZR1x/gUgYGVWISRxLg4VGsBoUok6dR/gqfKck6rUTynTwUJjp/k
	 C0wkVSjaWeG2CiyBKxNEs1Nh0INbyQ+JxoucqOOfsDaYd8l6fmyPEXzjW4iw7LlIq6IXj
	 SR00sxTRNgS1GtPoyOW+jYMU9M0JufTBsTDH9/dTVTQ8qaOIEDEZxgmHCaTCGC5+3mQB+
	 tH582/aLLGNDJBIutH7a5ttANaQKUK2IVwj3vR9dopsZrzExgve0lU+C3nEwh9kZ3oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
	b=laYQJLgN8wIlmx1AP5rGhyL7QzstccEKJUJhHRuqEIOTqVvJMmF8Zhl1iuSppVxHqwv8
	 gJN53ti3wafrQStWmgYPpGR/ci7Q2pl8YMrTEd+pS7So0xoaaqL1vOqWFVVJvmzOQGAij
	 wYsbrB7k+VFRb56DfLMwWCTEqvhSRFb/HdRX1diAhk8kzIH+IKmEZs37ZXvGuvRxmZKbO
	 iaVkCRgH8/GI7QFUahJBO3Fgcpao3c6PNFAY6+RCl1icIEbuJPciPwtfetxOm3M2ysqfq
	 INM4DtiKcI7bcKA6D0EJe5c3mumutPIEQIe531YQP89P3CBThsSPhIGNZMKtpzQ0T+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTaxkCVL;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8FA606A69A
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8FA606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTaxkCVL
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0481b35c9so25972725ad.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676134; x=1797280934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=NTaxkCVLrzadKEUWISss48ZVFpKs7TPxlP+R/XlsmEu22UIXkKIWETQm/GdzWw9YQy
         vVXPoE9+LMHSNiNhKQJRn8qhXdWuCBYN2M9i3bV5DZ0bLcwkwqy8P7u4nff6tB7KxdoF
         sEPN33dxZhg35Doao0aoOUTdWlkZPb2IGZprAlvEE7YC8gWr5MC0Hw4r6sLGQZ3dNWSG
         Dkdr2bdDYViPHzxN0bDWWQ7cSQlpP9WJ3ALUEWJgoR/7qGUDyYiDpSKYwa1li6nIVNwZ
         QYc40TCHVGDvKPhytWa+VXiCV4ZHw7WhS8NhlKLyXV7RiI7BA/yvgZHJb9FuedzbgxNU
         ZvoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676134; x=1797280934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=tXBDf0vUAyjCSr5nO35CvtA1GW/OvnNzsnhyaY1m13J5dwHR2f4+fmE1MrrXZegyuQ
         BNc+x88t0ICZJsj3NAq7MqZQ3cI5Fv+lePxlyNCPS6HwGGzKIuK7mw5PDTe8gmYvD0fx
         X9h/DzoNl7cEvdcuOkpRE2s/df//ViJVvlS3P1OFjyCvTpaO4DG4FG3l9WdgPO4KXH46
         Cq4jOmDhi/ZUE7M6yv1vEhK1yECU1qKwqYoiCxFC8SkB/lUnw4PrbmgDxwUd/9CIWq6s
         LkXRvbwvy6plUFlSAsfhK0w1p+7nZ57Qxxvt88gxQt0tXMlMm11PSnmzf+NDJWOmhFIG
         tPUQ==
X-Forwarded-Encrypted: i=1; AL+hErFoSeu9oU1gqWbIsyvNlkGHxAodG9wKmcS4D7huEV9T/MLEQ5XHEqp4pXZkJ6VT/4/GygscL8tFkaHG@vger.kernel.org
X-Gm-Message-State: AB4q+uGoMRxC5NGYL+zqxZllQQyDx6nGZOWWsIi+02TbobEe26vvLgsZ
	zYqfRDTW9FtpewYqFZlkmiTBd3BbP7QyoFYxt5JPVilVYKPkPlsCQvXCxBIF2g==
X-Gm-Gg: AZFdTZfkjo0J1HxDmpvbMNJ2jI5Ykp6UEHXmJc0CMpRLi8yfjdzSxH1ANeg2LFCMlLj
	XR7o/YMKHGt9aIMhtdd3JY6HvQpLSvLhlsyZzLbdjGszM8cn2lhqClymK5RQ7FIeQjiRhV5RT2g
	ZUAf2VWE6sjVe0n8TsSYOfrtxXpY7AQkkasf95fnLYlXDLeum+8N6fzVDVi8aw6CcJ5fRiSk/wx
	HAYkQn859RsfZMlYZ8OCEEzQxMJrJq7wuKaOt6jVnhmL61ma3zTNDtDcekfMIzun8AtrvcrFSpO
	L5UvQPBU95not04inW8YALDrdbRpnoUivkJLuQhLZ4+06wwCee7t12cZgp5HEMABDy2ryqgR6YU
	r6KYsSAkqr/jszekIjYCEMhUhl994NMBT63yb2+wz9ERiazYPjsrmEoa/MeDJA/8krAn9IY53DY
	XXJrGEqhvjNGvZaATeee58X90ZRMy8hrcGGYSoMPV8mQV5jZCOuzABZjiyfRg93und1mwT0OIUL
	XcDbOeeHUJSMnfBYSEA2tYkK/gWySOf5XEIDUH4pjkUQe3Lf+u5P1q5KudoJg2o05QVsC8kVHig
	OfjN0+z2SqTsL5vXxOC0dgwxhyXlpUm7It7Qa6mmn3YCq9mbQZuRiP0mv1UXKbGhg/AQqm1C4sz
	JeONfZwSjJXcTbtc7YiGA64m4dlXvv90yodivM/GBpmPIAar59NpkR0fta/7mje6AxBjgsBxcA8
	K+Vg==
X-Received: by 2002:a17:902:f706:b0:2f0:4f8a:c166 with SMTP id d9443c01a7336-2f1ba181c8emr100612935ad.56.1796676133378;
        Mon, 07 Dec 2026 12:42:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:12 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v5 1/7] MIPS: ath79: apply the QCA956x timer workaround in setup
Date: Mon,  7 Dec 2026 12:42:01 -0800
Message-ID: <20261207204207.55818-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

qca956x_clocks_init() enables the MIPS timer interrupt in the misc
interrupt controller, which QCA956x needs before the clocks are set
up, or there are no jiffies. That has nothing to do with the clocks,
and it ties the clock code to ath79_reset_base.

Do it in plat_time_init() right before of_clk_init() instead, which
runs the clock setup. The order is the same. TP9343 boards use the
QCA956x PLL and took this path too, so check for both.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 10 ----------
 arch/mips/ath79/setup.c | 13 +++++++++++++
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index 1ae8b21ef04d..dfea050bfa6a 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -538,16 +538,6 @@ static void __init qca956x_clocks_init(void __iomem *pll_base)
 	u32 cpu_pll, ddr_pll;
 	u32 bootstrap;
 
-	/*
-	 * QCA956x timer init workaround has to be applied right before setting
-	 * up the clock. Else, there will be no jiffies
-	 */
-	u32 misc;
-
-	misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
-	misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
-	ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
-
 	bootstrap = ath79_reset_rr(QCA956X_RESET_REG_BOOTSTRAP);
 	if (bootstrap &	QCA956X_BOOTSTRAP_REF_CLK_40)
 		ref_rate = 40 * 1000 * 1000;
diff --git a/arch/mips/ath79/setup.c b/arch/mips/ath79/setup.c
index 4e18cdcf65a0..d9e1cc77ad04 100644
--- a/arch/mips/ath79/setup.c
+++ b/arch/mips/ath79/setup.c
@@ -241,6 +241,19 @@ void __init plat_time_init(void)
 	struct clk *clk;
 	unsigned long cpu_clk_rate;
 
+	/*
+	 * QCA956x needs the MIPS timer interrupt enabled in the misc
+	 * interrupt controller before the clocks are set up, or there are
+	 * no jiffies.
+	 */
+	if (soc_is_qca956x() || soc_is_tp9343()) {
+		u32 misc;
+
+		misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
+		misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
+		ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
+	}
+
 	of_clk_init(NULL);
 
 	np = of_get_cpu_node(0, NULL);
-- 
2.56.1

