Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019818;
	b=cfMtSGQMSVA5Ay3HhDcICHGAbh84VDv8CM1s72dkl3mOKAxj+dq+iyFTwHftY91BqYA/
	 bX3k/k2WnCHQd6FIfFmre4PnrrWXAEEFX7jrK2LfMR2LP3pTytfVCYqCDLe1LC+Voe12q
	 o1HJdden2WZieDvUsCUsvWHiTIq1dgu5KLZbV+TeJSHORb0qKY0Hzo6LGdsiQu1OQ2WHX
	 dPDI2EjcNe+iSNb4mQdAkqpKSZzMVx2Cf5qJb13Z+pnRnn7qK5cKcONvO7XkNes6z4dGS
	 u4G4GZIQYx3J6OPG8G0g7Szd7xuS6wqXWznOxZrYSs/YG5FYWeP3ilRBsMegwWnZ2Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
	b=rzoa60mw6doON7o7/5COw1lAiuE4mV1MXNpt0BmwAx/yyzThusDjHOI57cHn62Rdf9jv
	 s7is1xiKnf0DOKb++uZjR1N0Q3k3m+Cd6RPav6CHIw1sZbQnt1viPYpVGB9db9Vi8zPIj
	 BlyAWE1mNpZjynC/TgdHJGszUCb8iFR91Qjk1kBy5NBkkjkCa1S1ddPj3KOj5bpJbeszH
	 BBy9cg/QS4EE5AbEK262fKHoylHL8TI7hUmJcCEmj4NspEFeN4SIBQSOvOLVba6KWGChV
	 S1A72mKFHcryGxFrxIskdH+wiw+tqnsEvHhbZ7MUetMXypczWPo1CyHOVEgPQ+RohPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrzusiB7;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6583E606A687
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6583E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrzusiB7
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so1171487b3a.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019818; x=1798624618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
        b=HrzusiB7z6cLfIEp6NOEnZAu34jYwKsJ8XUuxupbTzuGtDmCUQJcup1NtAF4a1XCUg
         hAbthu4zB7whgckV3yPLvzW8EkdyQbRupe2fqFVCjxAUJ+eOU9JiPIDKm6CvxPi3Yg3f
         ugWtHXCTnNO9DM+AFwJng74HQ1xiWa9G7q7bnT5bptCYrGIJ7AK95Wz0JHYSkZ7jPS55
         6roo2Tekk+OdEuMUfDwAVJz3MXdA6OmneDKiAKPMPdV03CTYZFa11p794nmXodHdMwXG
         InrOueHkmW6FpQuKXmUMZyD+B+zlorOiTmZHJxnQshp5Y0rIOIVld+ln+tOe4qvulaHV
         awbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019818; x=1798624618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
        b=Ge2iEx54micZdUriAg2v1ZHL4cZNkj2/+5fUwIphwlM/6gj6fzx2lv0km4kZ7hiQe0
         PHW5vOVINOiT9ySqWfEQbp4nK872E/h8mBuH+xwO1B6tHojcSZl+t3I0qM7WRx/e+d6j
         aIPrSew81wJNnBXE5q4pwOF+N8O666bilprj4ylt/q9ms5dC9S+n+ahD64jpo2yh8kkK
         XcFRbrC+QEZrbmGe0PowPKiZsEJJw9Ck985NP+giVQY/fSwzjo5W2XBk0g+GU6u3cRwp
         dayjwjVGU23mslPnpRgAdVdNT1ESxu0LeG6rxpQkVnaVjVn/3yThhFmh5xjY0gTv7wq/
         To/Q==
X-Forwarded-Encrypted: i=1; AL+hErFUx1y9aY8pZnXRpYSDTo95fExoAK2AObf0Ir6qTT+SxZbO2tPRHIZaoNyLrz93sRCSK9h5ewquRRzL@vger.kernel.org
X-Gm-Message-State: AB4q+uGt9nm+34FvtRxRTFTY1akRcqWzGXf7u1332HeHzsie7a2CNaG4
	1vDgxps6vpPqB547czYb/r6B7XpLpC8JT4HXco5dOYsaBGCvWOPgWciX
X-Gm-Gg: AZFdTZdT9Bdk9YRdr1LnN8u9QTT+dLqbtQkjKexU7NKO6YtSa55BgLvZO94xotLm70+
	VcK0lfDGQZ4BpXw5wXHk2B+jXEyF+3lDcT81djIfdUTmNXtG13Oms0DrvFZyfwFMRC2cng09YiR
	MYj2UnqZgcv7mpImOHEc6epSFpzfuELjZHsi0YQnjr1RfmWGMsSId2WFXs/iUuCXh3F0L5cwlls
	lipm+D2Msvqj9JKuJRHT0BVDBtSYBohgyYOQbQxx4WR+aksYJ9G+uNFM3LGboPfcpFM1EW2++RO
	+AtbdDM7KCWZWwkoOrPxpyWCJYDGUQKMOn+EqJQciR5K6dZLqUx2ASv2sI71M3ZNNW80eq6RZdl
	Tb2pmWm+N+iNtAJ1rlhNiEc2APX6yk/97ifspW/5We3fda+TyfY/WtQs2yGNEwfxijxFVk3uv9/
	rMD79jzHuWTfSXzuHPeXIc0xCOuhlKIwWAPNj49L0kDjp/p/eW6sNuANWzpwYwZFEZhgBCVo/nP
	gKF1QrO1OGiGeweGRStIuHmupE3cLLDXkMOj4h8wpnqHKB1jTCp6DNnDSd20pVuVOvtMq2yU4g9
	4Ze7shw2sOLzYn/Ob8ttszWLlQtAToAtHt/cuDXrbUCJs1VQZ/oFWL9kf9FUWtBG
X-Received: by 2002:a05:6a00:b48:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f274da3fbbmr4602082b3a.11.1798019817663;
        Wed, 23 Dec 2026 01:56:57 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:56:57 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
Date: Wed, 23 Dec 2026 18:55:28 +0900
Message-ID: <20261223095529.953352-2-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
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

Since MT7629's TOPRGU reset layout is not compatible with that of
MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
controller support") added dedicated reset support for MT7629.
As a result, `mediatek,mt7629-wdt` is no longer compatible with
`mediatek,mt6589-wdt`.

Move `mediatek,mt7629-wdt` to a standalone compatible and mark the
fallback as deprecated.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml      | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..7bd7838faeca 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -28,6 +28,7 @@ properties:
           - mediatek,mt6797-wdt
           - mediatek,mt6833-wdt
           - mediatek,mt6895-wdt
+          - mediatek,mt7629-wdt
           - mediatek,mt7986-wdt
           - mediatek,mt7988-wdt
           - mediatek,mt8163-wdt
@@ -44,7 +45,6 @@ properties:
               - mediatek,mt6582-wdt
               - mediatek,mt7622-wdt
               - mediatek,mt7623-wdt
-              - mediatek,mt7629-wdt
               - mediatek,mt8127-wdt
               - mediatek,mt8173-wdt
               - mediatek,mt8188-wdt
@@ -53,7 +53,9 @@ properties:
               - mediatek,mt8516-wdt
           - const: mediatek,mt6589-wdt
       - items:
-          - const: mediatek,mt6797-wdt
+          - enum:
+              - mediatek,mt6797-wdt
+              - mediatek,mt7629-wdt
           - const: mediatek,mt6589-wdt
         deprecated: true
 
-- 
2.56.1

