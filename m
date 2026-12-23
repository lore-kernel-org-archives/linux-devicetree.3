Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057895;
	b=AZ37jBzVSIhJOFstq5yidHMZGCkmr3HPEDHJL95CYnmz6kWvK4yEXh79oDL2s36EzJEg
	 emIcsqAqpMP100chKCIW8d6d+GCiItFpnMxU6SPI/E6ZP4U0RCRje7BJV1n82kvX+tHjZ
	 sNzFJb79ZhW0s5ebrLzbzUS7fYR1dO1WwK1ZqPoFbnqxAAzt1GNxjcsvAHdECb8dpQqpj
	 lFE6xljE6LA+cl/l1C9jQAhE08E45dKDWReGPgvss7+izajdBs6X3srkhBoTp/xSA4knl
	 eR6KgeIHWtVKhC2oKCBtGtZ4cI5nVSQLkT+Qm444dUuDrW8NaQEZ/U1GnrmUX1fPLKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0SxXqvwvjejDX+KhAI3v63PRNQQ2KsUyz2WgZQYvl3I=;
	b=r2omHu9ESk+quQ6NJ5woH2mfy7NT5laje18cJ+0kk02EDg3i/v86E2i/kWajVL/hZJPu
	 SyBR0xlHNCuVvcoj2rpHJi7sq459tazOZpJyU5bzlSOKlyIjIV+FS5lsqG3C5NutgeSeI
	 AW3x+GNYz0rC4OC26lqAF+4LxdBc6M6LHK01Un8L17a/so44qCrtzAK+MoJCijlC2Gn/Z
	 B0E2fOSQigTdFR9VTXI2CitR7P3zENCZ9rYEz5qTuJfABE9qzbAp7J7XlddLW6Ihs77mh
	 Exz06hjQ3RrWj0uWX+yCHLlCwSzirL7+QikT5ykokEuMXWfuvyK21hqtnQptaNnzUFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PqbRR0eo;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522F760A260C
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 20:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 522F760A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PqbRR0eo
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so1371555f8f.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057894; x=1798662694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0SxXqvwvjejDX+KhAI3v63PRNQQ2KsUyz2WgZQYvl3I=;
        b=PqbRR0eoeOymrv9uMK6X0bVSfzcwc4RZcxV/7XnNYopN7DfwMf2foBu26BjO31luB6
         VsRnnnBKMWq7/QrJ4nuHk3j1l3YDFLh8y4St5Qf+aVo9tNQzykViCMiIxcYc/JDar0uD
         E5ZCJ6pNYTSx9Y4yo7vdczUeFIs0wU4Ec57QJIunObSSt4jh+o0aMaD1lGB11QPbv0z+
         2Sh7ESDLuOuCltc2ubZpkKcgLf9/+2aR7dmkjVRyQn7ECIz4U+7ifnr5RLdEXMXBM9gi
         8QVBDz9PZYHT5o76hPoV/UN8+WiBwCrkK6qu4zjrKWgt2HPMbcoI9OiOaMirWXaz0nSC
         sV5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057894; x=1798662694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0SxXqvwvjejDX+KhAI3v63PRNQQ2KsUyz2WgZQYvl3I=;
        b=bWtLC9qyoaunItfIJT7Y60TcoV0m1Cg84N4WPNuA+q9CGP9/huU3PBce8skM33fXc+
         xn5taBWxsD/VNJik2kSY7G5NaOj8nk4sdx/Ms2c6ybuo67swCO4g4NWoS0gX6IBSTPRq
         0DiVmdJCA1l5FLT+tAi0ihMa5L4c843TkDlT1pFoRISG4hpiSTemY12+aWebZxlyIGua
         zEmEW1CPQZavL+2YEyDikEGGcKBg8nNsbzrT9qVntoBm6Op51qf+7vcehmaSqwjW+7gt
         EbpCrQA2J3FRH7RjMIrSLHoSNweR5JNo/3OYUglQGZe3wBbTAmnPUiEb1VYdBj5pUPGK
         8NwQ==
