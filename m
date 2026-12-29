Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576000;
	b=ulfhQqaJGAkz6JDVCLVVlyaAnpyJONb/1h/BTDczBw3PTj5L8TeayoCrSLIE+cwB4lFb
	 EW0otCqX/+/p9ObwZZNh6WZXamiv2d0XM7QQQ2vGFN86RFCIoMfqFQJ6zfRAGp56MNyFL
	 Zk+9PUaruOfZgk2GVpP4czUeiYSoIvbFmeJbxd/qMhXYYUZAwVEOaS/QOdLVKziE5yTAE
	 Hj7KC1beBQTxwEZwwGBgu7hv6Tp3HKdQroB0suuToPqPEFd3nwqgPKLdrk8+N8sgGgNFI
	 3pDqUo7ipSi/g8PKZ7S4OXnCA8aTHa8vMH/NEdysu86KkB+RGLUkqu1Eu3xtsv6KAgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H7Qqlq1nvG5GiTgbEiwAdS2HD1NKhBS0E5Mmlrx8NsU=;
	b=FedpbNnK8TJgjz3jFtdqrIvLRCHSyEsmQcHXOix0d+LDIu2ZXFqJlr5hFkp6ECjZC3rM
	 8QWT2gPzTR9N/LFvg+YoW53lGFHP7CBXyC5BAmJDNsBjTq3mfmFwAzVAuJhvSBHPdP5E9
	 4W6OaGCzNln4KsYHZozMALZ0P3ZSoiDOOsEXTnVvEUewDf45CP3rI2m/TwLDS2XS9QDay
	 okEXLVCJ/kARkqRjXFS4sY/0NgvUYiRKoPLxRAbPsQdYwdBMsqOSDcKscfb1ejWmRGSmV
	 Inp6os8dFWSVhnlFjEAyg6re+EpEU/NpmFOuQ2h8Yv3a+vgwyHqYHbBDqp69/9AkDyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDs0nFyj;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE005606A6A6
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE005606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDs0nFyj
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92483006dbdso68711296d6.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575999; x=1799180799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7Qqlq1nvG5GiTgbEiwAdS2HD1NKhBS0E5Mmlrx8NsU=;
        b=qDs0nFyjoecCa8GnoIWV+MAtwa9d2OvNkBf3AWN5O52R80fs3H1jdRV9Lo3syLsOdQ
         pvwAnN0TBiP7DJf9w9JmE5HJ8rpVkkpnunDDS/7Hxf431wbOF0doCME+2uYNYsoLJkMs
         sqEmymq1/+xvl9CbTrVgrJvEJBy9v5X82s6dfmn4I3AG9sLfbCCwjv+uMLnnvvotdujc
         KlTQFVMqx08Lo6FIwpIZm/733u7PDFtM0aMnWtVFnY+oOrOCEV95OdHE2O/I9XVL8nxR
         1lxqVY6xevGbuSKWO/MNlBD5BaVr6M0bISmjG53qBzgBQ+9quV5DnDRFvuMVI1ur5W3a
         wjvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575999; x=1799180799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7Qqlq1nvG5GiTgbEiwAdS2HD1NKhBS0E5Mmlrx8NsU=;
        b=1rluHsy8+ia5+UG9cRBf3w7fO6rTX+M32cMv9mxPkRk/72/kW9tF8CELb0zknbf4Um
         bA8I3Ta5dG9ftV/DV5iBIhaR4Fh6CU5r/BLrR0nenBeR5cbnanBSPx2hpU0/jd1c8TL7
         lxyLb1vTrgLB2Rsnp6FYpsbem32AyHhfvMoAmk1msL6/1IHaOpb8C4RumGJLi29SNGVB
         fKEMxxDjkJz+JvLRW3t2xbyjxApxyj2DaZeUSQNxoPCO5bchmj8rKcLxPrrYzJN/PBqT
         uSH5SLWCYowIVeaF2xSElKLkqyGGUsEjtwdwEhliDQszOx5R7ffQOoZFLNYnKdb1G+ns
         dz8g==
X-Forwarded-Encrypted: i=1; AL+hErE0oj1slhRIZtgqxqz9U5/b8p3TfAHSp0xI+zcQNG1d5kOGp7j+1JgNzeJVxT43omSg4DA0NJdrKI1j@vger.kernel.org
X-Gm-Message-State: AB4q+uFgvkcdF1/Ils7dNs5t5gYiuAzmgBLMcEL4jtVJqK6Y6UiF6+Zb
	xQL1EIApyeBb6z6UCZr6M6IN4AKVlotO3ZIcoJDwWLWAuMr+C6dCk2FO
