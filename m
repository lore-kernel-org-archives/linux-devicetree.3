Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133142;
	b=X8qSfDKbFg71Ovxdr3veiVf2XVtZjMwyLqKrGNQtlarXGe/JGB4SX8GDvOZQ6igCNZ7I
	 t2hFEUIS6mdEpkkF4iz7ZFvzC+i92Hxi9l78nGIBeu+9CXg6Qhh2Dl/C2fluGBXKW4dFq
	 MykIPJJTE8eSX7pdMp/xJTpRkw087/H1LEpQ2lhb0WZTaUXxPNPVVVEqsfYiVYF+XUEzm
	 Tx8EdcM9NqNLq6/W4vzmjTTgk97oOfcjNUkqnm5X+SSEI37HIFsoG/1cSaKSh4f9u7EST
	 sej1e2SZ+WXT/yCzAPDOJQGiWK5qgTgc2a6XYQf/sH6uB0hNYM/CJTL2Lazotkt7XTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RDBKIVkXKYLRAoZHBaBmQfYclAHv2hjf9weDvDDeI8Q=;
	b=Tshbplw6fFpLBOKEhGzvRnSXhalyKi9BE/VXHWxo6bzoFr70wELATK7iOMn0md7GYYgl
	 AyC0WnfjfI1z8ofmvis7xti96spLNnv30Ohy3f8YBsmiIoFYE5Ldmb3/lsvk/XQb1+jSO
	 CUK0xW11PLdj3qinksr7E95dq7NZyBRCJVzHK9kRSQRRwRu2tuS7UpO0J6vL3zJgbDer/
	 HSCzwJzSTA7XAXhz/gwuhVBDdo/eYZF5dZSR9ch+r3iZ1dzW59U4MJDIGIj63zvTTZ0Ts
	 WJQsr0FRqfFpGXQ3bIBLORSuASKcg5pAEOA1pw3mZkScsHACc2dQneE0e96lYAPI/3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qwADozuk;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F7A606A32A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F7A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qwADozuk
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso16277651eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133142; x=1796737942; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDBKIVkXKYLRAoZHBaBmQfYclAHv2hjf9weDvDDeI8Q=;
        b=qwADozukbm+Uc1roHjXcV/IgiMzAIIfzMLGS+OHywpuW+J73srArl9HK2b6ZbW7opG
         QmgwC4bpOz6H+xtyGGeZzueG4JbuvfjaY78U7dc7xaU4X7oNOm8sNsZWjMowhmyknsOu
         m5yDJI3+V+jbtWaYCv4YTXLbea26ozFU6rUL21nMr/KxSQqqw/8U8KxCi4oXPptNwYs7
         otizh3tN/BwIbI3jREBNQlAKBzSq1Y6szxkauZymSNMmcP1cPSEo8WVqIp1ymOwUV15t
         mJj1dzPk4+umHdJK7/65ndE36RpjQN9cxc5cCPVIuHM38PiOGQeTR4wDUxUc5fiM4Kkv
         aYqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133142; x=1796737942;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RDBKIVkXKYLRAoZHBaBmQfYclAHv2hjf9weDvDDeI8Q=;
        b=n6LcxwHIyBLlkuFQ7ifwqNeKdWZdjaQxtY5KvJ3mBj8b7jUOtsLqrUWHZ2a032mkqt
         dtZkPR3VXr0cXJi+bBoVE0pUH89NzbiYlb7KxmmsK/J0fhWlRdDZvpUFYJWUO+ns4Ugg
         bGpUxHEUdSb+NwLFXtrt7+OTFIKDcDfL66FOjduipSTc6SLXGZyvhCp7P6ct3bltIBDs
         rJy25nT3OJBzzNXAtT4ibvSQBw+u7/I/AXPS59ilQxPldyR6IRYfsG0nfbfhEZLMUrph
         UtWhi1Tj7uhHpjzS16GVhVFwVsTnEG2U6RQ3RRdO+17d0tNrYgQ6J/p2R3PK4uf8b+8g
         7Nqg==
X-Forwarded-Encrypted: i=1; AL+hErEPhYXfZtiKF5v0y4jKQN3KW8MWycUXyCNJBGNXaSVZeVYK/SxQhXhw1yufAqnKPNlMSH5f4ZE5Lbc6@vger.kernel.org
X-Gm-Message-State: APuU4Z8+iYK8I6iCuaf5z6ipOHqyUpMs4bgAmCGXaYl74EMVKWdVNfvZ
	8XDvv2d/No3+p3RARfrGbu8qv0z5V0m/PNpGoSNR44AZy9GufxO5hrrY
X-Gm-Gg: AZFdTZfz/9s+7iz6eKsqZ58L/UFxxQ+sopyQz4ozRX/kbGM9aAS7ihuQ1NRatNGCbyQ
	HgqGDvNynuE3ZTpw+QsHiBDL7WW+7mA0bX9aTAi0jgfrq2RuLBnZz24m58N41MahNxQ/jhiaMcZ
	VOnyqEU4nJX8M77VV8y/IT10F4WQp8TGEkGZt4sqHZHu2fPLoFA1Fugvg27068Jcn5DK44JUJfT
	n5OUfHGk5tnVcqosii2WQjJgK/SzB2FoyKPYscvkHF1hYFoH1ybJgAidX9+mkW1olW5wXb4uuTU
	glgcK8Q/TGtiK57JRlv6JDBpEaYT90/FmdIqaHZ2xP0hFClq6X3MKloYxFSslbMUsDfgRLQQb/2
	Heep2pSbWGviu3RmmrF4H+OtjbqsG34Bnxacw3xqebABEgYz67cFyz28+lobIJqWk0wdmDdALtr
	dvNlKvPlapsr3Ehhk23Lzi7FqbR5BwiM88n6jezJMJ4loyGQraTcqjP6SW5CZSfMZhGFn33oIRT
	cXagALumMHZ/67oTkhFzBfCPVROItv0Q9U3YvHG5laVWZZTXnP00PObA6KmlXZO4xvDZ/SgPrP+
	Zq/ZrEnrDo+atF9c+Gzz3DE+U0QWxQPW/J12AacZ+PgSR6IPicVxT63ogKp0l9vWz2/qBd1//2K
	rnI6IYMk=
X-Received: by 2002:a05:7301:d813:b0:386:8bd2:da35 with SMTP id 5a478bee46e88-3868bd2dbe9mr33861863eec.5.1796133141456;
        Tue, 01 Dec 2026 05:52:21 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:21 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:39 +0000
Subject: [PATCH v17 3/8] thermal/qcom/lmh: Switch to match data for SoC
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
Message-Id: <20261201-sm7250-v17-3-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=4287;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=BMNSit8F5LcAhVgn4e8o4yk/Hxl195RzEzzfMoC2p38=;
 b=9Od/I2FjOr2tdw8nstSURwaRzgSAQnZ8dWtge4N5how4evs5KFDeIbMlLr1vbUwW/LzKrw/B3
 RLScVGP/uJPAXzYHD+m/svVBF/yUOv77ZT1lxLfRJerXofGD2uYrB2a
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

