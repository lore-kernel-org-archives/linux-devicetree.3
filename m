Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398394;
	b=JPWi7ErcYyi2T/Mha0diHFQp4ZUPLhKcfXKtYHyNz5DzF21RTFT7nig0NFwZq9ZrBNX/
	 XCY12ziUz7tIlIJ9kAIjqBlFSHPYWAyfLE9ia0NK8cFqgdf79/wPjMfeZC0AoWzN8rRqI
	 m5nMIDk3yhv9F1dBcHp35Cl7IjWZQXvzcOUzId05XgfJ/yB40WbM4+C5aVfE/V83acjb5
	 r9Ja/XVGjUB4l97q9/X58fFVsJe/P+XRGrRcogI7kJ0BrFfK9RPuDLNDtN0Z1BrLZa6X2
	 mUjVW0In5BIXhSLZ7R+9QHqFVPaIzEf7Ph0gF9MzGH/UuZN0DSatdfachwV9qq1n0pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=;
	b=uMisEmySnJpZDAv+N6Am8xXsti7SuvRmbrynKHdA4hw1VG+wgHFl0O96n3HyQ1EPdv87
	 R+/zwAeZE5do49G3ytseQCiBSwCrc7iFLPc5VKWfdDEjW4TQ4GPI3NR5trh0H8X8El6ZK
	 5c+qpcqp7RS+PlPmjhIQq61dTZQBwGMQe+S3DwKdyeNRvmWB79D5Q/75+BbEAD0IZ4obu
	 pp5ZYsCOQtZ+UAhn8953eBbcfOWcasbtj21/WFNFMVV9x/hCX2cj29+0s/Wqq9JBgWQb7
	 cseO7hG2lnAcWo+H8OpikQo99ul8P1Co7DEAVPi1U0PKIGQvbCxY6DD4R1U8XYo2hkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBrNpwvk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SrxXL5DI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFC5606A339
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFC5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBrNpwvk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SrxXL5DI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b0Yd2939488
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:19:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=; b=ZBrNpwvkYe/XUD37
	ZGMkxmgLylmlzWbFXR+8t9mR6FBotHFZYQKI1EcDs77tw8FQf6ucWlAtNR/+9riv
	rItQ0N2G9Szlh2LOVRtUna3tR62B1vZkV1gD+LivQvQwJcSG/zzjw3WrO3JeQed9
	lS3iJI5GaSFD04ZWpLk9pbjj7OMVshd62c1pgyMJVPhqcEE/DVAZwpqRtYQn85Is
	b6XoTP4Q/VyKl40pARjkxqExAAJIvlzSAC+csgfgopjJK5vTRGwGMpaR5tmF/91T
	0FPzQaRc48S+XK/UoDpY7Xj/h91SBZ0co3rp5vdYZhgtVWgaggmGDkJZUa6cX6MJ
	peTDnQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f22sa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:19:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1529240a91.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 21:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398393; x=1798003193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=;
        b=SrxXL5DI5WW4LakJsNqhvpg45NdosISrbCozgEZ+PdOrzAkN/dZOkoMWB1SXrkVKIS
         7ZDYTNBP7Che0QMkb5I/kN+K3RvA8+3ssM6GbjZJLGX7gGJP6q+/WVOpt+GOz8hseLbL
         CLNn9Bnbt8dzCnXDi/Iop2w62ZaCycJO2Gkn0nI6arR7VdWFSEtdMHRJJ0rI3WpjwBB0
         TjeASwODT4vgUM9NX9dSWfbLb11Oa47W/A9/R4YkMvekV8X3GymC/OOPVFMiIW952K+X
         q8xgt8QCEULBw0itEj17YBMgChlWmKJD8oGMuMkS3ImY9mLYhanCyKijCojPPUumm31k
         +CEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398393; x=1798003193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=;
        b=FpYK+8rsJLXvh+4kExmaSk6atl13TtVkh5J5zLKfp8XAebWioy+QMh2Tx4uC80QajB
         QyV3BoCflrkwLRjWjGj8cdACmRZBPkC3Sq55qG61u20uVUQvwnaFJkyMECXrsdZCsGKF
         uQqImPIgCsnGAk6gpWc18GZi6zlwZ10JFTbxxYXoj9ubtrUddItb+m1IUD8eMlkTXjIC
         ueP8iju6z0rMrgw0sCx+U/i+n9YXeqfvgaH68ueYLbiopT4MKjQ4CE/yqR+yp3TMD5TD
         mrbqv+U9PkzgKJL2mGwiswrlwTxpKprunGFsw8wzDwYLLr+owoZ9pYr8Pi9GW+LxsPq7
         x9mA==
X-Forwarded-Encrypted: i=1; AL+hErFLHaGCaSkmtrbTm4bczrNjwqKgSqwAUMx9LNq7LYhAoOVdFMZZwtsOiUlgyLqOlUQNiWoQjlQ9sBMd@vger.kernel.org
X-Gm-Message-State: AB4q+uHmrJVAzEGyorrB4kq5xM1THMNkKI3Petaf0bPy0ptkqMSJCjeo
	XTKKLYimmJUT95j2832JvcMHlYIN0xETr4FN/P/SeCbrW1074+vgHEND+gICwCZmAgIRvUg5XBs
	C0aVMw/AopMzxwHXVHIkfieGHF18IXStuRw9nwHt9sjLJI17ChQkqTRy7ywdDF8F/
