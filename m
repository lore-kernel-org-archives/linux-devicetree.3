Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156279;
	b=S2t/7NltMsgX2dDrW2+4t8ljXmHsJJ2cbCMqJG0NHNtcSKURSPEXQkM6VZs+K+UWu2DJ
	 mJ+I/GgLVuQqPGYq17yVr95x/El/tAfSNKDAz7fa71sx83D1D6EDiRXzqWfr8evLxYXSK
	 qGs5uA5FpeKQY/WiwiIdiKIkDCbGFBqII0YYAFWjJltpgCs9vG+giTB24fELYW+VChjat
	 KdBTUoAX4nDM9jg9U6IbUhGheS3EgrPvWc6GIMiYDRnv+UqeswUpZl69zE6Xh3X67UutL
	 QypoECkEttlrOlThM6MkjFHMXg5tKovUTXQBe2P80hfOb4lgOO0GD4pcXUTGnX6Id/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156279;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t+Qpk1dtAgAhwhFNonRwqVGT5IoADahoiY8sa2Ede9s=;
	b=aLCZ9IvzLqaj/czxTX/LemiYuegciHcpW3spqwCw6mofxk7xXUCzRMo0pib4+7kbdQMy
	 gfBfczOYSONkFxCL4dToH497T1Xa9BpuoAmqkhhJbUVO1zQdDtNWzry3CmdmGUv2Vr3Hu
	 OxsjTgf3ql9Oz+dasZsS4tkFfIRoDX/mSv1SXGr+Rn+vecCba1Nu7PQXLGWpH7BwhhiS6
	 WHrymGD9jDx/DX+1I40GiPRc4Hhx0IdAHZApeyxxhm6Mfl426ICCiw4OgMem5mM3AnOs5
	 RPXtNedHC6GLGLTjDf8REgMWyat3qPs/EsFnRmbtiwwe6fgqodbyNflUQxzPJlNQLjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C6260A6F45
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C6260A6F45
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso5764905e9.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156277; x=1797761077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t+Qpk1dtAgAhwhFNonRwqVGT5IoADahoiY8sa2Ede9s=;
        b=LspYkK1rPq1irZa8yRB9djeyrIZRUqPupevuTgHUUW3OHDpHHFWK5lLQrkA4/CXttv
         e4oSnZCxOs14tMd5HuL+vxXYOcxJr2yXkiuHnuleSRhUA5mBDVOC5jPlCXuNK2aetmb+
         4Vs0CrMzApv7HHUNAqwBGrV5YtBgaGoNpkRupivnaDA3t1CrCN2LfSyCmwdxDQn+9JRp
         2Y779f+B6xs+I/4eZQUyWl9cZDlqZ9pfoznPtCbkN2EXayMv2kY8cHvRxgQ51EWNd8EI
         F2d+M4d0YK8d08hTffGWbd2/2zBZLBHoqwGnz7BJTgXOU0TJR8N03jcFjT15H9b4gQrV
         DA2Q==
X-Forwarded-Encrypted: i=1; AL+hErHpaJRTVdStY5jGAQzz5wuWrvXEGQ5Q5m693H7UJeYH3QlF7wuYQJbEXJVKfTToeYDQLp+xfa7mQEVY@vger.kernel.org
X-Gm-Message-State: APuU4Z/yh7KReBB4dTOaRpp9ETSLhz/BY59beJ6lPwCyUJ8usl7FY4dk
	FAwUcCWXMJd1bBeFn3UNxmmlkGzD4S0S0USQOkpqu+q2ZPnUh2r08aTfC98Zvwz4
X-Gm-Gg: AZFdTZdvyB2JyLrQms/ek9Ka6XU34vKUWgShuIHct4IcXAME63BRYgxHvAdKRFI3AIT
	GIK+DOmB7k6aZV/13cglmRhMmSfsLh+79z5qwizwzhVQC8/sM6ijafX/iF7kg/ySZ/pDCvPRGB8
	WuRklRxCKFlat1p/m5y776BTVnwFwGH5qBGtJloOs6kC8TozLfXjJS+xBgen9heAsSGDIF/c7fw
	GSDNpFMYD0Ht8UYHZk2CmJOHVsuM8vbJsYXAuOSbwPLRN/M0OLl27013J9EZQObFOKPU+KqV6Ix
	uFgaKzW3nmF2N5ZTheInxOUHRbHzjQGS+8zpe4+Zh+8TaoFabrCKO6169ld3ORrWLRNgc/FJ+kL
	Qooc8EIiw+gj5glBOsO1YAKjTBbzxzy3OQVtky+UHu38TnQew5A4Aq1XnAfYbXEGogZVa6QnmuU
	JkmNlSDa+CyaV/s6t3qRSL886TRdSAH1uuk0FcmGh05FYP8VOzcopy1H21vUY97gTBC5b1Hw8eN
	Tyr5+QHUF4uBR5sUyJq16I5Vm72eL7uKK2RfVIIqq1k777MMkvXi0adIjFB9wR+yd9s3lvpS+tN
	Zi+PUi000RrJKsNKy9NKCB4JlloFG4AxCq2AHUfYywgzoOlrKFsZ1LVQ3OwYOQWUKSSje7sLGFW
	H35WIZJJXABuQKBXx2VHqaxRt
