Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479806;
	b=nfhyXlRGpR0PCAgJXyZEUVG2+SD087UeJcxVUxjT2QeBz2I7G2HDApkILsm+SfoW+hf+
	 7W9+cyMo+ZWdN/s65L1LK3myswGaSmeDd1SWn4OFuky8lbU7ghwzlFuRo+S/fVyvVyzlU
	 syCB7gZQAMttAXMNe8zlvxq2X6OYXiwpz2PDrjXKlYLCHjlYGxP8k/rsVwewJGeGKJJEh
	 zkeziZFwIEORSz0JWYVtuz3d9vKAxhpGFObKn3uR8//uLR5UjJiBiyhRPgfsyPEbBszUB
	 +XkqIdDLd/VcCpir3nUPhN2g4RRZCLlinZHohE6UDSAbDPWMqq7QxJvDCnanFWZcGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gdPV6y5AbvKoK6E0SyZ8LgaErD1eP6bauINiab3ZwwM=;
	b=ybu3p3YtYgXkah3NBls0w2Xm6naD0TbGUmXp3MhZlRPL0iSUNzQwv8r1B+LUZ61Ilnh5
	 8Imb8gT8y9hYXdZKomTZVi3tDB21tz9MEJlhEQYGrs0LK7azMx/NhbnIMTSAjP9P/nIYZ
	 K6cB+7hTyzcTtp68LgUJPZvmCA3YSkwqOi/3tFQIeWT0W0kC9k13GwjGdvbB5J3wi40Oc
	 aeeSZTvMYxOL/KMD0Pn8YluEf0nChmdSs/IUiyodLMEOv303eHyQ70ghxAz2JKrMJ/dBv
	 XnlaXxpUpqJshOSLJixAsMYUbDsrGEl+WAl2G2vhRYBb33VUYOFwO5d9IMRhtWNnOUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SKzQFD1v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eTK68H1z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C700B606A320
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C700B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SKzQFD1v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eTK68H1z
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b0aD1317830
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:56:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gdPV6y5AbvKoK6E0SyZ8LgaErD1eP6bauINiab3ZwwM=; b=SKzQFD1vRV4Yu2L2
	kX9ipXDEM3ucb7D7kaA4036wHKKdeyO6t020rFtz3ZY0haZB6aZnwx/vnh2Cwj2M
	VlTVuKKW0jxh3GtzMwgPhyvZ7sEgYtrw5+VMNPlKxjNWF+MgQ9igteI7z/r4IZLK
	dqXTpQm7F03C6c0d08Kl+ivmoahwb+TSKGFouiP3nK1qVP3yaeMLd6cuNN1twVk0
	arcChXcDzuqAM0j2j+tdy8VklFZxw65829JliiXkcDQkM1LGXSioSwguvS29B4OC
	dFwphwOGluJ35kTu395PZX1PaNH7mrWWxJNoPjoaceI+pDBCr165ZKt28rPg7Csa
	vBON/w==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cgqhj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:56:45 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso229069b3a.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479804; x=1798084604; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gdPV6y5AbvKoK6E0SyZ8LgaErD1eP6bauINiab3ZwwM=;
        b=eTK68H1z+hkH6eQWHCrkR3DYmtMJH9sg4rU7v4FFj4vCdmoWtMYB5RTf39/C4WyHpC
         P6H0gaWp0pVg87KlbNQE2RwliEhAxm+vtHVmmxHTCCKQlJzVRHH/cdzLX9Te5xkn8nQ6
         6jcKMXAe8eMgbE1hwr44wt/Y7o5DAwcsPTKAsvmLW3FC+wtod1dax5cdYhhtaqaN38n0
         BrJlTPMqH8uCF8KOlnhoN0ivF1AOLjGxOSu6Rtyx2JOSKKSUoNLDA6qPQTFNIKgpe7PT
         z8f+/y2stweTgnlfYTT/q2XJAxUiJertvOgXIVcDItIhoypf+OTmVG9ObzGU8GIdBO8i
         Yt0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479804; x=1798084604;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gdPV6y5AbvKoK6E0SyZ8LgaErD1eP6bauINiab3ZwwM=;
        b=MNuz8T6sUPLz1tYM0RGhxbZ+S2gB8nqN8QrZRSrLCjL27mg5EOmXhjaIFgWFEXl/M3
         VhgEF1FHqzqq4OwVgYPeSwFBK3DFDgyPRlimEsKRDDppUVDtWaQqGenj5rJ1i0BmfVKk
         6n80eFxJmBgfAFsjzEZDs1OGQT4d5/pzJa3Ow6SOnxogcXnTUGdKtT2Lg4jUw14urUej
         zvabaTjSz5Sf9mNs4ncY2gyMk2gdqTg5JjhsgPDfh1w5Q4IzQfwt+mU4+6XDiEAHBMpj
         JdZmKDwq5/UXFY9ljRDhVgiOF7AdpLzdjYmsT84og7EjL7LDdGRoamQbLgGCWOo8TxrK
         2MaQ==
