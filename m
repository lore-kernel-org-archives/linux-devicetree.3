Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207680;
	b=ABrDim5bnPQAr3RaBeNKh6OpsiRCuosvn2eMlG1iX+I3pK3tWXpQosPMmf4QHZSCcMmU
	 tIV2wCxH/ek92mvNEkK+320/bRiHPKKwxDJB8hv/zDdmB2UbR/6ekYR1vbEddtMZFQ7bE
	 MIvFVUVewxG+BfJxHlckC8zdEqb+WcLOTnR0w17SOppz+CHrKzCJnrEow0A6S6mC6eYhx
	 ONXOcpdtoKFTiIJjAs+cTyCxRIBlh2ZSvdeIiYPf+xllY8VtENTEjQVOPzMSSc8EWGF8N
	 hM068BpeMmr5keUR4H9DJeiTy6bzGwk1Uu3oo5Eh8yo+Iat629KIHr54lHRGnCUFwuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yJWCWo8LEGO7oYQCyv5vbHXqJ4DAK5IfK37QjpyyC+U=;
	b=nE8Z1mAu7Xmt9KO2sgdSyiZtaURozglC43k09KHp0idgUPw+UE8AxVSb7nbNpvg3qE2W
	 LcMKu5Lfe4HPi0VAnanvI03c93ZVkz/GBritFaDjQQAzb9hLZYprsrfv1X4TfWV3VtlDT
	 NKPxj/+ydclrbxbCq9eMo+tb1+i0E05vUdje08nffDqBl0y3b/Jk8V5gCsxrs7VTmfXVN
	 pmo6DGyuw7YduDreg1Mue0l5cD2rtTCXvMh3CWGkWqiJ1siNV/BTXjNPPGepHk4rGcWRm
	 nVzWK8W5LBpX+1S90Z2/Mcep/mrhW5BVJvl5L4Ma+g+e+JJnW1ph3Wbbiwjq7db+SPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=laQ3f1kZ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E564D60A3810
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E564D60A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=laQ3f1kZ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12297931f8f.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207678; x=1796812478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJWCWo8LEGO7oYQCyv5vbHXqJ4DAK5IfK37QjpyyC+U=;
        b=laQ3f1kZLz6tmNoGBgmxLNZJeePRd3zlZcTULs36usqi90tqhetg5p5AiaR8sVStpB
         +QSrjOTFtvKzrZK2LvHnBSI2n+z86cGLwh1VbP/54Y3ZlPLu2Oh9wvP18HRxFY5cJZXr
         AYG/OoLbnhpr7G4mtXftz2Suz4iqhTbAkqfs70fpSTxcUdZecMfXYxhIC+C1NHZFiRaN
         4QlBPR4az8FXEYvbOXlIkhFlH4wlGi5J9NeOspXXtM6LYni4dNNkEy/j8xAbzDqxyCeo
         2R9s8/YiaTGx1WLfmJiOtwcyWdi4qdN1gxwzrvttkhUbLBx2pLTd72vdtHE7CMVxlQ9H
         BU9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207678; x=1796812478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yJWCWo8LEGO7oYQCyv5vbHXqJ4DAK5IfK37QjpyyC+U=;
        b=VECX7BWuE2Dfi4K6O+FWkatt8LZm1onNH+S5Jn3S18Nu3RqNiImlavcNAXS44Vmnxw
         gZpy56EM9tejq+wDTlX8m5b77MqhKOoz6PxtHy5cGgu7QwDtU6+Ny+YBARtzi4Qkbxyd
         fOhU/eLTDJGf3//477jH2+vsR9zuYyVbPr2okI+1juUKfqi3xnIijHSNhS/+hbuOka8E
         v3pqCsoWcFHVy/ujatT4EqKoUUL1xXi/JOb9eMLTeXNnv7yt9Gvbv8hfsKNQphwlac4G
         FWMLscUvivJXMKUMbUvDcd4ZDKHm2WpXdgJX412+QiCJTrsTJNpF0x8Ok8l9FJTIxFZK
         vJpg==
X-Forwarded-Encrypted: i=1; AL+hErG51bgF102q1Aq5AVCxyFbGiuoETcTxiR5Hijelz9ALSEf+B6Ma7gYV6nU1E+8Pgaoih7Cq8zcX5aST@vger.kernel.org
X-Gm-Message-State: APuU4Z8iLdKxn0dWkLpmSkQNmR4TDgs0tzBKVaY4Yndz53WLntRtTNuR
	YOOc2cfsT4tBSGnAr1asx/fa9aZelwt2F0wBx5xR4NOQP4aVz2fRq/hzF3b0GDfIOV8=
