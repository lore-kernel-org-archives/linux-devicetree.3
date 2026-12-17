Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501868;
	b=CCGg7BsCChposr+lTWRMy5rXJt2WpPcgHiPIfsBmhNyaCBtiO4ajk6nXFo6X5zSfURVw
	 EzR6Rw5aKzIdg+0QMXse3NPFWsoG4ZaYnkCz9pFcbAVKIm7elcgWvBhh2HPorC+i2up2J
	 KnHogueRry5mpPvtpIC3IuqPQuRepF6If+/7JLEO1OsIHPplFwHW3dTqz09ekwLk8Lpaw
	 hz94GYK1ykXzn9C1Hq+Wn/qT2er8vCZjiVLPL242zQqorZsYrq8vE4urMpwVE6MU4zYhM
	 nNU3Nqe/S47Gf8Nhd2Y9pt78gKHd8gsB8piW/Y5jy6/qy7hIe2yFeUNh+F93pkuExPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501868;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
	b=FK1lsJ2/LTP0AtquUWF9m5z1aOeEIdTjY4y1VA1KWgPiPeO8LocuK2gFpsl70oz06R9r
	 p9IN34vIZJFJjf6qJYa1nCflvTtu+G4/bXV+pofwA7OOHWK0VL1Ek9CQTUdz4gjc36cPP
	 wpTLdO5K/Jke4hkjop9dLf728LnOPz27V+f5+VKHMBxaGa3esX8rYQcEtLmuql5FIh+jp
	 GWRlIvbzyzKc/BIGoaXU8EavpxLjPa1Nm0QXbsNplHT4I1FdSRrF2G8mXmhpZ8/HTZnJo
	 l3/TeOUBKe28WUj0iJsXJUJef2sb1yBNnladH74hFAixl5DVaLHc0D0rhEcBqHqDFPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YX/qjtAG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ALSvWD5A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A3B606A32D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A3B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YX/qjtAG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ALSvWD5A
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9NGQ0173008
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=; b=YX/qjtAGKjP27KCZ
	cu9t2IxVydpSqIoASHbPFXeqEOjyPORhGRKSrjO+1jXhRJHM3Qj/2CV/ESV4gl04
	t6TbnMzU1qMNP6CmoMRtrAyE/g0ZL5GvuRXg0aDQ078hEjgjD+RQ6BlymtXTnNoY
	EC9bFa+Q2EXwkS1ODOmX+XsBi5D4Tyd2yo904dYexXKs8bMtSYS7DQLRNyBaO18Y
	xKDlUo3Z3wt62Kx3pApiRpu2WukdaT73v6yOLvL+EZYlJmp0KaAQ3wtUTxU6JAI0
	Dn+k1lp+21YKlsZNOFp9pXKYonfTohZRLB7cbZt83EKJQQmlxEUygFmSDzB29PKm
	XmEGnA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rkv9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:27 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040c6e0ceso6908215ad.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501866; x=1798106666; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=ALSvWD5AwwyM0vMBy32OaG/V4opPJxkhZFdd8mcrqlX7+rTDfY2dEtZ7vXQuOfEUoS
         MOTGmtoMKEez+Sum4cq+wd6PQOzd2XCLYNo3UrW/CHy6uv9j/nCK3jP1uvgWRl8i57Lf
         W7uXPDaGN4ahEGvBDRcGzIbgWRv1ywG1Qi0j8/qbNISDusthljd/DAqaLCKbzH87FENZ
         TQtJ0eFbSFxt2zE5+6qjkBKGfGf2AMGsH9Ewckqo1pytY/EvLHVE65f1YFKCq5E40/l5
         +k3Xs11jF03NTVeNgvKgF3sKRHTvy9haNrtBeA9R84JYZ/B3sKwEKKFN5VTqBhHs3XgN
         85dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501866; x=1798106666;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=wZCQtz5CyDFtXrcxKKnLtoNPIDWEWIjRemcA6QllIJpBv2bThZWMjI3jWZBfQZ2mPt
         J0KPIsub9R0cj+gQddUxJAwA9/2GSh4t/rgvfajFcFCvLmd+LzygEf7eqsaLcRH2t8PE
         ExldSa5NcYReF7J/h25wSmDfodAumgFXK9anNVL3gd/v8V4qgtw4A+12IbG0cZGtOt84
         QeazVNq5WZy0WbTkY57uPz5psM0gKS2nB3Uh1QRmW9wCG9XK1T3quUCrTxf2GuZo4I0C
         QDIE6QN4w7BWgjkMf2L5JR9ItoJ1S+rrYxAHUS/OmzI9W82BNVeiQ0jHI0NEmmdRs517
         E2kA==
