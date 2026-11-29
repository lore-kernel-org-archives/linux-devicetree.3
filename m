Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916929;
	b=czpxOo2gXYq9WmIev938k3Yj41auqe11eWgnV/ox4R9xkKkpjBsOTidmfZrJmLzM9T0Q
	 OolGJtsaSu+qiAhPcFQdscfLlf2nMU0GIhNg6d/ZEDZQrLw4QUQHxfQmLFus4UBE6/Wg7
	 BB4Qsj1vam5qnb86C8LWA26cqYlWIArKyybJjXeWQv6+HKawoaj9kJ+NXFifs41j9oeg1
	 PNMR2bTY+Lx92QFz2fAlkTkBwkz+vUxkN73g0zx3X8F6zY6PFLyu9hdsTLWU5r0q9nP23
	 XehtVylWHVrGrCozS1j5IV9XjijWzb0muXwPreiHlpeOQRUDCeIHoUIHqWC0pXM+r9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
	b=cP07vThpcqXuN6V35xT+8zRmysbKsZt4jQvmY6rBD0IXwVNfdPM/pfwC/B/RwLsCUHMZ
	 CZHrvG+Ll/aDtTHKqpIdpkFQ/gcIZarSxPkqW5JPhT3Tt1BhiMqO2Gb8NQkf1KUXxyC/T
	 cwWDOgypE/AFavBM3nHsw1EUlSHglSaAT8Wuau1M/VFRZvLzm+sN1Rn/o6ICgrASKPcpD
	 Fay5A4a4hfdHCY/RGReLgRdK3yPSmWf+i2f4xE6NWwZvXYjmnvFl8KBVDvW6wL3noAUk6
	 lfvqe4skL3A/8ijzw/QIAHCzJ4DkheQeOyKqy2Be88BLdUtWONFekqcAsCzolfOUO6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT6zikMX;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426CD606A333
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 426CD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT6zikMX
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so10914718eec.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916928; x=1796521728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
        b=RT6zikMXfVVljN/S+CqsK6JTzKWW9skeMXK8Xcubg7XYRJWFXqdqNNH4PQhkIzoIPX
         Vd17Wm3tspa4JrmkZaK3m7TaNHr7P4lidluBAjf4C6lpRTIBjuMTCSVpakyn+wvqpmHa
         wCdf3CcJyqV/rIXFdsCEtMK9RLi8H5/D1SsGyswecI1NvOmLrg/cPVb4JFhQJnx8vy9S
         gdSE+XiLslq9w+9BHzhLgRb7S255/YpG2Sg5ETkgJV8qdKKv6eMw5xzgdt67PwLUpP4R
         BrST+K0hq+kt1q+eXr/ksygc8e7LJ0m+/MBQMyJQRxf/9QgLFpMEIs0OSEYn/sJYnzHu
         YwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916928; x=1796521728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
        b=wwuLpuARaJa2RYcouhrSkwVwZNpGTSmThOarUCONtJKawwcQpEEV5+KksK8vIBZNfk
         kr1qmUGLQIzIOfNwyjGBpAKHNEzYuhpZbqHACWdramkVAFDDdq18HnKvauUNTwkDpTnA
         R+Yj7l0xewTB/jFFOgL6zjP+xEyHSkB+AXNPS9W1czdgpwWbb0bsqQstYvWRtp3f7f2H
         VTG8tQbSET+z0NPbpEcLKdd89I3fkZfwYx7YGgkAR3S1MYgJQY3Hz0YbH9qW/BAEmh4u
         uhlBNKTT0gNboxgi7RHdoq9xY4N1nxVmSEWR3O/cLPwD5CtqMf0w8v9t3p9bCzFJW8To
         GcAQ==
X-Forwarded-Encrypted: i=1; AL+hErF8Flb/PUj0VqqXFl4+/Nx/A1Cc548SpGRYkAvoKDFfXGeYGeoBBBiQGCbyvd4vkrGJwKxolKxwCqK5@vger.kernel.org
X-Gm-Message-State: APuU4Z+8HtGvBnXgDl2rHQWAOYM7h+7B2sqqyYevvja01X1pkQS7EyeF
	f9UShipl4yBlv+JpJfYN72FHqIykwz7aL3bLjk1EY/DGbsbbePlLQOG8
