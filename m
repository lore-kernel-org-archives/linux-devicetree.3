Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534155;
	b=Kl1vpo7zW9T9Qxhg5rllnuiKj02eih4ialc5Gfe0vo9usvxnr0btSk3Ur8VpxGEeUFdM
	 QvFzOcB0d5XM9LlyLBEHzBFIXWdQhZZTjqnCab31w6qriDT6S1zpb2apDs6pU5AUgDHPD
	 DNlMszz7NoyXMVsBbjd9WXRRnw0yjslCT3D30w+B8fbwoOepDaH6Iz3ihkfZPKiM9NxUJ
	 PX4TdgK8dUSV2YHoCj0B3JWz21rgtoHYpxksN4VGl0lm4/Q5SXscxM6CzTw5mVEHNzIG/
	 jUCngtl7DCdLF3/vYQ0bAisrhWcw0BAhfimvWUVv+nK+OnWNkNv7XbC26eLTUM8+mgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mE46eg++iQnLcHnQJonZypAHeeGuI8kZOyWItr9fyVQ=;
	b=t4QHhbB0maAqfWkoap06ug7HZG6fObglN7JuRICHzzJpDLtn1V7IUy/iUX+eartKqBo8
	 SMOZiB1lOZ70TXuShxbzGJ7EmUoJrZBkYch3qPzUoXcMNTbt5U4GaGQHn9bAS3a3M90NU
	 6OIL5m/cv9Ii6qEmWBq2k7Vceak63RrR95KWhHA5KxMBx17ebWCvmeMSsylhjEOZMuyzp
	 fD1okQ8vdok0/oqDtuvh4CWm03C6JpoZNrvWe76WA1mh6OqGxlpBM6KtrI8ryXit8EzcF
	 AUls8bTDgMTKIX1z+yoqwC+T6jXYEUPmCADOf6OdRjvuVbcvf4AlSIxdYOOsw0EESjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIF7v4HX;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F489606A337
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 05:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F489606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIF7v4HX
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf7625cso2840496eec.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 21:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534155; x=1797138955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mE46eg++iQnLcHnQJonZypAHeeGuI8kZOyWItr9fyVQ=;
        b=pIF7v4HX1hbsG+cSjrj30EZ227A8adRvCttMKCaOibQqG/OgGM2lQog2k7OiUrcxg9
         9M0/VHn1JGLQ1wBBuUZ8Jc+/5HtLqw3K7KYAvG1w1oRq41HP48AMgTZ+Uh8FzRKUKAKG
         XzhTOs6Frcpg1KS0M4JBXYsk35c2TEYDUxDxRfXY7edlKyb1OrrpMC2Z2D6vlP2sN2wq
         MYpjODn47i66+1lH8NYpuySmQdCPrz7y9uGvel+lWljHOD3TxeYBJcFvRjbsnvQkQM9+
         2goT3zseGPUKCsa56q3Flzg6zJ/Fzu3WwHU8cYagnp+hNbszMQCBsY5vziG0Xwm0ETxl
         tIsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534155; x=1797138955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mE46eg++iQnLcHnQJonZypAHeeGuI8kZOyWItr9fyVQ=;
        b=SC+R00pXvv6Y8YXZN0OYpac/3Yizyi0ZrbS+xYON4LIHChNvnTUzremTAkphB3FsMn
         3sU7uTg2Wd3WJGJBD+bEaP0mymKfpF3uD0g6F4ft6BgF33LIJWMEKzRzRdSlcaQLinZh
         IRyXd5mPYrfCmcpaX1zeQOGYZuEiGnr7Q3XKRZByODN3EgfvW3xsR6fj1WE9hUr9FsFa
         h2dTfYH7EZNkM2mZAi9Ip3b9VoHxBzHcqe5KdnOxja7guT29J6bTkntCzTlMsdR+DeUo
         wCE3FwikgRAPUt+JYV9nigptUuY00LhhOQ1A42NkCREdDyFIWhIQGv9lNZwXoJECuKAM
         0tRA==
