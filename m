Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398389;
	b=u+3yhtWOrm835dpPJbIaGYCdVvRkhfJSRrxB5RTUoAnpjXO3bbR5J9J3UEbTzwdxD5xm
	 51OKmm5M86s4WKLIhYDLfWKkOVEpgvZSNMh3XQIk099wRSiea1ox+Hnb4euP/z2BBqbYk
	 vvjtXqozSpvdbwf7c7hsplI5pFunjEX3fNk1G2d8mD8TNh7umjtPW6CG4dyyytoONaSPi
	 ygQIjgFXNaAwo5yiEpRACMuAVjcckczMPdYU4/TR+erNpacdYFNQFotYWVqVT4G5h8xqt
	 clDV1hZwXATuOUVjW3hk/Y0rUOfxq3DSqO1fI/2Cjxtg1yXMwg3ZNNJCWRewiCdGo7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398389;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
	b=hXtvf7HxFvTnQY6hSvZYrKYPg7VPEjJLROBjf4Eau8usoRH+WWOmJdDKY7qJtEiAqinB
	 8FIJ9MaGkMnD4mvY563baBzXTczOPapmdblRjI44VSUDVsggbGG+cURie8Y6gYcoz1RF3
	 KvsMPEAGvBt3aCWLeu2B9aW5cdMlQXVK1arcxc/p2QDopETvAI6/FgERXcN7cJTI7OVMg
	 mZns0X1BSaAOwR1Mk/cZ83ocUShWpjNS5pND8vj31ZZeoTlxAJ573+VuzON/YEUI+ncVR
	 g+TNKKilrgU70CTYceiatBO2MBTIOKEIcZcYe5cZLhVUZSCyTcSXjIQHoH9i0PS3nVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ak7XQwTh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HD5Fol6Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC99606A32D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC99606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ak7XQwTh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HD5Fol6Y
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bCi0056336
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:19:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=; b=Ak7XQwTh1D1YhUDM
	P7lvSdrDHqADsU7hwphNoIx4I++9JzPUvFqPRPTESEUme/8sB9fae+JMk0ZQghEt
	Jg5qj190qQ2B4lsLza3/3CxhMdPdtV68JspAXD+7u+DT9CI9w7DO1fB5hXtJJq16
	GRdiHXzTuGE0HacLRm74wc5Zuo17Ebt015/KCwf/8x04CjVgM3otNnjc1rQPnYvn
	rS+sEQQo/8RSfNld0L7MzKIZHvNzCE79JF7PcENJDLymazIfZ17UiLe7sL/3VdN2
	9BlSgbLM249XqInmtqfPSLcUyvEe/XkiTIv21Cokbxpx2cALolVRH8V+QyQqSU0L
	iwM8bg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp59v0m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:19:47 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so1663272a91.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 21:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398387; x=1798003187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=HD5Fol6Ys0BNiW1JxwbNpmx8Lg0VZ7R+AYCD6HGZNFXkiWYSCbAhecene5pdpJmUB8
         SzJmAdUwdYoj5DAAypquUpd64U589GSZ7KAf6qs8O0TW8GyQGj1Bub7Co2CSIJsZG/VD
         ok8rChYzM/Lb4skj1+OxYB+gQv/+GGKEiOVXWwmccdD9GchfGxmxdYlScLHH33Ii5Brf
         eExw6CDDdkl1hLoJVfguUKY8JrSYLz7s13a3ZGxh0WBKUlYw97eZsOirMsQFl6i6c5LC
         zpgs6cIOa4cpbHpWmO/Lv3QxSm4mOHMu6tiYRqc1J1qS6A8/1jtxpTyAvddUfkZ9tlf8
         S9zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398387; x=1798003187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=W3oUmvX1qGpY9qI9yQZ6QTAlfXvBd/8qTAmkr3b9DBsed8s6obI+8BfNa23YsVBrFL
         wWUMXOZ8x9shbIRvXEXMNR31YMy+k8MIe91JARaO0FxotCJ//HKn/681iugFZpd+SUqB
         yubAtf5z1KjMUbTmqhMrjeJx6jRrwZjyzgi/sTR0GccWjGWO3+2dXdT321k958cwanP+
         8k4Xm7pgV4quhe6ipgM03h2D+n/eJhaULO2Pox/KfDZ/1i/fNtVGOoLt+la0UhYRRYyF
         US/H345mEzHplH1W5B95oFb1/T192Sp/SdqRpO6NJBlSS7xfT8KAMNNo93P7VeuH9oGs
         hVAQ==
