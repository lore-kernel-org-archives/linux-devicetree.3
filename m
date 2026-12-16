Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423999;
	b=XnRtWW8wH8R4ByPa1KFCr4zTHal65HCzCGD3RZNt4jl0XymTICK6eJKHEYcO1EwQowQU
	 SGJRZSbQd1+rW4i9rLTMtmV+IxgrFcffDo9RvMTklIyrS/2t09sWghzbz70YuXcY2OYZO
	 9wLWNBcdrGcjssZUMgtOg0EmlVg8Nvyny4kUmaj8KE1/xNLUHRsaYCKmuLqYohdfHhVJU
	 GY+AOp94gpwlnNdeQmhIOpW/px5oT1elB8KuiE3kLdC10ukqkFKIzErTsohRlPWFi4u88
	 fbjdVOAqRA2GKUSz82eP/L1as8TIkmtVqjsVUvR5X3H/vcOx0cyMvm9yClt38zv66XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=;
	b=IgxMA0B2zzZbX0mmKhoSxtDSsxFhydUBlH2RaeyLUWfGRRnqDC9I1dJSkiK4RGeqGLjs
	 JWi5ODqIAD3FoJtESWNZERf9uKvOPBTj9GwlShE3PCxbNiFfr7h79ZcQUFrfsHNSDSCJ6
	 x1xL4ngz1VGwJ2tDtqVcfyNf471ZBhGbcCKXN6kwguUQv6+v3CnQVHGz4Osv6GOkWP3EC
	 NcoiblGz9/YD3JfcXQcSj6xEfcxCZTfk6hZAmHDxY4Jj25DO7rb2is3I6e2K3joxp8jXw
	 bj0WUVVWaSQrdjB1YuJis2rUvoEWd3pHHe2yMDI1tK9OedHkVJaGtc8kU807ACK5hxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FBKoRkWU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1ysxwaw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB8F606A32F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB8F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FBKoRkWU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1ysxwaw
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb41A1449709
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=; b=FBKoRkWUdlmkZjVD
	RVLuvczLfwfhOlOgDRgBcXkSCIS+KQ6pRuDgDpypzRZhM5v3CVH19/YFlaHGgCcZ
	bE1TMYS8uTpoqTpj8IUb74QUJSCTfA0t8MAlDDrF5L23CTVfE3eclNBOFI4I74yh
	qTyhIlYeAe4Toa4seYuT5cA1sTKVxGh6UUlVYQjN/ApC4tmdWKCCyXtObABNDwX3
	HyAMYHMUsdi4VdjczKhDVctuuQr5uEwEWrU2AQC0YHUSMI5jibw10xGUvk1Oi2h6
	iuy9DHClQ3E03QcwLkFFekMskCH8Xy+4w9pc15r3YThKpFJCFkhluUoiD+HaaghS
	r8IQoQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70axa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:38 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b8b92e8480so2533682a91.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423997; x=1798028797; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=;
        b=V1ysxwawjNspKSHaBdwo297wS9XZhYm4noJHu5KFTpyJygzqetx56158NkYnWOeiFq
         qyVJjhtI7zWASKxYOnSX/Yg/YnxlPKgyq7HHn0C5/lUUHmHDfEPhcr1GuD22gihTb8Ue
         ShwN/FHe2YF8pSGlenp5BE9vhO2/V1ApuaxlBShe2cNPyc6dYbeCLqU4QtdLcYEG0TJE
         PBSlD5H/ZcX0Avxh/VXcUqJ0WaIm1WR2cf5duO3xJnvJWf1akoOsA1DDl+yiX1gMPlUT
         baZSYc3NJxFwmf/l2PcaSoHa5kZTGJpftXwjPVEHJbObXqFv/koSm2VjiNO/pn8VAazj
         Jp0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423997; x=1798028797;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=;
        b=APg7hkXcN0PNaGGSEAnO3kDwjdt4LgvO6vKuVdBAjnmpiuSTcjwCVStxjOAPGsVL/k
         NYRNyv+b8AbY8FPRGnAfZZbtZPsdXejnutQGA3x+34sbyv7E0S0JV6Juohr3vVVaTqvF
         a63uYaNZ9k1YBdNAZYG9Jt2Q6zxHVARFL3TROXl3eDxTWs2d4CbvEsqnLOqRpFl18Axp
         LJnOa4ANc+5ZqcIyN5iJ9CBqcAkpbjIPVhZcM56h4Ha7jnnG9TqGOQvRZjiDvCwnAqm5
         XdcgJmbzcU5+8VTo3AjR1D11uOJGjla8l5/yDQ7lOTMoq57SZWvVy2vSL3TjeTnjkDU4
         f0uw==
