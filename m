Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156268;
	b=y41Z2kRIftcWPeQCreyEYBmJwFiJDFkzuFuXIZog9IZCDMyicDQeK7Ac+xHIotJ3PO9h
	 vMUe+4D75QagFniPKnbahKXxduJzB0T2RPM9Jg7pVlcY/7e7Yxe9xkiCKY2vhNJaYu1rr
	 Bg7GSyLJblNeqqyxLyN0NX3v9lUxl2LEKC9oN/e9BYil8nZV1WlPwyxDQ6KMWDAWBDTPy
	 1SHpUvr2hanqmXVumNUQGtFsIFQvLQ4RrwuRdljoz280NDxKJXiEE7egBf7zcOdai8wr8
	 KXVIkPUsk2HbtaL5Ja2ArwOPsF1D37Pye4XhykPhqJGSXamQYFM78pzpa5ZUAaUV9nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156268;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
	b=bBVajyWeo9GCRvEPbzRHBao0wPQeZtA4msmXsr40HEi4D/0H3iruV6Ux81i0/CD95EkO
	 Alp+whrOJM1j1Gy+gWbX5PPN69c8uUp/nC8AFm7Wg1IBIfBu3rYtm8D0IIVrvg+K0e837
	 /LpoPfsNnYffZs5VghcIkvfu4Y+4EKwpgFewFI4+cwNOdbCCPAp42NHtBi+mxeTXRHcPL
	 wvcoStaTp8F+4sjCrxH37aGGG8q9gmaY5PKGBVREN7szUKbp0kAiftz1JAXF0HpzNzHF7
	 mSWgApVpjh9SZFP+67tygY9XOY0Eq4QP0wfg+YQUNI5Pb6YUiSSC5tRy3hfNHzuCdbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365D2606A33B
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365D2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so12253935e9.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156267; x=1797761067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
        b=bce/Jkk9qtfCVe8ly/XJa6QqCph/7JSVudAIpQDJtnOtR+KCN78huUXvnYlgWljZgK
         EbPpyl2M7pGZGTrPUJ3iZqiyJDqTffKDVnrVYkKwiXDOFvjLCYSFkSjctufW4Rv4VwiI
         SNVGhZysa4YgumUqyNYsWIK/xuv/kbPrr4nyPI7SvCeY4TLJPqUxXwzrjsrz5uuhVDQw
         lLQwHsmPa4Z0Xn028LwV+uRTrGW0AXpySGn44fCsUuqCJmTjzm5z8JUNTMGFdFIeYJ8u
         RykbHdbiMDaN5+TKGru2QqAeNOWzlTh5jOd6K5C65my8tR46xf1dcx+orNAA9mCBFnwM
         7nyw==
X-Forwarded-Encrypted: i=1; AL+hErHVeJLicCI942zmsP5CDh3+t86VmCcbHzATov92+BALh3hiCuN3HSebedHAa+OtxdLd5paw+7LZKUxC@vger.kernel.org
X-Gm-Message-State: APuU4Z98Vs5FAq/iNsUIQSnl2GYIDupvIIavx/6W2DDZEGd1idlUWrsZ
	+Jle++ugQMhF5p6galn5W7XROw721PDrR7NKSI/aQsIVnTll+E6S/D4E
X-Gm-Gg: AZFdTZcGhwai+0eahFiV1tF/rRtu2ZZhhls5mn/c2E5LLT8cXaYmodzLK+WZ/BppUse
	rgaPhaOF5grOZQrLhcBUioZGqDr0J08eHfUQOjnEUzmhMi3q8bKaDIn+JzUTUn4dtNjje1/X5Ok
	+XH7FBVRczJlaN3vn6ApMxyfiAI8B39MqzTvCH0LMOHG3lMNBVxYyJO+Bgbq09qBN2T7klOZbc1
	lyneHRPCWfmnUlXBM+NP36l/lPnanrIAect8OyfSIUfda5FPT0zyxapbX0StkqenpNa8D436onP
	elg+kuVUHaDtHgsLdII+To4nSaE4yptjDY36vjr/CitlF9TuvvEsBWNjFLMFgq0//vyN9glSAiY
	7gfoHgrVOiVqrIP+ko2WxI6rqb2czLzR2yppqIwQFHYrYyxepzj3BxSKQlYTaewoFcNIxIZlYJT
	OCaf/KnKoFpi98AhLDxmZWC8xqxespv3cCp/NmfzL9wYo4d33GXWJxg28GXfKUVY1hlaH1fuhw2
	iqBrXrZmECN2jPBveK9sTjRBxPAdCOQhbRSGVE0KDQBzP+rErBF9N8kFPIDFGAJzS76N/7TcnG3
	d3vGShkEcWkgxyFI2Os0oj/la+JZJkQZAs1CHg63vQO/+/xIWP7cOp+g46AqScnnx84ey4bJVAi
	bPqmR0WhReWFC9QGAhQAl0zU6
X-Received: by 2002:a05:600c:b90:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc368a49a1mr52692125e9.15.1797156266632;
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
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
Subject: [RFC PATCH 01/22] firmware: meson_sm: add the HDMI TX encoder routing command
Date: Sun, 13 Dec 2026 10:04:00 +0000
Message-ID: <20261213100421.907799-2-tanure@linux.com>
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

On the T7, the selection of the video encoder that feeds the HDMI
transmitter is made by a secure monitor call; the Amlogic vendor
kernel does it this way. The firmware names the call for HDCP. Add it
to the GXBB command table, which the T7 also uses, so display drivers
reach it through meson_sm_call() rather than with a raw SMC call.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/firmware/meson/meson_sm.c       | 1 +
 include/linux/firmware/meson/meson_sm.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/firmware/meson/meson_sm.c b/drivers/firmware/meson/meson_sm.c
index 36ef089f7146..c47918ae1495 100644
--- a/drivers/firmware/meson/meson_sm.c
+++ b/drivers/firmware/meson/meson_sm.c
@@ -49,6 +49,7 @@ static const struct meson_sm_chip gxbb_chip = {
 		CMD(SM_A1_PWRC_SET,		0x82000093),
 		CMD(SM_A1_PWRC_GET,		0x82000095),
 		CMD(SM_LOAD_VIDEO_FW,		0xb200000f),
+		CMD(SM_HDCPTX_IOOPR,		0x820000ab),
 		{ /* sentinel */ },
 	},
 };
diff --git a/include/linux/firmware/meson/meson_sm.h b/include/linux/firmware/meson/meson_sm.h
index 3b90b49d0552..cf48453a1bb0 100644
--- a/include/linux/firmware/meson/meson_sm.h
+++ b/include/linux/firmware/meson/meson_sm.h
@@ -16,6 +16,7 @@ enum {
 	SM_A1_PWRC_SET,
 	SM_A1_PWRC_GET,
 	SM_LOAD_VIDEO_FW,
+	SM_HDCPTX_IOOPR,
 };
 
 struct meson_sm_firmware;
-- 
2.56.1

