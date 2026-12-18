Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594274;
	b=DuoAI2luLzr5DxEX4bBCvCgMAUqzob8lHLijtR4Xvft/o3lD02nseM0x1ZZ27Y8NDjtj
	 Ydxmk1BmBmZA9Cq38Zl67cftz2BYiucspA8y1DctNneoO+xSH3VmipbFxweNaKkPH61I4
	 DwU6q7bE5erD7lsJf4SeTBOWafE2iJUJdUf/olBsh8GuwA4ZfessvEWDevwa3pc11gyP+
	 DV1tb/mNyZDdR1TiKf8tqGCZCcyDVXp4dK0kfGJWrwguhbqtaGinC8004F13LTlIRDrV9
	 eZDlPFLfCgwfcK17Z7fuJETXTYEwWVmpRA2aXrr7trRakMFpzKxOj5SdSz/VJnBPJrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
	b=bVIfSsDdQN+IzPkXxs5LcdbldCRnYpgdMcMcg/IG0Y3dtoKN1w67yEj1zv8VBaxqlh6L
	 gSN7uSqoAO8wRAVVqTJxxDmzFsDq3v2or0uUpRtbY2cokoFkS0SMDYq4DJeUQ78TLcscq
	 DRs5QCT5B/NFZXtw84rMuOAyUeyJp+WreIkD7tHSTj0hPs9rPPUnQKrUYBDFh7N5pGAw0
	 OmgrDkshQai8HwzqzFtRL7J8z+dFl8f4hQhTeJV+JlNW6StdHKlfoBTyebtni74AGpPII
	 xb3sXv7J8i8T+ZQr+JTnf2qHWl5lVkW8CE35u4TLVtUQNZsukI+r4q7jo2zRap5Q39Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ClHEpQUp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oo+smHbU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57650606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57650606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ClHEpQUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oo+smHbU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfraa2075057
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=; b=ClHEpQUpFLb5vqXN
	ZrTpZlQ5CgaiS8n361SCH0M0n41kqZVHcJ+TXVJCmBYOeiZphhFdOG3LFDRdrXPr
	s7mIIYmcHm+KGgeSKgbJoEnxZAZ41Hq5bIADGn8UWetvqZD5isWzoF+RLj8yr1jW
	s3Pvb1kZENQkOStvJtL/IOLpJ4R2UhP4tE2Uh5m8sO1zxtzlC9Xb/AnvV1p/bt+S
	frSjTJUxyObeHJ8bVFz7rXsa+s461p3ychcuCYU/fgiyW2UHQFrDuYD0M0ZYYt7w
	bakurnVYzCDdDV4vF54ClumVI1Hit1uKgxYJg5CDjMTKN1anYoFjp6qyJu+sSpuz
	cgekLg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a46s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:44:33 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b93133b79cso1460169a91.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594273; x=1798199073; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=Oo+smHbUk/CJKexnqZFBdiEJ5WLW09EfwtqlIiS3RaprUdYlxUdhK37YaPYAXuxJAe
         NB2gbyIzdzXx+KdqYayR1rOKG7WRS8AY8fzoKESwhdjKbXRo24zVZbxUJBO7JE3MEjEl
         UZGXQaAAzosRBpHLSmaEg+MSZW3FSuctBryb/fDotkanZ5Jg8cCGtWxhW1edf2zx+iHX
         BppfsFhTPtKQmEpysRu5LuHYRsJtqWSBS/Nb4lKoOS5NGFoN22kHq3y4KEHQsyNvzqyG
         FetoO29UZKC+Pi3cYNkFKd4ACiRZIZ66Kp2KkvQKpSZ6tn9DiOftnXrkY37vOLscTWM9
         3W3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594273; x=1798199073;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=DBuraQIKypAtBjeV24vY5gGTN1fVuEWFA6bbXFCXydCkDUt4ax7ZaoemSSiFOeCBLc
         qemcTQsWG/KUq1AIcj9ETNDBpvXPrRU6AAUyzq+78t97fSxFbv2WD2Yv3QgqPNc8vjpD
         XxhpM2LHtWU1J5Upn+rxYg6sq2e2ni6gtd7R3KKuj+DoUFuCMwB+DHS0qijszKHvVrHH
         58sXNVgQmpCgPzYOOTSTKoTbpz9bG++9Yl1Vyvr47I6ciEZsOa6ikKs+jkOhvjZl3NTN
         RrlLppdOLTRxfKgg+KiEKL3wC/OC00UzvOOo9x+EhLueAAY7IbMI0f42SLP1LZwdmttv
         5iPA==