X-Forwarded-Encrypted: i=1; AL+hErEbXZYOd1g1A4CEFjj0/WuE9oMuPW5OgO9ExKWVZ3wrmq/fMXt88T1iPv6IouQ2X/qMQ77eMs/9GeJX@vger.kernel.org
X-Gm-Message-State: APuU4Z86/C7rFqZ2QWBv9IfSV+D2fK7bBQRA1Q054mB6w6GudVDWApw3
	zr4oUB+W+nUxNxqObVdlolFO2vuYi55CgtXsclNUFj8NeOk1eLgqSIX6
X-Gm-Gg: AZFdTZeB9zcilttjN+kIK+wccjSzRf0Il++bGfx2e5/4Q5vLaDqJwWf2e2JoXiz96Ln
	ac7K1LIJkXNxgi0Hg1E5fSbEyv02n4tQ5UwCgfIGriZC8s+Jo/iLytMu1q7WE3d6nrDeo7AbPp0
	uOM5UpixaANkIcwuC2Ua0SVeWPdaXm/H45e0RH+sv9qdR11KnD6rmVl5wcMRrUxr12gg7nhc6WG
	2SJafKIhrGm0xAb5UPVA5tHpS+BcraGmJDP93s+RlatNajKp2MglGsabG2WvgHzWCv7ZnaR+Pvr
	Qo+1e3mOTHnDmADqRng5eg7h3Jn7mIa0X//GCg/7DY7omkJ0f1a3k2/gU4QofE/d43Mr6IV/bh/
	BB+RVQAkwQSDlY1KBGP5vo8mbWhohQcSafjSa9DS42Is1MOIgsnYtNe67OagKFxaMZRVnyeOPF/
	V7HPTSsjbCWd70YLbPCqNHrzTQs0EmcggzWOCyXjNcU4gGqd+dDVMLoWHZ1C3wDHasQ7cZGqG7g
	2WS5x2Z9tnlBPWPTFDPFGApW8O4tgWvp+i1uYiQ8AsatwOz/7D7O4zNAxjA0hCGggr2420jI5I/
	IB84ogf8jroIlPENot5tcLMJTwXV/0gxdlX2vsqpHVCShe2HRz5iW5phj1LpGxT2J6BVyi1rXbV
	iCnvUbfbWBtfuNe+V6F1MilQIjplt
X-Received: by 2002:a05:7300:ed85:b0:386:a728:6c12 with SMTP id 5a478bee46e88-3875212ba66mr9206953eec.8.1796534154666;
        Sat, 05 Dec 2026 21:15:54 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:15:54 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:14 +0000
