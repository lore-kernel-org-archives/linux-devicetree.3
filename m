Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835556;
	b=d3B7/zHHceeJW26AsCxGyIH+LITFR2yjW/5S7IqHd8pdzN62Rayq/6ieYQ1ch1RmmNKD
	 QmeEb/4wEldPMf89Ti9URBKhA2G4IkE4HbQdxsTsiXt5RZeQwDHBwD4062SPzfdtgy7dQ
	 wXcrDYamgULAavV8DLGNv+8YM7xjtjYVouvOSYK73chdl3+M7UBxRWmOVcXFsj1wVh957
	 PiSERaoXkT6MIpTuPIcPEE1quD3epZ0204NcIu7a2sw+osg/mHhKuRpypIc3Hxqi1hZj4
	 Al609fjMF/Rvgx1+zhMUdV164rhE+gH0P6iuCtOxhrG0yOa197I3bCRO/Z0F/LPfo6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=;
	b=qaKpTU1pM4+igcNHS2BF0DsN+CEKgdGjyk1TUHUtgtH/cGZEEJPFgRRr9lEtiQa8U9MH
	 LiRCT3am3ScrmZgN5MdadbNj+HrR5d7G3JHbin0/ixnCzN3GC3jQ3mC3XiJwX2BlCq95f
	 DX0MTDQeSUMayzCygdC6XURhfyG13vvgvqOL4waQn83FGC7GILn4wnW5HK5j2t5X2sMer
	 4VrMirFCRAySM4Per66qu+zhozCxptwxOMjea831vFWjHDS3/ja96Qex72wieaHPWu9jt
	 x04RnJAsteskwn+Mfo8wOeCzodBSKP76rOByfTwO6YX6nLp5Ug84ocBJ2tfW4AsU+Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lk524u29;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NzORp9rf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E58606A338
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E58606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lk524u29;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NzORp9rf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6fdxC2634455
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:45:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=; b=lk524u29A6g1fr6X
	1Uqg4vn9l/UCSwuovasrnpGaNMrTt9pywxvCCx8gHyKa2Av9zAHNWYe65ZTP7W51
	1cDibXbByjDbtgpPR//Azww1xfdTyrk0A5vIAJyo5i0m9rs/0nldD/V7Mdi+GtpS
	DSYF3RXXkXVa+rwu4Zn+gvBm8pOUUtZwqC00ru3Kl5/VwmW5Quezoo/vZgpZ6HH1
	GyMCRspbIgc2IztOSRCbWE7Eu8WaSkIaBLIkjqGpd68bUM+ILtpJa4z0ycp+ytrl
	t/vqZYo6WNd5CQJuzuw58GfwlrVF0oqOKXGugXMwRrzPeq7TAtHkgqaW+wy9ZFSJ
	0ZwXWw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qr0e8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:45:54 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa164ef9bso5923364eec.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835554; x=1798440354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=;
        b=NzORp9rfM18JnGNi8CcefTe50mH/lPLg9W1Mgj4kwns0SrVqJy2N6RstMRqpmUjOaZ
         kyB5oxZo/XGAFGFUV9FRFuFApgzw3MN6wEIKIAK/6AMaV6Gu9iAKRkxe0/mzK/WWY0LF
         waYVHe55jCshgiwcJdhsu8zTGpdaYmSeP94Ey9ABW20RyPN5Qz8LEefxcLEQ/DYQZyc0
         tLFi9L8emW52sgydytZTwVmU2PDaMibWlU8jdG+7RC4F5XDrmUbAzI0rrdlffVH7atp2
         0rFjXBz8v8PrQQVvSrN5rUVssBtRHLU17/tkkA93shG4/ZXllRk1sbEQNp2HwCgkhnPq
         D1qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835554; x=1798440354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Zgp1mDzl0ZrVJpxjCYjKy5SFhnfflHtPAUeLh6b8LU=;
        b=LGJAeUx2xHhCRuVK2HiFs8o7qzHR7ANcXo24W5tBGWanZU+xuB9e/Zyo72+PvjaqrN
         3lPNRa7+GeXB4UQIKefYG+HRJpJi64bO2kWNI8MPLf3tNqdBhCsBSluPK6LONVNDnv/2
         q7tC6zEo8GaX0ghgBSbxO1Jqqegi+9pO+i61dT/WQaWmMxVC0QeYN6TWaFsfTWkxmYW1
         mXOhp0upFifY93hjVvYFw+tj4jVxrQl+CAs9HX3dL/EItNblw/nZkqX1cLmq0z4/WX8Y
         P/tI5zK2xrMFuwZqBx4LI96gmRIwerDm9jI6IM9C9V4qnVnLAVB+zMpEm5ImTH78gIsE
         YRxQ==
