Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128747;
	b=4k72SQhFNL13bxUze2qTNnFauTrI6nWblmaxnglIQakc9D4tj4cscbaYKzZAiDfasoNc
	 FbbNyVtKc9jK6GtfKYfZo4iKJODd3iOtoxfjkFpc2ju99ig6gdzBEwgcnfM+nN29LxWdq
	 SQZuOL+P1NpYZ69/pKg/dziWMGRAopec+WGt0y59tzqkWK+drsKX3ZwgrSeCJEwSlrTso
	 ngEjVyS4oKlsp2by30qzZcL8g3LdRHz4Skhkl98BWuHwmgcHW5ltJuInSUkY7fCgYKNtf
	 nNokYwjErrwp5dSXiy7q7lE5vRtbkv5VZIYG38M0MHLnFRf1Hwsn/NlfwrRJazEa4Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=43GgAKiRgvH9zeESE0O2bP9WpXshMyEieS1mBOIc2M4=;
	b=w52qbadvLEFDLb5diPplY62Tay3IEadGivoyxZQVy5aawZe3egrEgePM/fdXHBtBth/8
	 p760RNMWpyNmoQ8IwiZy775BvZnbDEGwPMeNL3Ho0+yjGBhHwUxpdL7BvXdflGeldAnvo
	 vGmxin98LwYcxmbKI56MHbotE2jTLPAgB5lm9FGtddoSvcZAjLa8EbRPTPPWjexJbWHvV
	 8PPHwDKOcdIDXsll1bMBLU5F28E8nDf89nsBdicl3O4Dg17DELCG4lo7lI+tOsEexY4Yh
	 J7KZLi+ubPfE/1D6CKJ1bPZe83RsEue9sQCXidn1h2yB3dDwN7/NDxMte3uXF3lDC5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNGy9uev;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7092B606A683
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7092B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNGy9uev
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso11574956eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128747; x=1796733547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43GgAKiRgvH9zeESE0O2bP9WpXshMyEieS1mBOIc2M4=;
        b=DNGy9uevmwZVKq3RaSUWh9gdrPnWNtwyg/bjJuneEohYWsNl4HXq6Xgjf9iGIcNhnr
         FNTv2THOJ2w4QacxggQ7vlrpIGtMss8Dt7++C0C+dwbRcvAasWX7Ys5ZiXlZ1aS/TaQW
         qdDZSDRzxK352JQm28yqj779shXy710H9a+Am46HVdzgLOLVaMswWeMts624RNkhzfms
         AuI/UNhb/s/TO9fq2Bbrjh34MCAjSH7rYJZ9GbJTpTv4UwR40hLICvsSOh0LdX0Q70Ch
         KMPiAHxA+VJ9uUusrAzbg5MyJIiy6ffeus7tTybuIx1RnV+h4QV5vhST7TcuLaanUL37
         bXFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128747; x=1796733547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43GgAKiRgvH9zeESE0O2bP9WpXshMyEieS1mBOIc2M4=;
        b=V0HFLW1L2KHXHcmi6/rsBkwl2OOD3xNZsWrXO+vDDwdFSzw9DJCBM55VvUoY1gUwiP
         kMfBB224BIUZ1drLMPP/vZHi9fcpRHH3+Qc8MH3II8npNon/YMhbHrqJcf9Cb0PNhJPA
         wXfsVptDv4bmeuJDb6r8IOZGMLdgALsehIeeKUpTiiP6xiKefwSiU/n5fIaRri8Y2a50
         Hu2eMMmOCXGBKrUgCfGb88Ok+m/PpN8YY6FUpUzmdktQxsp5jT6bdjyoWZ9OMwufDDzy
         mi4zrftYJpLt9xtVmVX+jXm2gY6SDnHrEKma3bLh9qCtxXjaYiW143SX/zKjiIjHcFX2
         D9hg==
X-Forwarded-Encrypted: i=1; AL+hErHXep5vG+iWvxvcdm6ViZIbAkQfOACOSYhHiEggadgLBN6anxS7NRbLERVM9K/WDodUobx7UrzutT7U@vger.kernel.org
X-Gm-Message-State: APuU4Z+aRWyM2FmbTkLmL5WRTyG8GoFAWUW3aAVvzfetBAIV6mbff7t0
	l46gTGJZS9e3vEZbCaz4ojzritlNJ2JJzhm5tkt/GCM/TFbbph6kNy+Y
