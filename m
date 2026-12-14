Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245197;
	b=BkeaLd2/4/6RFo/qR9YB6HbB2P7mQ+V4UaivJlfxkcoWEuTgE9Xx2HHW/dy4LNHEiTqw
	 zsHx8wTM5he38WskjrJFhmy4v54+VX8PAx6VO004pZaKhCmj3GiWsRTDfzqQVEcktF/hq
	 3XPZ4iuEHTjFMSm1KiD1IXXg/pUBOQrXzYW/kSmQbsg55ny5FQYycv4kJJMd9jgLWTqmp
	 pC2KTIairot1ztm01cvVao98+GPCABEjKoQUqNdq+vCY74XapyPOkT7JuJpWqbvNrqkZ8
	 IR04l/1+MWtN/gSEzwKYQNxf9dWA/c14FJGGtdf/QAr/YqJgClba5nG3naXDO9Vxy1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
	b=PmXnkVFCGh9cSkeG1Y4K5vTBQBF0MjBG5m7dFeUq+ESHvJ2zxlly+/DdhjjS/ElQYE73
	 foBYMOSBqJSpOADpkB3rVjLmZcLC0DBGTeWRj7932/A78gCrDcDyErTx6VrsQ/GM/YQt5
	 lIT3QWjfj45EB4YjSVI14GRcriVsVe+yttZxPDcsDYQvd8YUcgcr3xbG5jODG2bjwIQ6G
	 yzmAiXcVTZJLlAl6ZT0ILqGYPghBoOr+23P64BB74zpLFJyaToC7G2obGf7ZyOTnSJUxx
	 POtXkaR+U/iSjivN/K2kM6/x50brMCbBlCpgSv7JfRbV7mUTizz+VUq3axKDDz3yeHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7lwKua8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Kdh/Octu";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F317360A2630
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F317360A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7lwKua8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kdh/Octu
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh6Oo1918441
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=p7lwKua813riHCkj
	gkY8HgWOgFZNcIcXnCwpM8sh6dxDl8nIj5TEaAVciyVXU8tRfBZCnCaOuVvTq80q
	9luIZEx+2W0BMLfXKoMX7zRGiPhNHDOh0KLJ/nMH2IF+kCOcCRSrba4OqONHRsIM
	EvizXP25Hl4igOCBysys+oiG985f8HTx6lDDy0SU1UU7yDm27bM1K5zETvMRbHpL
	bQ6Rjt4CeGd1x4MfZdJaSvyNZUV3nSy0IBojuPfC5AnF4gefNViB+zAkaSERUP4n
	TIcUgFdbAOwBG8ZLV6HBMXwdcrBE9bZWMzZ+pXUagA0ENkSG6RAs297o3F5+QDJZ
	QHzqFA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0kgk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:34 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so1088201a12.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245194; x=1797849994; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=Kdh/OctuNp+IQ1uxL1f2OASJhXRGZBIxsmjKu953f9n0VcRfMpO2V0Uwdg40FvU6hj
         ogt51jP1DLYWqev2/A2rZbg1bLoloPXSOJn84maXzc27qH6/pjgzmvw+61NOKMwyqrWO
         Kp3OXfjh0yOqlIUC/WaHtRuAuEkTCxlOYwkLhgxDgvcHyCiAbgFmWXZBQg7z6m6H0TFd
         ajgbBPwx7hx75nlB4oQu4w/pi+EFXivQKVNeE64Axzn0TV3pKDq9KcRgOeO9/L+HQYx6
         10sUpF0xIwCciXSaMBX25vks2iAEZddH8zbVj0rnvrGFV+mmWQDcYvF8NCKFngfFmThu
         CvXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245194; x=1797849994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=VCnogdVzTRez/8dt+b/YMBne3wtYmqtrR1+fj332ThAhuu/HcAecKoPlWNh61klGSr
         5ITaX/yL8jvmIrL8x+EkjRObuXQ4cO7WkB5vJmu5DLtoYgdJPTZaMdwc2iEKrDrWkffN
         +XGa3iBl5xQlXClWJt8x2FoH09y13lbeWzYst9yM9EsP8yPd7tWSOFgk/jw7+CUaoZxJ
         5+eJoQSQE4iqNphZ0SQVx83hWN7R6IlsWM9+VMoZa7/khk+ZQuD1+sDEME3hCBypQuoT
         /glcTlFQt2dG6fzjYjXlPleNn618l989cGoZc8JUx8xURhB1xAPA1kBZkB8vOUbJ/Gf/
         oJUA==