X-Forwarded-Encrypted: i=1; AL+hErH/UDHbQHbZl7LMGyR3gyZ7aYTJIinmrHqtrbLMR3gXLGcpK0uTXLAEHaGEFXYLwP6AQRWILD3QoBOE@vger.kernel.org
X-Gm-Message-State: AB4q+uFR+Pg7KScxlNVT2ewH0/SMQHQAbIrV2T1G2OH+1GOqnK+UCVwI
	uzXoW5UygTWcFZuxTZ+BSx9IoRWwhcp2YMDWrqKU/AGFR8QhdQZcBtRJlk9kbHkaX+TWI5AJ/cu
	yewse1t7SgG3xmGP5JX55wf2MwEc9AGjDmWqzAVRDeDdN2xfbJaESXoBow3lq2zoI
X-Gm-Gg: AZFdTZeAjB/6W0yCbVM+M5iLrejGQI6rzKz61eVXqaTQXdMwGrqPvYxrRDTMdqtiVWm
	0aymXweme3UMb2ghkAKzF9iOOrk2vhhGhWIY5nkRgrGTlJP3cMcLVDGZQnsIEtNtMggOsTj+cpx
	CnKE2R/IjiEt5HxXvRIPSeSCqCAC2OvIC24z5Km8vDbsX7n7g0NlerFve3p9OoHMmnj+3HZ7Ch2
	F9R81mRrsUVJTNipHxNxCbycSDy3yn0xNHLbn+ozORLKexzr9qyDEH3Ma4DAqiaPY/1ZKlUKKbW
	/m+cYLdoPeMnc54+RMyAK4qIaymKT0T8NqcXxckU6K7GZvtWtm2QtSE9PYzBw5SAlZ6+9mF5IaK
	lLMQo/9L6m6v5ZJak+4o5ZA/W3HMA2a3Wxigqf47qUBWkaM1dgiHaLGBxhGz6RJ7SldBZtB8V9G
	Ir9+UwDutqAahXqAgxjcb0er49gffhv5dYDLq9+R8jvZ0JibRWwddYieEY4oDhr+4B8/+hTKbch
	8huDGSKLmHET3Nnbg==
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr9589990eec.30.1797835553778;
        Sun, 20 Dec 2026 22:45:53 -0800 (PST)
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr9589956eec.30.1797835553317;
        Sun, 20 Dec 2026 22:45:53 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:53 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:30 +0530