X-Forwarded-Encrypted: i=1; AL+hErEX+2eFYzRPEuxKchJedCV4qxTo0M646W7oBXgFxlv7ayocVAdBUtPZ6TSN4kjxRVGZfcCvwMPRPF6b@vger.kernel.org
X-Gm-Message-State: AB4q+uFhoVMmBDn3exQYTbaEbbQNl7vrDlL5XQQcANfbt8PQlXjecBe3
	5GnXFj7G/c2gHyMXx3XblKXSeYFU1vgBS65O2Cy1iDcLVW1PDTd0uNRmtm+RarNiGK/QC2Ot1sq
	Fmh55r8H2yOoIu1pXCDDN+xaY5h/MbCO2lPGPHGuhapaPFmBKXcPKnMp0ZWoB7xtP
X-Gm-Gg: AZFdTZeVFBY+H4IZ9bBcVIHJ+jQeCVt3/klQYmymtRfJndU2vW93WJbbjnC337EwwsK
	sHipN7zlKRIYRDhznWzOm1mdhfYz+qYl1BXY4UWMj7y0LOfPHqmLo7xpCieznv0ioXQaMJW8oF8
	4p3T4OL8lFk9pQvJSJHKr6/eHBT4eR/3wmqFqq/zltuxuIt/ZZfp59g0qVA8AQ/y7dCBnvtxlQo
	wGft3XgnIY2INRNcQgJxg5OVQ727zh2UuPyzrn7qVFidaTx8ISS++yCj9PWxQkXOIXd/y4VQdwG
	VEVhhttBeMRsK+II104A40Or1Dd+qphNSfM25zAWl5MKEYrHa51HPo3BCChH+nI22+TZqZzRPL3
	bIRe20cLx5P9MLjAiX7JIG7dtvWpBEMDgyXplrqFJPQfOZsVVXHgtUOo0FUEORHbFhr2ak8NsmZ
	JnPCQeulM2Ys7FXxQiV2qkADBI4bq0ddjuBsAt2xpxtCcW1Bv20Q==
X-Received: by 2002:a17:90b:55cf:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b945ea116fmr1794178a91.3.1797398387119;
        Tue, 15 Dec 2026 21:19:47 -0800 (PST)
X-Received: by 2002:a17:90b:55cf:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b945ea116fmr1794165a91.3.1797398386589;
        Tue, 15 Dec 2026 21:19:46 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:46 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:54 +0800
Subject: [PATCH v26 4/8] coresight: tmc: introduce tmc_sysfs_ops to wrap
 sysfs read operations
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-4-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398354; l=5211;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=inTNJg52AGH1yCfqqM45yewvij+1TaniKG/ZQDwMJYU=;
 b=WzE+DIOiRRsmpYOEGo3TfcIM1/Hcv7SQdvKbFjYsvtvAhfTgPf/d5YbGzYS35a5o7AkVlnl6K
 ch36rB/ypS2C322P8EOBlzmshiHCQ5QlKGRn8c3Ju3k2U9rdCyeY/8/
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX38eaDgHJ2ei1
 rKK1nBWQD8ElT4tn+UvJEN/pherQBJobvh4Kv7TSoh0ttaqsBIE0pEIUSem1NTV7knYz+nobG8A
 eaS01LDobUeAFZe67qAw9/7NbTbTXPU=