X-Forwarded-Encrypted: i=1; AL+hErHLHM6zduEx1fHCmdvaonlw1ZX9aj3ksWKYAGFMbdefU0gr+dj41MWBl4vzvrePJ0agY/eg4OUW1q2R@vger.kernel.org
X-Gm-Message-State: AB4q+uF5LOd6V50uMG4rIYd9zTje74Z27PMEimVe7f0Ot+ELYiGfPsEC
	7j26/x+FW7q9M+Q5jX8IUWu19ew3qyJaKmSfxpRRUit9VyZ0ONsx3rA3E5heT5verIhu/Q7owmF
	cr875oAVwn7Aw8aNPwnVz72O7YW9YvpqFwxgg68nB3NJeOhaLYknPRs6L/wIX8khV
X-Gm-Gg: AZFdTZfzadk7xIWFDc2HWarmiYxqIgHdfU/A2I59mwG1ZYhKvtNuN8YNx81vto1m21N
	rDHoeITvHa4R3VnZscjHXyWEoQvVrJ//7epX6laYtpca3TpoH0gqsN7SfT6wIanlAhY2sPTSSac
	+4iEo9n+0OsWe5dmyYTxrHh9JmwrGP2B+tsGP9k0Fznlj5F7NShsznpKxtJ37yXLZdNAfLt7hpX
	ql3d8pOzBUZ0QOLHKcXpVV2qq/e/WaDQ/eO1Qkkv18v2RXbw2t5qKPXAOT7Yn3utje40+twvnux
	JamGeO7cwTcY0kBd6OIeNLdl6Pve/rcvriRp24WM0iVwXtIIXX1pEEDPTcl9u7Vxs5A7l1bA8IO
	ITmN0gRtEdiYmiszt/iVJyxNtb2uBCm5rmoO4LX8qQMTUIbcsCPOzmI4Z7Dhaygv4uXxgLFqqhK
	QnCbZbNTaWklCXvw==
X-Received: by 2002:a17:90b:53cb:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b96ffcbf9cmr4582032a91.38.1797594272694;
        Fri, 18 Dec 2026 03:44:32 -0800 (PST)
X-Received: by 2002:a17:90b:53cb:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b96ffcbf9cmr4582012a91.38.1797594272167;
        Fri, 18 Dec 2026 03:44:32 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:31 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:03 +0530
Subject: [PATCH v9 4/7] regulator: pm8008: Add mode voting support for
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
Message-Id: <20261218-pm8010_i2c_support-v9-4-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=6726;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=SMniNFimxAsKvnn7/y7haIDCh6vkcbMd9IGiKZYuJrw=;
 b=3fNsjh9E7uvUBH+Gy+s+WYttM8y8WnvU80yMnxFB1F74HtvMm59bZOwsyiPb1zvmtiuSNpqIS
 fKzxMoac99xBKI9oQOjeiXtSaYxOFbVkRWqJq+X6+IVVKpytBv+0tiH
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXxrfST7k5YcHz
 ULIntO9BqRTqPt+iatJKtXubISijmUoBLr0XZrTSQRjyvQ9AYm3Vwt1BGahmDJNWewd9Ty03SF7
 jK6sHImR0pPF8Lg5MIqoge37gFH2rqnv+gesDyIktQd8IsuogdiHsk9gnCJ1Ye9sGMK7q93XQ/U
 AG+Oyw+2uV7BkrdNyKmXJig+tUgTJrKuGsAiAJIAvRfvdHO514HNNosknbDn3ILwo4TGxutG8/9
 kIGBA4OernJ/W/eGy4v1zoTN1EZuHoPeFEF3KxfccwROgX1fkvjLiMxfThY1vGl2ETuxyLwKji8
 f4ZQtUxclI0NhkxGqWw1S+lUyN2cB8oZnpHQoau5/vxvZ19epr4lAiD+kWrL+6sbvnSpT70ydPF
 A0ZHww/VW48LRGTTH0WO/JjUlpGiS0g72teoKjEepK4ZUV/Eyg6daNWNlNjtWE85AMuyZxVB+14
 1t2dtj/pj6DYsDBpw3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX+WPcSH90Jp0S
 JXbB0AAyodXbdnHmrTp/R9A/rssrbRbYRR5y+NLO29s54IpfG0QwKhQ6tFWG9gmGNC1w6ts5dcS
 0ySbCiTC3b2eH98cZDyXgLqOjrHvddk=
X-Proofpoint-ORIG-GUID: hRbQsnlvXMYv7gdBbi7bqU0e4-KSs0yP
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251ca1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=hgPl9QUGtXEYX2-Y5igA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: hRbQsnlvXMYv7gdBbi7bqU0e4-KSs0yP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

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

