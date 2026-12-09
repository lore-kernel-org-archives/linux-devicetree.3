Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826145;
	b=tv1OC9O5TiFraAlElZXr9SFCrVNMQXaA0EjcD51lx277H4Tf1jvpt1InRVxMmzMIWWc5
	 M86/a0lsSueqyb9HqXIt4A52RY7dp5QjI1S40xNQtNPAnD8Uffz5eOyl8lZucMHbtzP18
	 DIA/qsZj/UMkCkJ9IW7OD0QI4PhfKChJFlcnrD0LCxa4lQ4w2rkJi1kQqUXCy2KcKs++7
	 zRfYauE5gZPrkheoGNGLwCYHZJ7bSat2LHUt+kfqX1hKv1JDPuuCvqoFuIiuQJJeujLVh
	 mGrb5xG4dIk+VowXHpgnPrEo414Bub4I8lN8O6nPEfAEdPBNhIj/MmnFgLCpLl+p9wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1M/TgPOk59wdWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=;
	b=kiRTkTD2RyUZXKZQw/PnYI8RDY24U7ooQwtW0Cvb1IovU/r61bAMrLbg+2dAJOXw/ES+
	 u7UjdAb8FvamFcRw5J9F9Cntp/63wPzsupgJEUgZzR9Eguc7jdRzGmUJaDvZVe/BkKmrk
	 JDBILzOBv/x22U/5LZXHQWr8G5EEtWyV01X9k2+/mJqYBb5W7IwymEDZ/i77LI9K/QNjp
	 1mhvGJjhAmmdKEpuBTVl1Qpe86I1w3UZRXpRNz7MUmd38yyAlbIQufAG/U6Qqa2bExa/D
	 TAlIx+gQS6NgXY/8HVNmN1atrSBt2c/mPYdYNIMfPsa9HQCIOpBeLPYoKXIbexMFHUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M4bGcbid;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAvzxAfI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557D3606A688
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557D3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M4bGcbid;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAvzxAfI
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASSBP3665755
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:22:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1M/TgPOk59w
	dWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=; b=M4bGcbidDFHDblJVDnf9V4usqrc
	ZhXVxMVqZ4XJQ6y+SPmzPBIaYBcosUlNqDzldAkE/tEDcoA67v4786WIDplS9weW
	hTi7n/ZcT7VO3N2iPTkmtZxlaJbHuDWSNYAcZKefgnYFAkSmjpwQXJMkYCna11kA
	x3A13oJVO/ulgoWQNFQ9X9C5S6XCJsn4/xWduTtfEfRLAD9GxPSDQPtmRw+AvL0d
	YWZX/dpGHzu4YbBrWw7W9zECHxOrTJ3UQ5xNF30NfxXIBJCAEXElROtFD8B/uNC0
	rS1GHSIh1jUrwyjTi2ddrHyNDBblePQHkJnYNEYAQ0QKYUMDzHy7e84cnNA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab0pc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:22:24 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05b674e3eso11080495ad.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826143; x=1797430943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1M/TgPOk59wdWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=;
        b=dAvzxAfI33YkiNKd3CEsQOtKiNosek8HoNta1f/QD++F4AZgLbBNozSfJrDh87+gbV
         tSJADODrSxbUv5ANZi7bxziULCi4EDSSi+q8KBE+zrYPQc7/rjTqJ9kDClVdf+nnTg/Q
         I06d+1C3GvmfWeriRD9HcLs1DGiY+042JK6c8KLBKV6UWT6qpdVMoaQ2UpvA9RRhf+lW
         RWUgT7jfD8HXryMbWFbrmwxE7cJDrG1lp03SeHT9fLyE/ykOtXgdqAQGSLsjSqX9BdAc
         S3tuQYp5rCxX8H6xbqw24qaD+irqd3Lh7sAEltykAC4YF1z8snUN+fV0LxaTQM1K7OqF
         luqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826143; x=1797430943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1M/TgPOk59wdWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=;
        b=YDmEwKwCUzq3n+7W+N2EUihwuig1oDr5m8LwjukPHWjDi5KknWB4jxh1bMxPZCDFPG
         jQECirTtDrog88gEj99iUUzwVJ+yH1IrFsuQKaZtgJ2aQrPPW5gwi0fljCD6dPg1SVFu
         X8M75nozCoMU/KLgtp1nWoTSa/IyzWk2GUfKQoPsTTZ8f5gzAG77FY1dSmAUZ9e8QSks
         ofV2WItH5ohdsqGLinHBdX0camuqv9f7Z3TMgiupkAO+Z6KjrYnIsxNpfa3voDbYSS3s
         3pYhOw4O2swwXIjzcrkdNI2rp+IEoqoyI5vMW1hd9zsIuYm6ByaCNmV9kj8ZfllxOYCb
         P2TA==