X-Proofpoint-GUID: LamPU89hgAF5UifEoMDmm5djSbDIVMSF
X-Proofpoint-ORIG-GUID: LamPU89hgAF5UifEoMDmm5djSbDIVMSF
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b221f73 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=ia3uihG--C1vaqsH_ucA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX/CR3HWGF5j98
 4ddiiECkGZDsV5AUf+2MhqY3sr3ihCZZq+H6E0z67Jiz8QSmmK68uuIfFxIhNo+mXFv+hBYxqZf
 W3pckMvcSXiLZ8Kv4h+yVLlllwC4xi74MWnDe+wPuuSIVaa5j+igoIy3PC/fzP45U1xhti8n/rY
 b78v4clCSyDdJqcrkK2woxva6v+/zHg0fpxPGPbYWPcejD6A0plKdqEQcNvUNwYt7EB9LfvfTEF
 WuPGZ4Nl3WRza2C5jUGK21/t65fWEhpgKnXGhYp+xCI3btEJQU+X07SoSJxM0YJCh9j6TJwPgbg
 bGaUlwU83X1CkDhhwkTfSMrPx1HwcVHvkxpXMlJddSdVhQjz/PrDM7/3MfDkVfOEl4sC68rtobg
 /Ir1DUciun8FJwzEo8tn5lrpZza+pHYsZutm6TIKbYg3jnOsdTbl6CT5k4w6GZzWKPDqA+/RFrR
 7EB/bx2/p7HfbDnse+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Introduce tmc_sysfs_ops as a wrapper, wrap sysfs read operations,