X-Forwarded-Encrypted: i=1; AL+hErFh9k8Y8E3f45RgC1rJuxz26jYokGqJAX48IqjCQMUCy5iwDrlCCzi+2AWah22SeOXM62vLF7WfcFU2@vger.kernel.org
X-Gm-Message-State: AB4q+uExe/G7GzZuwWi+5cmgtMLmDIWLo9087bF9P8MieEfXXdjpDkoy
	24iU9hAQriNkGA82mPZj8dm+ZjSgFQ/pxPWgK/Ah5tSUyCILqs3AWb50sTHx+nU9P9PARNxDrQl
	TbRWCA4RSGeZP7QfIyD3FJuq9oENFRceXtlA1J0Rua7Ka84YSmH8S517SO81nQCX7
X-Gm-Gg: AZFdTZf8vBIZ/RjDtFBtZhZdnpAh7nx5QZZ3egfc/e4wQtTNpZGhoPD2E0aAbqKcBii
	K+TMtFbG6PedAi4V1NXKMKP1hicpIz5h17yesjd3mU2Kklu7u6yyn7xz80F4rCORiquPoZ5TKF/
	q72vK09tyna7zsbXpLgqEoLRVj/dVHiDcfqQteiYdYQioCY7lwzMxnUgWwCj5mzzqzzKx4xjFdT
	uUDzECMQXevs1DzodvauQFMc/Qme0GQIo5Da4aF1CE1SgFH2ehmJil6S4u6pKjmaQ1iP1oNBLi+
	/fRe8i8gNHOxel4QdrS+67CGu1uwSIWTdl2jTUmqvgdtqDv9q05G+r4rD9/R5mu5OmCRcmbafu1
	CHn06O5FNU1yzVMFPPPFE1AB2rJdp2DrlIH+cZ01hkS8cZYLq6r8UrcUFSSOvnnfkL1D/11W9z9
	08V06DPAOWfztZTr8=
X-Received: by 2002:a17:90b:1dc8:b0:3b9:47df:93a6 with SMTP id 98e67ed59e1d1-3b947df94c2mr2129514a91.32.1797423997240;
        Wed, 16 Dec 2026 04:26:37 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b9:47df:93a6 with SMTP id 98e67ed59e1d1-3b947df94c2mr2129478a91.32.1797423996749;
        Wed, 16 Dec 2026 04:26:36 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:36 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:43 +0530
Subject: [PATCH v3 08/10] arm64: dts: qcom: qdu1000: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-8-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX2Lmcp5jHAM0h
 MufNMepDsCbMywqrIRjdgf6xTea11yxSSDXsE/ku4qQ8bv9thQEnXcFHbUr75jaCkLUIybjqR8i
 tYXo7/IZ2lveZ8MfSql7LqfeLBWrjZ8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXyf80jrIQ1yx4
 zj6JNR5HaEsjff1DsjhDkG9MdDd9WRf3W8Bn3WaEARclovGx05ROZprfjM1Enaytr9pPlGldSz0
 3MyhtdROipvNxCrzPQaC0bFOCecsX6YVLglrdmiCPhCu4vhRbiolM/mLW9/ZsqLiKInvMV4EWkv
 k/IMiQU8eQa0yXQykbKHVWgRFzYYhmbWjaM6jyE8/dA9byUqCnBVu9FZ2N7nKKvTsglEq+ABq9B
 iyaMEgeidkgVB+UgVLBLea5GORoAGOZLLeXinCkkwmiMyVDTY9GVu4FiEy89wgo1n6DT3c1s5n3
 FTjh+X1nTGs3PJ9kYKY+bbaeTA8wY8fpirMPaYQrFBhH7RDgBb6UEJWMjY5DexJHOvozDWJG3cJ
 zJszhJWvmsK0hyEDbNOK3FRJoCdxnAxG7MbIPK5p+fFS8gSxegu3o6pANHzlQaWic3iQWN3Q1gP
 OpUnXKRGrzampD6ZmOw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22837e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pCDFdeNEuqTB-y8mxvIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: rS_jks6JnTlocfjAQ5Df_g9r0lL9BDM2
X-Proofpoint-GUID: rS_jks6JnTlocfjAQ5Df_g9r0lL9BDM2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm QDU1000
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qdu1000.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qdu1000.dtsi b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
index 30a18360ef2a..8bda7245f207 100644
--- a/arch/arm64/boot/dts/qcom/qdu1000.dtsi
+++ b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
@@ -877,6 +877,20 @@ system_noc: interconnect@1640000 {
 			#interconnect-cells = <2>;
 		};
 
+		ptp@1da0000 {
+			compatible = "qcom,qdu1000-tscss";
+			reg = <0x0 0x01da0000 0x0 0x2000>,
+			      <0x0 0x01db0000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+
+			clocks = <&gcc GCC_TSC_CFG_AHB_CLK>,
+				 <&gcc GCC_TSC_CNTR_CLK>,
+				 <&gcc GCC_TSC_ETU_CLK>;
+			clock-names = "ahb", "cntr", "etu";
+			assigned-clocks = <&gcc GCC_TSC_CNTR_CLK>;
+			assigned-clock-rates = <500000000>;
+		};
+
 		tcsr_mutex: hwlock@1f40000 {
 			compatible = "qcom,tcsr-mutex";
 			reg = <0x0 0x1f40000 0x0 0x20000>;

-- 
2.34.1

