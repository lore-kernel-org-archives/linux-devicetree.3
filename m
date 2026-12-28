Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462543;
	b=Bc5qpH8wv5H3VqCB16hFF8EaFjD2rz7cezF+2nhH9w/1fKdIKrT5eih3liXonfMrwQnE
	 3ipr9KpZDL2Yd2OecoaMWCb1GZhBnEHwujvJ5kcW4iNvCwk9J/BBvsrsjynIbo4Aj1RjX
	 e3aBZ7wNlTX1r6KaGwdYrYwg+XzLnfCp5/fPWCXB+LitBp7GQUfAhYoshNeP9+5msq3pE
	 SGgnDAGihnGENYGXM480hU7EkTxrMsl+uAFG9raVsyo2vE/1XFUM9gp/ua2JYM7hTWUbq
	 QqPSAnsJdKDpczduf7kO87Uxzvj7DbT1b0MyxR+n/PwM4OowXLvzckJ+xZ5xYjUn6Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qLww2qneT7EKszy77Ue5bcOz3TbMzHqE1Nb4AtazEow=;
	b=GOVgbMdD6mKbs4rJAK0iyGeq0KUj1zTIBH+64/x2sNyMOd5duNSefcUhkThHeMTnwvER
	 eeU9isUhdqOqq1yL+7gtM9GeB9AH0NOL7ZcBPYZdpx/SdlffzvznoBpuR3vHt/2pvohbd
	 J63Caw3V46ekqb7fPcI3pZ8fwq9EFVwkfO0JUEHC9jklrQyd2T8eYTplV/4KxykdoWwAF
	 tCaUyTLD1ihFuX+G2Yf1Fo3POPpBiN850Q5JTL2KBGxxIusTmFuJ4Iiw6GtKAMWHx/h5F
	 MXksCohAzFWra8atmJNVlYgC/BzeujpWJ8GcPrQxx+p/W6qzpNx6pX170pvbMuj5eFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/81bxy3";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1D4606A6AD
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 12:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1D4606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/81bxy3
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so45294875e9.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 04:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462541; x=1799067341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qLww2qneT7EKszy77Ue5bcOz3TbMzHqE1Nb4AtazEow=;
        b=X/81bxy3J8GpnJmozctmhRy8bMa2C3PONBhaB73zwbt2KTEp2b7Y+6yo0rEsbxh0as
         KYeVZD78Rny+3nc6JuHHR9Hj+DlnlBYzcEMlhIxiL9qPKDfw/F4ap/Oj2geXbI8nRFI5
         LmL71nSUYmZfdjmuJhvoKKMONA3FJKWKHrwx5alrHFYpk+7kacR4z0Qmk0EXERUVl0il
         1iBuhLHn63ynojBybyylV8pcfDAW9mhou1AnbHoaD8+fVbIoIG9uBjzXfaqJb2XgsX8l
         ppZrtLz1/Fsb1MpP3T2eM6fD0bYAvBsivO6wK0dKOkMfZsDokZf3kDFKNZfq6d5CTiHB
         endg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462541; x=1799067341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qLww2qneT7EKszy77Ue5bcOz3TbMzHqE1Nb4AtazEow=;
        b=k2vTQU2bQNt6ZAIA+wKDfkxSfoRZWATVwlkwKH+SwPChBrvaKrqCqr2Tu+0U7LFMvf
         V8ZO3rYAXt7xtzG5u7xAyAM1wjPPQMmodWXmorO7fSBj4qw+xLvdyD5SjUOoO3XEVqqz
         7sN3hmb0ei4gwcPjhoupfZiLzhSfpeyFS4y69MQSH2BnQKzisKGj+jL3l2fycwbp9RCW
         nilOkbEXI1/WT6mtyANsadZ/yn2J5afzhXMlVQQKe/vScVdGkL+TJujzrq3Hstdikoij
         aMcKWma41pohixst85TPxAoeKjO8xtkLZEA4ezjsPx9/rEA2NRjHmNFpQ35HYRk75cyH
         EgiQ==
X-Forwarded-Encrypted: i=1; AL+hErFusK6YsxRqro4sy3q+MJJ3sukLeCtGnyOd20AHfR1zfSCqd1w8elJRqtjNxWypHAOY6r5duOQPWbS1@vger.kernel.org
X-Gm-Message-State: AB4q+uGzKrbiKEVUnmVagLCPZ3rLx1/VHyqRty0O6y4IvcBcFQSBSKxa
	1LnAg7hqgA/jVJZLKtwkdRXbQt1jYTtsS6qRfateD9ZUfpQbQAZRTPvY
X-Gm-Gg: AZFdTZc9VnIHKx1VB6JC7eS0wmmZU3aeTdU3A81sGYUeYlzJTo7GPt8y4etN63M2s5E
	kpd/46tOhI9/2jLxPB9UROVeeu+RDH2kZOY4/CuTMBbNc/3ZDYklqJY/8z+CH4TWglYfHT7Ppip
	27RgP0Qr3UbNKEa3eeLd6XS1nE/6Jr2irSwrNAv3WY/gPw85+98YWJq+inir+4Za5IrddYmITtZ
	edE3jMo2CHWARCsJVjc317SobdcgBPpdq/dBlZaypmgfHCs6Q+5mUBeIdHXTtBlVflD/KCYI9B7
	1+APCCA0A5CaMtzoIpbh44UyqCkJ2hPCwO+1XwWstQJNLgfZ6mS8MQoqAkBr/1DQGA+TBlLSPym
	zyK/TuA3pLYh4AGNcx7si6k0zVNlHXxltlSna5vaDpDqFOqLV5ScsCd3zQlk2SCoBrNoX2LjTl8
	YojI86l5jYXDJfGux0xu42EaTMiAAOJJRJBUrGeVLqSIx6fx1NP2YF0G38enwMerwAwDnlP+gz5
	QaUSuyELUmnM+gWh+k5JaHsGc9EKAbxwcYmhzr4kZSINtO2wByYlTwsgSMiHbo8+JoyROji8C60
	AGXkF0Yfdd5Q3j+Bif8PSSUBiftWl8NpywH55TVgwuSF1NFLuhfCje60cvviZJJVEtmgKpDubs4
	0h+zcjWvNTLKkv9X/pE/3LZ13CQEi9lCTZ5TmOyqZ3hxNoQyBT86LcUr9lcTTlZrnXbjz3hjZv0
	HYigHAk+19f1S2rRbwTgwTW6W01Z/R86F0k+QJp9jP8KHVUNIzo7zNjyo=
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr295570785e9.11.1798462541056;
        Mon, 28 Dec 2026 04:55:41 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:40 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v5 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
