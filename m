Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397063;
	b=JcMj5NY20WUJsWxMkft/YSeAW4+9+mvTRuEpXU0TSHz38IIhm1AsHIU3VK7VZ44cEwkm
	 fp2289oWC3jK/Abevo+aJp1f59pkhHiPMh6SBTZLlN+x98fMZNkKuolb+r2FB+EkEWYH0
	 WR/xvlZHmPZdv1Z3CsuhBxrTWc1ck2pXM6JCOk0fNPAcqp8wgEXZUFakI2fpvTKLQ0FTB
	 A6kwVw8nLDqjehluQ0OK1DMg7OAmHt1TXrQnZqY2CaDrG5BRoHwAbM/qpn57kAcRZLkxc
	 vVyzBhu5BVAETYAER0S3TCaotcvTT1E6k7xYupZ+hPdMitOR7jbBzo4ylLafAFXVFIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0HKIR1++fRLrJZHqFTPZoiBJ4/l87mN22/zh+wSycaQ=;
	b=A0CgrYeumYlONTiyV7YpZz/765Pvq91EK7QxqrN2dM2pPrXMkJ2YovplRKb58D4KFaty
	 aTrZ6wRm6WcibvYmVLeiMnFD+U/PhBEwYNPgrdWP5r+ipewARVVJWhcOOoR3z6XQ6VF/C
	 Ln2DC12P1JBlwBtzdzyj2FpolI28A40aJZZ3E2t0tc3CTyq6vNTsHDQljyNGSLCENQ60b
	 N7YOTnqV5eUE9qYLjRp/ORWfPAxqdHTQsL15IdDGA4KJZOeYZGdthgZQGya1P4K4PmyMh
	 Xnn5TyYQu1/mzdQvBXdmKHJGseoIMOGJXT5zeYP9lvERRCW4awvJ6AqsV/GbKkc9K+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YpyRbja5;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCE4606A680
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBCE4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YpyRbja5
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so177628966b.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397061; x=1797001861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HKIR1++fRLrJZHqFTPZoiBJ4/l87mN22/zh+wSycaQ=;
        b=YpyRbja5fRqyV5JeKDVhkVXNIl6HexynszYHQBCI5/2KAjVtzKXspyuUAV0p/Xez/Y
         I/jStY3N9IMgnBiCZSbDAfMUPk++8MNAinu6zaQn2G/VxaQ+/a7dRSvBVUNIXZ9VovSy
         Ti9/c67ZmZxs1mTeYWjsjEmP5b4HGaPgAXmMmaFhCR/gROB/dSKPYHyfEt/hX/2T8EJB
         S/5JDb8eOSFAV6GPOor450Vi78eWdgyvYiDEgoaDlFJ5GGj35gVbbeK8/gm+txIb7h5V
         5HRlDi45qBjOFC5c0obue6/B3T0Rkb/BD1Adi/kgAxN2LstKkuuZC7b84VHckFCXFLmY
         UlAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397061; x=1797001861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HKIR1++fRLrJZHqFTPZoiBJ4/l87mN22/zh+wSycaQ=;
        b=Wi8sonImu5ecJrD7nYyBr5JvKDUZKnu3PseV2cp8na4x4iijEYigVFs5HbJGLCHj0f
         aiPjMJyFYQIKpiN+Z+bswzDu5Ll4Jzk4d6++zQIZaoo4w6MufyZIHLWNI4KWhRab3p3v
         e+JGwdZmsIYuwfKE6YkHJDze8iXlENJ7p2/tYmvF08FSU+7RnucugHIet6bheu0xb2oc
         Op4jd+INTzP+rIYMhL96kA1/Lfvmd639UJU3eWA2i5csEnwBDU0S6lVF0nuOQh/W/+3W
         PjrKAYJkxZFOartqYxh9AFUcXDhsVIpn9L/ipPufty1c9dLLSNE3A39b5Fduqer9kGGh
         MNdA==