X-Gm-Gg: AZFdTZeq1QqfZRq99lm2KEghTncxhhMK9q/EZBXm7wUpiEgCUG32r7q8Y5qtxZukagN
	4dEo3MyZm4dgoUsoqBOVrgpyACj+w5RlkP9xdWeY1V7FQ45R3dFU+iI3xlnmK9sc1XVr3djmE9q
	1hAcv6NoLWiK2OubXkw7f7A5NzHYPqTIyovfRA4mBStq2x+vv8ypZQrKgyEDuLWwdQR+LKtb/3B
	P3+AtCNEs4wbkhkiHzU0DNIJr9eVGjZMMm9E48EUj55hNoAvmJh6i7YhW8qV3vdSUzf1SyQdV9W
	1NrUn4aV6ST8vIPi3VuOBI3USq6wrqv0cj7AtRS4JCCH9EuGrZ8Rf44nRnOLmeyBcKFntlQgiN1
	/gGBCwO59Ag3HikFBKtEK0IJUS7uCIYQd+f3MQ/g/HifA/p4PfAbRkBVFKPBKeHd1Pl3vt4t27z
	Q36dr7hCHcJ2qruAEUJNPCMblo18RJfsC2J/1vSIHCHwuJOhmvBo6g1brjdmxHkuNXOqO2qZA3T
	ZFqs8lgQ0rPAgFoul1xn+J33oOfbkIJhRI/NGfgXDPIkZZv+CrpSXbnKNLJuetntiu0ZBIU5kyw
	hFTne8REsdPZ7VSBzRqkp94L33Aw6TaNpYVI/t2jW9wrdrea6tTwj4X9+9QUPKCBD208+wKZMML
	IkebKSU4g3Bg7yhp/xD0wwUlcs8nv0rMhC+uQGlAT5OWpjvKqxKufcDjUWwMx
X-Received: by 2002:a05:6214:8791:10b0:925:7315:d70d with SMTP id 6a1803df08f44-9257315d8a9mr279931906d6.58.1798575998724;
        Tue, 29 Dec 2026 12:26:38 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:38 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/6] pinctrl: samsung: Support system sleep in the system core callbacks
Date: Tue, 29 Dec 2026 15:26:26 -0500
Message-ID: <20261229202627.735341-6-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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

On Google Tensor G3 (GS301) and Google Tensor G4 (GS401), the firmware
resets the pins in suspend-to-RAM, among them the power and reset lines of
the modem. The driver restores the banks in the early phase of resume,
after the noirq phase in which PCI devices already use their pins. The
noirq phase is also too late: it starts after all CPUs are back online, and
the modem has stopped working by then.

Add an option to save and restore the banks in the system core callbacks,
as the vendor driver does. They do not run in suspend-to-idle, where the
pins keep their state and nothing has to be restored.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-samsung.c | 54 ++++++++++++++++++++++-
 drivers/pinctrl/samsung/pinctrl-samsung.h | 10 ++++-
 2 files changed, 61 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index 05d7abd75af2..db90c17ffc02 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -27,6 +27,7 @@
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
+#include <linux/syscore_ops.h>
 
 #include "../core.h"
 #include "pinctrl-samsung.h"
@@ -1192,8 +1193,11 @@ samsung_pinctrl_get_soc_data(struct samsung_pinctrl_drv_data *d,
 	return ctrl;
 }
 
+static const struct syscore_ops samsung_pinctrl_syscore_ops;
+
 static int samsung_pinctrl_probe(struct platform_device *pdev)
 {
+	const struct samsung_pinctrl_of_match_data *of_data;
 	struct samsung_pinctrl_drv_data *drvdata;
 	const struct samsung_pin_ctrl *ctrl;
 	struct device *dev = &pdev->dev;
@@ -1210,6 +1214,7 @@ static int samsung_pinctrl_probe(struct platform_device *pdev)
 		return PTR_ERR(ctrl);
 	}
 	drvdata->dev = dev;
+	of_data = of_device_get_match_data(dev);
 
 	ret = platform_get_irq_optional(pdev, 0);
 	if (ret < 0 && ret != -ENXIO)
@@ -1256,6 +1261,14 @@ static int samsung_pinctrl_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, drvdata);
 
