Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627403;
	b=WRXXibgLSonPlF4CFWzR7Uxo4azufTCnGIGyrZ0s+GKctXxo9TueOlulIw8js63rmD3+
	 G0f/SmMcuKRkD57LK/ZFQpBxTWIwRW9TKnyy+V+xLOtpsWYLGmmpXoEHAOYtEkIGffAgg
	 1jq9uJZ8sUNMdXoLVoh7ermfYd/o8IpFEo0Iez+EERUko3T5XL6y2VT2/Wa5Xo5gZ6HLD
	 7c1UEq6uqXfgDo6YvOA3lQ/ksSW0C/v8jIFMl5a2TwWc/yj6U8417uj/R8Zp5eyPkTRgm
	 pZWf4Vzzxr1SCXugG4hchNSul9ykvbSLaxdAS9iMXtlgNUsupmQWS9Nyyp/k3cw+Ymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hIKCsjdQ+QpAIhbGA47kSvXdjrh/3zgaRQpAvxa4JtM=;
	b=T33a1HeC+dW5euwFsvFo16puIqdIRK4emu85VZguaLxM83wH7U2tQcWvtoHIyxoiDHiO
	 uvRp2gPJGCWiAjrE4AXZUDACMBEaCv1EDm42QIBVP5+AzVFnohgw9CXBUWyZQkveX2NN3
	 d2HnXzJNRxN57yVO6RJF2R+R5P6zQvyJD5MGfKHDtx8DlTTqI5JhKhmspmTzntuBrLGW5
	 xEgUlTXfq9aWhlDyEjUMUez2uFEWcax7Vw5oj5tNP2cryILUUvkxywfbHOHivZJ5VlTO8
	 CDKV9hquXC2WuOJOtiJFII2uvpQPitGSKh9RkLlsNuZZEQOQRkQ3rgwn04iQ4ZdxJ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="k/2wyCB/";
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5999606A69F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5999606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=k/2wyCB/
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55abbe80d3so998905266b.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627401; x=1799232201; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hIKCsjdQ+QpAIhbGA47kSvXdjrh/3zgaRQpAvxa4JtM=;
        b=k/2wyCB/MbZRSpIq8mbarKH7qdfTgiow3EDrQpD6o7261CeWc3tSg7t7HUVlAh2rx1
         BRVBliazmop8mUAw7TnxMVTiIZNwiJ8qBKmZWfs1PNal9+6ZXKPNQJgoEv8u9InyBEi5
         e9G90l3rjYMbpdfF3iEqJ1Pd1q6G14aVgKTtIgQ+8psmtyHTi94mqaClhXzv82+TkHIA
         w60Y49nFBnF5CMFLBuqd0h4stNV3U70HX90NqHmHIIEYcYHYevpJdoGQ0CUZvbxpdz94
         vkZ/jcqPy4kFQIdria/59R+JSd6SropKAe+W59KgzgL1YlkrsF58UbV0NM375r6RnF/l
         PB6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627401; x=1799232201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hIKCsjdQ+QpAIhbGA47kSvXdjrh/3zgaRQpAvxa4JtM=;
        b=DM1XBLcXgkgpzJsyN3v0wlHbmAA3Ms4xZysI7HmWgdEED5mobccvpK3qJGrPKhLiLU
         jP53PhN+9rkZnojz0Fsz3JRVrAx1qsGqWWHXyoew/ny4rVIB/MDRyp5jnb4BXdJdK4aO
         FuX/qe2jL56xmpPPabPJwkAH8Jm+AiXj0YJAm6AUt5TZtTrHWa+K1PwdQVyimi7iM7Vx
         q+PE8IlURO05gaaYGY5V5m0J+pu97TGnLH76vibckq89GkaVUoHoCDCBOsE5oN4sZGVR
         IN2AsZL5nLZ0anAVt8GFGY25AnP0HHGn2XYIB3atkJkwebv1gUFQX920ddDiXKiQDi0F
         cBUQ==
X-Forwarded-Encrypted: i=1; AL+hErGS3SUkHgRNEMq+ho3t7Y/6x/GYYrvBKxKUZ2kMWmdjpUbcQsjDY2uEmiLxJALzpKgf2D1xo56SoMkG@vger.kernel.org
X-Gm-Message-State: AB4q+uHrfY+LdtfjhqqyR73Cz6mzRRP4JrGTSl28HXbfGQ5pqUqaQvB6
	kagikD2V70HF2iZ9xiLRGt6rQ7Z0cpSJpZlMMd07M9hK/GOpDT6CkgDfsDJxF5stFQAklgmWmE4
	X9FVZ6KI=
