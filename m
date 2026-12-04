Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397146;
	b=iygHInqlKEJivt8iCD+fYzHruT2ytiEl6rW2rwYTD2l7zHZEHliO3kkNgQ9QgR2AC66Z
	 B18N8pqdzOKDgAbrtC7WkQ4Kf6b/XTft3lPZtbgqL8m4ibovsj/77oBgmQ6Q46zK3DFTz
	 FN7ZTb2c56R0/FbKTRjI89Clj6CCx7KWU4nqm9bp11sAH1m/vwU4Q8rms04gra7ZKYGbm
	 N87yJmhr/iBBMM2bf8ZbIXX4ILEDRFv/9wQGctN6sVn6v8NLwXlxUItzIAgKsRDuAf5CE
	 WQoNiS6WUutd2HYTBXLmrUdyRR1Knfe5FqABT/NqgY3Tw7jiUERggvoJ3FlY1LVJhJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397146;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=Tp8EWDBlw09/za6VVbHUXILROD5Fv65N0+O1lixBQxY=;
	b=C8/QU10tNgc2fQehvfTwxDQiYI7k+WNPVyVeztB/I+Sn2/fvbqfADnQI2WVUH3d1YEHO
	 OvVWO7XuIsKd69qo+5h/6Vvxv6mmiyyc7Rt2qyTquapEyfPiuv0FbtmVEBMeUxkbK0Oqj
	 4uEWUIWUKA74pklf7Ir3V8wr0/3O6+6utywckBV2Hy+js1bwcyAwR0eO27JmgMTg78mtb
	 LJn5OjN6Rht1uXtX5GcPf03MO8y9WWpAQYOnIcWei5vAc9GLCM6pfTIqWjetUv8QOVWtt
	 8MsZH4uocaLvgKQAid6wRzYmKf7T8pAKNW6tVnHy72O2QhESJfaMcaUTgLFqRxlWjew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=kczsNgmJ;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5611A606A332
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5611A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=kczsNgmJ
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 2026120415122197cd5792cb000207f4
        for <devicetree@vger.kernel.org>;
        Fri, 04 Dec 2026 16:12:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Tp8EWDBlw09/za6VVbHUXILROD5Fv65N0+O1lixBQxY=;
 b=kczsNgmJes7+8XaqAAjgE+DJ3U6FQ6C6Pt9/sNba38PLobxuUogRgYxXt/ODcP/4XpvQ3J
 xHHNiB2gWGFOXwMhkEL77Mdvb2k1+8mw2zH98zM4Azuoy5XGJzLP4ecQ44D4OIL1f9Greis/
 ymHV+x1qLvl4LAHmo3NMB3qfBIEfJi9Y+eud/JXYBFafw8q1fG6mQWGsJ+qcnlhJ+PKZaa9e
 JES/8o72LChF1ozdMvM9VoG1T1Ahu6jDS4KwOaw9a4a1urw3K25+LnhYhzQa58Lu6eh6T4bb
 Rd7AUDDrtaj5ffBua4hcKISMFQ3V07/JVyFG6cvu7yj8B8zp9kmgbXHA==;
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
	Andrej Valek <andrej.v@skyrain.eu>,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v2 2/3] dt-bindings: display: simple: Add Techshine TS-P0700031A panel
Date: Fri,  4 Dec 2026 16:12:00 +0100
Message-ID: <20261204151201.515408-3-alessandro.zini@siemens.com>
In-Reply-To: <20261204151201.515408-1-alessandro.zini@siemens.com>
References: <20261204151201.515408-1-alessandro.zini@siemens.com>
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

Document the compatible string for the Guangxi Techshine Electronics
Co., Ltd. TS-P0700031A 1024x600 single-channel 24-bit LVDS (SPWG) TFT
LCD panel, which is driven by the panel-simple driver.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecde..385ee9acf5e1b 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -318,6 +318,8 @@ properties:
       - startek,kd070wvfpa
         # Team Source Display Technology TST043015CMHX 4.3" WQVGA TFT LCD panel
       - team-source-display,tst043015cmhx
+        # Guangxi Techshine Electronics Co., Ltd. TS-P0700031A 1024x600 LVDS TFT LCD panel
+      - techshine,ts-p0700031a
         # Tianma Micro-electronics P0700WXF1MBAA 7.0" WXGA (1280x800) LVDS TFT LCD panel
       - tianma,p0700wxf1mbaa
         # Tianma Micro-electronics TM050RDH03 5.0" WVGA TFT LCD panel
-- 
2.56.1