for reading trace data from the TMC buffer.

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 51 ++++++++++--------------
 drivers/hwtracing/coresight/coresight-tmc.h      | 15 +++++++
 2 files changed, 37 insertions(+), 29 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index dcb2103bdecb..976cb7958bed 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -228,17 +228,10 @@ static int tmc_read_prepare(struct tmc_drvdata *drvdata)
 {
 	int ret = 0;
 
-	switch (drvdata->config_type) {
-	case TMC_CONFIG_TYPE_ETB:
-	case TMC_CONFIG_TYPE_ETF:
-		ret = tmc_read_prepare_etb(drvdata);
-		break;
-	case TMC_CONFIG_TYPE_ETR:
-		ret = tmc_read_prepare_etr(drvdata);
-		break;
-	default:
+	if (drvdata->sysfs_ops)
+		ret = drvdata->sysfs_ops->read_prepare(drvdata);
+	else
 		ret = -EINVAL;
-	}
 
 	if (!ret)
 		dev_dbg(&drvdata->csdev->dev, "TMC read start\n");
@@ -250,17 +243,10 @@ static int tmc_read_unprepare(struct tmc_drvdata *drvdata)
 {
 	int ret = 0;
 
-	switch (drvdata->config_type) {
-	case TMC_CONFIG_TYPE_ETB:
-	case TMC_CONFIG_TYPE_ETF:
-		ret = tmc_read_unprepare_etb(drvdata);
-		break;
-	case TMC_CONFIG_TYPE_ETR:
-		ret = tmc_read_unprepare_etr(drvdata);
-		break;
-	default:
+	if (drvdata->sysfs_ops)
+		ret = drvdata->sysfs_ops->read_unprepare(drvdata);
+	else
 		ret = -EINVAL;
-	}
 
 	if (!ret)
 		dev_dbg(&drvdata->csdev->dev, "TMC read end\n");
@@ -287,15 +273,7 @@ static int tmc_open(struct inode *inode, struct file *file)
 static ssize_t tmc_get_sysfs_trace(struct tmc_drvdata *drvdata, loff_t pos, size_t len,
 				   char **bufpp)
 {
-	switch (drvdata->config_type) {
-	case TMC_CONFIG_TYPE_ETB:
-	case TMC_CONFIG_TYPE_ETF:
-		return tmc_etb_get_sysfs_trace(drvdata, pos, len, bufpp);
-	case TMC_CONFIG_TYPE_ETR:
-		return tmc_etr_get_sysfs_trace(drvdata, pos, len, bufpp);
-	}
-
-	return -EINVAL;
+	return drvdata->sysfs_ops->get_trace_data(drvdata, pos, len, bufpp);
 }
 
 static ssize_t tmc_read(struct file *file, char __user *data, size_t len,
@@ -764,6 +742,18 @@ static void register_crash_dev_interface(struct tmc_drvdata *drvdata,
 			"Valid crash tracedata found\n");
 }
 
+static const struct tmc_sysfs_ops etb_sysfs_ops = {
+	.read_prepare	= tmc_read_prepare_etb,
+	.read_unprepare	= tmc_read_unprepare_etb,
+	.get_trace_data	= tmc_etb_get_sysfs_trace,
+};
+
+static const struct tmc_sysfs_ops etr_sysfs_ops = {
+	.read_prepare	= tmc_read_prepare_etr,
+	.read_unprepare	= tmc_read_unprepare_etr,
+	.get_trace_data	= tmc_etr_get_sysfs_trace,
+};
+
 static int __tmc_probe(struct device *dev, struct resource *res)
 {
 	int ret = 0;
@@ -823,6 +813,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_BUFFER;
 		desc.ops = &tmc_etb_cs_ops;
 		dev_list = "tmc_etb";
+		drvdata->sysfs_ops = &etb_sysfs_ops;
 		break;
 	case TMC_CONFIG_TYPE_ETR:
 		desc.groups = coresight_etr_groups;
@@ -835,6 +826,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		idr_init(&drvdata->idr);
 		mutex_init(&drvdata->idr_mutex);
 		dev_list = "tmc_etr";
+		drvdata->sysfs_ops = &etr_sysfs_ops;
 		INIT_LIST_HEAD(&drvdata->etr_buf_list);
 		break;
 	case TMC_CONFIG_TYPE_ETF:
@@ -844,6 +836,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.subtype.link_subtype = CORESIGHT_DEV_SUBTYPE_LINK_FIFO;
 		desc.ops = &tmc_etf_cs_ops;
 		dev_list = "tmc_etf";
+		drvdata->sysfs_ops = &etb_sysfs_ops;
 		break;
 	default:
 		pr_err("%s: Unsupported TMC config\n", desc.name);
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 917f88ccc00c..e94bd74e7c08 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -264,6 +264,7 @@ struct etr_buf_node {
  *		 Used by ETR/ETF.
  * @etr_buf_list: List that is used to manage allocated etr_buf.
  * @etr_buf_nodes: Array of the nodes of @etr_buf_list, allocated at once.
+ * @sysfs_ops:	Read operations for the sysfs mode.
  */
 struct tmc_drvdata {
 	struct clk		*atclk;
@@ -296,6 +297,20 @@ struct tmc_drvdata {
 	struct tmc_resrv_buf	crash_mdata;
 	struct list_head        etr_buf_list;
 	struct etr_buf_node	*etr_buf_nodes;
+	const struct tmc_sysfs_ops	*sysfs_ops;
+};
+
+/**
+ * struct tmc_sysfs_ops - read operations for TMC and its helper devices
+ * @read_prepare:	prepare operation.
+ * @read_unprepare:	unprepare operation.
+ * @get_trace_data:	read operation.
+ */
+struct tmc_sysfs_ops {
+	int (*read_prepare)(struct tmc_drvdata *drvdata);
+	int (*read_unprepare)(struct tmc_drvdata *drvdata);
+	ssize_t (*get_trace_data)(struct tmc_drvdata *drvdata, loff_t pos,
+				  size_t len, char **bufpp);
 };
 
 struct etr_buf_operations {

-- 
2.34.1