X-Forwarded-Encrypted: i=1; AL+hErEdI1fKCHSvvoUDnUi1dTSivSiMaXwq8GmsKPVbvUtV5mlbyR9BudQ9FvaTtl6gBgY2YltG3nuIanI2@vger.kernel.org
X-Gm-Message-State: AB4q+uEEIvUmBGWy1GQNxvJqqxbpVgIchL6/OzL8OdY49GYhjnO4ApAV
	nUWtfHbwSlSw+Th5dK5o+tLI+ZQX4Ame+ZNHoSPEFeRdbiUaQ3/5OaF4wPGmgwU88xx68jvr5at
	bo94Br1i5oSVOAi307213xyrj7vBI/YHWQ9OGI6XT+IBRAPBpBggPkeW57zvorteA
X-Gm-Gg: AZFdTZfd/qHqiCTG9DbgCdPnObzJ7zrDfXNCyv331kCoqqDoJffp1TPzm5t2FjVwNgg
	iZfLPcCpsIkl8Zfzvldt4v/wmsdWUYGqc+vM8tJw8e8UQ4dK9uPM+skcZIVa//htIQhgQvQ9tVh
	PMcIwRw8ilO1iEUGqQH0urzvWd4pt2QI2i2QicD3wJme4yHf2TQIC3UJBr3JX7Cy432TdMY8HqJ
	RnQB98DT/b6CR/iqBiFh1kHV1RUEQGDf5XFk06ASdOvKo/VZu1Mi2Av2aQQSWZPPy4ln4j6+ZOG
	HrwINz7inX2eHbg/YrWjZMMoO6sxCYIxb68nim9OzAz5vJvT4ptIGW7uUP0wNGOM/qFefu8P9OI
	Qc1srx0ToyFBD6yCruJfilIp3umq3SOrWT9Ji1w2sMtZcMleEMfqJH5CaG5kQLB6jIOHS0GejlC
	w/locXf5Tk
X-Received: by 2002:a05:6a00:6ca4:b0:8e3:8df6:2d88 with SMTP id d2e1a72fcca58-8f20f861812mr353900b3a.5.1797479804402;
        Wed, 16 Dec 2026 19:56:44 -0800 (PST)
X-Received: by 2002:a05:6a00:6ca4:b0:8e3:8df6:2d88 with SMTP id d2e1a72fcca58-8f20f861812mr353868b3a.5.1797479803874;
        Wed, 16 Dec 2026 19:56:43 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:43 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:06 +0530
