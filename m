Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871866;
	b=oCXagTJTbr81k+SEY64bzJBGIz7FdYpbER3sT082qceGyWhus8nlc1kUsirs4gxmqMPi
	 sL4P/NxO+MMkA3RlY/5f5Zgy+aGXv0k5TYGoPCO5Hz3Zym729wNKBJNobKJzoaKtHl+Xf
	 e1hOAmXh3tTa/dmLeIPy472n0PbaJITEHFTImS6k5ZiFzcsn27KacK4hMzknjcNXDY/88
	 +Y00ZFSnu6Z3hN8OykePBv6pBxz18THBDGliUYM20aIwYc6qZwiuKnqO6GsTrK7DNm3at
	 953N6/rHlBC1676qbH5q7ME6KnWpkX+UYXJMUE/7wlwIT4vP1FBtLKx4+9ATCw0vEkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IbnlXab9AVjCGnRemL2e4wm7a1tY4/tQDGcwaxdtdVc=;
	b=arZu6xAWHN0nxn4CcB36esn/EqEQJjY4P+rc26TyH2WwdD7i2wDJerBjVcROV0V3u6k7
	 Ekx36m6A4znALcytJ9rEMdzVCONYe6UMnmHorG5wGmRyemU9gVg9+g0L56S1s+cr+NEg+
	 0/RkJGbY65Sop7HutZKqsVHoTyZyi0AtSMIn1rnfnwXfZ3ed6qppZ0/mXHwloBRQqNp1W
	 uhTyv+quPKofHxhAHpXpXdDcJ+OAUmfxXxDFXKF7W9m4jjgKquGmy0u0Jn82kMFzbfBUo
	 F1FLRKel58d0zgJdy09f5SMx3fM71TTdRwxv2dTmkZpC1ScYbiT3YqeQtpcVJ0DYI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YDLLF44Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8UGjXWt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A495606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A495606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YDLLF44Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8UGjXWt
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ImToQ2019486
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:04:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IbnlXab9AVj
	CGnRemL2e4wm7a1tY4/tQDGcwaxdtdVc=; b=YDLLF44ZLIbLnkFQWb+Z/o0Hugi
	jK2PsAiM2ElREczRmBroMqokSLeGsBDnJe9qalfx7OvIhO5Oyzxtkz7/tpSCScl6
	SDcVbDbBr/+FeO4ptZilaFsRs6uk6zErssPZMVX4ts41MMujhLFVvWHnPa2OP0fA
	I5O7k86ehoZKB/cGwKCugAI9xD3H1Blins9/14shsGrSCVaP/kvn3aFzYX44nrnJ
	Og6r9IHT49VQeGpzPC0fguvSs5UP8mY9BvN1/bOM7jPIhdnbf+c7rJkUEhFH5FcA
	3tmiT6ceqNEnyCS6BCaKvUGXZBT/0zIrLEXCa+/zW/aoLcPamhB8FenzdUg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pnay2h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:04:25 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so4458930eec.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 19:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796871864; x=1797476664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IbnlXab9AVjCGnRemL2e4wm7a1tY4/tQDGcwaxdtdVc=;
        b=X8UGjXWtVguMQenDuGJEQPGVsmtuO0BXRtzqWOdxEx+Z60ct4Ngv3veU6URn0YQY5l
         jF+G/a5Rcf5w+IQZIsRbrONSB56EvY1I5PQTQgg/ABkrqOUA2bWR1eHhDNByOqfWpkKp
         +26iURDUHXXn5ieN/vvG0Pnzcequ8lOjLTjGxg5uzaW7wbpvzUla45WbNLHJZ0F1nseC
         Bc7ON3PGhD3FfQzvusKOiBr/6mH56asmLtkFKwl52zH1/2PiPXwRCXRUqiBQwSFOz1rT
         juOTkCpjBartIFJnkBl0irjVMM2dfn0Wq8KBTAZ02LY0W1/0+JTcGMMoxsGfnXCBxZin
         mwBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871864; x=1797476664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IbnlXab9AVjCGnRemL2e4wm7a1tY4/tQDGcwaxdtdVc=;
        b=dXpVa3TiDufII4W0yZEfL+BVLu1YVKqunKlhY2rfA1wDrfyOy2c0D9Tp5T1GwNce3T
         A8m4Hcw5+/rVs/kGTnVmD+5jKjnaykbpWNW+8wwXhSs5gGtaGuXG2UtNzFOFJ0Z4mj/5
         Z3fa7ES2PIE2ePUA1gL4f1+ZzPhsqShPp1Bk47k9N7PjwT5N0+oztYh2Hgo05Q8zlScn
         TkAJN63GW+z3SfOt4O+eb+q1BfPXYntMlLtW7gutL9WL6TYV9CwDjJyBmk+Mu895HT2+
         gHhgYx+bIMCNoj1s+JwjChQm4qWbuw2dZua0h1SvwQlu6OtiBExyQWpdYYiRAM/RHTbX
         KYlg==
