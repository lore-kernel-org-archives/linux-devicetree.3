Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161665;
	b=lTOjmowC66tLLaAxrX+vJ/zLVVQDWPGedA3Yc0LZKk6nFJIHFTvKKHLI8MW591ZTUw3d
	 50PpZdWUHagpkeSPPOdC2bjFTHmBiQjWvx3Yh7CauP/vWEoiMecXRduwyK3fWxyvi44B7
	 rTc8wrfO8t/YRBhInbEVZVQqUTb8X18HNLgeBqBOKzYVJLdhVm9tDq4A7ut9fooDRx9u2
	 pcWbApv++rNpyrPKLZ9ner81Gi8NMas1wPrF3eKpibatfqdxFJs60RBNYtbynO/caWgS9
	 v0tbf5wc85EOf+OOvMifPKB5nXEtdbEFcGOq+bgHkIIWHdlaVtysSAHfGPEkZSQNf2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
	b=toK253yd2gH7EsuO9E2amcSTaihL4+N7AgmB0owYyZrsaNHP7WyvhaU+hhgveVRvBc2f
	 PxWAeav6W9nVzRY/j9vsk2+QGyQbHbBS+1T2QuB86utrI+/kxYvcKby7jGbmeMHCNciA0
	 7q/ENxt6eU1lZqkuKlYxKce76A4tPtDIMPtEE/XDFT8bM9tGll4uKij3iFj6ZReCXR+ke
	 NZfw2MMMVGcN2cKGf662pCXL70LIyMCMQ5uFRHHg4iNEjgcRxlWEzjetwK0tZrJ6HYulH
	 jTysY0e8sgY3twDdztuGyoJ/04TtxN84+NKkIQOSz4j+gsrp7Qy+5i/HGFCM9tKvglQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfoXPugZ;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD491606A6A1
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD491606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfoXPugZ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5552e47aa3so311116266b.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161663; x=1797766463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=gfoXPugZ2cN0DRRhhlM0XlgEb4hcAcgYHBAbb145Fzm2H2hO0VW6axQlSIVpw+oxYr
         uzv2752kgnf+/rzNbO696/9mr2fAy9uYwgfraGT5qmTrMa4kmwcDGiDbSXptp/3UEvoD
         9LHpaI5yElB6h8BCkPiuWutmw/rfinhHLVrgNuyvROPZ6nyv/RO+2D2EPEk9XP1tCkZQ
         if+tvhK922vwvrTEIIdMBvXbuumDfdEcrYoe1MhzFdHV4IUyH1SJKDGfsCwnofLpqh/1
         SSBAeSK2fYsm0PTBtcXQ0JGFd7N3XIYY2pH0HCHfnuYFdWFkooF0Ecsf2wLIyqLjRt8p
         V2WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161663; x=1797766463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaYMRsG57IdEHlr3MChcm8+L8KJ/jr9MeBeDK45oGOc=;
        b=h06AIVKSli7QxGIOIRXIVmjxdCLcZuUX8sLpo5pnJvx9S1huJng6b0gxdZ4ir3bl2I
         zeKo7M+JlkYqekqN4/r0QHCOZyiN+zU3v7EorxH4OmvEGs1jtVRGgz/H3nBU7zF9Rsyj
         pXN9T1MNaDhn8hBySGy0S4YbDFE15kCq4oGdRqASdel7jLQ5m7eJ0Xfmwvn4gO5knAE3
         cXE21ZxYr6MHk+jYgIrBYdk119xfFirxImdyDg4tA7bPpIRcX+EWWkPa9GP4MaUY1E3j
         SIrRs0BqpmGQLcIiaxyNDXzCprN2D5nsgVBwqQGXg52PA8eXZQzL4pdgl/S+785a44Bo
         BnMQ==