X-Gm-Gg: AZFdTZcD/cEOj0/008NY7nYjZqYbPEgeYbLFX3MaDKiAEheis/XAya3+HT/ZtqHOLzm
	w1rHY/cRGa/AeBT1cquk4krzKxigD7knP8tNhawGAVC+lBtU2acM6jaCcgJf18t6ddZYY5rDrCb
	kb//+LaiBV1QgS/sVlubwX4usSBUGeEpA6qhrNpLqYnrW/IrdY3Zh9KSsRjKFB/Sqt0ixbt3ewo
	9p0wJp9tlYTYUCaJC0Aoy+7D1iRFxxBxrxqGGZXZmzFSjqi+rLKKhgu13Kad2/g6LVHeDSUfACe
	4O4CRnKZLdLom+FsZ20AIb5HaNGfES0MgSdDD5F5Pb7j5R24K/sdKqQqVt9dtjFZ0UQ835YrAt8
	caTJmRmk+qK2ptv44r1/MczZJ1WU8jcXDlAt4Q5OS96Bn6I8bM9AVl7uuu18Kz9W06W9HGVOxuY
	j0ZwypMTl3fpJ31DW7cDq9fH53xvUIJmBsdd6SYS67QJqSQN1KJw==
X-Received: by 2002:a17:90b:1dc7:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b94c9ea93amr761035a91.39.1797398393124;
        Tue, 15 Dec 2026 21:19:53 -0800 (PST)
X-Received: by 2002:a17:90b:1dc7:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b94c9ea93amr761018a91.39.1797398392621;
        Tue, 15 Dec 2026 21:19:52 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:51 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:55 +0800
Subject: [PATCH v26 5/8] coresight: etr: add a new function to retrieve the
 CTCU device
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-5-56c63b2edb47@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398355; l=2348;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=6aRdXEKlHDlIfrZPFddCCOo1sATPSExuLAVL/zD66s0=;
 b=6o03fjXHKctSkyZYyquOEtIEv6UAQ91MpumCSZ8Icv2QZRI3Qladz+V4h4j6IxluKXZMbl0Dl
 afGy/WHkyimCjdvsXZExxI83qTShdSb4TXCvfGT7gnSy9kFDOugsG8K
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: 5BgN1vHhQmSw7rDCyjEo1Ss0QLFF3NZU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX54hOnPJs5/1+
 qlAgzVgvE9K1VkraYBSMlbLyoSqFVGI6Hnn2GtgKy8t9nykW6G1POcCE8EzFE+Arhs8hU2LisJI
 yNXOxclAUxntE6bDdvOR/IyizyVQrlwBbp9c/uiPhLapuPWCPWuerDzotNBsB3JvOrUpJhs6SoL
 yAqa2kqwyMX3VMO2cbQt/OHmU8OxmP7TJmg42VZD+R6uBzKS2gxa1swDHQx3XiBQnBTscTEJhqn
 1VyvXh+4NyNgha40vT7o/5BBUNVqk4T2JgkiVE3I90cxvKd++t/7olOtXccn1TCYqEhOHXtsfSR
 7YxSeEa93HkrsJzHjKIqk3qRex+oCcmG8jrDvsPkhrG24BP9yEmUHnspT04+otO+MPDLKw4wpS7
 A2xyerkeW4/ae3fPR+0FTLMZsFele1gG9JkUBZlTZ0VNOyzkjTUgYCEF+V5uc2CEiDwDqmO5O/d
 E6NQfxaOw42OhctwrZg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX+0oqs5NfoFCB
 4WgnX1JpLRmZqoOGJ+CymTR60JUy/0n6fcEdkEKccKoB/QtmdT4s8OehbafrxLQxaaMuKAx6kpy
 7eoLy5/GCOaDYqB7DvutYs2jt7dtReg=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b221f79 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=FuIWbRVyn4pKkvqW11oA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 5BgN1vHhQmSw7rDCyjEo1Ss0QLFF3NZU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Add tmc_etr_get_ctcu_device function to find the ptr of the
coresight_device of the CTCU device if the CTCU device is connected to
the TMC ETR device.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 24 ++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  1 +
 2 files changed, 25 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index d9073d3890a2..73310a44eec8 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -865,6 +865,30 @@ tmc_etr_get_catu_device(struct tmc_drvdata *drvdata)
 }
 EXPORT_SYMBOL_GPL(tmc_etr_get_catu_device);
 
+/*
+ * TMC ETR could be connected to a CTCU device, which can provide ATID filter
+ * and byte-cntr service. This is represented by the output port of the TMC
+ * (ETR) connected to the input port of the CTCU.
+ *
+ * Returns	: coresight_device ptr for the CTCU device if a CTCU is found.
+ *		: NULL otherwise.
+ */
+struct coresight_device *
+tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata)
+{
+	struct coresight_device *etr = drvdata->csdev;
+	union coresight_dev_subtype ctcu_subtype = {
+		.helper_subtype = CORESIGHT_DEV_SUBTYPE_HELPER_CTCU
+	};
+
+	if (!IS_ENABLED(CONFIG_CORESIGHT_CTCU))
+		return NULL;
+
+	return coresight_find_output_type(etr->pdata, CORESIGHT_DEV_TYPE_HELPER,
+					  ctcu_subtype);
+}
+EXPORT_SYMBOL_GPL(tmc_etr_get_ctcu_device);
+
 static const struct etr_buf_operations *etr_buf_ops[] = {
 	[ETR_MODE_FLAT] = &etr_flat_buf_ops,
 	[ETR_MODE_ETR_SG] = &etr_sg_buf_ops,
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index e94bd74e7c08..6fc0b136bc05 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -476,6 +476,7 @@ static inline uint32_t find_crash_tracedata_crc(struct tmc_drvdata *drvdata,
 }
 
 struct coresight_device *tmc_etr_get_catu_device(struct tmc_drvdata *drvdata);
+struct coresight_device *tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata);
 
 void tmc_etr_set_catu_ops(const struct etr_buf_operations *catu);
 void tmc_etr_remove_catu_ops(void);

-- 
2.34.1