X-Gm-Gg: AZFdTZfiCKkNnDY2Xul6vaTySYnR8JNqLFqJ8DVPcFWgClUxn9GT9wNSQGhbqLSLcZh
	7b4/zfRvu35DP3j6VHmS0eT0iGs99rott5H4vvPSFRd0AxyVY5EP9pGR3cNrc95MQtvAHr6yuJ5
	Xot7EE92IQtLLs6gPWnCwWFMrabutYSexTJo8TcQPZfBl00TtdKUa4ypb5KcsAIG0IXxB2AmBFC
	CDNRQFK8Q86DU2ol+Oy2paU90bpQpYZFaBpGQycrufw74Y1lXrA/OFpLqya7w9tKw9Gk1oH5Gkq
	Lxeq5r/Po3EvVBUQM8+B8SAqjMOzXQ9xungz4b19mziWfoCvwNkp26IGgCPv1y33B1xxb0/vKVE
	foWMuVMXUUh/4+wK5AsiWr1EMh8sNHXTReWZYhqev5gqHwRaDwzdVQqjM8A73OAWGs0ffIApin2
	4vUmP/lOBKEczlbn2bdaoMWsLmS6JeDDDk3hZfHjRmcEXa7UoY4FjLRtgpNivwC0J8J7OOEx7Yn
	VOERTn8l2BrEgcafjZ0hv4tZ/No4SInW2185pbrUgiU1n3DQvQOk44uHu6vOIufn6yPdIGOUol4
	P2yp1nv0KHwhQOlJ3Nh4rIJZuYgRTuGn02wu4dAjAV/6AJ/pfgHXdFXVqsA46zHRvFhcQwvN7uG
	ncLLc0xXz6v1Y1Eo3HYNMYGldMYMtZ4nXsYQje0E=
X-Received: by 2002:a17:907:9488:b0:c54:cfb7:892d with SMTP id a640c23a62f3a-c59ea82c13fmr1488623566b.32.1798627401246;
        Wed, 30 Dec 2026 02:43:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:18 +0000
Subject: [PATCH v2 13/15] scsi: ufs: dwc-google: enable runtime PM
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
Message-Id: <20261230-blazer-ufs-v2-13-e7a333deffb9@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Enable runtime PM, system PM, and power-down handling for the Tensor G5
UFS glue driver. Set UFSHCD_CAP_RPM_AUTOSUSPEND so the core enables
runtime autosuspend on SCSI logical units with its default UFS_PM_LVL_3
(device sleep with the link in Hibern8) and 2000 ms delay.

At UFS_PM_LVL_3 the core drops only vcc and leaves vccq enabled,
keeping coupled supply configurations powered. At UFS_PM_LVL_5 and on
shutdown the link enters UIC_LINK_OFF_STATE and both supplies are cut.
On shutdown, the child ufs_device_wlun driver's ufshcd_wl_shutdown()
invokes ufshcd_suspend() directly before the parent platform device's
.shutdown callback runs, bypassing dev_pm_ops.

Gate the auxiliary clock (aux) in runtime and system PM whenever the
link is not active, and in the platform .shutdown callback when
ufshcd_is_link_off(hba) and !hba->is_irq_enabled so a degraded shutdown
never gates aux while the shared main IRQ stays enabled. If runtime or
system resume fails, leave aux enabled until error recovery or remove
so error recovery cannot enable the shared hba->irq while aux is gated
(aux_enabled keeps later calls idempotent).

Register a devm cleanup action in ufs_dwc_google_init() (which runs
before ufshcd_init() requests hba->irq) so devres LIFO disables aux
only after hba->irq is freed on probe failure or remove. Keep ref
enabled because software gating triggers CPM clock timeouts on Tensor
G5 and hardware reference clock auto-gating is not yet implemented.

Implement vops->suspend to assert RST_n on POST_CHANGE whenever the
link is off. Resuming from link-off deasserts it through
ufshcd_reset_and_restore() and ufshcd_device_reset().

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 167 +++++++++++++++++++++++++++++++++++---
 1 file changed, 154 insertions(+), 13 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index 04c4cd624236..0bca8346eb40 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -27,6 +27,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_domain.h>
+#include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/types.h>
@@ -61,7 +62,9 @@
 struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
