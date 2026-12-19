Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680960;
	b=3X6Uc+ePV9gBNFq5JZGWNdIwIU3KRu89zeBPQjcC1h7qOX9nSgZwF7xolQz9TGz4fVA7
	 fe/ZWPhmBbxTsjQrlqn8MqOwpYaozWKWK2zV/aUK6nFj73j2fkN/iu7rR9GZE2RD6zKzO
	 6Ebu0uyaK7AUTSYiMew5lBzk31wN14D9vTo6LA7cksh46ooYXhJUnXC9VS4RL1+hBiizH
	 tweiGJQmMgbUPUZe7Yyl6WKG8y9/Z8ypCCnhrPOJlljRa5lC7RqrH40ytcaGlpbSSohKP
	 xWeGrfwq/cOm3hH1CkJ5kc1Ktj2BAeRDK+QSS9RqYDNY4YtBeAPe24mZOMBQvw0oHSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
	b=JAP/41zNVCkBsEkCL1F5EgEBblob2rYHMeZsKhBVNuiP2TJNbgm+cK/IpMF5YLbiQ4Zj
	 e7N9lNVMClQyGXI92pf2RSpgtp3QlB28Nveozim5F/ovWRYtyG9CGizWFncIN/xs8OVHr
	 3P7iSxbpjEU62gtMS/l9bKs3C458KuFn0/ho92hPXW198YOZA6RIK3UrnV/ZN7fE/6R7j
	 kSbLOC13sw5D0bBzSIPAnN+7I+SxrmFa3aYMw1CIgaULI5tajn+xhcPRBkOSsXDC5vOTw
	 b1Z9aVnwAPle/v+4ncbo3gRHVLojme0BGWjwcmgE4ZouDEALHizWJaqEuli+8eOl25w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0fifZC+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFQPHogX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33A3606A338
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33A3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0fifZC+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFQPHogX
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u2Zq2071729
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=; b=O0fifZC++krO028T
	js55Ovd03QPl83ZJMsiq7r7e9TJ6cSSyiUmVrWq3xcw+o1/Q8tGJ+dUMWZvXxcpU
	05qxt3cuoNZsj0YojK5kvkk3qZhykpbgQMMjAXjPZwmVIu4fOGojG9Yfo74XumTc
	IEDBSRBG7PQulO6tf8LsVMMYVeFkxJB8Bga1N2ilck4iAu3Cx/YFeDKR/6WcbOzr
	vyQE15nqwa6eKZf5FTZ9rXCoOqq3MjYcOwOeaVBgCZaGyjMM2MqTP2TSNheCtMod
	zsiM86XZ1GTKES9T6Fh6gJcC1GHTz1lTNv+QfDWX6ns3PV1MiT9BG0BWXNIbBEzC
	Ip8wgg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0p6h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b03c45677so571191385a.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680958; x=1798285758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
        b=UFQPHogXZTKCojqFYO4GKuxPLasPJQwPVYK1P/YwOVEDV73nm0NWdfJzb2xhPsTLfh
         66QV4xQuwqKbkRqDcH/lWFK1iotIySAumWsIR2jUPU6dtJC2gXM1WeQqr4e4Ok7aus2N
         0f9Rl2Dnjh1RDhvf00mVHl+nWHrrolF1ubO6vYzJom/KvhXmrcaA3IFrBh+/hywd+YBB
         Vu+SBDLiGJL0K2nrNUOJm72qHrrXm9eg8bob5Il8wHtdDuce7qivoG6rxpxKGbqrezXm
         zyRZw2orVx8M/QvCh14vfXXSrRba9pLWH0rhIee7TMzW2Ntjy2hp8f1DKjTedIAcbg0g
         n/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680958; x=1798285758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
        b=GgHNbWJtZW4MHXUkrNMs4lrJbIWtmt/ZAgg1uhB/vqEiwMMEv3mYPHI7rwphyuxncI
         V2ROihWyoNtlLXcrkNCan6dzDmqh4sYAIs3bFMJ7dRQJq8A1YCq/ZIPURVOaUeVefyc5
         u+CT8QFVK0c/Kya9fSWrh19uUWaIonPooGsaVfo41ZCgmkcdoC4hNNUVuV6RKuYHAlEH
         ZMa1sJvVSRPJcmrMQDLXaJKX70C/mnqADditmvj5XEm3GXTi1fWgGR9h1wuz5WQmatLY
         gjWRa31KfvgPrXR45ogl1n4pcmXqwYQTMYCa6SATfyRNBepEhp9JQZNHxzbwVD9Vlakk
         bkQg==
X-Forwarded-Encrypted: i=1; AL+hErEq1UdSjBGsmSjro/XyjNrdu29yiVcX2WgLusjQiQ+YQgw/UABApnr0x+ER0WK2VU4+5Kv6wL6lgos7@vger.kernel.org
X-Gm-Message-State: AB4q+uHkVIZhoezzcNZikish0GkTMXXl3IBTNRTs2ZQNEIP8D5diSo8J
	8vlCF4NHU7PHkpLsERVlBWxmLCeyQyiuAe7tsG/slS/vdUOazwQMPHl7rPvlrm0lkl0NgH9EjDc
	WWJ/MbmFRynHZTiMjm5B1hUj7vbxcao1PGg0UK6pDYk6vTXQjoWqvj1NpyMhDw/hO57rLU/He