+	drvdata->syscore_pm = of_data->syscore_pm;
+
+	if (drvdata->syscore_pm) {
+		drvdata->syscore.ops = &samsung_pinctrl_syscore_ops;
+		drvdata->syscore.data = drvdata;
+		register_syscore(&drvdata->syscore);
+	}
+
 	return 0;
 
 err_unregister:
@@ -1374,6 +1387,43 @@ static int __maybe_unused samsung_pinctrl_resume(struct device *dev)
 	return 0;
 }
 
+/*
+ * For firmware that resets the banks in system sleep. This runs after the noirq
+ * callbacks of the consumers in suspend, and before them in resume.
+ */
+static int samsung_pinctrl_syscore_suspend(void *data)
+{
+	struct samsung_pinctrl_drv_data *drvdata = data;
+
+	return samsung_pinctrl_suspend(drvdata->dev);
+}
+
+static void samsung_pinctrl_syscore_resume(void *data)
+{
+	struct samsung_pinctrl_drv_data *drvdata = data;
+
+	samsung_pinctrl_resume(drvdata->dev);
+}
+
+static const struct syscore_ops samsung_pinctrl_syscore_ops = {
+	.suspend = samsung_pinctrl_syscore_suspend,
+	.resume = samsung_pinctrl_syscore_resume,
+};
+
+static int __maybe_unused samsung_pinctrl_suspend_late(struct device *dev)
+{
+	struct samsung_pinctrl_drv_data *drvdata = dev_get_drvdata(dev);
+
+	return drvdata->syscore_pm ? 0 : samsung_pinctrl_suspend(dev);
+}
+
+static int __maybe_unused samsung_pinctrl_resume_early(struct device *dev)
+{
+	struct samsung_pinctrl_drv_data *drvdata = dev_get_drvdata(dev);
+
+	return drvdata->syscore_pm ? 0 : samsung_pinctrl_resume(dev);
+}
+
 static const struct of_device_id samsung_pinctrl_dt_match[] = {
 #ifdef CONFIG_PINCTRL_EXYNOS_ARM
 	{ .compatible = "samsung,exynos3250-pinctrl",
@@ -1441,8 +1491,8 @@ static const struct of_device_id samsung_pinctrl_dt_match[] = {
 };
 
 static const struct dev_pm_ops samsung_pinctrl_pm_ops = {
-	SET_LATE_SYSTEM_SLEEP_PM_OPS(samsung_pinctrl_suspend,
-				     samsung_pinctrl_resume)
+	SET_LATE_SYSTEM_SLEEP_PM_OPS(samsung_pinctrl_suspend_late,
+				     samsung_pinctrl_resume_early)
 };
 
 static struct platform_driver samsung_pinctrl_driver = {
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index 0a8c51c3ff8f..58a546853c2c 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -20,6 +20,7 @@
 #include <linux/pinctrl/machine.h>
 
 #include <linux/gpio/driver.h>
+#include <linux/syscore_ops.h>
 
 /**
  * enum pincfg_type - possible pin configuration types supported.
@@ -314,7 +315,9 @@ struct samsung_pin_ctrl {
  * @suspend: platform specific suspend callback, executed during pin controller
  *	device suspend, see samsung_pinctrl_suspend()
  * @resume: platform specific resume callback, executed during pin controller
- *	device suspend, see samsung_pinctrl_resume()
+ *	device resume, see samsung_pinctrl_resume()
+ * @syscore: system core callbacks, only used with syscore_pm.
+ * @syscore_pm: save and restore the banks in the system core callbacks.
  */
 struct samsung_pinctrl_drv_data {
 	struct list_head		node;
@@ -339,16 +342,21 @@ struct samsung_pinctrl_drv_data {
 
 	void (*suspend)(struct samsung_pin_bank *bank);
 	void (*resume)(struct samsung_pin_bank *bank);
+
+	struct syscore			syscore;
+	bool				syscore_pm;
 };
 
 /**
  * struct samsung_pinctrl_of_match_data: OF match device specific configuration data.
  * @ctrl: array of pin controller data.
  * @num_ctrl: size of array @ctrl.
+ * @syscore_pm: save and restore the banks in the system core callbacks.
  */
 struct samsung_pinctrl_of_match_data {
 	const struct samsung_pin_ctrl	*ctrl;
 	unsigned int			num_ctrl;
+	bool				syscore_pm;
 };
 
 /**
-- 
2.98.0