Subject: [PATCH 04/12] clk: qcom: dispcc0/1-nord: Add support for Seca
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
Message-Id: <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXwGoQC0bh4BbJ
 yWXAbCxmf5EL/bD4UM2uEbmQ8G3tVgl06DaBBeMvyX5KGVfjYykotpsYkEm8kw8vVSXBOc2Mc6o
 mxSFMS1DimaHTttXwqQGrX7YKMXt2pE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX/nkvTajiDIeY
 PXezJXloPyhPfgKkUNEmH0AEs8aRN7t7Gco2DQMdCz0TGK49rSGvbR8OM63ZXGp6IUuxULtudL3
 UFVQ7i3NNnzGyjDdeUzJ9j2a18w2RmhIDnv175M8vbFPL8k1B+LF/CIyvoyvXn3xo+vQ1ilfZ/m
 +NLlOl8Iu42zBZiI6MwOMZqCsjcN4Ld38DF6zPCzOGPBKrmR4lSvbXIEuHgLraGH9Ww772Gyrt6
 ONrm5x+/KwhaEa2Swfmup2bW3NwN0X5cyFrTc408NJ+uKznGhAkXZRxehE/aijuZAIdnXdMW34H
 JLIYrtD/ec1zybPgnTDA0EwHqz4A7yboelWnf1+xMVTeBC2KvV0/LVztVwMnOSuFqrO/TzQbX45
 Lk2iuoIH6GjEyf9Ggr/qqoEKglpcmwvkn+GKwhLVmLtNQDbw5cltrK2WwLC3BoTMsm1zJOYDcnT
 fbcT3JqmisYifviKXzQ==
X-Proofpoint-ORIG-GUID: 9UkA2kD7YY0DSfXggpa1U8OK4qEavyHA
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b235d7d cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=iX6yRVLgqQ5fn_HFYPMA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: 9UkA2kD7YY0DSfXggpa1U8OK4qEavyHA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The Seca SoC carries the same two display clock controllers as Qualcomm
Nord, with an identical register layout and clock topology. Reuse the Nord
display clock controller drivers for Seca by adding the Seca
compatibles to their match tables, and extend the Kconfig help text to
mention Seca.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/clk/qcom/Kconfig        | 3 ++-
 drivers/clk/qcom/dispcc0-nord.c | 1 +
 drivers/clk/qcom/dispcc1-nord.c | 1 +
 3 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
index 8f1b4cd79530852e40f68d9b787efa88ad1ef055..0db68115a9ff45f4818be10693f5d53a71363ffb 100644
--- a/drivers/clk/qcom/Kconfig
+++ b/drivers/clk/qcom/Kconfig
@@ -263,7 +263,8 @@ config CLK_NORD_DISPCC
 	default m if ARCH_QCOM
 	help
 	  Support for the display clock controllers on Qualcomm Technologies, Inc
-	  Nord devices. There are two display clock controllers on Nord SoC.
+	  Nord and Seca devices. There are two display clock controllers on each
+	  of the Nord and Seca SoCs.
 	  Say Y if you want to support display devices and functionality such as
 	  splash screen.
 
diff --git a/drivers/clk/qcom/dispcc0-nord.c b/drivers/clk/qcom/dispcc0-nord.c
index 835aba15961366c8336be91e10c39824cfd34b22..22f12caa687f062d3e3baadf4b3b8bed4c16d07f 100644
--- a/drivers/clk/qcom/dispcc0-nord.c
+++ b/drivers/clk/qcom/dispcc0-nord.c
@@ -1981,6 +1981,7 @@ static const struct qcom_cc_desc disp_cc_0_nord_desc = {
 
 static const struct of_device_id disp_cc_0_nord_match_table[] = {
 	{ .compatible = "qcom,nord-dispcc0" },
+	{ .compatible = "qcom,seca-dispcc0" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, disp_cc_0_nord_match_table);
diff --git a/drivers/clk/qcom/dispcc1-nord.c b/drivers/clk/qcom/dispcc1-nord.c
index 6b4efa735b9e7ab42937ec5a52fd3c1366f4adf5..2ba7e1f2bb5dac9ab9e91a24c033387227e22994 100644
--- a/drivers/clk/qcom/dispcc1-nord.c
+++ b/drivers/clk/qcom/dispcc1-nord.c
@@ -1981,6 +1981,7 @@ static const struct qcom_cc_desc disp_cc_1_nord_desc = {
 
 static const struct of_device_id disp_cc_1_nord_match_table[] = {
 	{ .compatible = "qcom,nord-dispcc1" },
+	{ .compatible = "qcom,seca-dispcc1" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, disp_cc_1_nord_match_table);

-- 
2.34.1

