Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345507;
	b=iSHvrpSDJ3R4Cr88P4DayvEOQUxzTUYxW+4ITo/NpQq03pmMMRJmcgNSP8UdMx2bgq18
	 KYBbbDdAXjFLk2owtnF0yTOvjLD00T0QH+yygZjOvHIYg8cyMcHieBUwuWfWFAt/MlTfQ
	 W/TfC9z+GsVLWhSzNOOCJoOJUi6DfM+Y/RYu9UhOrITqk+duJC92loV2XRWRRPfj92js1
	 dYthNt0zIAAn6nOROzjQ/6L8dgFNdX1BYU9rgDY/Ne4bqRmBrdetg4CTFTlF/Jl88eewP
	 AVvkGL3edFBswfec9ZDnh2Ho+ZWhSyLebStMjJXGE1ehqSRlhQWFlJFi8MsVtNUTeOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
	b=YwvhvbWKtu4vlIdAuhZNPgxZ1LINEcY10EDvhTF5J5X5js9VdVCFa5mlyqFjzPC2nlkS
	 JDVm+OZLFrRycgcIDy49NWTzy6Fic0qyZi/moMcSpQiB3iuxWLV0T7RM19EGS/pfrdjJF
	 ARPv8f7h6PMYmZFBBBjyanUEQwrwiePni/NB0sIXXqDENSR3bevytiRLEDOh2Uv54J4B6
	 cjanyo1lxmY4iGK2AfgVfCohM9uNl7OVBG/G7Lk8xFITDQoHAG608DX3LFYQLBHMEPr4q
	 FWypx16P4uRF8ol6SbYSn/a7VdkugWLrfmtIqsOkoL6p84VuKB6uv/PumXGcpPls0mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kc95d8sv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCLmfihK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0FE606A33B
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F0FE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kc95d8sv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCLmfihK
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1rHo469313
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:38:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=; b=Kc95d8svGvK74pzV
	hE5/SUpvEC3SJQQDWjBkL4nOLktnSxGsbOAFhLSrBgKLwIkI0nVIRo2mMytV8rCz
	dNT2lPVRkSDETS5PzHg7EAgfkj+dRVupMco6CnVSKGX0uqVZ7OAEdzCt4I//qKPy
	83nZdMKYfwxydDlBCJIbKlbYp+07OYl9+aUoJRFsDogGy+UHT0peVVrw+avVZH4q
	K0x1J1KzZPBJuRAWwCK02a3FCiXBIIVWCaWkV7xz0tuA7RVEO20HJ3+iATMCQAx9
	4XuzcLzYMd6xEZSe8kirCsgdmq1qPTW0QL++sWyhRvYHQgrmlYmGYYTDj/W2PcEp
	Lmj3Yg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsuy4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:38:25 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1367056b3a.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345505; x=1797950305; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=SCLmfihKB4UW2CPZx8eagRCVydwUW4lRvePYdrL57e9duBQYuxFt1XRmJVoKwaZZRJ
         XBVFnd+SvN441uhXFlaxw14QaR3NuXhfSfPwNv4c/9HKVuUbuGfPGGYKW95Xx5BVOTZL
         elsuE1xzlvKBDz/rr3gxNVZfM3SOUHczagFOlHH+chpfSEQHyehivvn9smQg2M4zos1G
         2Zknn1Epj7HdRdN+/HQFBs5sk+AJFrHOU9XV9Zbh6T5/zK57Fu2L4RZz15UAN40m4QWi
         B04Apd8ulSLP3zMuHGKcGxb2A9M0Z34GKuwtXR22mwPaVnTUTCwY2oXt8W4EyAZZIYee
         oCvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345505; x=1797950305;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=l90NVxPPo41xQoygomE6rQmLYSLGisSZpmjSEtSeRyPH8cfUdZS5yDbrzNJqOtJ4Jt
         PR5CELUhy90t0NP+kgxaZc/1meJNN7vSI2BbSOc6wIxgNxbQD5hU6qUimqVsWxWmIInV
         68psCHg0wOxAqRGNO3+uyRsH5r78AiO/jNsH/aRlbzDLLEZdn+/2pDLBkux5LaK1cNMs
         BJRV17ktiAFZ0z7vi1C4hedYCffCE/7FceAwCJlSguYeNr+7lPoLjXsIm/+ceRa1sQR2
         YsIAgWgUXxeEpEPViVaQ6ldAkCXT41xiuykzG2ihZmMaWriAFsCOJQrX0AU1VAU3zDl+
         oCvA==
