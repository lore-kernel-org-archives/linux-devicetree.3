Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133162;
	b=dmHsV/tdrkOMZtVGOFWBi6MY7ycv6os25RFzH9UX3Z+jaglrozll8HV60FXBNgg3RTej
	 hOcXIFm727W/1IQbmH4VtsxkDCAPTfIFmkz0howD0wX0XWr7moQL4LiCoQQLWNzPeL1J4
	 R7A/GDP32XWal6hJrrxsd1ixWHtngEQ66EJeF+nOl5IsLLnlro/wyFjhPqDjQ4YyIrHVG
	 PLSnXXyl+mvyTvg7wGNA5dhuLoWpmHlD0M58nBdU2eTmtrau5eOMEjYj+x423wa1m8lJC
	 cI5zGzTHBvV+GNfp/DKz/pUkNyNek+aYJ286WSlQd5U/UDBeoTdorTlp5wNz0p+mkZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
	b=CdcUTzCI8wngi3ZnwUmECCKdW3PCeWQahcmNVkb74moUHKOJmrpjwpz9gzWEawZf7vbF
	 Fok4ubB09eTbIZRgdNoTYvTSQgVB5OdeYsQCLARNMOUMsf2ye2Mb8KgDTKQ3UI0fiXbx2
	 RKTda7gTv8dJibP3oYk/BY57eAX6NldW6kYL6Xu2kECQkcNQqE3p6rokpiahVqcmt4JoW
	 dPUqWuCD4nCZS8T5u/Avia6Sg0ApTQPAiU1NyJV5skxqplkRIPzoeBTUixEvZLAFJI37W
	 qjI/AfPMu6sHCNBgp6E5qbKCF9c7pCug+zgqY0poDgqqAmC4OhBXZvH1bj2KT6wko3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDNhMBq4;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4DD606A32E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4DD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDNhMBq4
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so927343eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133161; x=1796737961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
        b=GDNhMBq4grzgWr3fTxJyIk0VWXp/4GZc7AIxMoomg7MPdHHPHWwwaAcbiASzM2mmst
         Lt8ckkvzxTWD3pmXF0xRMfu6lFNhYrIzzuCQcx+/OxyszOpoB9w7pk3s8/nYwArsgTkA
         b7NMcnHzmGqquNMyF4sMqu0C2iMVUTs8rVoPMaaIxacgwnOR6ezCPTxO+tuOAewkWEmw
         eNQ5LOc2Gu7Xrl8ztskRtKhwrnNrZLopeMHrqjIjQWlpKlFLDwS/DOL8dpvjOMiUwTHZ
         +Z9a5ZR0QvAhI7ytEXIvDnvvhs5FXUfjieK2jF18acdQHnPuoEaZgqbot65vadEUC4D+
         de/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133161; x=1796737961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
        b=F5wfApvSFHAW2ZdL1gYXnSQAlupjT94WNgoEVU3wo7QeXkCsDKTFBV+eRTgD19TK3J
         tR60kGyEagfwhHTis880WT2H090XituNgAS+rgSy/utIk5frwPjzmwUqDf/QA299CwK+
         ZKt1B3tvYs99urXT4CxNRxTyuYb2trVZv1gBxV3TLkTBx5/yRhVR9Ge1ujYxP8Umn7Zc
         jntm953NJjdCu5hLUKSsPTbU2YwU7OSItVgAcQ48jAE8Ar49HiMS0IUw+c2iMMc/i7J2
         wjR7luW/rV40iVXZLb3w07qo8fA+cvc6eA5Sy8pTkht7Mw0yM2N4DdA+vHA/L6AK6doR
         +V2w==
X-Forwarded-Encrypted: i=1; AL+hErGWJslUcn+6TdrqD4bF8JPhQrkAKPe5zlSR+qdfyGVPd6z1cB9YAHqkt3SQb7V7WrPVz165i4tweo9d@vger.kernel.org
X-Gm-Message-State: APuU4Z/YI4sp6m1G5vh2bVldF6HPyKOaDkvV8Cl5ac5/Is8eldQyjaSq
	+ALuV4ZJA/4NRCmLavZ36NkYnqXiFjQyq2ER91tWs7189tvL9qZFuKlh
X-Gm-Gg: AZFdTZdqHr2HI/rCaZIcjv9ax6wqcDAgTw9L2wANFhyQYiqjuxGLdyQODMq2M5iqttU
	4/N0af465n89eDDTrMPbTOzAiKblDUA14+DjwDmjbxezdVGpcojUg/oGZYkTSnJaMEyZLuVlvHL
	WE5NMa17g18pK8qjkOwmL6gzx47fz4eSeK/hFofDDIl6hx70AKCPbeOEhSLW5WuTxrls4XBGZWE
	pVnQwE2hIe491jUKDfRk5sYXPzjlduq95qfteJfHOe//Qg8W6JWUFATVaKR/DF+mrLxmevgQ8Yh
	zPsWQUvQrQBcfYHdF0+J9QgqpJCeV5Y+ikneXSO7wPziB7SUFi+o0bjrkAyWkW+HAIL1Mrq3Nfh
	sqbrpLKDaNmRR2PjWAHzlppT7uycq5w+XUeP960Kj3IKatVOLikiCn1wmAMidjVfbMwYe0dWQbp
	gbBzZ3ULPZMBAwri2/ZhXJDRnhj25dnR+N116a3/HYdhXsvmg84/YWznS1YA0lvrdVPIcENIWkW
	QiHck3sa/+zB0G85ISbLS0IoYsmcyNfVVR57CrPtYuXGBM1P0J1eJOB47Cs9SeQ/bIzVoyCE6XR
	Fwzkp5jR/+Me4W0dLCeheR5m2lyiY1G1qNZMmlVGfS75+chhKfZQTcGiSURMO7CLH/9hona+Ku7
	fwWieJ7G4voOiTgPe3YpLjlmy2H2/
X-Received: by 2002:a05:7300:7f21:b0:386:9a67:3be with SMTP id 5a478bee46e88-3869a670d85mr33190427eec.23.1796133161299;
        Tue, 01 Dec 2026 05:52:41 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:40 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:41 +0000
Subject: [PATCH v17 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
Message-Id: <20261201-sm7250-v17-5-1477c54422e1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=1969;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=zjDRfGONawL8smSExqOjqGx7Ve+lyWf8uFkSISqyuAA=;
 b=RDxZtCqDQrh3P4ku67lcYIsk8N3aZm0xj3frk7okVT6r+wrvCKKOiGQOHUSKbMA9rfGwHgxAO
 wTOJuIHKK30BrAymq6ApkXkxBxOSc08b9sSULOT5Jy7tgTeM/ZsS2qB
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Qualcomm SM7250 features an asymmetric 6+2 core topology where the
Silver cluster consists of CPU 0 to CPU 5 and the Gold/Prime cluster
starts at logical CPU 6.

Add the SoC match data defining the CPU-to-node mapping (CPU 0 to
LMH_CLUSTER0_NODE_ID, and CPU 6 to LMH_CLUSTER1_NODE_ID), and register
the "qcom,sm7250-lmh" compatible string so both LMh cluster instances
can probe and register their respective DCVSh interrupt domains.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

