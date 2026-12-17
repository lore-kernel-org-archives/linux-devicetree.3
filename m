Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533436;
	b=DIYCFXRfoaK+tpHx1KdtiL4AADbeKWN4/QY/WTjTPuRBt9xgfjIn/TpTG/V+KAC/VvC7
	 jXXYSJQI44ftkGNurBwsXcOxNJUoAQDpP9RBBitxM68cm0cUpOCNvn6+JDSmcjcGGxp9i
	 QZqZ1m1Al6oThK5n5GarRpwhCjcaiD0xTYiQMAzCawelDW5gkDZRAftOPiJ+IBoJ181tP
	 Mjk+7AAqWlyfRuk0QBmkvG5ISm7drJZQQxVkVLFaP5wOpkwXCIaxWZRrhCUqCteb1DxUq
	 s3UdGfEia2licoLkNFwHQVWWYR6yhiP/cypHuuCLoDlUj5ybEpnjJh0WP2x3YuJjkXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XZQ/pFlOoz41H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=;
	b=zPzjZeRhDDTLwLMwVLMgHVjf3/k1NAG91fRbtYNCP/hEi8K5N2oWvjR3JO28M2gD2ZBr
	 X5LyMTAqzvfhh0y9o8GlD8tsNAtJkZBTUlOrVgWH7aom3DFSf2+vs7AA548VQVgEZYbfi
	 p5XRBsnEFXjgdjBScDfVkciv2b5rozZA78SACX5xwjr9yhZVOz9aozY9QoMcEuYHQmtqF
	 9IRknVlX8beir+wLNRr44BhxMNANvnoxJwVHLJFTFApmb2/LK1T2T9P0V2RcoQwGcNoLf
	 KMLORpR0BXG3yNQdyejhEcr69RVkg7xWXXd1/c/DUOB9eDDChEf76rQ7sDofBxiHpaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HcgkGKtW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hg99nWFL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D30606C971
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D30606C971
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HcgkGKtW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hg99nWFL
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8TtS2100983
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:50:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=XZQ/pFlOoz4
	1H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=; b=HcgkGKtWNdasPH9eaVnZAEvvkjI
	aI50B1DJvkVFcRU6E/D193mQaNfvUmneFWJzRdaKeBbr0iZUHpWlcnx0ek+ViPSy
	FCYmmK8V7nmG01eGWijgCG/+WELcAYfwLhAx1y1hPtvfAK2zXbzOxk7OAGDN7oEM
	qyVX2HzWbAYTVkCzDtMqLvV3ksW8R8vIGiUVKNDSsw0DGUeTB+I3HgxIjT2FpYCE
	ksnUWAqI2NEpY8gXhwVJpplPMT4SdeBXYNiKBA3lttC9u8bI1MmgtwQdwFtRHV+S
	/ZHCG5kBrGlHZWw9cXzc0a72vZs46NwWYc6pPmVg9lgP8J0dteoyxImS05Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvejbr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:50:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f533b196e9so12903495ad.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533435; x=1798138235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZQ/pFlOoz41H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=;
        b=hg99nWFLX5gBq17kJt4YeWYwcMg792IFb+r2cGCNh7vNVosyfJoBNlKunFP5Z3mEAu
         nuT3hyfJQ/XbL6Rk+fvxXeVTK+DVW3hQ3UNWhLJlHmRpI/2t+nQ5S82TyYL22yZI2lcQ
         GcDj7bcP+UMGkcKZUaiM5V4g+9PKJfOVVDGnlKeudt/wIqaCIUrFXoA2mGug5MM5pRqa
         xjwXS47ZpojqvyuMXYfCL5VY6Ad986WG1Dh12lW6o7IlMKM93oYvCEGB6JzL3TGpJ52E
         vP7LDC7xvzTscACVJX4ltkzOgOFNt0/5i10/0P+pq9wuYbiWVc+OcMtPHLB36NBdyX31
         yeQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533435; x=1798138235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZQ/pFlOoz41H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=;
        b=SouKqExGLWClTFpGm45Z6Qdfsx32yXmhs0WL07bMlXyUvGwNUJebdG+KOntRKmijLa
         TUB/aFG3LAqQadnjJezhnO0/61dKg05Z75FG0MfHFGO/ODRHP1Yg1qW925CxIVg2mWvY
         dfaQ0/45TN7APGVkU/SIhSuSl6MV3ba1yyV0C6XhqnnwkJUpH229fpE8jjk9NH9w+cQv
         tDlJqvChsk8nnew9humu1fENJF7KSj5Li3ld6DaC1YBFnl1DSGC+6lY44JgbO40T7wti
         kkM5JM1zDWd06T94VBpaAr15LA1DT5FQ75bfviq0QsxE3vfEFSp5gDfZCjhS98/QSlCL
         WYqA==