X-Gm-Gg: AZFdTZdoeQXigKlzJsey1Hqd96cd5rEbe0cYa5xex5oTuhDANwN/yu+1Gutnl9abkoq
	HNGjJgMK2YcEjnbIJu43TiS6S3HQFy4Gdw1O9R7dpULMShGOCob5orW82wpUCDZEbQgnZOqZOVL
	VZlj9bv6e4RLk9L4gCCGJcFxh62oA67FildZNHOTItA1zfL4xg5mmpBy7jdp9XUoj4UMq1g7PyM
	WqPPICTIa26NvZKv3RJn7GcCzLV2ooKF3vnwfqh7+Map0mfRIgUOtw8sB9s07XOv+0I0pnnzAs5
	Eibs4WES+NBETbxnTOLPaiHL/o41TDcvNKscIqhpvkB1+OElGZBDO3Xw2LHrNa615l59pYkfzxX
	CxHcB0JeCjqwnQrb9Hu/RLEtmb1TmqRL+G3UJQALl4re/Wi8AoiKxavbhG0Xm7Q5FrwQSroK4Ka
	5NtOzgiHfOMmY4xad7//Ln67cGo5jVc63tIavy1K/m+3F6+3ZI6C1QOD8XIrY9xuZhGzQi+Otkj
	QPLTgjBRoyvOF17ZBoKFCtMpgbvKrXpdxp4HZkrhmcbTBYTQWO/JDNx+TyQNJDdXX9dZzvkrH7w
	TL7Gxdvf+zPOC+EUT4K56bC2DlvWF9CwHl4iFduejg27QkkW3UfJ7qGgwfZeDeU=
X-Received: by 2002:a05:7301:1402:b0:386:119b:731c with SMTP id 5a478bee46e88-386119b9d83mr32141325eec.35.1795916928419;
        Sat, 28 Nov 2026 17:48:48 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:48 -0800 (PST)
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
Subject: [PATCH linux-next 25/33] dt-bindings: clock: mt8167: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:37 +0900
Message-ID: <20261129014745.3375923-26-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- MT8167_CLK_APMIXED_NR_CLK
- MT8167_CLK_TOP_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_VDEC_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8167-clk.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/include/dt-bindings/clock/mt8167-clk.h b/include/dt-bindings/clock/mt8167-clk.h
index a96158edd817..527186fc592b 100644
--- a/include/dt-bindings/clock/mt8167-clk.h
+++ b/include/dt-bindings/clock/mt8167-clk.h
@@ -17,7 +17,6 @@
 #define CLK_APMIXED_TVDPLL		(CLK_APMIXED_NR_CLK + 0)
 #define CLK_APMIXED_LVDSPLL		(CLK_APMIXED_NR_CLK + 1)
 #define CLK_APMIXED_HDMI_REF		(CLK_APMIXED_NR_CLK + 2)
-#define MT8167_CLK_APMIXED_NR_CLK	(CLK_APMIXED_NR_CLK + 3)
 
 /* TOPCKGEN */
 
@@ -64,7 +63,6 @@
 #define CLK_TOP_DPI1_MM_SEL		(CLK_TOP_NR_CLK + 40)
 #define CLK_TOP_AXI_MFG_IN_SEL		(CLK_TOP_NR_CLK + 41)
 #define CLK_TOP_SLOW_MFG_SEL		(CLK_TOP_NR_CLK + 42)
-#define MT8167_CLK_TOP_NR_CLK		(CLK_TOP_NR_CLK + 43)
 
 /* MFGCFG */
 
@@ -72,7 +70,6 @@
 #define CLK_MFG_BMEM			1
 #define CLK_MFG_BG3D			2
 #define CLK_MFG_B26M			3
-#define CLK_MFG_NR_CLK			4
 
 /* MMSYS */
 
@@ -110,7 +107,6 @@
 #define CLK_MM_HDMI_SPDIF		31
 #define CLK_MM_HDMI_ADSP_BCK		32
 #define CLK_MM_HDMI_PLL			33
-#define CLK_MM_NR_CLK			34
 
 /* IMGSYS */
 
@@ -120,12 +116,10 @@
 #define CLK_IMG_SEN_TG			3
 #define CLK_IMG_SEN_CAM			4
 #define CLK_IMG_VENC			5
-#define CLK_IMG_NR_CLK			6
 
 /* VDECSYS */
 
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB1_CKEN		1
-#define CLK_VDEC_NR_CLK			2
 
 #endif /* _DT_BINDINGS_CLK_MT8167_H */
-- 
2.56.0

