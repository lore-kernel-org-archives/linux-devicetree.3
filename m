Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627400;
	b=eFR1jzXCOktPQ1u+OhB8L81w2Ii0ya4mtUUOHKpSSy6BW73zrZVAozjjWyx4JJAZPyaa
	 eoCfDaYzqQFmV2LTqGkYk6lAhGe1bzUIfoyBLQr7y1Gj2Nwutfwng3zOiNh1nbu93CVic
	 t+xX12u0CPzumiBllLhZRlzCGeVJ/a38NZYJ1V5Y9ZKVbVR8t2bIKyw72kVBrFnd/3LU1
	 NJtBmZNgEPblAR6m3s5dUIX+9fgxL2+/dk7DMzZPGO1ujlgs4zPP/r6Paz92SybjEHBQy
	 2KWv7aVgk4blQYnSX0JvBe6Qg6QtFgfbuY8j5+VdSpM0+IeglOgvLLY792vV7wDx7Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4Ow7bDR6BXKGgFyd1spNK1CBG/n6EnZBuyMLgMrAouQ=;
	b=i6vHD0v9UR5JHY1vAGVlXqMg7SJdsbK1azILNYI5gilvVFZ+1VyX4dfLgo3HifWyaz/m
	 a8uZ3jmc43e/w0Jug1q+8dKJ+EqiI8cXjLyxJFcy637+nTzLShScthvXUeSiO6KptENve
	 sPL/wULvsfjszQ5wpJQ7bo2e3ebOvMMExID8MtSoHc5KsfvrlRBmqPTiF9OuOo3evEGKj
	 3JC8s+8rIzGecxRbIZM/FJt99l1oK1f7uU3GRA3oh2+Dw5U5xXFs68lt45V8S4UizwcKe
	 gJYQue8tu/YjFXjPvP4qDp7rJ3DsP0e1XZL9hVNvejPg3kgubhm4R/o5pvO8GDN6y9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OirKfG4D;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B7B606A68F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B7B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OirKfG4D
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d28f75d62so897399166b.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627398; x=1799232198; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Ow7bDR6BXKGgFyd1spNK1CBG/n6EnZBuyMLgMrAouQ=;
        b=OirKfG4D6uzZ32wOV0D6XFpoaKCwHBtxGx6jr6eq+2zVM6XTdILHlz/1LW0hTVPxk0
         QKK67AKboKtHqh+bUtsUz10QesK8NA0D+pEjaDCOV08IMZdUeu+b5JU6+C5VJBPAT6my
         rWOa8+EnFJ2qXIQvb0jdsNvnEm0DM1u7Zwg7BagdO66DxzI1icW37ARbOjMzuRqSSWe/
         Rx9CXrsUfI/X2uhzstOzFfyx2shIXEzJHkNBEOFX6ZCsrLYTGPsBwHrIJmqMrC68mgXo
         qj6TxiC1f3YvPi8L/S2weU6Nv5GfpP7wBg6Wb13F8c9R9JKeFv0j6u7lnPKQZ88fWCAN
         ux9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627398; x=1799232198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Ow7bDR6BXKGgFyd1spNK1CBG/n6EnZBuyMLgMrAouQ=;
        b=NQitga35Tyjej80NQtg2Gx3rlSgCJyUZb/giAo+S+swNqt7F5TLvbM7AdBhGrn/dMt
         IYMfQrxO389fCZSu7S0E+vAWRT6V05SOIdGNQqNObECJtHKOyt3XfIqz4TTkT3IsRFU/
         FLecxp4DDWa/Chravg80tGfTL8EJI4Kt/WMzvnDwF4gZ7Aouw1vlV4pNgZjbcNZleSid
         7nH5sywfVLyTXxo4kLW59ASLNm3K98nxxJfJsH5zoj0GLlUS6eQ3CEvpTHgbGEMPv2lj
         lX03md1eZZ8ajDqHYkScaE2uNTPb+420Num1t21Ly+GB2zG6l0LjAjCPgzOeSmC3dxPo
         E2Fw==
X-Forwarded-Encrypted: i=1; AL+hErFpgXzlS59lEhKexJ6ICZVqo7B33mwantvF1hkGSdh0MFKoI5qjQ6FqUutRVMh1UC8Wd4ZwYblGNeoo@vger.kernel.org
X-Gm-Message-State: AB4q+uFmwNh0er2EzF8m2C6T4b+2zPlWMMdIF1OF1N/cT82yNzWmZ79b
	CTRznEoHc2swRo4ixy0raBqM4c++OZek48O9bkqeJIfhB4O1DGniuER/DxFasiOrESvJmOocHcx
	p+XjAlD4=
