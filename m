Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916924;
	b=qJhzYppSZ/9dxGiCOcFLBrs9VBZg97cxZ+jbriZSEwZWbVggVbJ5fYeDHAXDPJuq+5q8
	 atCNhbh+JigTxL246hCTH/Hx9W8MY6lhmtky+rlCo43jPDQU3DmqvC1tFW5Vr8zgykMY4
	 KO9bZFo+hkUyq+U9tQE6Bag49o6vn2Dd0MEhYkWe/f3ZBqA4k/rf1Uh/HRzqkHzX+FZd5
	 DutCmrJcnjAqs7GPRxBLr5s1j7AEs3cvilrFDEqjOgIG2Fu6nskgNqci7yYsNQD4NMjkA
	 jqWQ/TYlFulptFJ/gkUeQca7gkTVSBN2VEOKC5hw2adykM4Kr/0RCW6dE0BkDrh+jsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jomb7zFmZWlOAxYzNUZ73QbN/cN4GQslQqTx9eDucEY=;
	b=LU36LnW8yN6eXIy+UDn6K+D9AJ01SJ95Xjb8Q3qeJAtV2DHQ42VjzsHSdtECDQpaMigO
	 DdK7qLHWxdKw7NlJyZT2cMh04+b+6iZV95gNrrDQ5yLG0ZJBB4kg0bdnsmHbzZpP4LVLg
	 +HHRzZS5FTQPtRT6Jr9on+e4d5KqxT9RtWAzgBA6Eq4+H0J1XKPhvxh1cfLbWvFoUMxAo
	 HGytb8BOz4OyBD8vscf0A4H6ZlgPrkfq8d0dCUcBjcXV+tcvun1Xd8Rq5ANOLYCXtTA39
	 IJLCQYPDrc/IBBlV4LC1/xJTa6IdUFl5YJZ7Xh99/RarkJkykfQXjFX044l6u/919Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9Fia1LU;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC04606A333
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC04606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9Fia1LU
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so13295001eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916923; x=1796521723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jomb7zFmZWlOAxYzNUZ73QbN/cN4GQslQqTx9eDucEY=;
        b=E9Fia1LUXKi0lF8MuuRR6nuCsvc2UQ3bXrdQ26TlG3RkPa6win9rNghP2KnorrTASD
         2xcW3hspiQHlUbyex5ZOrk7v79j8cLG6Ibebckr6rQEuNAaN9YyyPx4NIBYvyejRr0Za
         fgCvZ9iX+owBUzaYmwG2ls9AD8bBhXPA0qbdBaVy+fGlgX8Q/FldHxqbpw1tW8vMFIC0
         Xg5qRl+r1Glxfus3luF90Oml7JeKQrruDkkCuN4KEhYA4Lub7mQjYfXsvmYTy8fuCuBL
         3vZm9MM0BebMNq/Xq2kDfy3xAGWveWayM68IpEVIpxs8dfEHMQqj6oWSf7WZvxW18UJC
         Qwiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916923; x=1796521723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jomb7zFmZWlOAxYzNUZ73QbN/cN4GQslQqTx9eDucEY=;
        b=bZ+6kcsEQ/ogc2Wpzpv+Zj0pJIGYISqey8KFOCpKpG4uQiecHgzBseCtEckQlPbva3
         1EH7SxVDC7yXKKFV4otc34cZh75BfP8fniHMBNnVlwjYioO4UmEd+fPTcJ5kDp+VEJa6
         F2XKi3u/1ijDqicFdWMPkU1WYoCfGBFZfRf2dlmREDTc5PhucQRzll7mLkxbdTuQxvIj
         mAkNEqOAI8TWWBDvPQT2VQDtS/sCXWCZKzj2Jy7VxAvwnGgvy0KTd8Syfan853V2jigQ
         UWvzclT7TXUQnOO8ut2pxjCGwzPg33rXO8ClMiZ6qL9YNQ11j227IIZcKWsgTMADOVMO
         kz7A==