Subject: [PATCH v18 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-sm7250-v18-3-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=4329;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=pYgGrTQtJgfjDRctlnLDyUAM9H/s6UZqCsbmoJo8YDs=;
 b=+oqzL0TTZzK78Oc2SDHfnsq1srWXlN9cD/idDhx/GynSIgmgnw4fSqpshbF/t8T+J0+GV9Is/
 AE+TEGsbazdD/gBX+Ik43whx9h3glbPQmNsj8NDLYsQkVuBi8dkFZut
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

lmh_probe() hardcodes the mapping of logical CPU IDs to LMh hardware
cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4 maps to
LMH_CLUSTER1_NODE_ID.

This assumption only holds true for 4+4 big.LITTLE architectures like
SDM845 and SM8150. On platforms with asymmetric cluster layouts, such
as the 6+2 topology on SM7250 where the big cluster starts at CPU 6,
lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
not register its interrupt domain, which in turn causes dependent
drivers like qcom-cpufreq-hw to fail or indefinitely defer probing via
fw_devlink.

Address this by introducing an SoC descriptor structure (struct
lmh_soc_data) and an explicit mapping table (struct lmh_cluster_map)
associated with of_device_id match data. This encapsulates both the
algorithm enable flags and the CPU-to-node mappings per compatible
string.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 drivers/thermal/qcom/lmh.c | 63 +++++++++++++++++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 15 deletions(-)

diff --git a/drivers/thermal/qcom/lmh.c b/drivers/thermal/qcom/lmh.c
index 6bfe25021..d796fbeae 100644
--- a/drivers/thermal/qcom/lmh.c
+++ b/drivers/thermal/qcom/lmh.c
@@ -94,19 +94,53 @@ static const struct irq_domain_ops lmh_irq_ops = {
 	.xlate = irq_domain_xlate_onecell,
 };
 
+struct lmh_cluster_map {
+	int cpu_id;
+	u32 node_id;
+};
+
+struct lmh_soc_data {
+	unsigned int flags;
+	const struct lmh_cluster_map *map;
+	size_t num_nodes;
+};
+
+static const struct lmh_cluster_map cluster_cpu04_map[] = {
+	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
+	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
+};
+
+static const struct lmh_soc_data sdm845_data = {
+	.map = cluster_cpu04_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
+	.flags = LMH_ENABLE_ALGOS,
+};
+
+static const struct lmh_soc_data sm8150_data = {
+	.map = cluster_cpu04_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
+};
+
 static int lmh_probe(struct platform_device *pdev)
 {
+	const struct lmh_soc_data *soc_data;
 	struct device *dev = &pdev->dev;
 	struct device_node *np = dev->of_node;
 	struct device_node *cpu_node;
 	struct lmh_hw_data *lmh_data;
 	int temp_low, temp_high, temp_arm, cpu_id, ret;
 	unsigned int enable_alg;
+	bool found = false;
 	u32 node_id;
+	int i;
 
 	if (!qcom_scm_is_available())
 		return -EPROBE_DEFER;
 
+	soc_data = of_device_get_match_data(dev);
+	if (!soc_data)
+		return -EINVAL;
+
 	lmh_data = devm_kzalloc_obj(dev, *lmh_data);
 	if (!lmh_data)
 		return -ENOMEM;
@@ -139,24 +173,23 @@ static int lmh_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	/*
-	 * Only sdm845 has lmh hardware currently enabled from hlos. If this is needed
-	 * for other platforms, revisit this to check if the <cpu-id, node-id> should be part
-	 * of a dt match table.
-	 */
-	if (cpu_id == 0) {
-		node_id = LMH_CLUSTER0_NODE_ID;
-	} else if (cpu_id == 4) {
-		node_id = LMH_CLUSTER1_NODE_ID;
-	} else {
-		dev_err(dev, "Wrong CPU id associated with LMh node\n");
+	for (i = 0; i < soc_data->num_nodes; i++) {
+		if (cpu_id == soc_data->map[i].cpu_id) {
+			node_id = soc_data->map[i].node_id;
+			found = true;
+			break;
+		}
+	}
+
+	if (!found) {
+		dev_err(dev, "Wrong CPU id %d associated with LMh node\n", cpu_id);
 		return -EINVAL;
 	}
 
 	if (!qcom_scm_lmh_dcvsh_available())
 		return -EINVAL;
 
-	enable_alg = (uintptr_t)of_device_get_match_data(dev);
+	enable_alg = soc_data->flags;
 
 	if (enable_alg) {
 		ret = qcom_scm_lmh_dcvsh(LMH_SUB_FN_CRNT, LMH_ALGO_MODE_ENABLE, 1,
@@ -231,9 +264,9 @@ static int lmh_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id lmh_table[] = {
-	{ .compatible = "qcom,sc8180x-lmh", },
-	{ .compatible = "qcom,sdm845-lmh", .data = (void *)LMH_ENABLE_ALGOS},
-	{ .compatible = "qcom,sm8150-lmh", },
+	{ .compatible = "qcom,sc8180x-lmh", .data = &sm8150_data },
+	{ .compatible = "qcom,sdm845-lmh", .data = &sdm845_data },
+	{ .compatible = "qcom,sm8150-lmh", .data = &sm8150_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, lmh_table);

-- 
2.43.0