X-Forwarded-Encrypted: i=1; AL+hErGSjUklhSkLPyz48VnJqFdwxWa8RaWUL0bwXHTD5lQLBdxt0AHB2abaWPqmys9M6A8jmLE/lSFeTLUe@vger.kernel.org
X-Gm-Message-State: APuU4Z84svxHUTBuZfmEJ+GYbSU5QV4UrnmjnzSN/2pmCFIZs2a3fqew
	oqjkfFhlZ3t/d7+4z8+VQ/ZAmV9O2RQl27YANVnDCsoyXaWlaogdAMaV
X-Gm-Gg: AZFdTZd3tRnZoPiPE6Qw7AXwyuSSub6vR0vhQcBVbasODF9aED8317Rx62Im5L2aN9J
	3jJ5ZGW6y3UCS5gXTBVhLMvwLe6H8ZjcR8+OpEJL9pf4UHtR5tEy0QkOdG/eNrmv9V0MT1/W9LM
	ZZhW4JZnEfeXGDJor8e2XIqiZVE1D+FpPrNXEUhVu9eblytCh9ZiLnfhA/3SWPMh4U0gq20dzx2
	5xvB4xBQJEbskPAiuI9adVloW+mKcZ51T0ZUgMbooqqjiizrnqVraVZPSdHa6Ass7+GoncgUNWc
	Sev6Z+2/JvlBzTGAx0RIucqnS9dW7AaMTZsTRlOdtFjmD74NSyMGRVBdcOQRCWfl25Q3pxutLU/
	x5iLioO5cKtA0paMMixPSdzD6SaaCvgRpfcOUpC2d+F1wvxMVT6kzupYQA5B8YtmjFIzmXED8tQ
	xMYPWO6BbeC2n2JbqTHIrOLNi2kDauSFoZlloGUxpQ0Kf+155MsmhLIrwXwtKlGHfCtvRp7cSvV
	Z/4or22E7FnKYAqMY/SjecIRbgajSpjeY4DSxZ6+R05XQobfyB/DNkn0h+Ng/C00orrzPLRZocq
	N+QC0MJsCLfi2QDpe6T3ISeXKI81
X-Received: by 2002:a17:907:60c9:b0:c50:62ca:6f7 with SMTP id a640c23a62f3a-c5262571017mr151997466b.25.1796397060927;
        Fri, 04 Dec 2026 07:11:00 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa20cfsm961640a12.13.2026.12.04.07.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:00 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
Date: Fri,  4 Dec 2026 16:10:48 +0100
Message-ID: <20261204151052.393800-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

CFE without secure firmware does not provide PSCI. It keeps the
secondary cores in WFI and on wakeup they jump to the address in the
GPIO GeneralPurpose register (0xff800568).

All cores wake up together, so use a holding pen like mach-versatile.

Tested on BCM6755 (ASUS RT-AX56U).

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/mach-bcm/Makefile         |  1 +
 arch/arm/mach-bcm/headsmp-bcmbca.S | 36 ++++++++++++++
 arch/arm/mach-bcm/platsmp-bcmbca.c | 79 ++++++++++++++++++++++++++++++
 3 files changed, 116 insertions(+)
 create mode 100644 arch/arm/mach-bcm/headsmp-bcmbca.S
 create mode 100644 arch/arm/mach-bcm/platsmp-bcmbca.c

diff --git a/arch/arm/mach-bcm/Makefile b/arch/arm/mach-bcm/Makefile
index 6baedf4c6..d13011a8d 100644
--- a/arch/arm/mach-bcm/Makefile
+++ b/arch/arm/mach-bcm/Makefile
@@ -60,4 +60,5 @@ endif
 ifeq ($(CONFIG_ARCH_BCMBCA),y)
 obj-$(CONFIG_DEBUG_BCMBCA)	+= board_bcmbca.o
 obj-$(CONFIG_SMP)		+= bcm63xx_smp.o bcm63xx_pmb.o
+obj-$(CONFIG_ARCH_BCMBCA_CORTEXA7)	+= platsmp-bcmbca.o headsmp-bcmbca.o
 endif