X-Received: by 2002:a05:600c:c0c8:b0:4bc:3aff:57b5 with SMTP id 5b1f17b1804b1-4bc3aff58d4mr23793915e9.6.1797156277357;
        Sun, 13 Dec 2026 02:04:37 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:36 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 11/22] clk: meson: vid-pll-div: add rate setting
Date: Sun, 13 Dec 2026 10:04:10 +0000
Message-ID: <20261213100421.907799-12-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The video PLL divider only has read-only clock operations. The clock
framework cannot change it, so a display that needs another divider for
a new pixel clock keeps the one the bootloader set, and gets a wrong
pixel clock.

Add operations that pick the closest divider from the table and program
it. The current read-only users do not change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/vid-pll-div.c | 66 +++++++++++++++++++++++++++++++++
 drivers/clk/meson/vid-pll-div.h |  2 +
 2 files changed, 68 insertions(+)

diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-div.c
index 2a3cdbe6d86a..be36d04d6cf2 100644
--- a/drivers/clk/meson/vid-pll-div.c
+++ b/drivers/clk/meson/vid-pll-div.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/math.h>
 #include <linux/module.h>
 
 #include "clk-regmap.h"
@@ -95,6 +96,71 @@ const struct clk_ops meson_vid_pll_div_ro_ops = {
 };
 EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ro_ops, "CLK_MESON");
 
+static const struct vid_pll_div *
+meson_vid_pll_div_best(unsigned long rate, unsigned long parent_rate)
+{
+	const struct vid_pll_div *best = NULL;
+	unsigned long best_diff = ULONG_MAX;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
+		const struct vid_pll_div *div = &vid_pll_div_table[i];
+		unsigned long r = DIV_ROUND_UP_ULL((u64)parent_rate * div->multiplier,
+						   div->divider);
+		unsigned long diff = abs_diff(r, rate);
+
+		if (diff < best_diff) {
+			best_diff = diff;
+			best = div;
+		}
+	}
+
+	return best;
+}
+
+static int meson_vid_pll_div_determine_rate(struct clk_hw *hw,
+					    struct clk_rate_request *req)
+{
+	const struct vid_pll_div *div;
+
+	div = meson_vid_pll_div_best(req->rate, req->best_parent_rate);
+	if (!div)
+		return -EINVAL;
+
+	req->rate = DIV_ROUND_UP_ULL((u64)req->best_parent_rate * div->multiplier,
+				     div->divider);
+
+	return 0;
+}
+
+static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long rate,
+				      unsigned long parent_rate)
+{
+	struct clk_regmap *clk = to_clk_regmap(hw);
+	struct meson_vid_pll_div_data *pll_div = meson_vid_pll_div_data(clk);
+	const struct vid_pll_div *div;
+
+	div = meson_vid_pll_div_best(rate, parent_rate);
+	if (!div)
+		return -EINVAL;
+
+	meson_parm_write(clk->map, &pll_div->preset, 0);
+	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
+	meson_parm_write(clk->map, &pll_div->preset, 1);
+	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
+	meson_parm_write(clk->map, &pll_div->preset, 0);
+
+	return 0;
+}
+
+const struct clk_ops meson_vid_pll_div_ops = {
+	.init		= clk_regmap_init,
+	.recalc_rate	= meson_vid_pll_div_recalc_rate,
+	.determine_rate	= meson_vid_pll_div_determine_rate,
+	.set_rate	= meson_vid_pll_div_set_rate,
+};
+EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ops, "CLK_MESON");
+
 MODULE_DESCRIPTION("Amlogic video pll divider driver");
 MODULE_AUTHOR("Neil Armstrong <narmstrong@baylibre.com>");
 MODULE_LICENSE("GPL");
diff --git a/drivers/clk/meson/vid-pll-div.h b/drivers/clk/meson/vid-pll-div.h
index c0128e33ccf9..d6f0313e5791 100644
--- a/drivers/clk/meson/vid-pll-div.h
+++ b/drivers/clk/meson/vid-pll-div.h
@@ -13,8 +13,10 @@
 struct meson_vid_pll_div_data {
 	struct parm val;
 	struct parm sel;
+	struct parm preset;
 };
 
 extern const struct clk_ops meson_vid_pll_div_ro_ops;
+extern const struct clk_ops meson_vid_pll_div_ops;
 
 #endif /* __MESON_VID_PLL_DIV_H */
-- 
2.56.1

