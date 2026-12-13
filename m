Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156276;
	b=kPcMdPy+f8T6c1Yjb1yFT6XE1igVHBsj7JOrUqQH9AE15vOWuwaQf7duF8zsTUBTmE90
	 DBV5bZHYD8wEWkq3hI2D+MMtgg4vMA12P1fMtBrS4OhMhFCilLGm8hx+TphW5SR3lG6+y
	 yULFCZtyeUgDKxB6t+Up4PD6Uh0Ptax7kKGnFBDPed1LEUIB49Ak6Zpn7MJZbdJU7Y4XT
	 Pl/5iv8mF2zHXEL8sPNeK8Hd0FUgWOpbdcqBW8rzchPfFnOBf8UjNCQBi+FWSM1Ri+9mS
	 RyKlbE2pSRVKmhlWrjzWyxsVs9xqz/RF8XIeSj76lKBUVFgYgMrGZp53zeLW0kn1lRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156276;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
	b=z5/Ev0A04RVyXB821st3mjNpwLl1IMSiApVSGUAe2Kt6o9mR4LlQjZG8JbE0ZndRgjBi
	 JLhpuxfiSWbwKp/k2emgoqEOoESWvWilmBGvBImlIdg19IZiaU/kWZwVmsm5phRkHIGkl
	 VudTbBm97AtMQ8dk5htakzfIggjrvspydt1UcB1Wuzz7HcsSGdV6ziVNaQT/KjpPP7O4P
	 KXcne31GCIYQ047d8/NytBVHeGeVFN/Zxjozs3BjYl7khL2bYxyn2dzXbsy+WHCWldKWp
	 lEjfD1Uso+ea7RGXnFgR28BMxlCj3kSn+YlS7G5K9AQx8KRXv2moZLA89Oki1tbtGAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3290606A697
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3290606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so8354735e9.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156274; x=1797761074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
        b=ces5EKxuy6/oSani0DGmPtRltOFJy9nuphdwjj5M/qAe05dQNsHcnCTetpzC6Xu78L
         YXNJ5Iu+4oedcOaLreRH+ayJV8S9uLhmiKs+licBuvyThkJlv4AIHbql6UskdUJN3FGt
         jFtQZB6q4WqItkJGJXYgV/j/sZOWacEDsAFsSo7g8NICW1tWOXlXpie/iUH8TlMW43hk
         duhQ5MtlKp1f61tmY7wb+UzHu2VpRfSWqKJ3gzNfK9152sUdRElE0AfbQGHBUa1OeELE
         DH1PqUmGqnzL9uvu1CiT1Begl1aDKeQjUeARL1tk+x1tec+3rYZX892lcKy0ogjUehLu
         4d7w==
X-Forwarded-Encrypted: i=1; AL+hErGOtobnXkf0ECdLTXUFD9jRTx/oCZ90gF1zq2qPMIMy1BOdQFpr0K8dyr64K6rYxqk+IAC//dOIWoTk@vger.kernel.org
X-Gm-Message-State: APuU4Z/PgOXldiZZE0MwI7rb5bxWpuVAztCzYxoxmNtN9rvLFxfMmzVB
	C7MUIpQRpds5iB/wsD7GnI+nVkG3TUNsJfxTMgT30cHeMEtoRRy/ryuS
X-Gm-Gg: AZFdTZeDWI1xwgfCMZoDSly1S9pUNFqvfuKJkG/dNmv1uElVNh9lYoKKvNSG4356MNp
	F10TH2/O06jcHmYXZZh2ihzkG3gNJe34q4+Jkb1tcfR1ARVXZlU5Fp7VsfPj+wRAKFpQDlv+79C
	kqsfcGDQ18L/26QZ6/ocqh/5gKWrNwjjOJFAJrCJO5WNHTv4tz2QcAwsKcet5EqU/hx/vIka6Ep
	wGf/cE9db9W0xNINHtRLvPUWP8UOhmCrfnQ0zrYiag61Ovu/DmBs+dyrD+UBr1o5v6NEoSMD/fM
	4Xo3tH9RdGqbFibkyeCpWyYt1xoXX8tFlRXb37O0+i9f9dClqblKCgF1bydIYV+rjCpKWjkWZD2
	6CcrDUeM5JfNO07j134OlD1yT3GMyhRuotI11bze0fLmhuHaD3Y9WnvV5W4E8LSv8Vc1HuYGJh6
	WVwFRWiD54QvXvOAdCIm5g8M2TdWhQxosDJDNZLaphP6V+QDtz0OicDyMWSr8AfQlZsznaqhhlH
	AF26u/L1ZHMtl879HL+lBA2egJivS9MInWDcAPk+EVTTMTJRial/aTc4s3CjCGoNyMFDe7vVJxI
	EpLHc4icO/vvGYILS4Lhu/V7lwrwLSY+G13KWhy3HUdxxDqIYOZ4iOvh99XbxSO0RwBOs8ti9ZT
	o5s9FaLSCTbHOxuzwffQVaO9Y
X-Received: by 2002:a05:600c:4504:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc34d6d8famr66628665e9.28.1797156274110;
        Sun, 13 Dec 2026 02:04:34 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:33 -0800 (PST)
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
Subject: [RFC PATCH 08/22] clk: meson: pll: allow a delay between enable and reset release
Date: Sun, 13 Dec 2026 10:04:07 +0000
Message-ID: <20261213100421.907799-9-tanure@linux.com>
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

Some PLLs only lock when their reset stays held for a short time after
the enable bit is set. The common PLL code sets the enable bit and
releases the reset at once, so such a PLL does not lock and enabling it
fails.

Let a PLL ask for a delay between the two steps. PLLs that do not ask
for one work as before.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 29b5222983df..05b056f27a8f 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -391,6 +391,9 @@ static int meson_clk_pll_enable(struct clk_hw *hw)
 	/* Enable the pll */
 	meson_parm_write(clk->map, &pll->en, 1);
 
+	if (pll->rst_delay_us)
+		udelay(pll->rst_delay_us);
+
 	/* Take the pll out reset */
 	meson_clk_pll_reset(clk, pll, false);
 
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 8384b75ae38d..1c2954345b0e 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -45,6 +45,7 @@ struct meson_clk_pll_data {
 	const struct pll_params_table *table;
 	const struct pll_mult_range *range;
 	unsigned int frac_max;
+	unsigned int rst_delay_us;
 	u8 flags;
 };
 
-- 
2.56.1