X-Forwarded-Encrypted: i=1; AL+hErE4moEfNhxl+DwSR2mLTDDUsQwAGzxdR69s1VZoLrnHjKr1zvmVUhx1OBWChqfTSwplN7UsUhKEPA3g@vger.kernel.org
X-Gm-Message-State: AB4q+uFq0jVNesaXCWq2jjFNamp2BGOWulSZgt3e02EM2Ve3SGmEoGG2
	pbXazyId3qONtr4o601UU0mYwp49h30b13gxFb+ss1GKGzSz2CEs1efdat6q0wDu+D/h9iz6TAP
	ft12emZ664jBxA/o6gEzKOYxUsGQzNUpPeZq5nANwPvB9DeWRnebrxwcZ4GJbufcU
X-Gm-Gg: AZFdTZd57zfapstX9nnuvWGEGl3QYWvxcj2/qUIsMvzfz2+Lx/psN8G7OntJzpl4t6R
	A1/AEGjAkqikaqpjiUPevNGY01yKjc369ctSdnDqfLoT/zZl01r7lWkZy7XPW0SCcqHZX0qT1Uz
	HIb1GLVxLLs1DlqSQ0sxl3ySWnKtn7QBUif3A+qGV4Qi69a7GCosOv4RbRrzMYn34ewo6IrYf4C
	BUNM6WYnARQCQVBo/8AHZ/RNMj3LoyZvaJ6lMYvgPF6JTl44vyI+tSNSKp08qNDHLeD2/VB3uka
	EbETEouWQdlySrXiAW6X7EmRM0R3vv7Hd2AfNEldeYmjMNmLBehxgz4nMBr8DpApXtjR8G6c/0c
	ad5Fkd5Z26vkdICXvaSDCEF08Yd71FqktQx8LzrM3mnlE9GD6l52SZJwrXz/jy9QxoklovLSi5d
	PfvoCZ/A44sdsCoQ==
X-Received: by 2002:a17:90b:17d1:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b8e9fe1aecmr8640142a91.10.1797345504411;
        Tue, 15 Dec 2026 06:38:24 -0800 (PST)
X-Received: by 2002:a17:90b:17d1:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b8e9fe1aecmr8640094a91.10.1797345503833;
        Tue, 15 Dec 2026 06:38:23 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:23 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:52 +0530
Subject: [PATCH v8 4/7] regulator: pm8008: Add mode voting support for
 PM8010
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
Message-Id: <20261215-pm8010_i2c_support-v8-4-bcc15d4e5c75@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=6726;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=SMniNFimxAsKvnn7/y7haIDCh6vkcbMd9IGiKZYuJrw=;
 b=vjWKsFPxqIxjn6aHbEKPFsX3qws7i30vLVwUwrLICE7v34A2Rsn0QSjdEugz9bgPdOOUp0GzO
 xg1LlWzOd84Ahde7aMWQqd2sUWps+ypJpCTo8lDc8ejr2/Ha98dEQn7
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: A0Ac9SU_OYoIQsdSVTznZvTo5Yc6eh_B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX0DNR1lpBEhV2
 LsPgl1VLTlVrOtWGtk2gcXug5X/THYp2Ghp3rlMX+cw1BDAULWKjnw3mTuychI/r9Papg0vNhRq
 97oDj7V+xt0QbGLRSYjjb2vCv1hLMnc=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2150e1 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=hgPl9QUGtXEYX2-Y5igA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXy6NE026ZpEBi
 EMzUmPUQ4vtUASmb/zClOf/FGKlKp0WGchZa9I2ej9/fOLPcc3duB+ju82BM02HdGi1SuyS9mS+
 1aYA/yY9WhKfBKCI7A/b7n2kcR0JYBPTLhWHG/QeVEgYWuV/I7v4v4ohEOi5wVrsxaHcbLGaOPA
 6bXk+et2Kr4lRwejN+pAPVTV6vjVW8DCFZbOXvuajYWcI9/adraItilm8ig4zdmWx6a/u3VN5KR
 EUXmTu99XsNto0OucnL5nTK/eXFGntYVr/O6x7mhSxnoOcNlZBq3PqECbvmS6hfPdNs2LPMpnmA
 hIe7e4nixA22/6W/cTX5D0nDf7nndVHINRFVGFcKVAKVEU40W+daixwEAaKTrHS+XCLi/QotaYy
 pjNnNcL5NKW4A2MOqQSF5GbRGKqjdQ==
