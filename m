Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677473;
	b=5aH2zOL8seNMK5fvvwAreiTV8faXKQ3BU5iVS3U7CpcSHqXR1qR73jLyoOODxqp75wbZ
	 T6O/1sUYDPRLh75XTRLXWidg8A077umJMSC9ISu70hWNn0XBWTBxdDKY1S8mwsNZ5keRl
	 iTi6YoZ7lV03v/uTHwtDqozrSNN8e8u2VIdRVUfCodh45eg8SFQNRmCqAwutxHrbutxYl
	 ygGMl+5fTAUn3bjA2wp0FwS7KuZerEI5o6EBcf6cW+9FOFxJREf7PX/tAloJA1DnOdyL2
	 j3x23kHZKv0TbSabRWz+mRtrcocGOLa68CtG0tARP2KAezmm9Oi8IO4nJNk87WRRj5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IGbgbZXH7uLLK9LonwdqrL6SjElt0BDTlzuaCWZiqTc=;
	b=wIAhTjkGxFszM3SxsU6bf8b6u4EgDFyQy9zmT/CWgFpmrDzRggjGipfwThg9ydBOS1J9
	 KdnYVfmb6cXlV1C9Xu5giSA8fZIZyIX+vWvU+hYLlFaAepxRtevIzvOU+/nPnQ0bgZGRk
	 XORx9j0uw/Lj333/baYVrhCEoInO7YcFi0eSDqUva/nCjGEEquW3CiGYIAuroJTDQyQI3
	 FA00GlSSebCZtCc2jzMcsCVI6aSyMiBIiwRdV9w+f5z2ViWjbMqMMIdzpr3mniKvfYFJK
	 Neh82dmScEEWEJ10MR1nK43q2lb4oTJdVp+l2g4334eHxOkJfMP+KNMmvF8FGcaPPwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VB5LC2iy;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372A5606A32F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 21:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VB5LC2iy
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1731698a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 13:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677472; x=1797282272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IGbgbZXH7uLLK9LonwdqrL6SjElt0BDTlzuaCWZiqTc=;
        b=VB5LC2iycCJm6HHjgfB4MowkzofWneJCeRvrIzhSIT5TYuAxviiQQGbTy2sgwlyTHU
         sfwqzhstnFZmeTbo5tDqVz02OAeC3+77ETneGsBSTkrxvvE2OqQP8OCdJGbgyIkXQZ/D
         GfnPgK+CbMl1PAAct9LWhget3QfTM1Orp/FDQsDRcDMSlaRU4NTJ3GbOwSXtzh6+KPP6
         e9enZtc0fIZQmnkQnVXD1n6mlxGwK3ufV6f0y7M93FVTaQZ+dQQq9nkSEhy11uRwcAsN
         GACuyS0tS4xQEbBWOgM+A8DCGbI225BfNM5iOstoUwOdDUrbqb4W1FjljU1NHUIYoCiW
         7uiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677472; x=1797282272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IGbgbZXH7uLLK9LonwdqrL6SjElt0BDTlzuaCWZiqTc=;
        b=bnREN3/ByxRUzKEhdyAzqudcWC58chiv6aHgrvBFub7tS5WTDSonN4d5GKGcYAWxG5
         CX3ZA9v2yWAJFgjcqjRJN1XjTcZhFBUYzFbYaD/TzvMlvcYkfSidXRTFIlyrWGv3N5v8
         to9mLgTja2b15qIwXLraIECX2BlyOxWKwvl7LRvmesgSeTKN2SQUmaNhDgKreq0eu3AM
         nc3c01wzm1n8bsoCVD6e5Saer/3nG6I43FXXd//wpzRX/ITOb2+Vhz+gEASDG/VIBBfE
         8je+gLk1gWnzEG5xEDd9F4+Js+9py5BKXqikHdgqXJI5LbrrKxpsrFU/iF4mImMEzGC5
         n4iA==
X-Forwarded-Encrypted: i=1; AL+hErFyW7fQi9oqbQimTxXIoOQi0/3x97xg+M5RURRfJJtiSgf3I8WKJkbZEEiER1UN2jcgVovxiQnzUWCe@vger.kernel.org
X-Gm-Message-State: AB4q+uGIxdE2M89V92BBJXLP/BUC1lBeoy5puPdh0U/5v+prXSDJMmjM
	4LetFcTApTARy7PZAgRYIZBbFvI/77/UsjqtbV+CrkOk5UL1TVwG4JU2