X-Forwarded-Encrypted: i=1; AL+hErFIquCmvyUUfx1sGfUxerL1BfDu7h9mfkwET/YdgG9Ni9ax7GqvsWB9MnpX2QoWMcyQUHn0L4w/wMFQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHsYv1OupeKuPX7HaYoCi1TIC/FtxGnT9DW3fts4HAlGRxmaIZg
	b09NM1LHpUybmG3J+nX6GyDeT+2UOX5X4p032HPO3ahzQ2bc0QD5uGFRoEVf76ZUX0bwH7W/6TB
	cQWZKffcMopwH8xrpBLC86ihdzSh+2AgWPNwSTsPaT0jcPgtw+PaD60/U1CospBXC
X-Gm-Gg: AZFdTZchhQxenWSi0LGqNREfYmELE2IuR1ICBS8DW/g5MeKpDn4fuZBbou7cYu+ivz+
	eAHj+ED/NxQnT2GV/cHyV2TIWcO/eriEDS6LaZJURj157Qfow7W3S4tBLVhtxT/46YHnHSg5BPi
	+ffPk2+4z44I2u9VMfYhuRibue8w7SO9DNODb6M8OBrp8frPnt4+PrtdHRdzSFB/Uygv0CEDoFF
	bzUhTIgDvxuVWbe2IL8FSIkO6bKswEy/SQgnoM6QEPX672F7kBaIY1CRlezJTQBhPtUtBcA8kMs
	qPLw/1FsUv6Nyed5L0TQjykzmFpJmuLNSrlzaz/NaJ5t9boQxv5m52ZRHKvxXMJUGjZWAqt7kbw
	CKmVsCTtHZmMRnydZeSWnsAMylPDiniihyOzVim1tw90EKQ7gQVqM1xe5BlT2q8KqmYfyZpWC6y
	d6A6UfvFoSEHizzS7Gfs6dDDfA9CScs1+G
X-Received: by 2002:a05:7301:a08:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389bc521176mr4615454eec.14.1796871864066;
        Wed, 09 Dec 2026 19:04:24 -0800 (PST)
X-Received: by 2002:a05:7301:a08:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389bc521176mr4615439eec.14.1796871863549;
        Wed, 09 Dec 2026 19:04:23 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm28560747eec.3.2026.12.09.19.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:04:23 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 2/2] soc: qcom: socinfo: Add SoC ID for IQ10800MD
Date: Thu, 10 Dec 2026 11:03:58 +0800
Message-ID: <20261210030358.754233-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
References: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: aqsT2BF2xSEzADRiZsVZdc5ePa7VttGh
X-Proofpoint-ORIG-GUID: aqsT2BF2xSEzADRiZsVZdc5ePa7VttGh
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b1a16b9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=8O4kevt_fm7_7EvLlBkA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfXw79FOeQGsn3N
 FKFC2H+Q1YBuXyV7LUOizx5G/ru5rdnxm6dtiakZIlyXJcTutpecAugrGwpySIENTNuUfRjkSgB
 y3uzxAW+xwpugs0KZQDVL1xM0apL+PQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX2SeZY/h+jXlU
 +vQsoRQEmUoVSC/G4qa3xhUkezJ7esSYCUHEUVzFEhCcNaAoBUSqg8Ovtl6JybVBf16HTwzA7Tb
 SEqxRd1MvauIU2bSCH/gksFc6fqku2TlMfmKN8dMvSHMe4hcGG+nxlthVMzaa1m63RCARx/7iUg
 Z7f761D7Un5UoZQCvSCLHcpjmobR661bomjx7vNz4hBnIfKcM/f77KjQrU3MFAHviCPZ0gWDYJu
 vxZyfB8XvEpfGMNwWYcUZCYr1OvdoX6EWO1VQ7Qb4njtUh+reE9axqbUIw/YC900sinrYreS9rz
 ddiaV4ZpgfblNYsmBf58ErG+Rh1J0W2l9WdhVZv5zcuvK5ZUiILNxPpt7UuBXxWtRfZhQH2LeRV
 eUrBZtgd7lF1jVwth/UfsEtsi84qU+/UzsGQkXOAs8AUVFyG89Mf0/GM1WrqOnE7voSKy94hJoJ
 OLVlY8UsdLLsGDepxSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100011

Add SoC ID for IQ10800MD, the Dragonwing Robotics SKU of the Qualcomm
Nord (NordAU) SoC used on the IQ10 RRD board.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 37e6964639cf..f3c689905d65 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -586,6 +586,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(IPQ9630) },
 	{ qcom_board_id(IPQ9640) },
 	{ qcom_board_id(IPQ9670) },
+	{ qcom_board_id(IQ10800MD) },
 	{ qcom_board_id(QCF3211) },
 	{ qcom_board_id(IPQ5211) },
 };
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 764eac66c74a..d1dbf2bf4ba9 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -203,6 +203,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_IPQ9630			779
 #define QCOM_ID_IPQ9640			780
 #define QCOM_ID_IPQ9670			781
+#define QCOM_ID_IQ10800MD		798
 #define QCOM_ID_QCF3211			801
 #define QCOM_ID_IPQ5211			802
 
-- 
2.43.0