Date: Mon, 28 Dec 2026 13:53:55 +0100
Message-ID: <20261228125528.482525-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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

The CPU devices own the CPR domain attachments, but the cpufreq
platform device unregisters cpufreq-dt and detaches the CPUs. Without
a dependency on CPR, removing its APCS supplier can leave cpufreq
using domains whose backing storage has been freed.

Link the cpufreq device to the shared CPR provider before attaching
the first CPU. Check the supplier state under its device lock so a
concurrent unbind cannot race link creation. Request a new probe when
the provider returns.

The CPU OPPs require CPR voltage votes. Fail probe if the CPRv4
driver is missing from the kernel or the provider is disabled in DT.
If the provider has yet to bind, follow the same deferred probe
timeout policy as the generic power domain core.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- Check CONFIG_QCOM_CPR4 and reject a disabled CPR provider node.
- Use driver_deferred_probe_check_state() when the provider device
  is missing or its driver has yet to bind.
- Explain why the supplier state check must catch an unbind in
  progress before adding the device link.

Changes in v4
- Return -EOPNOTSUPP when CPR is required and CONFIG_PM is disabled.
  The provider cannot bind in this configuration, so deferring probe
  would leave CPUFreq waiting indefinitely.

Changes in v3
- Introduce this patch to detach the CPUs before CPR removal and
  reprobe CPUFreq when the provider returns.

v4 https://lore.kernel.org/r/20261224164554.970498-5-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-5-robimarko@gmail.com

 drivers/cpufreq/qcom-cpufreq-nvmem.c | 58 ++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 74abb3f47081..1b9b8c154a50 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -16,12 +16,14 @@
  */
 
 #include <linux/cpu.h>
+#include <linux/device/driver.h>
 #include <linux/err.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_domain.h>
@@ -55,6 +57,7 @@ struct qcom_cpufreq_match_data {
 			   struct qcom_cpufreq_drv *drv);
 	const char **pd_names;
 	unsigned int num_pd_names;
+	bool link_cpr;
 };
 
 struct qcom_cpufreq_drv_cpu {
@@ -471,6 +474,7 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.link_cpr = true,
 	.pd_names = (const char *[]) { "cpr" },
 	.num_pd_names = 1,
 };
@@ -487,6 +491,51 @@ static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned
 		device_set_awake_path(pd_list->pd_devs[i]);
 }
 
+/*
+ * The domain attachments belong to the CPUs, but this driver tears them
+ * down. Order its removal before the shared IPQ CPR provider disappears.
+ */
+static int qcom_cpufreq_link_cpr(struct device *dev, struct device_node *cpu)
+{
+	struct of_phandle_args args;
+	int index, ret;
+
+	/* The CPU OPPs require voltage votes from the CPRv4 driver. */
+	if (!IS_ENABLED(CONFIG_QCOM_CPR4))
+		return -EOPNOTSUPP;
+
+	index = of_property_match_string(cpu, "power-domain-names", "cpr");
+	if (index < 0)
+		return index;
+
+	ret = of_parse_phandle_with_args(cpu, "power-domains", "#power-domain-cells",
+					 index, &args);
+	if (ret)
+		return ret;
+
+	struct device_node *np __free(device_node) = args.np;
+	if (!of_device_is_available(np))
+		return -ENODEV;
+
+	struct platform_device *cpr __free(platform_device_put) = of_find_device_by_node(np);
+	if (!cpr)
+		return driver_deferred_probe_check_state(dev);
+
+	/*
+	 * Hold the CPR device lock until the link protects the provider.
+	 * device_is_bound() stays true while the core drops the lock to
+	 * unbind consumers, so check for an unbind already in progress.
+	 */
+	guard(device)(&cpr->dev);
+	if (cpr->dev.links.status != DL_DEV_DRIVER_BOUND)
+		return driver_deferred_probe_check_state(dev);
+
+	if (!device_link_add(dev, &cpr->dev, DL_FLAG_AUTOPROBE_CONSUMER))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int qcom_cpufreq_probe(struct platform_device *pdev)
 {
 	struct qcom_cpufreq_drv *drv;
@@ -572,6 +621,15 @@ static int qcom_cpufreq_probe(struct platform_device *pdev)
 					    PD_FLAG_REQUIRED_OPP,
 			};
 
+			if (drv->data->link_cpr && cpu == 0) {
+				ret = qcom_cpufreq_link_cpr(&pdev->dev, cpu_dev->of_node);
+				if (ret) {
+					dev_err_probe(&pdev->dev, ret,
+						      "failed to link CPR provider\n");
+					goto free_opp;
+				}
+			}
+
 			ret = dev_pm_domain_attach_list(cpu_dev, &attach_data,
 							&drv->cpus[cpu].pd_list);
 			if (ret < 0)
-- 
2.98.0