Subject: [PATCH v4 2/3] clk: qcom: ipq5210: Use icc-clk for enabling NoC
 related clocks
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
Message-Id: <20261221-icc-v4-2-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: DFolJ1YkrUO84awDzEQXlHH4QeWJL4wK
X-Proofpoint-ORIG-GUID: DFolJ1YkrUO84awDzEQXlHH4QeWJL4wK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX45SOW+0g/74G
 JgomcwMgkud+9I5/8GuwvOwtJFYXT6ZbIG3aF3CQLlY1rVyq4VYM2SlqsJddE+5v40IrSPXJVwY
 PGl41EDjaZBvoFXGeiGmsT3fq9k/CTI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX/wVx7/QmJipu
 IV2+TAqJ321F67N/PEYW1ev7IlCcBbOGZM9QagT0XDraV8ucCKeTsgvsw0ITQihVEMlt8WJAb+R
 nVjmR+b89A8YdvucgYrGV5W4f/ghimT39YoTnDZeDneJ2vkCnqexWyFL4l5ZtaqEGWx2NJA5t2A
 bvb0oY6fllJlZ3mNpMXrWH6uOEyvnXb+CoRagpQDnHcaNfldTSo+lOj594Qx5J+Pw6yiiFDadUS
 Tum2UUa/JQN2p3tNvGF9cMsm0bXp15jl3h+u0i6hoBEQ1dseVx6grJ0/HCJhmKV8dkYLGRHyqRb
 c8TVNRg9KB4A9yMVSg48adpAZRnx7f5R7LrldMMF/dZJPTSZ1pVW+pEqHwIzgerpYRvt45usULY
 8szf4TTK920OgFr0ugsDFSK4URKEs8dt1T4rzQq9SwjXV0eQfl60zR/NU+ji+6DYZIscCG9382q
 4WLIMMK30P7tVrp4cAA==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b28cb23 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=2vMkRBvVivtXAe3DWLoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Use the icc-clk framework to enable few clocks to be able to
create paths and use the peripherals connected on those NoCs.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-ipq5210.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
index d15bcfff1759..a89fec2b565d 100644
--- a/drivers/clk/qcom/gcc-ipq5210.c
+++ b/drivers/clk/qcom/gcc-ipq5210.c
@@ -4,11 +4,13 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/interconnect-provider.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 
 #include <dt-bindings/clock/qcom,ipq5210-gcc.h>
+#include <dt-bindings/interconnect/qcom,ipq5210.h>
 #include <dt-bindings/reset/qcom,ipq5210-gcc.h>
 
 #include "clk-alpha-pll.h"
@@ -2606,6 +2608,16 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
 	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
 };
 
+#define IPQ_APPS_ID			5210	/* some unique value */
+
+static const struct qcom_icc_hws_data icc_ipq5210_hws[] = {
+	{ MASTER_CNOC_PCIE0, SLAVE_CNOC_PCIE0, GCC_CNOC_PCIE0_1LANE_S_CLK },
+	{ MASTER_CNOC_PCIE1, SLAVE_CNOC_PCIE1, GCC_CNOC_PCIE1_2LANE_S_CLK },
+	{ MASTER_SNOC_PCIE0, SLAVE_SNOC_PCIE0, GCC_SNOC_PCIE0_AXI_M_CLK },
+	{ MASTER_SNOC_PCIE1, SLAVE_SNOC_PCIE1, GCC_SNOC_PCIE1_AXI_M_CLK },
+	{ MASTER_USB, SLAVE_USB, GCC_CNOC_USB_CLK },
+};
+
 static const struct of_device_id gcc_ipq5210_match_table[] = {
 	{ .compatible = "qcom,ipq5210-gcc" },
 	{ }
@@ -2634,6 +2646,9 @@ static const struct qcom_cc_desc gcc_ipq5210_desc = {
 	.num_resets = ARRAY_SIZE(gcc_ipq5210_resets),
 	.clk_hws = gcc_ipq5210_hws,
 	.num_clk_hws = ARRAY_SIZE(gcc_ipq5210_hws),
+	.icc_hws = icc_ipq5210_hws,
+	.num_icc_hws = ARRAY_SIZE(icc_ipq5210_hws),
+	.icc_first_node_id = IPQ_APPS_ID,
 };
 
 static int gcc_ipq5210_probe(struct platform_device *pdev)
@@ -2646,6 +2661,7 @@ static struct platform_driver gcc_ipq5210_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq5210",
 		.of_match_table = gcc_ipq5210_match_table,
+		.sync_state = icc_sync_state,
 	},
 };
 

-- 
2.34.1