X-Forwarded-Encrypted: i=1; AL+hErHElJ/YyzbngY7IoQpISv5vfWIypHq8G0vn/sl/896OZiFimnv/x/zUiVklAR5IYBUovXTjXhtfwyVl@vger.kernel.org
X-Gm-Message-State: APuU4Z/jmDlE2gUKVzR7+CJfBjVQSxc93P/8/uana7jOOVkMJej2mWGP
	+jGHBtKvPR2MujdSKffXzF52+P0Xfbl07Oomn5rvnsG/nOQghO5IzC+3
X-Gm-Gg: AZFdTZfmPNFSr6FgXTiE6C9QIYd9xVTTWPH+dVBIVhWp3bJ9EMsUpGfr+Nswz60EO5C
	PimJWT4bu9qH5ctxnTkHdgl7ojCB8T5yIgAeYIOfUhINqmmS0x85F+XW2gx+cSL49UlGgx8Y3Ua
	uasMPqCHiBl9ETIA7C9oSjyEfj+Jw56BwWKYJWM/W5zRUANCJaaAjWGpksWZYXrnZheofjhWv3o
	DRCGS+sXajhI+EEt1QI0tl/JebpI8r1f8kYjMjTY4FveiLMWhMcAcO4gwYub5AedCb5v6r10X2p
	zl+oWxHZOEwBResGFeIZNAG8jLS0R+trdiAeE94bdYmjloGVIvZrj0/p4L8cWRQQGrvNnS7KCaF
	DKCvCAiA8O8PLDqRoLPNUccuqToBDgvWMgeJuZ7ta9A0j6K0OPSXZcI8B0nAx2UmBN70/RHexOo
	GXHES5xwZ0Ijq1UsNQyVC008rDsKdrB0CNE2blpQchXfSP4sefsUNgMce33dGAF9kM1K8RnFTct
	EYOMA5lXGtK87Tm+90yA6CSqDE5UWd2YxwRLPTky4bm3F+DVZN1Oivzkgw7zNNWHj4vRyxgRqDk
	1fHBwvDCr/JIDSXa+nR4RoEalpoyOXiQcfu0VTg4uZGoo2AjdTuYsbGulHWd4zU=
X-Received: by 2002:a05:693c:61cc:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-38698bfddfemr27288083eec.26.1795916922979;
        Sat, 28 Nov 2026 17:48:42 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:42 -0800 (PST)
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
Subject: [PATCH linux-next 23/33] dt-bindings: clock: mt7988: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:35 +0900
Message-ID: <20261129014745.3375923-24-akkun11.open@gmail.com>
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
- CLK_ETHDMA_NR_CLK
- CLK_SGMII0_NR_CLK
- CLK_SGMII1_NR_CLK
- CLK_ETHWARP_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mediatek,mt7988-clk.h | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/include/dt-bindings/clock/mediatek,mt7988-clk.h b/include/dt-bindings/clock/mediatek,mt7988-clk.h
index 63376e40f14d..5016070a39ba 100644
--- a/include/dt-bindings/clock/mediatek,mt7988-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt7988-clk.h
@@ -252,26 +252,22 @@
 #define CLK_ETHDMA_GP3_EN			6
 #define CLK_ETHDMA_ESW_EN			7
 #define CLK_ETHDMA_CRYPT0_EN			8
-#define CLK_ETHDMA_NR_CLK			9
 
 /* SGMIISYS_0 */
 
 #define CLK_SGM0_TX_EN				0
 #define CLK_SGM0_RX_EN				1
-#define CLK_SGMII0_NR_CLK			2
 
 /* SGMIISYS_1 */
 
 #define CLK_SGM1_TX_EN				0
 #define CLK_SGM1_RX_EN				1
-#define CLK_SGMII1_NR_CLK			2
 
 /* ETHWARP */
 
 #define CLK_ETHWARP_WOCPU2_EN			0
 #define CLK_ETHWARP_WOCPU1_EN			1
 #define CLK_ETHWARP_WOCPU0_EN			2
-#define CLK_ETHWARP_NR_CLK			3
 
 /* XFIPLL */
 #define CLK_XFIPLL_PLL				0
-- 
2.56.0