X-Forwarded-Encrypted: i=1; AL+hErELu0WSZVOfAIi729+WEeBDglib47QIa+ZMsncTAmvzKE9jFU9u7HLlL+hgDD2BdZI/5oDtDhQb2T01@vger.kernel.org
X-Gm-Message-State: AB4q+uE9Id0sF5EWolSTzONXLMD7KHVbDLm8cnyWHj9ohOVu2qGEkl5h
	mRwSO7KZZuBPuFqt3jUncrIwQERw6RFSEZdtrRdofMSw0qbXajdA76i2HwqpoWvN1R6crkOqVOl
	Y2r6J63wxUfPod7ts3p8qhbeaQpkTrgtdYoEIc5iEVHz6DvukTTFXbj1HrPpToAGE
X-Gm-Gg: AZFdTZeE1wTO7xQke5k+lFTKYEK/dCTVtOrpbObke0pU7cEI/Q5Sx9ob6t9hVhRWrNF
	oniY4fRbrJ7r2kg+ivBbRr6QT8Fd2qsl0mjMa7IWCe7JpgJLKpeHVECbkclldC73/vkoBFpyKo7
	XeMU8jTO78A6VTpku4Y0/QDerra1vAwhBRrBAau+AgcyMQYEwdAns4pf16qx9moDIWFHEtrZ55v
	KLO5b5Psm6wt5sarLfDhA58+M3tN6rp5jKjL+AOx3CiYiO3sMU9znNoEIF0KSNdy/yf5g2E4qWa
	Wdt0hGIe+a40xJS4RD1eHtGq2o7j0/TBid2hZp6Udg3ZiNkiotrBddxDp+JldkdxAQ3lslp/6ky
	v2H4+EcYSsj5nrZDkAeTL4LxvHZEnrsUkgzHu+GJVZdph+RbWWz4Qbzu6By6oZkSNuhilmC8F5D
	VCFFPsthviXU1Z7RvZlCELY/qyEuahSg1egBt55JDStV7mb01AZA==
X-Received: by 2002:a17:903:1b30:b0:2f5:29b3:c94b with SMTP id d9443c01a7336-2f548b71fa1mr12478475ad.33.1797501866339;
        Thu, 17 Dec 2026 02:04:26 -0800 (PST)
X-Received: by 2002:a17:903:1b30:b0:2f5:29b3:c94b with SMTP id d9443c01a7336-2f548b71fa1mr12478115ad.33.1797501865874;
        Thu, 17 Dec 2026 02:04:25 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:25 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:27 +0800
Subject: [PATCH v27 4/8] coresight: tmc: introduce tmc_sysfs_ops to wrap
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-4-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501831; l=5211;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=inTNJg52AGH1yCfqqM45yewvij+1TaniKG/ZQDwMJYU=;
 b=/YrchwZ8Dchng844NyE6V09OjHbUNPqvmJLTxy8PKHA3sQLb6BTucj4CgNzu+6aewJvb93ywR
 GtKLWyad4RRCqBiu1ShzsU4QjkEFwEdh5I6Dk2Ou0zRnEI3Fkin0g6L
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: CMqgecST7GQkbf3nuroHyfNhTR9VUH_Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX6f1QjMkvRX8e
 8iyoZpxKyHFEtEMKUXNwtnCONgLxC/sNIi8ZIkspyJ/xIwQmOG0p5ouxJs7x/5NBQWfaHh3L4bG
 ooA9vmHm5PqC9i6udP0Jn90YolM7wDI=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23b3ab cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=ia3uihG--C1vaqsH_ucA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX62/GELoQdcvn
 Fqlz7UbKl+t5hFD+X2NmrzV34a7cHg2GwOsU8Ayp6bghJyM3Ly8yek4d+13fnRizOVZu4XZwJE3
 Si/kZFxLI5vGapBWrpKIHlJxoqQhdmtAsKKAASywCEkyJsDYTbZWhTktwrjsOAvRnbwN7FZsBI1
 vxl98irTx1DP25ptm5tAEy0tyl2glifHIYctocHR5Okyy0FzECM+d6pDkxfFYRfNcSupKSFjSQ0
 Og+28/4SLeexdbd7NB4NL0JrMP+VtiizHsBvlaOZ6O67UyIGjFTAhk/LFZkiN78qJCmn40++qv2
 cdkFqvNqQz4IauL9GT8c7FW54/rG8mxzzNgEmSUGzByYRH/rEDZqHc3zQu1TFqbsrmgV1gg8yKy
 Y6RNHzeZCyNE5ZKvwr0LrxpJXxf769bHJrY/Omyfmo6K0w2qVgHhnINyQiaVOHIeqFcnWuROock
 MzFjqNIl6OxWXdKLdSQ==
X-Proofpoint-GUID: CMqgecST7GQkbf3nuroHyfNhTR9VUH_Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170039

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