X-Proofpoint-ORIG-GUID: A0Ac9SU_OYoIQsdSVTznZvTo5Yc6eh_B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058

From: Dhruvin Rajpura <drajpura@qti.qualcomm.com>

Implement set_mode/get_mode/get_optimum_mode support for PM8010 LDOs
using the mode control register (LDO_MODE_CTL1_REG) to allow clients
to vote for LDO modes. Mode voting is supported for L1 and L2 alone of
PM8010 LDOs and not supported for any of the PM8008 LDOs.

Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/regulator/qcom-pm8008-regulator.c | 105 ++++++++++++++++++++++++++++--
 1 file changed, 101 insertions(+), 4 deletions(-)

diff --git a/drivers/regulator/qcom-pm8008-regulator.c b/drivers/regulator/qcom-pm8008-regulator.c
index 0ea4ac016dc2..027d8dad5c06 100644
--- a/drivers/regulator/qcom-pm8008-regulator.c
+++ b/drivers/regulator/qcom-pm8008-regulator.c
@@ -17,6 +17,8 @@
 
 #include <asm/byteorder.h>
 
+#include <dt-bindings/regulator/qcom,pm8008-regulator.h>
+
 #define DEFAULT_VOLTAGE_STEPPER_RATE	38400
 
 #define LDO_STEPPER_CTL_REG		0x3b
@@ -24,6 +26,13 @@
 
 #define LDO_VSET_LB_REG			0x40
 
+#define LDO_MODE_CTL1_REG		0x45
+#define MODE_PRIMARY_MASK		GENMASK(2, 0)
+#define LDO_MODE_NPM			7
+#define LDO_MODE_LPM			4
+
+#define MODE_CHANGE_UNSUPPORTED		0
+
 #define LDO_ENABLE_REG			0x46
 #define ENABLE_BIT			BIT(7)
 
@@ -31,6 +40,7 @@ struct pm8008_regulator {
 	struct regmap		*regmap;
 	struct regulator_desc	desc;
 	unsigned int		base;
+	int			hpm_min_load_uA;
 };
 
 struct pm8008_regulator_data {
@@ -40,6 +50,7 @@ struct pm8008_regulator_data {
 	int				min_dropout_uV;
 	const struct linear_range	*voltage_range;
 	int				n_linear_ranges;
+	int				hpm_min_load_uA;
 };
 
 struct pm8008_match_data {
@@ -71,8 +82,12 @@ static const struct linear_range pm8010_pldo_lv_ranges[] = {
 	REGULATOR_LINEAR_RANGE(3312000, 31, 31, 0),
 };
 
-#define PM8008_REGULATOR(_name, _supply, _base, _dropout, _range)	\
-	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range) }
+#define PM8008_REGULATOR(_name, _supply, _base, _dropout, _range)    \
+	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range), \
+	  MODE_CHANGE_UNSUPPORTED }
+
+#define PM8010_REGULATOR(_name, _supply, _base, _dropout, _range, _min_load)    \
+	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range), _min_load }
 
 static const struct pm8008_regulator_data pm8008_reg_data[] = {
 	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 225000, pm8008_nldo_ranges),
@@ -84,9 +99,10 @@ static const struct pm8008_regulator_data pm8008_reg_data[] = {
 	PM8008_REGULATOR("ldo7", "vdd-l7",    0x4600, 200000, pm8008_pldo_ranges),
 };
 
+/* LPM setting is supported for only N-type LDOs of PM8010 (L1 and L2) */
 static const struct pm8008_regulator_data pm8010_reg_data[] = {
-	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 172000, pm8010_nldo_ranges),
-	PM8008_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 172000, pm8010_nldo_ranges),
+	PM8010_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 172000, pm8010_nldo_ranges, 30000),
+	PM8010_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 172000, pm8010_nldo_ranges, 30000),
 	PM8008_REGULATOR("ldo3", "vdd-l3-l4", 0x4200, 80000, pm8010_pldo_lv_ranges),
 	PM8008_REGULATOR("ldo4", "vdd-l3-l4", 0x4300, 80000, pm8010_pldo_lv_ranges),
 	PM8008_REGULATOR("ldo5", "vdd-l5",    0x4400, 296000, pm8010_pldo_ranges),