X-Gm-Gg: AZFdTZeU7Ot7me/EE4ZifSo3srTABiMKGcQ2Tni/GXl1cpgqcG6eBK4Lrj+2Il84H4e
	IQrtHMSEQuhDYJcGTgtSF6/gwdw3JzXoOWOHfSm1s3olrsvIAyMSCusg7elqoW+RzZ0EmBW3qiR
	l2b0dgK4/KOCwUlx0TucREYi4a2lMk1JGjZz+hYNYEuS5V9FwipsyeRey+x+kCOsd7K2OEIqr+K
	RJSH3MS57WYphGy37TjThS3oBPblbo3Miw24/PNI3ABNZRd8j8o3gBCpdSpM+hewkc87n+WmRiQ
	q5possoI3K7FAFMyrRvBjotvdbpKMk7i6dDWi5B6XxPMGmT6SDvWG7FY2Gszoja5iFWXKCBk7Pm
	VapF0LFE/z6NmboTayq0zhpVXsPxzIGzksRDBbQzztGzzT7SqYDBP8MiqIxpfQX0YUmg9Sh3iKx
	XF3eNqoEpldUbjRNN+69ef6GVLQM4TYTg0PUj2RpKvQY3YMu2BsNyRWjJKKTXIi3RXeLRsprY0u
	+gFAo7m368uDRXpBVpA3DKOYY0TF9rGPx16XnMdGar5kUf3XXk8ihAHMiLf0TGW22KPaztDvP4M
	UBR/jrrVD6l8OT1UK3yc1cT+mn5S2mOL1BPkoYcKzbBsPCqE2Q2N32u7B4MoekRhgFbFIdbvhog
	4uCE6nUmDzZ2hPHBaXAnMcCOhWWmptec6oRgaiuGy
X-Received: by 2002:a17:907:3e9a:b0:c59:e0a0:54dd with SMTP id a640c23a62f3a-c59ea5e30cfmr1574136366b.7.1798627398359;
        Wed, 30 Dec 2026 02:43:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:18 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:12 +0000
Subject: [PATCH v2 07/15] scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-7-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Bart Van Assche <bvanassche@google.com>
X-Mailer: b4 0.15.2

From: Bart Van Assche <bvanassche@google.com>

When Auto-Hibern8 is enabled on affected controllers such as the Google
Tensor G5 UFS host controller, interrupting the sequence of UIC command
register writes can break the UIC (DME) command.

Add UFSHCD_QUIRK_AH8_BREAKS_DME and extract the four register writes in
ufshcd_dispatch_uic_cmd() into ufshcd_write_uic_cmd(), running them
inside scoped_guard(irqsave) when the quirk is set. Move
ufshcd_add_uic_command_trace() ahead of the register writes for all
hosts so tracing stays outside the interrupt-disabled section.

Signed-off-by: Bart Van Assche <bvanassche@google.com>
Co-developed-by: André Draszik <andre.draszik@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 29 +++++++++++++++++++++--------
 include/ufs/ufshcd.h      |  7 +++++++
 2 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 8a145c14a08e..cb4c114ae8b0 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -16,10 +16,12 @@
 #include <linux/bitfield.h>
 #include <linux/blk-pm.h>
 #include <linux/blkdev.h>
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/hex.h>
 #include <linux/interrupt.h>
+#include <linux/irqflags.h>
 #include <linux/module.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
@@ -2594,6 +2596,19 @@ static inline u8 ufshcd_get_upmcrs(struct ufs_hba *hba)
 	return (ufshcd_readl(hba, REG_CONTROLLER_STATUS) >> 8) & 0x7;
 }
 
+static void ufshcd_write_uic_cmd(struct ufs_hba *hba,
+				 const struct uic_command *uic_cmd)
+{
+	/* Write Args */
+	ufshcd_writel(hba, uic_cmd->argument1, REG_UIC_COMMAND_ARG_1);
+	ufshcd_writel(hba, uic_cmd->argument2, REG_UIC_COMMAND_ARG_2);
+	ufshcd_writel(hba, uic_cmd->argument3, REG_UIC_COMMAND_ARG_3);
+
+	/* Write UIC Cmd */
+	ufshcd_writel(hba, uic_cmd->command & COMMAND_OPCODE_MASK,
+		      REG_UIC_COMMAND);
+}
+
 /**
  * ufshcd_dispatch_uic_cmd - Dispatch an UIC command to the Unipro layer
  * @hba: per adapter instance
@@ -2609,16 +2624,14 @@ ufshcd_dispatch_uic_cmd(struct ufs_hba *hba, struct uic_command *uic_cmd)
 
 	hba->active_uic_cmd = uic_cmd;
 
-	/* Write Args */
-	ufshcd_writel(hba, uic_cmd->argument1, REG_UIC_COMMAND_ARG_1);
-	ufshcd_writel(hba, uic_cmd->argument2, REG_UIC_COMMAND_ARG_2);
-	ufshcd_writel(hba, uic_cmd->argument3, REG_UIC_COMMAND_ARG_3);
-
 	ufshcd_add_uic_command_trace(hba, uic_cmd, UFS_CMD_SEND);
 
-	/* Write UIC Cmd */
-	ufshcd_writel(hba, uic_cmd->command & COMMAND_OPCODE_MASK,
-		      REG_UIC_COMMAND);
+	if (hba->quirks & UFSHCD_QUIRK_AH8_BREAKS_DME) {
+		scoped_guard(irqsave)
+			ufshcd_write_uic_cmd(hba, uic_cmd);
+	} else {
+		ufshcd_write_uic_cmd(hba, uic_cmd);
+	}
 }
 
 /**
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 63b79ebd1ea1..e10f671811cd 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -836,6 +836,13 @@ enum ufshcd_quirks {
 	 * be zero.
 	 */
 	UFSHCD_QUIRK_SET_IID_TO_ONE			= BIT_ULL(29),
+
+	/*
+	 * With Auto-Hibern8 enabled, the controller can break a UIC (DME)
+	 * command unless the UIC command registers are written without
+	 * interruption, so write them with local interrupts disabled.
+	 */
+	UFSHCD_QUIRK_AH8_BREAKS_DME			= BIT_ULL(30),
 };
 
 enum ufshcd_caps {

-- 
2.98.0.rc2.307.g244b56dba8-goog