X-Forwarded-Encrypted: i=1; AL+hErG9vDnT+new+49K4Ey3y3XFT2Xn57JqiVQOPQv4Jg75LL3Siz8ytKxaxBnZlSIViqqzlQ69E0jnjQP5@vger.kernel.org
X-Gm-Message-State: AB4q+uHJt4abR9iPCNbfDEX5VAe1m4JwRCW0PHY4kqZk+leM5asZGv2a
	Q5zncoPm+RDq36p4I3AkAF8m1J4bJq8Hpd+wRHZkY6nNSy3DfjgoF4rnGhAymE+MNg0TM3FqiXd
	ZPU2WaEL9zuzeUvzdq3Ua4/H3x68mgmqqHk2xZxREsQg5M+FIEduUrHGc2efh+Avv
X-Gm-Gg: AZFdTZeEx38gG9T/NaniKkmwpVmKwrDFfSZt0SGBkiEljME0TQhrOBsNywYBnaWw5bc
	nUdmsDWIf6uU3yosoPovMjGovo5t4vqfiS+vNecVircvnowOCfamDAq/g54iIeiEWy0ZdFp2j5l
	xlWnV+usNBc12KFZTizRu/MVyvhL+rPOZBad808kCFmvM68IAd4qQf0KVQGZohyFA1Oc3tXcsT+
	L/TRkfxhjyrkh1J+k9d0gE5Q0ttBkvP5oZ5BXtV2xHPFJdBdS/PgMUJzNnCCHmdvmesjXAhFMhP
	PesOX880qnkI0KjWs5yMgKIRtFir8J/Jridn+sps7ppxn+YM7LJ7bkUR6/kUCYhxcDkmMRsWpAo
	8E90HZYz4F1qZWj5PQbX9/vJbzQl1o62oR0yciM+u8xNBqT+nFlgumoB3T4pqfPX7IHxsvQL48N
	/lsb+kWQ==
X-Received: by 2002:a17:902:cf03:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f42c43e294mr35074905ad.26.1796826143171;
        Wed, 09 Dec 2026 06:22:23 -0800 (PST)
X-Received: by 2002:a17:902:cf03:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f42c43e294mr35074465ad.26.1796826142729;
        Wed, 09 Dec 2026 06:22:22 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:22 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 5/7] usb: dwc3: qcom: Assert controller reset on remove and probe failure
Date: Wed,  9 Dec 2026 19:51:50 +0530
Message-Id: <20261209142152.3389756-6-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196420 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=SipdNjeEsZ0rhQ0KXr4A:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: -pHi35P2xDbITyaA-2VnURxxAgfwbGUi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX8PcJClSbtboL
 5X42XmpgL4xvGRdb3UZXEWsIw1UjMqbe/JGBxKXUuFlsWyh2Vm00XiL2W8xVKG26flp4pGLM5x+
 tpbldustKnG1xGJJm8Ag1R6PdxEoCzp0stLG1PIbj4ZQQdbsxn30BMNkHdrm4pMo7tb7osr01PS
 /u96zKjLJX5Wu0iHFsHPlE089ZPZyFADZ6p3GeYsRblJXCsyKkF2FSkrnwTJZePLIfekl00yOzz
 WU5FVrwgdfsql7CAcgvVzqU6UotrbgL3gTEwwXgjPZyeQ6JIITV9jaDG+Flj+Ky10tHi1OjoZFP
 bEi4064hPMJytZ40VqhRHaRAhtMP5LDc7Ba6jRbBqNj35HGFpg40NrKvf+Jw9sAc7EsTMX40NGb
 IxFKPvx0FXl8pyqn5p0dgPo2Z6Su68L0oTkNnm2AvPeu4cpF/iEMzYAJMrP5axD2mhgH2wcy9KM
 o0S8S+Xrg4qiYBDkI5w==
X-Proofpoint-GUID: -pHi35P2xDbITyaA-2VnURxxAgfwbGUi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX74RsvZHhIuZH
 WM5BjCZMJorivXJA2fMy7y+lVLzfo+WeAy9BVko2RgObyxECX07nAtuJUacpRouh4WqukrwFWKL
 EFBgBNO4X254a+UdCsdK1dszlgZfM14=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

The controller is taken out of reset at probe, but nothing puts it back
into reset when the driver is removed or when probe fails after that
point. The controller is left running when its clocks are gated, and a
later bind starts from whatever state it was left in.

Assert the reset before disabling the clocks on remove and on the probe
error path, so the controller is held in reset while unused.

Co-developed-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Signed-off-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index f718460936ab..7ce007085e68 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -876,6 +876,7 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 remove_core:
 	dwc3_core_remove(&qcom->dwc);
 clk_disable:
+	reset_control_assert(qcom->resets);
 	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
 
 	return ret;
@@ -890,6 +891,7 @@ static void dwc3_qcom_remove(struct platform_device *pdev)
 		return;
 
 	dwc3_core_remove(&qcom->dwc);
+	reset_control_assert(qcom->resets);
 	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
 	dwc3_qcom_interconnect_exit(qcom);
 
-- 
2.34.1