X-Forwarded-Encrypted: i=1; AL+hErEwx7oj1+pqhpG5eIHvRYMILnwuZZBGL6nrTspXhrF8X3gX0q4dn3/XkIVu7WJSTg64D5zanWC2BXz6@vger.kernel.org
X-Gm-Message-State: APuU4Z+eCmxwnoyMH8N0r0rFRQFCeiMM/U6b1rRI7LnxAHSv9aEcfIJT
	m1RCda+9uCkx324JV1GbfoDszQLPwDNIjr2IyPP082qR2k5xz4mcssLE
X-Gm-Gg: AZFdTZeBsE8i9f+9W+w6u3oEXssRpI5vqcOQeyZHX3fkYvk/Ump6ZkA8EWCgOPhWdbL
	7zotBWIN5mhkc+wSCM1Ltpob1sbI4MGDJIQbu3HE1L3rhivRGggGKpbtK0rNGGFbBw6Jmf27fXd
	2GpWcKT+AHDrg+E500kFE9TkTGkSvclzcnne3f2WTnGwnCuzYEYFL4U/1I23sY9DEFiI2SU3GsH
	kBg9IAkBrhxfjdg60czq+bbNdf9lP3bQ8u2U6gCUAGQHW/A4KMHGkzYMxosRog7T1I3+0TiQY7F
	LiEzOwnxEgBD7Fsy/UXlC5zNj6yO0M+4VnUrvJNltQMspF49xRacg2GvM5wfnag21ZUBHTcQVGt
	Xm7Z7DL7WSqiDZX1Z6KSDuHWEnpVWDCcbPFLUBoOmC/KjswlTRSJZLQtu2hXt4z33jX+IQaLwyZ
	Tp3Xyxl/ZwO/xwrmCD+T6T8noiyA9OOFGVuayJOrdWfYcNrK+0C+uIZocBtpxRxZA6PXx1YlRNK
	Jp8AnV/r4U4tlyT0oCmzjngr3dspJDrrGzTIR+RSlCbvTlGy/5mYnB7xtpb7Ialw7RR40MBVjQV
	4vjKHuYqOEImoy0yi91Q664G87w3dDq5F2cugYCFkSciwIk=
X-Received: by 2002:a17:907:6611:b0:c55:8a32:26ec with SMTP id a640c23a62f3a-c55eddf01e2mr229392866b.49.1797161662804;
        Sun, 13 Dec 2026 03:34:22 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560180735asm55964766b.63.2026.12.13.03.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:22 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 02/25] dt-bindings: power: brcm,bcm-pmb: Add BCM47622
Date: Sun, 13 Dec 2026 12:33:37 +0100
Message-ID: <20261213113411.2139181-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

The BCM47622 has a PMB controller with a different access path.
Add its compatible and IDs for the two WLAN power domains.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/power/brcm,bcm-pmb.yaml       | 11 +++++++++++
 include/dt-bindings/soc/bcm-pmb.h                     |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
index f8e7ddbd2705..25bf6dc2631f 100644
--- a/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
+++ b/Documentation/devicetree/bindings/power/brcm,bcm-pmb.yaml
@@ -16,6 +16,7 @@ properties:
   compatible:
     enum:
       - brcm,bcm4908-pmb
+      - brcm,bcm47622-pmb
       - brcm,bcm63138-pmb
 
   reg:
@@ -34,6 +35,16 @@ required:
   - reg
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-pmb
+    then:
+      properties:
+        big-endian: false
+
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/soc/bcm-pmb.h b/include/dt-bindings/soc/bcm-pmb.h
index 385884468007..dc21b84f89bf 100644
--- a/include/dt-bindings/soc/bcm-pmb.h
+++ b/include/dt-bindings/soc/bcm-pmb.h
@@ -8,5 +8,7 @@
 #define BCM_PMB_PCIE2				0x03
 #define BCM_PMB_HOST_USB			0x04
 #define BCM_PMB_SATA				0x05
+#define BCM_PMB_WLAN0				0x06
+#define BCM_PMB_WLAN1				0x07
 
 #endif
-- 
2.56.1