X-Gm-Gg: AZFdTZfxlr58P0hCzYUTo499cIc1op1J+CA/Q3EU+160XrnfbsfXnOQpIfWlyrj2oUJ
	mcW8L7DoAKGQoYaGMcCu7GvYF9bDn3YeB+x5O/cAtjS2Bm8yzgMk4Us41NKp96ShWg0bF9vY5P2
	oYNkomPq9ncTryJS/VH2QyeElw5FHCPSIPgT/05edkdvZQN5dunDcQ/DreU7RKX1FAvKU1lrL/r
	qPqy5FMT9/Hp5R/VgKqD/mIg288wPUWQF51wv7dQCpWANklJRGvRNxV+phn7VM8LqN+SwO4CvmE
	vE6x+N04IY3F3+xUVZRIUw87tS5X+NY9xUiJKPMjJy1EGSF6Z/BcDWe4YVdRAdfB/38tSd7H8O0
	CldLUD8hSN4H8u5rsWV7UIGV2Ru5H2Tmj7U1hHbWF6CsGtvZd9OjUORuamCJ5R8r3UGG6voK6RE
	nx3Fhv4AVT7W+HrC7/pWOLK3p0Soqz1QK2IwxzmbbGz/TKBxIuqrjJhaOn13TPH2rC/seeyDZUf
	lQby5/MxlUPLc1R1FA9928d52rUR1stV7FnhmkMFVq5N+Ez5W/OQpWU4yDywTTlguIZjIEd3/kp
	HYnSQNMY30m2ZU3N1IkQA31v3XO3n4k0qAbS0BqyAahbIQE2lXMjgRCHHNzMkimckcxYybWXP2B
	MX/AX9iRE/JUTKZtJqT06p6bHu8fa7d+jt+gTPH0tp7bbwAqDPR3dLYtDQ+TIAr0FUUCmTq16mH
	sNBRxY4T1nbfglGhXMLPO0KtR/ioWAGGZ5SLckmB/NZhX7wYmAwtoeO3NAieFEmgXYgQ==
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr866435875e9.18.1796207678241;
        Wed, 02 Dec 2026 02:34:38 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1454696275e9.13.2026.12.02.02.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:37 -0800 (PST)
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
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 08/12] wifi: cw1200: load the XR819 bootloader into SRAM
Date: Wed,  2 Dec 2026 11:34:27 +0100
Message-ID: <20261202103431.3727508-9-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

XR819 shares the CW1x60 revision field but needs a first-stage loader
at 0x08000000. Write it before releasing the CPU from reset, then use
the existing firmware download path.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200.h |  8 +++
 drivers/net/wireless/st/cw1200/fwio.c   | 67 +++++++++++++++++++++++--
 drivers/net/wireless/st/cw1200/fwio.h   |  3 ++
 drivers/net/wireless/st/cw1200/hwio.h   |  1 +
 drivers/net/wireless/st/cw1200/main.c   | 37 +++++++++++---
 5 files changed, 105 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200.h b/drivers/net/wireless/st/cw1200/cw1200.h
index 6dc85ef6e0fa..b25b60d377f6 100644
--- a/drivers/net/wireless/st/cw1200/cw1200.h
+++ b/drivers/net/wireless/st/cw1200/cw1200.h
@@ -116,7 +116,9 @@ struct cw1200_common {
 		CW1200_HW_REV_CUT20 = 20,
 		CW1200_HW_REV_CUT22 = 22,
 		CW1X60_HW_REV       = 40,
+		XR819_HW_REV        = 41,
 	} hw_revision;
+	bool				is_xr819;
 	int                             hw_refclk;
 	bool				hw_have_5ghz;
 	const struct firmware		*sdd;
@@ -293,6 +295,12 @@ int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
 		      struct cw1200_common **pself,
 		      int ref_clk, const u8 *macaddr,
 		      const char *sdd_path, bool have_5ghz);
+int cw1200_core_probe_xr819(const struct hwbus_ops *hwbus_ops,
+			    struct hwbus_priv *hwbus,
+			    struct device *pdev,
+			    struct cw1200_common **pself,
+			    int ref_clk, const u8 *macaddr,
+			    const char *sdd_path);
 void cw1200_core_unregister(struct cw1200_common *self);
 void cw1200_core_release(struct cw1200_common *self);
 