X-Gm-Gg: AZFdTZcIr+DO1JmRmeO6g5OLucg4Yady2EjNkHd0jqbNUuE8TaBG46+VTenA77NxG/f
	a6KaW85unbkyxHEpQ+xIcYM4u1UXuLdXt/h4Imzwb5qNFCpnNioaCdvOyWbZv0oTS5Ij0U8gRGn
	CzZCtQYa1YMaG1FpNNLQW9/ZtP26ibcTUe6dMpZQ8CUPFWXjbuhGrR2dTVBJZJfb7Et1ASXT0AD
	3soP38rCt08xzE4EDEq5gDOkVtaRKj4hZMLf7FIDWbAXmCYGh00yWhljk9ijTcp7uU+6ID2CCTU
	2kngEFA9J9Jd3usfyKuj1ZOxhRYemvbQJTTbL5S4op7hDKmA81AoNfdJRiqq4VqHcrj3v/Y+56D
	yxby4oFNB6IkJPnt/TH/IBakbI3mjxAcE69KZAySGx1rUd97ojazLzrLAmPQd3rrX9cKvSjWXRF
	f78RdOXdMIv/AJr/VABYD1W24fMpPeKnC5vDNdo1FEtw/WtS8Ll3wSm/t9Psot1E6Q2QBnFs8sL
	6ZQLpgpCVKmrd+kN9CyTWBiO2cDy3oWnSSJogDYlR47vAO3vb5kZ5kzY5vs4q3Jd7R2Aj8JuP5B
	s+xDTEc6xY0O2K3Zgfa9rpX8+nFpolQpJbBECMU04O1NAPw0D2KzdbErhk7r5r5JR7T0f7mx37C
	w0x8YwrPuC/ClY5Tn0nX9+B0XPpoTLKGH0MBQZJPAR+Z6qHi+iDPlorKnnqeI1tvVBHB1f9/L2t
	3Tzg==
X-Received: by 2002:a17:90b:4e8f:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b5e06a6307mr11408664a91.53.1796677472397;
        Mon, 07 Dec 2026 13:04:32 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm111111a91.1.2026.12.07.13.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:04:31 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rosen Penev <rosenp@gmail.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH v1 1/3] ARM: dts: BCM5301X: drop label = "cpu" from CPU ports
Date: Mon,  7 Dec 2026 13:04:10 -0800
Message-ID: <20261207210426.70691-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207210426.70691-1-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com>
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

The "cpu" label on DSA CPU ports has no meaning: the DSA core identifies
the CPU port by its "ethernet" phandle and ignores the label. Remove it
from all Northstar boards, along with port nodes that only existed to
set it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi | 3 ---
 .../boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts    | 3 ---
 arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts    | 4 ----
 arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts    | 4 ----
 arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts     | 4 ----
 .../boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts   | 3 ---
 .../boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts    | 3 ---
 arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts   | 4 ----
 arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts   | 4 ----
 .../boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts   | 3 ---
 .../boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts    | 3 ---
 arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts    | 4 ----
 arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts     | 4 ----
 .../boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts    | 4 ----
 arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi  | 9 ---------
 arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts    | 1 -
 arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts   | 4 ----
 arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts   | 1 -
 arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts | 7 -------
 arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts   | 5 -----
 arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts   | 4 ----
 arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts   | 5 -----
 arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts   | 4 ----
 arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts   | 4 ----
 .../arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts | 4 ----
 arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts      | 4 ----
 arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts      | 4 ----
 arch/arm/boot/dts/broadcom/bcm953012er.dts               | 1 -
 28 files changed, 107 deletions(-)

