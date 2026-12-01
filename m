Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114393;
	b=o/jcWBRWSa5PSIzb0XRpdnH8E//nWaoKbEcUlhHTs6KZRPNY4rSUUH+kMe8vmRsAe//y
	 tQe4bOkRoQofronUJThYiBnSecT7RhbgsHC88YidauXvrtvRWdZYEGRgotJlWlz3scNQu
	 cpqHcLm5RPax1VWh+FkwpcVC4RTnFUhjgc0izRm3HKXksO+2tUSejGGBlPc94/bmTvbhi
	 2JHuwdsqRn4PLpqcO0GqGyXz5CKU/prsvE+G0PwekeJgy1wGAhgBcLZ3bpBX6VQFO8Iij
	 QnuR3fpiQxPx4BVTTPhidnImCgUSVlEWdYkC9B7PStfKTOpe1nRmovDms4MKx8V/f/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SAiOeEVLDNcNs/51cj3GKrZ95hp5P01A9nBgcHAPcaI=;
	b=FvM2UuvY9NEgaPV6Mqn7FtezT9Obe4RO9OqMkZzFkOi0Qvq+TdEtRt/jACRSVVMeZnOW
	 FD6B7fcdqwv+vz5bvfRKqSTXTgDrFQldk7Oe4mXUvA4uIsBy4fupfm1z8ygt1FsQyekVP
	 tWmww9tTLD/eHMOWF4wFrFSox4wEEjJXcxGWxgAwNSWKnELpRaUIKXMiRBbTYVTWycPo9
	 8fo1EAw42rOKatFNcs5m2Cqri3bMqcAHr6cUJn5fFrebBDx1PJABS/YMXvLYxQUT/PCKj
	 +0QSepoSWiYsMADdKCGlE8Ck4m6P/8qpWOxUR0j90u0pJLuUrqY78pfSroEpOBpCHNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SW5g2YcZ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1CE606A683
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1CE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SW5g2YcZ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so53565645e9.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114391; x=1796719191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SAiOeEVLDNcNs/51cj3GKrZ95hp5P01A9nBgcHAPcaI=;
        b=SW5g2YcZ1c+s8MG5Sb2qVgXC/iPTUprN99J7ylfY2Pfsky6enkXr95emOBJ5KzVPMh
         q860WyS7mWDyxZ2UkecQ48IvgIqXSUYN3yqAKHvJYMYRP1RGJ6W43RytLWl3J9pJEyqz
         +REZTjq/3XsVPTXM0A8wJE6tgNWKFugjEaHBAvZeV9WOzoB9liBcM24pPUerxf8tEmpP
         1etmL/ZnRD9so4YRo+dBqGaLSfPBo3blzTxHFbC9KVeLDbf8pw/BAZ3kQcM3tJzau279
         yLkIBkl7YsmYHb887mO5WmJvcXBJLNBO0w/mLlqba8etFnNUSPoQ8IoB5dl3u2aOECkW
         jSIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114391; x=1796719191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SAiOeEVLDNcNs/51cj3GKrZ95hp5P01A9nBgcHAPcaI=;
        b=DyYoLYEGDzS6BntwW1VtL0MhnLeHCqm0whsNqSqIAQR4uhMUrEnrnlTvJKNgqNtU7X
         7uSpigi7/9DWHYoH0ur3GFbcEStbzYjBelWYKsl5z5U5G69IEf17sOu1PsLC8pXJujy/
         DYrQ+DB9KD48+ujrebW070zj4ckzqOOWv+WeBUbiyC67Lvl0diOncWsU3xb0rzIb6FRg
         jis7wERyVU8OnhPPYeX8a/UQCWKatj8xYJOlBTfRUcmA94zQv4tTzTfIvf4d157CMC0S
         hBlYMQQB83rvVH7e4IXb/pyLtva4RoEOvVnLsIAO+JOEZs1qYXxVvSVbz3bW87vyjgmP
         5s7g==
X-Forwarded-Encrypted: i=1; AL+hErEXXkVSE/54sfxrvWJ3nkFXdqWASOWPosI9U4fOWdPLYdehN24sl5qmzG9Nmht41HaFakgA7uGK5a0N@vger.kernel.org
X-Gm-Message-State: APuU4Z+WOZ9n93zxyY2Ar1eyLTP9l75Dv7aQwOwvLXehx2Xcwxcnrj4c
	u+Os0moTLYYeIIcUdGbFk+fvc5hgiTOVRRBeln4caNR0rhcTbIir3LVZp7TFwE1UZZI=