diff --git a/drivers/net/wireless/st/cw1200/fwio.c b/drivers/net/wireless/st/cw1200/fwio.c
index 2a03dc533b6a..08b6f02e3ffd 100644
--- a/drivers/net/wireless/st/cw1200/fwio.c
+++ b/drivers/net/wireless/st/cw1200/fwio.c
@@ -14,6 +14,7 @@
 #include <linux/vmalloc.h>
 #include <linux/sched.h>
 #include <linux/firmware.h>
+#include <linux/unaligned.h>
 
 #include "cw1200.h"
 #include "fwio.h"
@@ -116,6 +117,11 @@ static int cw1200_load_firmware_cw1200(struct cw1200_common *priv)
 		if (!priv->sdd_path)
 			priv->sdd_path = SDD_FILE_CW1X60;
 		break;
+	case XR819_HW_REV:
+		fw_path = FIRMWARE_XR819;
+		if (!priv->sdd_path)
+			priv->sdd_path = SDD_FILE_XR819;
+		break;
 	default:
 		pr_err("Invalid silicon revision %d.\n", priv->hw_revision);
 		return -EINVAL;
@@ -128,9 +134,11 @@ static int cw1200_load_firmware_cw1200(struct cw1200_common *priv)
 	APB_WRITE(DOWNLOAD_STATUS_REG, DOWNLOAD_PENDING);
 	APB_WRITE(DOWNLOAD_FLAGS_REG, 0);
 
-	/* Write the NOP Instruction */
-	REG_WRITE(ST90TDS_SRAM_BASE_ADDR_REG_ID, 0xFFF20000);
-	REG_WRITE(ST90TDS_AHB_DPORT_REG_ID, 0xEAFFFFFE);
+	if (!priv->is_xr819) {
+		/* Write the NOP Instruction */
+		REG_WRITE(ST90TDS_SRAM_BASE_ADDR_REG_ID, 0xFFF20000);
+		REG_WRITE(ST90TDS_AHB_DPORT_REG_ID, 0xEAFFFFFE);
+	}
 
 	/* Release CPU from RESET */
 	REG_READ(ST90TDS_CONFIG_REG_ID, val32);
@@ -261,6 +269,45 @@ static int cw1200_load_firmware_cw1200(struct cw1200_common *priv)
 #undef REG_READ
 }
 
+static int cw1200_load_bootloader_xr819(struct cw1200_common *priv)
+{
+	const struct firmware *bootloader;
+	u32 addr = XR819_BOOT_BASE;
+	size_t i;
+	int ret;
+
+	ret = request_firmware(&bootloader, BOOTLOADER_XR819, priv->pdev);
+	if (ret) {
+		dev_err(priv->pdev, "can't load bootloader file %s\n",
+			BOOTLOADER_XR819);
+		return ret;
+	}
+
+	if (!bootloader->size || bootloader->size > U32_MAX - addr ||
+	    !IS_ALIGNED(bootloader->size, sizeof(u32))) {
+		dev_err(priv->pdev, "invalid bootloader size %zu\n", bootloader->size);
+		ret = -EINVAL;
+		goto release;
+	}
+
+	for (i = 0; i < bootloader->size; i += sizeof(u32), addr += sizeof(u32)) {
+		u32 word = get_unaligned_le32(bootloader->data + i);
+
+		ret = cw1200_reg_write_32(priv, ST90TDS_SRAM_BASE_ADDR_REG_ID,
+					  addr);
+		if (ret)
+			goto release;
+
+		ret = cw1200_reg_write_32(priv, ST90TDS_AHB_DPORT_REG_ID, word);
+		if (ret)
+			goto release;
+	}
+
+release:
+	release_firmware(bootloader);
+	return ret;
+}
+
 
 static int config_reg_read(struct cw1200_common *priv, u32 *val)
 {
@@ -443,8 +490,13 @@ int cw1200_load_firmware(struct cw1200_common *priv)
 		break;
 	}
 	case 4:
-		pr_info("CW1x60 silicon detected.\n");
-		priv->hw_revision = CW1X60_HW_REV;
+		if (priv->is_xr819) {
+			dev_info(priv->pdev, "XR819 silicon detected\n");
+			priv->hw_revision = XR819_HW_REV;
+		} else {
+			pr_info("CW1x60 silicon detected.\n");
+			priv->hw_revision = CW1X60_HW_REV;
+		}
 		break;
 	default:
 		pr_err("Unsupported silicon major revision %d.\n",
@@ -473,6 +525,11 @@ int cw1200_load_firmware(struct cw1200_common *priv)
 			ret = -ENOTSUPP;
 			goto out;
 		}