X-Forwarded-Encrypted: i=1; AL+hErFKh8XY2F1npNEV3aIGL3AzovTQ0N2ynZoHDbbXaBhbiCYVsVBFlpq3ahD1hMy4TcfqWXMrJeKrySeU@vger.kernel.org
X-Gm-Message-State: AB4q+uGnkPD/gm9S5AA1vaC0Uf7mOauACcX7ouiZWsuAD1rI4F4m7Xwh
	+oVpUgMsW7qSgvWA6vZ7hSNUW50JKRADhc0C9YIceyKA3/NFjkWzjRv1o9CbZAEUtVeV2+9qwHe
	UAJld7i2fr+eKCGnp9ifs+lNoKhjeOoIqZb27YsoVC1I/O+Vr6LfJJTxHQlKfI7gg
X-Gm-Gg: AZFdTZe079h4E/I0FYYNZZuQn2404EDPPDH2umUFNdpK8KLPG6/ZgQpxTe4en7T19zt
	OC3yuFcw+WAEAPFg7i+dQ91sgvefPaGLrikifoMHMrlhoSiiKq0Q9x9oxK1BbBhoeUE2LjKxO+I
	qY69ySaG+kN7czMCTNRjURY468ynsC3hctUConykPDyN/XZDuTsnQ0ZxRC+8DNUaInKb9eOe7GE
	VEHmofn9Hg8l7SetKNPohhX5yKfPdwWyStqLR5mWAw/w/2JXHD3YHLshGR9+jMiyVPMznOlZUl1
	Q/ZZ7FB7UzlpMSIZ9uJWmYqDUinyprB6p+eAgsYDQJgFfySCZUXDuU4Uhf+nFn5CeNCa8Q0rQFe
	UYSno5P79/P4B3wABaU/aBwYxa9aBJYWdU6ewiQNhb04KbcZCxOfHLsrcTY4TDH+jswbw4Xnf3E
	3jgw2egItX/71L
X-Received: by 2002:a17:902:e80b:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f548b62363mr26953845ad.18.1797533435134;
        Thu, 17 Dec 2026 10:50:35 -0800 (PST)
X-Received: by 2002:a17:902:e80b:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f548b62363mr26953595ad.18.1797533434665;
        Thu, 17 Dec 2026 10:50:34 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:34 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 35/36] arm64: dts: qcom: glymur-crd: Enable AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:23 +0530
Message-ID: <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfXwieqn4ZzaDot
 Cy2xkgL9PM5P+ODkzzYtCXz8vxAYvwsFDxXxEdAnM1rQKgE9I/VPt6oaTOtHbIbKhUEHAFr4M5x
 V+3YirSOn+P4VHKAGXuuJvrDa4nFJeA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfXwlSlarqNbSfN
 1WO/BGk6nHoZOH+yHdyAp/BiM7vlkeoRPDL9oUtOudXEBXmIhPQ4OxihQZakGnIDre56dW9SPF5
 LfVMsIxMT2Oy3a2jHfu57XBxL8eZHkKew+XhKkh7Xq1ayCJ5a/IT7ZbeN162kf9/hSs+kIZOQn0
 RIHut0t1lD9C4BsjBe1eEya71a//LB0va8MXlRdHsv8WZsro6O0mlcRwy+HvNVR8tu/rpmiLQim
 q/QfCdRBcbG4XzrP0YVkeisoGnO7mZha4SpmhVk1fyf8VcXCcl2I5LvyV78P9y4THQAhiDvW3OS
 WLwqj0dhponCM2zRHDt9ZGZ4FMg0+vUYN9j2U65fkh9zG0deaNj/469jnGZtazOig1AfgYZ3wyj
 5oYzLXNdqxTlVhBPAP0AFW33lMN4Z6eiWg/9YJWEmxgaSzz4iVIxN0nM6Tb80luhWO2JERfIoiE
 OFX2f74/LhA1lHc6Lzw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b242efb cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=XTR4Y7c5WuGyXsA2Id4A:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: rBtlm50wKi2kV5h3qIors7HkwfmACV7X
X-Proofpoint-ORIG-GUID: rBtlm50wKi2kV5h3qIors7HkwfmACV7X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170075

Enable the AV1E video encoder on the Glymur CRD with the CRD firmware.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..7f15774f05c8 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -589,6 +589,12 @@ vreg_l4h_e0_1p2: ldo4 {
 	};
 };
 
+&av1e {
+	firmware-name = "qcom/vpu/qcav1e8480.mbn";
+
+	status = "okay";
+};
+
 &i2c9 {
 	clock-frequency = <400000>;
 
-- 
2.43.0