X-Forwarded-Encrypted: i=1; AL+hErFMaG4wKLhmMjjZtDF5HwqYX/Cb7VUf7w13e0Bfl3gTom8YDF+mXxRI7pzaVxFOqvw0dc4Ch69U0Ltr@vger.kernel.org
X-Gm-Message-State: APuU4Z8nudP/no7MvHcPUwfavKPCA5InRO+jJ/48zHOmVDjNXkfIlcK5
	/HGbMOi68kejIOin/KLLBdkzF3DbO/oxsAEyZZDPbPtRTqdHD2wsyLq+puFFo0nufE7HIBd/BZX
	EwAtq1/KrYWYzCzVefsXeGIhFXdNBuCGQAbuY1qkQtlSiF7XU1kJXfFd+IPef45nS
X-Gm-Gg: AZFdTZeraKlFH/kFpLvqEdugASt5PzayWHJ/5K6eDEFOG/xYs7GIkw7rt6ACpZ5Pt5Z
	Q9b4lXjzXgUZzGz3TqTDmYI04OomywRIpcF6Sbl8lhpMfsEzMbKsiiK6pNT66lwF2Ady85ASx5s
	twTyGTEV97R+6PxRgMdx2zteYU2SS6BHbrlaSkWCjmVGAtg+5vv5XV6sZjGXTEWLcnlZdn8uRWs
	0cQkQ/O1sE31kQlV9H1MUNHpmRcnsmFKeQET16kPsRGdYWzGZmIJfh94lhtNJluq7mjlz+/nOHz
	9m51YVPrQMfw1x/xT6Qy3oQzzKZgRY1TsUdkHM01WE6tlDuFllHqIGAX5eLoOVA7pDQGmptnjGZ
	E22ItQ6EwmplKL540LBEna4dwXMbSzfw0rLA4X/jYrRKLbcaC8KautcxsN6tN6qPnY5qDvCjCtE
	mCns1xRCNLCeinx+bm/qkSntlPp2ikiLyBIw09xKu9RBuU9eurig==
X-Received: by 2002:a05:6a20:431e:b0:424:fe1e:ecfe with SMTP id adf61e73a8af0-424fe1ef1f9mr1780206637.13.1797245193504;
        Mon, 14 Dec 2026 02:46:33 -0800 (PST)
X-Received: by 2002:a05:6a20:431e:b0:424:fe1e:ecfe with SMTP id adf61e73a8af0-424fe1ef1f9mr1780184637.13.1797245193029;
        Mon, 14 Dec 2026 02:46:33 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:32 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:34 +0800
Subject: [PATCH v25 8/8] arm64: dts: qcom: lemans: add interrupts to CTCU
 device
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-8-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245141; l=769;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=H7DVeAEbHtXjXTSFqCLHvC7U2tJyZH+fovXbYP6ztKU=;
 b=ZrHIEI5uX0gmNd/NKsNOtqMYX7yUzsosqAt7WjxZZbpcxKICQfW9zvlxNbGvcST2ZPGi19Clz
 Yb68M+pFmw8Ce7LjZjEvJfMKzKypUYoq4Nsi6ZKK/AsCUz2QZRLqKTx
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: AtWPObuvsmlkvjXRjFUmjo5zMcD9HBms
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fc90a cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=gBkj9RZkAcI1HbXH1KoA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: AtWPObuvsmlkvjXRjFUmjo5zMcD9HBms
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXxBHe2U3H0C4w
 MzCyrxae3o8Uhj1eoU4syRTvSX2c9H4iZGcAClYtQljmYMEJGDP/VUA6NVQq9vVfd48ZOQQiCjJ
 Dr3EzkAFqp0gRXI9BVYc82g4+N7Pax8JkhBQGD0wmkteR4W6XhwOkWa5He64gLzC5kJbJAmOfZX
 CscJ3n1R0HtcB2XvB6Pw5mfwkNdTSjtAWwml3z9MAnmyAeZ44SqhfKgGK+Rlfr9QRg5vCPv9v4W
 BKeuZmQrO7L74u4HuERuwyC94lF2/9xeJwFyg5CjNKBmDbQcz6xiEz2N6m453AS8OePVvgNEJSt
 D5z6bLhAnLhyZ/rYJpIy5hAgalLhhd7DjR7BA7v03GPuQrvqqQlTVIXbqSF5Q3hC2iLxQwZYk+m
 lxsh9ZTxYHkEZ7vcAEBWOj8xSp/Eovje9CXIL99xVPz1cDF9BdgBmF66RSlE87Y2g4oHs8qS1Xw
 b6zk38k5tfHyVQHadhw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX5esb4M7G7ym5
 2I2LDqLdEI1ktSdUHPHqNVbIQpS00JGpNRApN3vo7qsjs1L/UAcznRMQqMQS9Z4PVH4TtE+0cOH
 q7CX11qe2P1yyZZlmwDSOOBqs4/1R3g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140042

Add interrupts to enable byte-cntr function for TMC ETR devices.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..0f2c4879b4f8 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1771,6 +1771,9 @@ ctcu@4001000 {
 			clocks = <&aoss_qmp>;
 			clock-names = "apb";
 
+			interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
 			in-ports {
 				#address-cells = <1>;
 				#size-cells = <0>;

-- 
2.34.1