+		if (priv->is_xr819) {
+			ret = cw1200_load_bootloader_xr819(priv);
+			if (ret)
+				goto out;
+		}
 		ret = cw1200_load_firmware_cw1200(priv);
 		break;
 	default:
diff --git a/drivers/net/wireless/st/cw1200/fwio.h b/drivers/net/wireless/st/cw1200/fwio.h
index c287160a492e..46eafc688f65 100644
--- a/drivers/net/wireless/st/cw1200/fwio.h
+++ b/drivers/net/wireless/st/cw1200/fwio.h
@@ -25,6 +25,9 @@
 #define SDD_FILE_20		"sdd_20.bin"
 #define SDD_FILE_11		"sdd_11.bin"
 #define SDD_FILE_10		"sdd_10.bin"
+#define BOOTLOADER_XR819	"xr819/boot_xr819_open.bin"
+#define FIRMWARE_XR819		"xr819/fw_xr819_open.bin"
+#define SDD_FILE_XR819		"xr819/sdd_xr819_open.bin"
 
 int cw1200_load_firmware(struct cw1200_common *priv);
 
diff --git a/drivers/net/wireless/st/cw1200/hwio.h b/drivers/net/wireless/st/cw1200/hwio.h
index d1e629a566c2..376dd1525fe2 100644
--- a/drivers/net/wireless/st/cw1200/hwio.h
+++ b/drivers/net/wireless/st/cw1200/hwio.h
@@ -89,6 +89,7 @@ struct download_cntl_t {
 
 
 #define SYS_BASE_ADDR_SILICON		(0)
+#define XR819_BOOT_BASE			0x08000000
 #define PAC_BASE_ADDRESS_SILICON	(SYS_BASE_ADDR_SILICON + 0x09000000)
 #define PAC_SHARED_MEMORY_SILICON	(PAC_BASE_ADDRESS_SILICON)
 
diff --git a/drivers/net/wireless/st/cw1200/main.c b/drivers/net/wireless/st/cw1200/main.c
index ee9fcecb0100..998b8e45e503 100644
--- a/drivers/net/wireless/st/cw1200/main.c
+++ b/drivers/net/wireless/st/cw1200/main.c
@@ -515,12 +515,13 @@ u32 cw1200_dpll_from_clk(u16 clk_khz)
 	}
 }
 
-int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
-		      struct hwbus_priv *hwbus,
-		      struct device *pdev,
-		      struct cw1200_common **core,
-		      int ref_clk, const u8 *macaddr,
-		      const char *sdd_path, bool have_5ghz)
+static int __cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
+			       struct hwbus_priv *hwbus,
+			       struct device *pdev,
+			       struct cw1200_common **core,
+			       int ref_clk, const u8 *macaddr,
+			       const char *sdd_path, bool have_5ghz,
+			       bool is_xr819)
 {
 	int err = -EINVAL;
 	struct ieee80211_hw *dev;
@@ -535,6 +536,7 @@ int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
 		goto err;
 
 	priv = dev->priv;
+	priv->is_xr819 = is_xr819;
 	priv->hw_refclk = ref_clk;
 	if (cw1200_refclk)
 		priv->hw_refclk = cw1200_refclk;
@@ -590,8 +592,31 @@ int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
 	*core = NULL;
 	return err;
 }
+
+int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
+		      struct hwbus_priv *hwbus,
+		      struct device *pdev,
+		      struct cw1200_common **core,
+		      int ref_clk, const u8 *macaddr,
+		      const char *sdd_path, bool have_5ghz)
+{
+	return __cw1200_core_probe(hwbus_ops, hwbus, pdev, core, ref_clk,
+				   macaddr, sdd_path, have_5ghz, false);
+}
 EXPORT_SYMBOL_GPL(cw1200_core_probe);
 
+int cw1200_core_probe_xr819(const struct hwbus_ops *hwbus_ops,
+			    struct hwbus_priv *hwbus,
+			    struct device *pdev,
+			    struct cw1200_common **core,
+			    int ref_clk, const u8 *macaddr,
+			    const char *sdd_path)
+{
+	return __cw1200_core_probe(hwbus_ops, hwbus, pdev, core, ref_clk,
+				   macaddr, sdd_path, false, true);
+}
+EXPORT_SYMBOL_GPL(cw1200_core_probe_xr819);
+
 /*
  * Removing the interfaces sends WSM commands, which need the device
  * interrupt for their confirmations, so the bus driver calls this before
-- 
2.56.1