@@ -134,6 +150,70 @@ static int pm8008_regulator_get_voltage_sel(struct regulator_dev *rdev)
 	return regulator_map_voltage_linear_range(rdev, uV, INT_MAX);
 }
 
+static int pm8010_regulator_set_mode(struct regulator_dev *rdev, unsigned int mode)
+{
+	struct pm8008_regulator *preg = rdev_get_drvdata(rdev);
+	unsigned int val;
+
+	switch (mode) {
+	case REGULATOR_MODE_NORMAL:
+		val = LDO_MODE_NPM;
+		break;
+	case REGULATOR_MODE_IDLE:
+		val = LDO_MODE_LPM;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return regmap_update_bits(preg->regmap, preg->base + LDO_MODE_CTL1_REG,
+				   MODE_PRIMARY_MASK, val);
+}
+
+static unsigned int pm8010_regulator_get_mode(struct regulator_dev *rdev)
+{
+	struct pm8008_regulator *preg = rdev_get_drvdata(rdev);
+	unsigned int val;
+	int ret;
+
+	ret = regmap_read(preg->regmap, preg->base + LDO_MODE_CTL1_REG, &val);
+	if (ret < 0)
+		return REGULATOR_MODE_INVALID;
+
+	switch (val & MODE_PRIMARY_MASK) {
+	case LDO_MODE_NPM:
+		return REGULATOR_MODE_NORMAL;
+	case LDO_MODE_LPM:
+		return REGULATOR_MODE_IDLE;
+	default:
+		return REGULATOR_MODE_INVALID;
+	}
+}
+
+static unsigned int pm8010_regulator_get_optimum_mode(struct regulator_dev *rdev,
+						      int input_uV, int output_uV,
+						      int load_uA)
+{
+	struct pm8008_regulator *preg = rdev_get_drvdata(rdev);
+
+	if (load_uA >= preg->hpm_min_load_uA)
+		return REGULATOR_MODE_NORMAL;
+	else
+		return REGULATOR_MODE_IDLE;
+}
+
+static unsigned int pm8010_regulator_of_map_mode(unsigned int mode)
+{
+	switch (mode) {
+	case PM8010_REGULATOR_MODE_NPM:
+		return REGULATOR_MODE_NORMAL;
+	case PM8010_REGULATOR_MODE_LPM:
+		return REGULATOR_MODE_IDLE;
+	default:
+		return REGULATOR_MODE_INVALID;
+	}
+}
+
 static const struct regulator_ops pm8008_regulator_ops = {
 	.list_voltage		= regulator_list_voltage_linear_range,
 	.set_voltage_sel	= pm8008_regulator_set_voltage_sel,
@@ -143,6 +223,18 @@ static const struct regulator_ops pm8008_regulator_ops = {
 	.is_enabled		= regulator_is_enabled_regmap,
 };
 
+static const struct regulator_ops pm8010_regulator_mode_set_ops = {
+	.list_voltage		= regulator_list_voltage_linear_range,
+	.set_voltage_sel	= pm8008_regulator_set_voltage_sel,
+	.get_voltage_sel	= pm8008_regulator_get_voltage_sel,
+	.enable			= regulator_enable_regmap,
+	.disable		= regulator_disable_regmap,
+	.is_enabled		= regulator_is_enabled_regmap,
+	.set_mode		= pm8010_regulator_set_mode,
+	.get_mode		= pm8010_regulator_get_mode,
+	.get_optimum_mode	= pm8010_regulator_get_optimum_mode,
+};
+
 static int pm8008_regulator_probe(struct platform_device *pdev)
 {
 	const struct pm8008_match_data *match_data;
@@ -186,6 +278,11 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 		desc->of_match = data->name;
 		desc->regulators_node = of_match_ptr("regulators");
 		desc->ops = &pm8008_regulator_ops;
+		if (data->hpm_min_load_uA) {
+			desc->of_map_mode = pm8010_regulator_of_map_mode;
+			preg->hpm_min_load_uA = data->hpm_min_load_uA;
+			desc->ops = &pm8010_regulator_mode_set_ops;
+		}
 		desc->type = REGULATOR_VOLTAGE;
 		desc->owner = THIS_MODULE;
 

-- 
2.43.0