diff --git a/arch/arm/mach-bcm/headsmp-bcmbca.S b/arch/arm/mach-bcm/headsmp-bcmbca.S
new file mode 100644
index 000000000..9e7d462e8
--- /dev/null
+++ b/arch/arm/mach-bcm/headsmp-bcmbca.S
@@ -0,0 +1,36 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ *  Copyright (c) 2003 ARM Limited (holding pen from mach-versatile)
+ *  All Rights Reserved
+ */
+#include <linux/linkage.h>
+#include <linux/init.h>
+#include <asm/assembler.h>
+
+/*
+ * Entry point for secondary CPUs on BCMBCA (CFE, no PSCI).
+ * This provides a "holding pen" into which all secondary cores are held
+ * until we're ready for them to initialise.
+ */
+ENTRY(bca_secondary_startup)
+ ARM_BE8(setend	be)
+	mrc	p15, 0, r0, c0, c0, 5
+	bic	r0, #0xff000000
+	adr	r4, 1f
+	ldmia	r4, {r5, r6}
+	sub	r4, r4, r5
+	add	r6, r6, r4
+pen:	ldr	r7, [r6]
+	cmp	r7, r0
+	bne	pen
+
+	/*
+	 * we've been released from the holding pen: secondary_stack
+	 * should now contain the SVC stack for this core
+	 */
+	b	secondary_startup
+
+	.align
+1:	.long	.
+	.long	bca_cpu_release
+ENDPROC(bca_secondary_startup)
diff --git a/arch/arm/mach-bcm/platsmp-bcmbca.c b/arch/arm/mach-bcm/platsmp-bcmbca.c
new file mode 100644
index 000000000..e888a2a37
--- /dev/null
+++ b/arch/arm/mach-bcm/platsmp-bcmbca.c
@@ -0,0 +1,79 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SMP for BCMBCA Cortex-A7 SoCs booted by CFE without PSCI.
+ *
+ * CFE keeps the secondary cores in WFI. On wakeup all of them jump to the
+ * address in GPIO GeneralPurpose register, so we hold them in a pen.
+ */
+
+#include <linux/cacheflush.h>
+#include <linux/delay.h>
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/jiffies.h>
+#include <linux/smp.h>
+
+#include <asm/smp_plat.h>
+
+#define BCA_SMP_BOOT_ADDR	0xff800568	/* GPIO->GeneralPurpose */
+
+asmlinkage void bca_secondary_startup(void);
+int bca_cpu_release = -1;
+static DEFINE_RAW_SPINLOCK(bca_lock);
+
+/* pen runs with caches off */
+static void bca_write_cpu_release(int val)
+{
+	WRITE_ONCE(bca_cpu_release, val);
+	smp_wmb();	/* before cache clean */
+	sync_cache_w(&bca_cpu_release);
+}
+
+static void bca_secondary_init(unsigned int cpu)
+{
+	bca_write_cpu_release(-1);
+
+	raw_spin_lock(&bca_lock);
+	raw_spin_unlock(&bca_lock);
+}
+
+static int bca_boot_secondary(unsigned int cpu, struct task_struct *idle)
+{
+	unsigned long timeout;
+	int released;
+
+	raw_spin_lock(&bca_lock);
+
+	bca_write_cpu_release(cpu_logical_map(cpu));
+	arch_send_wakeup_ipi_mask(cpumask_of(cpu));
+
+	timeout = jiffies + HZ;
+	do {
+		smp_rmb();	/* pairs with bca_write_cpu_release() */
+		released = READ_ONCE(bca_cpu_release) == -1;
+		if (released)
+			break;
+		udelay(10);
+	} while (time_before(jiffies, timeout));
+
+	raw_spin_unlock(&bca_lock);
+
+	return released ? 0 : -ETIMEDOUT;
+}
+
+static void __init bca_smp_prepare_cpus(unsigned int max_cpus)
+{
+	void __iomem *reg = ioremap(BCA_SMP_BOOT_ADDR, 4);
+
+	if (WARN_ON(!reg))
+		return;
+	writel(__pa_symbol(bca_secondary_startup), reg);
+	iounmap(reg);
+}
+
+static const struct smp_operations bca_smp_ops __initconst = {
+	.smp_prepare_cpus	= bca_smp_prepare_cpus,
+	.smp_secondary_init	= bca_secondary_init,
+	.smp_boot_secondary	= bca_boot_secondary,
+};
+CPU_METHOD_OF_DECLARE(bca_smp, "brcm,bca-smp", &bca_smp_ops);
-- 
2.56.1