X-Gm-Gg: AZFdTZfp2TQ7tJmOAgdviHfVC+jCEMPB1QMZKvYUAwlSEMJneLjgLT2r3oUZp57fzmM
	IPT1AR4T6jBxicKuvbePd2x/KgAKMk82z2+tSSX8nxlrU7xRlC3tt8b2ZE8VuLMb9DXs0OcD8Se
	i3mNeUY0SBRwTb5QBzCIsoGjG25+3jBdtTJ95y1MZGY525Sprp7QOAFRinN5GWLWGBrVdGjmE9a
	lG6CbqzUWYqfVcb9rWLmJzhnpyBpSlSBy5MItqnQwFFLLSCNi5q4SwzP5nKf0AqCN1ruZB8YABC
	p0MihzVuob/Xor1bLe0pUjlXcbYX3UyIkWZUOKuohl32fQIYMljaVfyOcDjhH+dfsy+NtuKyjna
	GVLHVClNvO91oeSbLdZyR7l7QQu7oMuzHf7TG4eGxibwrKlXXIUVkGNfOu0fByE5RIHnVYMHUWz
	RowqGNJGVyg8DINTWL5jMAA9wE3L9wL2kFExyQDAgh/8sdxpCE3zk9JVggAUAG8rFhYSILIvg9u
	ehNH1L/zwVoCm1j0ngBtplct5iFjkSSsMleQiLl4MyOsn1ELvZMQSuyVjTbrnwmlGiIGtmlGQs7
	OJtYcnrDTTwO5wlqQIcR5lElBoakuhtCRixpawDM8kW8HbMPUR626IGsBZzWNgTlO6tFS76IEN/
	pHyXli4UcTpQOU/5V0AnYVWgDlIU0yHrU/Fbeq1I17f1Hl6QpRvj49dqNB1oOBIakP6jQzDL6sj
	UrE6MHD+iYOVCm4hU2dh3jaD0jD7vRkyiZyDUUn9QYF2xAJiW+qW7dMoc8ORpvSGDU7g==
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bb88826937mr671370855e9.9.1796114390898;
        Tue, 01 Dec 2026 00:39:50 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm914260125e9.1.2026.12.01.00.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:50 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 02/12] wifi: cw1200: check SDD element lengths before reading them
Date: Tue,  1 Dec 2026 09:39:38 +0100
Message-ID: <20261201083948.2283803-3-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

SDD elements have byte alignment. Read the PTA and reference clock
fields with get_unaligned_le16() and reject short elements instead of
using incomplete board configuration data.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/sta.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/sta.c b/drivers/net/wireless/st/cw1200/sta.c
index 5d8eaa700779..db9f0c4a07aa 100644
--- a/drivers/net/wireless/st/cw1200/sta.c
+++ b/drivers/net/wireless/st/cw1200/sta.c
@@ -11,6 +11,7 @@
 #include <linux/firmware.h>
 #include <linux/module.h>
 #include <linux/etherdevice.h>
+#include <linux/unaligned.h>
 
 #include "cw1200.h"
 #include "sta.h"
@@ -1072,28 +1073,34 @@ static int cw1200_parse_sdd_file(struct cw1200_common *priv)
 	while (p + 2 <= priv->sdd->data + priv->sdd->size) {
 		if (p + p[1] + 2 > priv->sdd->data + priv->sdd->size) {
 			pr_warn("Malformed sdd structure\n");
-			return -1;
+			return -EINVAL;
 		}
 		switch (p[0]) {
 		case SDD_PTA_CFG_ELT_ID: {
 			u16 v;
+
 			if (p[1] < 4) {
 				pr_warn("SDD_PTA_CFG_ELT_ID malformed\n");
-				ret = -1;
-				break;
+				return -EINVAL;
 			}
-			v = le16_to_cpu(*((__le16 *)(p + 2)));
+			v = get_unaligned_le16(p + 2);
 			if (!v)  /* non-zero means this is enabled */
 				break;
 
-			v = le16_to_cpu(*((__le16 *)(p + 4)));
+			v = get_unaligned_le16(p + 4);
 			priv->conf_listen_interval = (v >> 7) & 0x1F;
 			pr_debug("PTA found; Listen Interval %d\n",
 				 priv->conf_listen_interval);
 			break;
 		}
 		case SDD_REFERENCE_FREQUENCY_ELT_ID: {
-			u16 clk = le16_to_cpu(*((__le16 *)(p + 2)));
+			u16 clk;
+
+			if (p[1] < sizeof(clk)) {
+				pr_warn("SDD reference frequency malformed\n");
+				return -EINVAL;
+			}
+			clk = get_unaligned_le16(p + 2);
 			if (clk != priv->hw_refclk)
 				pr_warn("SDD file doesn't match configured refclk (%d vs %d)\n",
 					clk, priv->hw_refclk);
@@ -1147,7 +1154,12 @@ int cw1200_setup_mac(struct cw1200_common *priv)
 			pr_err("Can't load sdd file %s.\n", priv->sdd_path);
 			return ret;
 		}
-		cw1200_parse_sdd_file(priv);
+		ret = cw1200_parse_sdd_file(priv);
+		if (ret) {
+			release_firmware(priv->sdd);
+			priv->sdd = NULL;
+			return ret;
+		}
 	}
 
 	cfg.dpdData = priv->sdd->data;
-- 
2.56.0