X-Gm-Gg: AZFdTZc4gvBQgncSgSEPiUuFWqCmNgLcpbMTsvZ92Hytab33nMTtQr6KYIwBKs8T+Ml
	oyQwbjM0xmnb9WK0+m6RywYR7HJufw9NAmtT8zc2NvAr4Et4YHspaltM38nWpKwXmtzV8uYvLFs
	YCOrsDieyL6ZcLlK5OYz0SA0UdFHJiJVSmWBrqKDho35woS1mJeqsBnTcIuEqpRdVm6mq6yWts7
	VMqLKY+GZ0IUXWbNd4KNBXfZFj+PoJ17s5nF/t9H5ahU5n3BJ0JaXdHtlBGJSJIyjB6lS6A2m0L
	rXHShsIW47b+NkJaOkRBNzyztVSBw5WBUQHuBr0RV8hb+/YipLMAuT3b6xU6ZZ8vpCsb3OsgxOj
	sovE2kN9P35BipQyidk/KYIjW92jjgRao41LvQLUKiUaCqFZn2R85VGQkyuVmBSirfbi75kxtZf
	bEFhwftCkdX0SHZnu6WIQv7JKamH7ugEKzuwQNm2hY7aAqEU6JrXGIO0qPJWd7C/KoS3Jof546
X-Received: by 2002:a05:620a:458d:b0:945:d852:1618 with SMTP id af79cd13be357-951ddf9395fmr250130485a.70.1797680957918;
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:945:d852:1618 with SMTP id af79cd13be357-951ddf9395fmr250127285a.70.1797680957421;
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:52 +0200
Subject: [PATCH v2 05/18] iommu/qcom: don't touch suspended context banks
 from the shared IRQ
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-5-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2142;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5VWqUzKKsoPa7CmoPdVNt4rZITetu+uqHvViGSYc47Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8pfKy+ZONz08YMiMURg12x9iElbeDoQc5/l
 djDmaHl2kCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKQAKCRCLPIo+Aiko
 1WiTB/4/aezRdPtBYaZQMB0c0Ap2LhEj3Ym4ab1EwHTEF1MfLdqqnuAU8Bwd59i8tgHyuanwF7n
 gz3TCOD4Zq8LLSxzpcawOGY2RbPHPGF2W566ZvTGiAi9p0qsBgldSFY1l3lbMS3I2r0J67KIHrY
 bsZK91CNf1XARjWJ+hMxFEUa5PT/Ms0jQy0sX7RtnPRpFagDudlIKnjI8YYtSMMxlOcQEKWIVFP
 G6PeCn58Eys7UBStzsbGOlSPMUcdW2RL2VSj+JqdjxkbKarZNN3z0lsvvQX9HgVGvTT95rRSNqT
 LPrebWSbrs4NszNXXqJzr5V0rtGovpjr7iqjbKN/YKY/tdk4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXxxn1SSg3x3tV
 BCMuBDX99I0e1e4TUwsxQ1uwb7R0L5GIm18u7jktcoVqfGq73i1awd9zM0pZE3WPWusfSUjs/IY
 n9ZD3ziXOp3MdfHQZXZs55+jXxgwBI8=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b266f3e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Y49DhxChu-t1-W4O9gYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: biwvBtBCI-2UmPE2DKy5rpoggE7fjn-v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX/xyBwQ10CdDT
 O3NhG91QZgbd6/nad+NOaCvtqT9ux4fQtIL2SkC5YMnNCzCGx5DDF1EjY6JRoLL2w+y41SyiOxZ
 tDQ+MIeqZzeZrF7M4klrVmkx51cmWFR/fCGr+u9Bm7aRIhUzYP+82KRZkKYSJC93UOSdb+ZA5iA
 CxgPxlqQHv1gKYSdRb1DfUGJKPux7Wa+3xCSgBb3o58V5ZDqKP/+AafVbBMs1BjvrRmOa7GwD+K
 t7UIF0d8a+ocaTY6ECNxVRkpsBLcGpaqoaGyeu6KznwC7SbUBBaxmn0jtzkkLLNLfTzPNMQX7lN
 /iPWQVUJJCK9F5iE7wEJTxO6D+RHilAlx0oMwTqw5iLdi7kHAefTL5kSH0Nil7jLgrmX5JInrsZ
 BjybIdt1t7InxNIu3xERuX52F7U2gXvRHuohFCyw2rdjUvHFkKSYGRs0KLOFUhhtuSzXXepB31q
 lE1adZaVNXu+EphdKOA==
X-Proofpoint-GUID: biwvBtBCI-2UmPE2DKy5rpoggE7fjn-v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The context fault interrupt is requested with IRQF_SHARED, so the
handler can run because of another device on the same line while the
IOMMU is runtime suspended. It then reads the FSR with the clocks off
and possibly the power domain collapsed, which on Qualcomm platforms
ends in a bus error rather than a harmless read. Nothing orders the
handler against runtime suspend either, so a running handler can also
have the clocks pulled from under it.

Only access the registers while holding a runtime PM reference taken
with pm_runtime_get_if_active(). A suspended IOMMU can't have raised the
interrupt, and holding the reference keeps it from suspending until the
handler is done.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index a54765620d23..8a2f803dc075 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -191,13 +191,18 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 {
 	struct qcom_iommu_ctx *ctx = dev;
+	struct device *iommu_dev = ctx->dev->parent;
+	irqreturn_t ret = IRQ_NONE;
 	u32 fsr, fsynr;
 	u64 iova;
 
+	if (pm_runtime_get_if_active(iommu_dev) <= 0)
+		return IRQ_NONE;
+
 	fsr = iommu_readl(ctx, ARM_SMMU_CB_FSR);
 
 	if (!(fsr & ARM_SMMU_CB_FSR_FAULT))
-		return IRQ_NONE;
+		goto out_put;
 
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
@@ -213,7 +218,12 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
 	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
-	return IRQ_HANDLED;
+	ret = IRQ_HANDLED;
+
+out_put:
+	pm_runtime_put(iommu_dev);
+
+	return ret;
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,

-- 
2.47.3