X-Forwarded-Encrypted: i=1; AL+hErG2pBfQV70Zhjkqu4obVRL8LbiGmpBcYSS9FaqP+BNBCON6iNHnkWy6G5luVjJ21H68aGj7DvnnueTx@vger.kernel.org
X-Gm-Message-State: AB4q+uEpDyMTeN2J2usVPGdVgU7vdxjnoXFbaEx57PjAli0GxXMO0Tyq
	5e9tukXSggqSGpvqPXiehr+sCcPdBkLF8/GEe70umQ1+0OCTdPVdzU6C
X-Gm-Gg: AZFdTZflUQEbugUb7lGFSdsYwddaFeSyK48GAFE3FQilfZDKwn2yPU98+p0jFshnQrd
	hgNnbgOvPi/RpsI8E3qfQuko53crXlB2BT69D104wwrbrcu0PORWg7NEimJyVjQckeRGqGuKAKu
	o7dd9+5DTSzeK3Jb9xIKG0ulaPkSc5LUO+I4zRlVl+hsgfwUM0H39vLkX1T06Mkg96LU0GfGDyP
	WQIiWGsiLXwsK1lSmNJv+Q741IfYpUmL5XU0Bx3oqe+QVk86OgGrmQCE0FNh7ai/W5mca+PFuiv
	eGQHtoonuhsjyKMcYlvoVWVu/i6994vPJxHTbRXnQWoVyyXsEku0jckPyEYcRUfy35Ldsm9cwXh
	C6CpesUo+Nt5EF8HC8hebtqFXq9dBYlJwjJQsPbdgptATkx4whgmJUgzPht4X0p2dL9kjDwmaUG
	6CyQZXWCS7raqj1NiVrDiI7UWutAtjebHRtwxyBXWI1bjzNvi/4/ExmiEnePENwM5VtcMiPs+9c
	YvdwPzK+jbm18HFcjVtWadc6RYOTl+1LsfFgLrVdgBDMaTg6hvQcpOD9CW0l7Fjfi8pqOfUXX3H
	JAspaLYA0OFgOav/2TXku87oJnEvnvCMWnJzuYnVNiLfA9/+D2GgG3AEkE+i44oQ/x1jWsswIoE
	LFkNv1GAhxvjftarC80R8fnTZQYUzbZ9E+kGjUSGANl/ELfQxwaAj81ZOz0U37Cyk97tVOo0dPx
	Uag+nmHQCBSEgUFXyQcpXFGHlULG9qv9k/wQS/0cz3f8o6PDY+/fcgOUvvAmARjBlHov6sfIcJ/
	fjK
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr11291945f8f.3.1798057893654;
        Wed, 23 Dec 2026 12:31:33 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:32 -0800 (PST)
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
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
Date: Wed, 23 Dec 2026 21:29:55 +0100
Message-ID: <20261223203117.1652562-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 drivers/cpufreq/qcom-cpufreq-nvmem.c | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 74abb3f47081..0488cceb7ee1 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -22,6 +22,7 @@
 #include <linux/module.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_domain.h>
@@ -55,6 +56,7 @@ struct qcom_cpufreq_match_data {
 			   struct qcom_cpufreq_drv *drv);
 	const char **pd_names;
 	unsigned int num_pd_names;
+	bool link_cpr;
 };
 
 struct qcom_cpufreq_drv_cpu {
@@ -471,6 +473,7 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.link_cpr = true,
 	.pd_names = (const char *[]) { "cpr" },
 	.num_pd_names = 1,
 };
@@ -487,6 +490,40 @@ static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned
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
+	index = of_property_match_string(cpu, "power-domain-names", "cpr");
+	if (index < 0)
+		return index;
+
+	ret = of_parse_phandle_with_args(cpu, "power-domains", "#power-domain-cells",
+					 index, &args);
+	if (ret)
+		return ret;
+
+	struct platform_device *cpr __free(platform_device_put) =
+		of_find_device_by_node(args.np);
+	of_node_put(args.np);
+	if (!cpr)
+		return -EPROBE_DEFER;
+
+	guard(device)(&cpr->dev);
+	if (cpr->dev.links.status != DL_DEV_DRIVER_BOUND)
+		return -EPROBE_DEFER;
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
@@ -572,6 +609,15 @@ static int qcom_cpufreq_probe(struct platform_device *pdev)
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
2.56.1

