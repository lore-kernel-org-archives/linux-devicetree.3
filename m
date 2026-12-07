Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655751;
	b=gTXStGvXJ/RHwaLn8/9BB0Zb0TQ9gTQKz4/93rS/eBOWVDc1RTe4Ka0hoEtHeb7hQtwD
	 g0nrIKACL7Ow5+CesQ/YFGyEKNBYtEAyU11C7TSWUlib2Vprs4nkXdoNvg5R/JTrZT0w1
	 OjG1dFeK5C7Smtmvq9gTCTbH0+R8OKh9VznYHNm9Fbe+yFwiL0OrHh8ANv9wJbzsPm2Lv
	 ar+hVGTS4aAU6fhFrRFefI3kmqp6IjdejLZ0mSnEbKpVVDoQn0al029P1Ayzy8x2Xjj6k
	 cmAXAYvtDIVXxEYonx21usHkf0HzK5GWgdNfvgl9C0K+xukGoszmRztRJiHeXslk8Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655751;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=o5srbGrnvN5tOpqB9S0tSpBBjsJkLjtIvr1pIk0XYEo=;
	b=Tsn6rdimX9s581DqnMVmQ6xPeLPfpKy1XUmzaqtySrG5D5YGvYhe/QB5ZRk2Z7dM2/gQ
	 QKiC3UIKCBg0Ojz9E0ynZyZ0icD6u4AUI88KaI1OK9DnbufxlWcoJzW+cgVsOkXDfH4PB
	 D+QkQJ/qFLf9xHo2mbbedPwX4MrzRd8vbkiGNgdKsM6yfkA4peLh5Pdnc/QG2Ph1MD0qp
	 GOx89Fl2Zu3mn5y3eAAVHJdFFj71l9hx1gsYNz8WQmse3vfJh6KWYp+m7HLg5BaCm2nJu
	 pZtW/GbfFHNgDYeLqNX35/1TUrNA9Wr+J+Nj2Wz3L1pbANi3PblmlJ++XDg3Dovb3Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=edHpEyPH;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C300960A262E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C300960A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=edHpEyPH
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 202612071502217cea448ca500020759
        for <devicetree@vger.kernel.org>;
        Mon, 07 Dec 2026 16:02:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=o5srbGrnvN5tOpqB9S0tSpBBjsJkLjtIvr1pIk0XYEo=;
 b=edHpEyPHA4+uy/NwxjBydEcK611yfuFl22644SRyLFA+7xBpwnJZguUS58HaYl7Qs16zB5
 s1REuGAhE9aWjthsYHTBwXyRrYb8ZRF435jg8PXX2VJfwJlg1hBnxy9992kXMVKwG9adNF/6
 cZTyQ+Nly7w4t7ngESV4vOc7CHlA8/NbyrmqcOJaCN8ssWyAT7eF/ULWQ3yKEYWiPfb9rKQ9
 8u0VPXzaeMRuemH/66kElIejisG8faQY5gsT3sMtD8WLq3EctXzaLlsc6P2d6KAaQnRgwY7E
 9uh1r7sDDxgyUhZppKKBJ/isprL2CQK1gwqoMR1sDPn5IdJVzQemf0Yw==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	thierry.reding@gmail.com,
	sam@ravnborg.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	Wang Yang <yang.wang-wy@siemens.com>,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v3 2/3] dt-bindings: display: simple: Add Goworld TFM19048B panel
Date: Mon,  7 Dec 2026 16:02:05 +0100
Message-ID: <20261207150206.561354-3-alessandro.zini@siemens.com>
In-Reply-To: <20261207150206.561354-1-alessandro.zini@siemens.com>
References: <20261207150206.561354-1-alessandro.zini@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer

Document the compatible string for the Shantou Goworld Display
Technology Co., Ltd. TFM19048B 6.95" 1024x600 single-channel 24-bit
LVDS (SPWG) TFT LCD panel, which is driven by the panel-simple driver.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecde..cd9bb937f37fb 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -154,6 +154,8 @@ properties:
       - giantplus,gpg48273qs5
         # GiantPlus GPM940B0 3.0" QVGA TFT LCD panel
       - giantplus,gpm940b0
+        # Shantou Goworld Display Technology Co., Ltd. TFM19048B 6.95" 1024x600 LVDS TFT LCD panel
+      - goworld,tfm19048b
         # HannStar Display Corp. HSD070PWW1 7.0" WXGA TFT LCD panel
       - hannstar,hsd070pww1
         # HannStar Display Corp. HSD100PXN1 10.1" XGA LVDS panel
-- 
2.56.1