X-Gm-Gg: AZFdTZcgFAv+8O9wsbgGODMOIZZYzV/pxj3h01CUL0v6PkCOw3bwEJ8EIZvsDFdrxYW
	Z8+aYvePH88QikZ1vK1BahyTyYqbPmQ21kzoyxfjccIyUDpo3SGCFY6HRfN5hTJk6TiLEvQ0AAv
	cYFuK6q8AJEqx2Dugv9P+rE1vK+8lF/oCbuOVGeagcH3rtA/2jHLM3Z9JC+nuQFLMe9vpHcixvj
	BEUfV6y+2njWmK5gX64wOnv2lo+2sgTDaMT5S8OKoWBjERVttfFAigrhjWLa5iu+1JvvfC6QBR6
	DtWrKC95UWpX/A7exqOWSYasohWmZcXDXBMcbQjEAnxlQg2mq+KEvUc7fxvrePi2pQNl58FD2bx
	yNAhs/87RzrNFKaiYf75wmEDMgFYi0Dp95bzkzuoFlurvZtlPxa04bWRaO6PRJrnL5ul/aJKbtN
	YIGRDmLG4Lw7PwEqPfdg01dn1cZY49azkH6cNFQhxMrWmp8qpRORO72LhKUvaezbhJ5FcFC7bk4
	Uqxd9kbLse2m312dHUwkwkSedsO7S7tgNWHXFiY2kq7H4PQokYx56vuWnJHg6/HULw5YqOe8BFk
	Tt/2AOZmfE3s0X5RV4Ocitah6PVAICxX7/KzUnkXdCncmfS2gLTZw+yod2KbttMBQjVXQAvwydm
	aOxp0ZHQ=
X-Received: by 2002:a05:7301:6e9a:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3856f14bb69mr34358360eec.10.1796128746486;
        Tue, 01 Dec 2026 04:39:06 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:39:06 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:57 +0000
Subject: [PATCH v16 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
Message-Id: <20261201-sm7250-v16-5-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=1908;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=2JCO2lANIFiY9tL7i+7B5REePcXe+2caBe3H5lxmiWc=;
 b=zxLjvZ6eprrs5aZytKBbOSFksKbVZyTTq7dBIg4frDUI2TJzE1CnLkxl2Q+wpWtxDjejBmBUA
 Qa2PCyqXaDFB9fXqFAcAbyWtc+NzIlfm/KHL83oulyMPvZihosKn9/9
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Qualcomm SM7250 features an asymmetric 6+2 core topology where the
Silver cluster consists of CPU 0 to CPU 5 and the Gold/Prime cluster
starts at logical CPU 6.

Add the SoC match data defining the CPU-to-node mapping (CPU 0 to
LMH_CLUSTER0_NODE_ID, and CPU 6 to LMH_CLUSTER1_NODE_ID), and register
the "qcom,sm7250-lmh" compatible string so both LMh cluster instances
can probe and register their respective DCVSh interrupt domains.

Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 drivers/thermal/qcom/lmh.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/thermal/qcom/lmh.c b/drivers/thermal/qcom/lmh.c
index d796fbeae..037f7bc8f 100644
--- a/drivers/thermal/qcom/lmh.c
+++ b/drivers/thermal/qcom/lmh.c
@@ -110,12 +110,22 @@ static const struct lmh_cluster_map cluster_cpu04_map[] = {
 	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
 };
 
+static const struct lmh_cluster_map cluster_cpu06_map[] = {
+	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
+	{ .cpu_id = 6, .node_id = LMH_CLUSTER1_NODE_ID },
+};
+
 static const struct lmh_soc_data sdm845_data = {
 	.map = cluster_cpu04_map,
 	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
 	.flags = LMH_ENABLE_ALGOS,
 };
 
+static const struct lmh_soc_data sm7250_data = {
+	.map = cluster_cpu06_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu06_map),
+};
+
 static const struct lmh_soc_data sm8150_data = {
 	.map = cluster_cpu04_map,
 	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
@@ -266,6 +276,7 @@ static int lmh_probe(struct platform_device *pdev)
 static const struct of_device_id lmh_table[] = {
 	{ .compatible = "qcom,sc8180x-lmh", .data = &sm8150_data },
 	{ .compatible = "qcom,sdm845-lmh", .data = &sdm845_data },
+	{ .compatible = "qcom,sm7250-lmh", .data = &sm7250_data },
 	{ .compatible = "qcom,sm8150-lmh", .data = &sm8150_data },
 	{}
 };

-- 
2.43.0