diff --git a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi
index 698685b889e7..6704340a9c84 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi
@@ -178,9 +178,6 @@ port@4 {
 			label = "wan";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
 		port@7 {
 			status = "disabled";
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts
index 25a5abb42b67..719631423600 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts
@@ -174,9 +174,6 @@ port@4 {
 			label = "wan";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
 		port@7 {
 			status = "disabled";
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts
index 4c3feb950d5e..eeda1a7a3ccb 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts
@@ -91,9 +91,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts
index 9f884f11f8fb..71164f47f354 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts
@@ -94,9 +94,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts b/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts
index 7bbcb9e735ff..b1196522c6a7 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts
@@ -142,9 +142,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts
index 6f466a584ee8..c39fd4e9cb4a 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts
@@ -142,9 +142,6 @@ port@4 {
 			label = "wan";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
 		port@7 {
 			status = "disabled";
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
index 1f4b7bb1b29c..ca7d14278340 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
@@ -132,9 +132,6 @@ port@4 {
 			label = "wan";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
 		port@7 {
 			status = "disabled";
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts b/arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts
index 7eda4acc11b3..efe7788c1abd 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts
@@ -87,9 +87,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts b/arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts
index 64f56a320099..717954be8032 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts
@@ -154,9 +154,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts b/arch/arm/boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts
index b06a5935bea9..a4aa7544bf02 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts
@@ -136,9 +136,6 @@ port@4 {
 			label = "lan4";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
 		port@7 {
 			status = "disabled";
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts b/arch/arm/boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts
index c72c76015aaa..8a26fb2fa6dc 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts
@@ -155,9 +155,6 @@ port@4 {
 			label = "wan";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
 		port@7 {
 			status = "disabled";
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts b/arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts
index df926ee77a1c..1fe3de996f40 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts
@@ -203,10 +203,6 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
 
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts b/arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts
index 3d48b2a6d160..58da050aa20b 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts
@@ -242,10 +242,6 @@ fixed-link {
 				full-duplex;
 			};
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
 
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts b/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
index 7a9b7895dc05..bedd0b2219d8 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
@@ -145,10 +145,6 @@ port@4 {
 			label = "lan4";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi
index 2d2e7e581291..0f563a3950d6 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi
@@ -152,17 +152,8 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			label = "cpu";
-		};
 
-		port@7 {
-			label = "cpu";
-		};
 
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
 
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts
index a4c8928646d1..284d1807c4d0 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts
@@ -77,7 +77,6 @@ port@3 {
 
 			port@6 {
 				reg = <6>;
-				label = "cpu";
 				ethernet = <&sw0_p5>;
 				phy-mode = "rgmii";
 				tx-internal-delay-ps = <2000>;
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts
index 7137bf2452a7..d1595dbfa58d 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts
@@ -169,9 +169,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts
index 9029257fe1f2..234fb73f2320 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts
@@ -207,7 +207,6 @@ port@7 {
 		};
 
 		port@8 {
-			label = "cpu";
 			phy-mode = "rgmii";
 		};
 	};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts b/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
index 1fc92eaf74ea..62b7c249f0bf 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
@@ -184,7 +184,6 @@ sw1_p8: port@8 {
 						reg = <8>;
 						ethernet = <&sw0_p0>;
 						phy-mode = "rgmii";
-						label = "cpu";
 
 						fixed-link {
 							speed = <1000>;
@@ -240,7 +239,6 @@ port@4 {
 		};
 
 		port@5 {
-			label = "cpu";
 			status = "disabled";
 
 			fixed-link {
@@ -250,7 +248,6 @@ fixed-link {
 		};
 
 		port@7 {
-			label = "cpu";
 			status = "disabled";
 
 			fixed-link {
@@ -258,10 +255,6 @@ fixed-link {
 				full-duplex;
 			};
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
 
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts
index 393a3994c3f3..7ceb53582eb2 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts
@@ -47,7 +47,6 @@ led-usb3 {
 				<&xhci_port1>;
 			linux,default-trigger = "usbport";
 		};
-
 	};
 
 	gpio-keys {
@@ -113,9 +112,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts
index ff05766d5171..6f9c190bc730 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts
@@ -106,9 +106,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts
index 947424406bf2..f6b30cfe93fe 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts
@@ -47,7 +47,6 @@ led-usb3 {
 				<&xhci_port1>;
 			linux,default-trigger = "usbport";
 		};
-
 	};
 
 	gpio-keys {
@@ -113,9 +112,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts
index 59b6b03d9683..0fc6a46b2bee 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts
@@ -81,9 +81,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts
index f7f6d045b5f3..7c9852efe597 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts
@@ -153,9 +153,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts
index c83c063270e6..b2d4f9198460 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts
@@ -144,9 +144,5 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts b/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts
index fba1074b7c9e..ddbaf5b7f362 100644
--- a/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts
+++ b/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts
@@ -133,10 +133,6 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
 
diff --git a/arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts b/arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts
index 8c1d94a5b546..aa156b3b749b 100644
--- a/arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts
+++ b/arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts
@@ -176,10 +176,6 @@ port@5 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			label = "cpu";
-		};
 	};
 };
 
diff --git a/arch/arm/boot/dts/broadcom/bcm953012er.dts b/arch/arm/boot/dts/broadcom/bcm953012er.dts
index 9819bc429c76..449d33e2eb82 100644
--- a/arch/arm/boot/dts/broadcom/bcm953012er.dts
+++ b/arch/arm/boot/dts/broadcom/bcm953012er.dts
@@ -85,7 +85,6 @@ port@1 {
 
 		port@5 {
 			reg = <5>;
-			label = "cpu";
 			ethernet = <&gmac0>;
 		};
 
-- 
2.56.1