+	struct clk *aux;
 	struct notifier_block genpd_nb;
+	bool aux_enabled;
 	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
@@ -95,6 +98,36 @@ static int ufs_dwc_google_enable_clk(struct device *dev, struct clk *clk)
 	return devm_add_action_or_reset(dev, ufs_dwc_google_disable_clk, clk);
 }
 
+static int ufs_dwc_google_enable_aux(struct ufs_dwc_google_host *host)
+{
+	int ret;
+
+	if (host->aux_enabled)
+		return 0;
+
+	ret = clk_prepare_enable(host->aux);
+	if (ret)
+		return ret;
+
+	host->aux_enabled = true;
+
+	return 0;
+}
+
+static void ufs_dwc_google_disable_aux(struct ufs_dwc_google_host *host)
+{
+	if (!host->aux_enabled)
+		return;
+
+	clk_disable_unprepare(host->aux);
+	host->aux_enabled = false;
+}
+
+static void ufs_dwc_google_disable_aux_action(void *host)
+{
+	ufs_dwc_google_disable_aux(host);
+}
+
 static int ufs_dwc_google_init_mphy(struct device *dev)
 {
 	static const char * const supplies[] = { "vdd-mphy", "vddh-mphy" };
@@ -127,7 +160,7 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	struct platform_device *pdev = to_platform_device(hba->dev);
 	struct ufs_dwc_google_host *host;
 	struct device *dev = hba->dev;
-	struct clk *ref, *aux;
+	struct clk *ref;
 	int ret;
 
 	host = devm_kzalloc_obj(dev, *host);
@@ -148,9 +181,9 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 		return dev_err_probe(dev, PTR_ERR(ref),
 				     "failed to get ref clock\n");
 
-	aux = devm_clk_get(dev, "aux");
-	if (IS_ERR(aux))
-		return dev_err_probe(dev, PTR_ERR(aux),
+	host->aux = devm_clk_get(dev, "aux");
+	if (IS_ERR(host->aux))
+		return dev_err_probe(dev, PTR_ERR(host->aux),
 				     "failed to get aux clock\n");
 
 	ret = ufs_dwc_google_init_mphy(dev);
@@ -169,10 +202,6 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	/* Let the reference clock stabilize before deasserting reset. */
 	usleep_range(300, 310);
 
-	ret = ufs_dwc_google_enable_clk(dev, aux);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to enable aux clock\n");
-
 	/*
 	 * Keep the UFS power domain on across runtime and system sleep so
 	 * bootloader M-PHY initialization is retained (M-PHY init is not
@@ -191,7 +220,17 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 				     "failed to register genpd notifier\n");
 	}
 
+	ret = ufs_dwc_google_enable_aux(host);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable aux clock\n");
+
+	ret = devm_add_action_or_reset(dev, ufs_dwc_google_disable_aux_action,
+				       host);
+	if (ret)
+		return ret;
+
 	ufshcd_set_variant(hba, host);
+	hba->caps |= UFSHCD_CAP_RPM_AUTOSUSPEND;
 	hba->quirks |= UFSHCD_QUIRK_SET_IID_TO_ONE |
 		       UFSHCD_QUIRK_AH8_BREAKS_DME |
 		       UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT;
@@ -397,8 +436,29 @@ static void ufs_dwc_google_hibern8_notify(struct ufs_hba *hba,
 		ufs_dwc_google_ah8_unpause(hba, true);
 }
 
+static int ufs_dwc_google_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
+				  enum ufs_notify_change_status status)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	if (status != POST_CHANGE)
+		return 0;
+
+	if (ufshcd_is_link_off(hba))
+		gpiod_set_value_cansleep(host->reset, 1);
+
+	return 0;
+}
+
 static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 {
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	int ret;
+
+	ret = ufs_dwc_google_enable_aux(host);
+	if (ret)
+		return ret;
+
 	/*
 	 * If an earlier resume rollback failed to re-enter Hibern8 after
 	 * PRE_CHANGE paused Auto-Hibern8, the link is already active and no
@@ -450,6 +510,7 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.negotiate_pwr_mode	= ufs_dwc_google_negotiate_pwr_mode,
 	.pwr_change_notify	= ufs_dwc_google_pwr_change_notify,
 	.hibern8_notify		= ufs_dwc_google_hibern8_notify,
+	.suspend		= ufs_dwc_google_suspend,
 	.resume			= ufs_dwc_google_resume,
 	.device_reset		= ufs_dwc_google_device_reset,
 	.mcq_config_resource	= ufs_dwc_google_mcq_config_resource,
@@ -461,9 +522,88 @@ static int ufs_dwc_google_probe(struct platform_device *pdev)
 	return ufshcd_pltfrm_init(pdev, &ufs_dwc_google_hba_vops);
 }
 
+static void ufs_dwc_google_shutdown(struct platform_device *pdev)
+{
+	struct ufs_hba *hba = platform_get_drvdata(pdev);
+	struct ufs_dwc_google_host *host;
+
+	host = ufshcd_get_variant(hba);
+
+	if (ufshcd_is_link_off(hba) && !hba->is_irq_enabled)
+		ufs_dwc_google_disable_aux(host);
+}
+
+static int ufs_dwc_google_pm_suspend(struct device *dev,
+				     int (*suspend_fn)(struct device *dev))
+{
+	struct ufs_hba *hba = dev_get_drvdata(dev);
+	struct ufs_dwc_google_host *host;
+	int ret;
+
+	host = ufshcd_get_variant(hba);
+
+	ret = suspend_fn(dev);
+	if (ret)
+		return ret;
+
+	if (!ufshcd_is_link_active(hba))
+		ufs_dwc_google_disable_aux(host);
+
+	return 0;
+}
+
+static int ufs_dwc_google_pm_resume(struct device *dev,
+				    int (*resume_fn)(struct device *dev))
+{
+	struct ufs_hba *hba = dev_get_drvdata(dev);
+	struct ufs_dwc_google_host *host;
+	int ret;
+
+	host = ufshcd_get_variant(hba);
+
+	ret = ufs_dwc_google_enable_aux(host);
+	if (ret)
+		return ret;
+
+	/*
+	 * Leave aux enabled if resume fails so error recovery cannot enable
+	 * the shared hba->irq while aux is gated. host->aux_enabled keeps
+	 * subsequent enable and disable calls idempotent.
+	 */
+	return resume_fn(dev);
+}
+
+static int ufs_dwc_google_system_suspend(struct device *dev)
+{
+	if (pm_runtime_suspended(dev))
+		return ufshcd_system_suspend(dev);
+
+	return ufs_dwc_google_pm_suspend(dev, ufshcd_system_suspend);
+}
+
+static int ufs_dwc_google_system_resume(struct device *dev)
+{
+	if (pm_runtime_suspended(dev))
+		return ufshcd_system_resume(dev);
+
+	return ufs_dwc_google_pm_resume(dev, ufshcd_system_resume);
+}
+
+static int ufs_dwc_google_runtime_suspend(struct device *dev)
+{
+	return ufs_dwc_google_pm_suspend(dev, ufshcd_runtime_suspend);
+}
+
+static int ufs_dwc_google_runtime_resume(struct device *dev)
+{
+	return ufs_dwc_google_pm_resume(dev, ufshcd_runtime_resume);
+}
+
 static const struct dev_pm_ops ufs_dwc_google_pm_ops = {
-	SYSTEM_SLEEP_PM_OPS(ufshcd_system_suspend, ufshcd_system_resume)
-	RUNTIME_PM_OPS(ufshcd_runtime_suspend, ufshcd_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(ufs_dwc_google_system_suspend,
+			    ufs_dwc_google_system_resume)
+	RUNTIME_PM_OPS(ufs_dwc_google_runtime_suspend,
+		       ufs_dwc_google_runtime_resume, NULL)
 	.prepare	= pm_sleep_ptr(ufshcd_suspend_prepare),
 	.complete	= pm_sleep_ptr(ufshcd_resume_complete),
 };
@@ -475,9 +615,10 @@ static const struct of_device_id ufs_dwc_google_of_match[] = {
 MODULE_DEVICE_TABLE(of, ufs_dwc_google_of_match);
 
 static struct platform_driver ufs_dwc_google_driver = {
-	.probe	= ufs_dwc_google_probe,
-	.remove	= ufshcd_pltfrm_remove,
-	.driver	= {
+	.probe		= ufs_dwc_google_probe,
+	.remove		= ufshcd_pltfrm_remove,
+	.shutdown	= ufs_dwc_google_shutdown,
+	.driver		= {
 		.name		= "ufs-dwc-google",
 		.pm		= pm_ptr(&ufs_dwc_google_pm_ops),
 		.of_match_table	= ufs_dwc_google_of_match,

-- 
2.98.0.rc2.307.g244b56dba8-goog

