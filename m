Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339462;
	b=hmmQYKupWK7iN4YndfbBo6oXRXPaWlYfms1WZuy0g6VXZWj/tYb3Sh9gUX4HhpB2gDLu
	 /HoDZ7UPFY5CUnGfA69QrrFGYcMBQX1Vqc2HPjLayqjxobN6vY5Lee0SYVXsoeImeUrWL
	 C1CCnXYRrogLUuTmebuKlp3QDGCEt81lB2zmBm6GPzw6+6m0mawsGgdD7nsdhLXtTLq0t
	 rB2rejw2CKoByxh/U8n9SmprKVp1v+mq+urLOz6mPTZ5NuAHVHd6zdwKM8Qn2GbugHN4M
	 3mC8f3M3Fn1VkgZPHiMcw5lv2zUTa54fEnGmCJfhfI6lAFD23cadVK+SRLtUFuHbYbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UCqPlSkESQ50TRXGvztyLf8WqdUeIScEqAyOZH+VQ2g=;
	b=DSNdJjQNdTSA1uvyEOr2Vd6Tn24pZ7lZ9k5f7ZmDsLfy8V6qeVChIkg4EyBVysOmYPjC
	 kiXOWEsn0q8c4Ww2t6I0x8g+mfg397SRxfkwMLCQ+nM1s6EdVa3lg1enuMGD8hBbXvnz9
	 TYxG3iIVvNjSE89sBw4L96op65Y3VoTpAzNWGJoaV+Ebt6gphm7560YYgKQDMMiAXYHeu
	 mdTr/uJxKg8Yu1oBGAR7+sSYgp2l1uHrIU9mjxotkCZi2x/7ewkyrfXRiHSoXxcNXH81M
	 k6y1l1LSXfd2xwjG2KBiviaY98eBZbLH9j7sdn+/3sluZbdiW1N6wTT75NMIyYBZaHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GDOig/AR";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gHHK+E7D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728DF606A33A
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 728DF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GDOig/AR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gHHK+E7D
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA7tVC144709
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:57:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UCqPlSkESQ50TRXGvztyLf
	8WqdUeIScEqAyOZH+VQ2g=; b=GDOig/AR1g3ZA+IS1uMgOmsBxB3fDLxvDnes0z
	GCtktZ1SKUdQ9sydVEx8dz+Xmxq02uhHW+rkJYOeGs3F2U4QeVRBN+H1uIu/Rqur
	Fwo3KnDj1KE3qynWLh9hiSWUb4rQUh2iQssqvZZJZCfaKGhZ8EsD3Wc4mKAKldmN
	xTPTMcu1Y921+S/og/pwUpcjhXSiRKbcRzGasixGJgg27G8gIDC5ER0a5jYDHgJa
	sx6WM1FjdBDVodgcpT05KMx8TGqnrCpIuskzbrwYLeLIg+uhVab9Yr8xoI8LvNKV
	sG0B/LM96Ff3OXuZUzXaaEV7z/pky73e4ZkrFkpjn5J9egQg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj0ky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:57:40 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso692228a91.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797339459; x=1797944259; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UCqPlSkESQ50TRXGvztyLf8WqdUeIScEqAyOZH+VQ2g=;
        b=gHHK+E7DPNMJu/TLe6droe41XAZugVDtNA52suhKd2BG5graA/02ln8GhOmCLv7W+K
         QE3xWu0X5CNm6vpOETf2ZniqimOkJKhmHpWx4JPE6kBuNLynCR/uqB1aYr0734xuncX1
         rjeSo95bAr3Aoou9Gmd5f/OczewtdkFyq34b24a1dW6df24SgnrhkiitbMhI3Mjek32W
         voskeyttl6NXOFd9ycp8avwYe5Xvemcb7ln306L7NGP1LaBfUr3mLS7AjTydmGKkNSsz
         b3k3v38QFUroQpmaCnr108cDjbtM3tMZ97ruRXZuMBuflevSHA0IZeyYx5qC477KQtfS
         +XYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339459; x=1797944259;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UCqPlSkESQ50TRXGvztyLf8WqdUeIScEqAyOZH+VQ2g=;
        b=nSKFFjlTPASG1uQts7p9i5JZfeeYFDabPs2LDD9VP8nKIavGWmBnYtau965AHQ1Qap
         93upyo3qaLjyU69pYXz2gzn3hQJfvyS0JDD+1R8wNw1VgVVnI3OmzlEDKpeUPvq+bA2n
         uUvas+kfUiqyx/A8p0TpsVDosoCViyS2x4JEHQj0e3ZGZyzmSxHjuXoqg/HVFlQV7Wpv
         zJmwT2AeMLqcMjPnQHWF6k3rRYmtjXaeTtJmCxhmLr01htFietoioB4/TarUehRL1Pc5
         KA6SBZjf2DpYRxU3X6Wrlk3y8jNSnkXRY9GEgrf/glVPbH3cwG0gw8ZKaiRi86iYi2f1
         Qt4g==
X-Forwarded-Encrypted: i=1; AL+hErFqv9Js5+KrsUC2W8fiS+c5sdmCgUViZYGlMPAxa4w0nUq7c+cTddiTtawl8zr0YjZZNzSR370WZkcX@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ1L43Bxeq+nOPdriftCM4ZWAh8k4Z95xhZDJ9LwLi6xHpKPX/
	VGNtb3H966CUn7P5ZcYjg5c0ibyzQv2r5CMIk9+IKPF6WqsPosIPnRWt8t5dNv8hV6ceKZyLDIw
	lgxltC8qymPWtIMH4fHD9TU1CU/hx+Ki1xBleVj9gpamKwDfaiaLZNj7a7cX7tUOS
X-Gm-Gg: AZFdTZcbX75dD58mZmi13GJzgSlSos07+4+bC8G28ChSKDAuBErW16RbnrAYl8n1d5t
	SUNEGIPYf3CCT5mwXuADu3h5U1Qjj8yjsZQ9JjjwH/hYMb8Kgb1R69zPyEX8+/X36paTUvLOQQ6
	rzBqLzCIFY0P+vhh7ESIT3yEZXXWF0HJ0DXWnkpdXOQUO7KUi5/sNZJRHaqSlGEQsglJ0SkH6Fm
	KjrI1jXW2yEX2k34R3saWh28yoqEF/Yj4j8LUmG+EpW+jCgFCL+g/y5MRDO7GEBIaRQUozLaexh
	GtCOngPmjp+Zvzylc8KWfyR/d9D48wKLQizVDn82OiTwDiBbk/L+J05Tp6lEdOqHbMqrFq+tozB
	l9ZPtsmdNyZpb7of88SrJjuf5PmjcwZRPi9nZqokW2068VGC4sBY6i75y0DwIJEGArz0Ncg==
X-Received: by 2002:a17:90b:4b0e:b0:3b5:32db:11c with SMTP id 98e67ed59e1d1-3b93135c47fmr2253076a91.12.1797339458831;
        Tue, 15 Dec 2026 04:57:38 -0800 (PST)
X-Received: by 2002:a17:90b:4b0e:b0:3b5:32db:11c with SMTP id 98e67ed59e1d1-3b93135c47fmr2253047a91.12.1797339458205;
        Tue, 15 Dec 2026 04:57:38 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352f1945sm3734515a91.14.2026.12.15.04.57.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:37 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:27:33 +0530
Subject: [PATCH] arm64: dts: qcom: nord: add CDSP FastRPC extended context
 bank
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
Message-Id: <20261215-nord-extended-mapping-v1-1-48ce24037036@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADw5IWsC/yXMQQ6CMBBG4auQWTuJHZWAVzEuKv3BMXFoWjQkh
 LtbYfkt3lsoIykyXauFEr6adbQCd6ioe3obwBqKSY5SO3EXtjEFxjzBAgK/fYxqA7enRvpGzmh
 9TaWNCb3O2/d2350/jxe66T+jdf0BnIwP53kAAAA=
X-Change-ID: 20261215-nord-extended-mapping-9382f824e9a6
To: Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava <quic_chennak@quicinc.com>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: 3s4bGZ3eHs_rSg0E27Ie6_aUlrzIc_Cn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX98z3cva588Nb
 xmrh+3I4Notwi3vNc+xyKuKYvRd5zjBTywio6TdkFSIEuzoob1+G+WBDu/nufRHEiNb848+qHN/
 f5bBJGTtoIu0PEEAHxs5Y299RqynEEap3XuQcn0/Ka62Y96WCB4UX0/FICbw3DjvMOE0Sl4MrWw
 oflb3w34rCkY/jNxkNMDnuXrir0SFVc/8J8Sgtp7QQ0RUBA7XjdNkSSfQA8L3iG/yytHcvB2mSO
 D4Mo/q0/iF6YIE2X8NC0bQkJ15dsxuE12lkyuR7mhWQodyBRjc+Lv9Ae/yrkW7upka2MSxW1/4g
 Om1rS21OZG5rUF+6kgRB5IgMfM0ATZV2ozl3bZL4NekCo2wEaa5IT+v81QK+PlL4lKVY3YnZIdR
 b5spAzLc7pIE2z0TO2j4f7tiDCqKPkfbz84U514exbLmPmq71nV4teI46JHhvjAtLTH6OBu+p2I
 cBVqdLgu0v1DsndRIhA==
X-Proofpoint-ORIG-GUID: 3s4bGZ3eHs_rSg0E27Ie6_aUlrzIc_Cn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX3qiPmPtceok4
 E5jDquvR1687vRtI0yqQ2KwI0Vs+nX4L8VQ04ClV8CsMtsOx0LkZCs8qzvMhYKl9H6redJDhdEx
 XGhJranYmGPIqEDX3ZuaCtZ1PlQhM8E=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b213944 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=T6BNXQJcnjFuMx09a58A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150051

Wire up the last compute-cb on each of nord's four CDSP instances
(compute-cb@13 on cdsp0, cdsp1, cdsp2 and cdsp3) as a dedicated
extended IOVA context bank by adding iommu-ranges = <0x4 0x0 0xfc 0x0>,
restricting allocations on that bank to the extended 40-bit range
(16GiB base, ~1TiB size).

Bump the fastrpc node's #address-cells/#size-cells to <2> on each CDSP
instance to accommodate 64-bit iommu-ranges values, and update every
compute-cb reg property accordingly.

This mirrors the extended context bank support added for kaanapali [1]
and glymur [2].

Link: https://lore.kernel.org/all/20261007-extended-mapping-dts-v2-1-fa9e14900313@oss.qualcomm.com/ [1]
Link: https://lore.kernel.org/all/20261007-extended-mapping-dts-v2-2-fa9e14900313@oss.qualcomm.com/ [2]
Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
Add extended IOVA context bank support for nord's CDSP cores,
mirroring the kaanapali [1] and glymur [2] extended-mapping series.
Each of nord's four CDSP instances gets its last compute-cb
(compute-cb@13) designated as the extended context bank.
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 124 +++++++++++++++++++------------------
 1 file changed, 64 insertions(+), 60 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..444ad54f9b2c 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -3071,12 +3071,12 @@ fastrpc {
 						     "qcom,kaanapali-fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "cdsp";
-					#address-cells = <1>;
-					#size-cells = <0>;
+					#address-cells = <2>;
+					#size-cells = <2>;
 
 					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
+						reg = <0x0 0x1 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0301 0x0040>,
 							 <&apps_smmu_2 0x0341 0x0040>,
 							 <&apps_smmu_2 0x0361 0x0000>;
@@ -3085,7 +3085,7 @@ compute-cb@1 {
 
 					compute-cb@2 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
+						reg = <0x0 0x2 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0302 0x0040>,
 							 <&apps_smmu_2 0x0342 0x0040>,
 							 <&apps_smmu_2 0x0362 0x0000>;
@@ -3094,7 +3094,7 @@ compute-cb@2 {
 
 					compute-cb@3 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
+						reg = <0x0 0x3 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0303 0x0040>,
 							 <&apps_smmu_2 0x0343 0x0040>,
 							 <&apps_smmu_2 0x0363 0x0000>;
@@ -3103,7 +3103,7 @@ compute-cb@3 {
 
 					compute-cb@4 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
+						reg = <0x0 0x4 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0304 0x0040>,
 							 <&apps_smmu_2 0x0344 0x0040>,
 							 <&apps_smmu_2 0x0364 0x0000>;
@@ -3112,7 +3112,7 @@ compute-cb@4 {
 
 					compute-cb@5 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
+						reg = <0x0 0x5 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0305 0x0000>,
 							 <&apps_smmu_2 0x0345 0x0020>,
 							 <&apps_smmu_2 0x0365 0x0020>;
@@ -3121,7 +3121,7 @@ compute-cb@5 {
 
 					compute-cb@6 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
+						reg = <0x0 0x6 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0306 0x0040>,
 							 <&apps_smmu_2 0x0346 0x0040>,
 							 <&apps_smmu_2 0x0366 0x0000>;
@@ -3130,7 +3130,7 @@ compute-cb@6 {
 
 					compute-cb@7 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
+						reg = <0x0 0x7 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0307 0x0040>,
 							 <&apps_smmu_2 0x0347 0x0040>,
 							 <&apps_smmu_2 0x0367 0x0000>;
@@ -3139,7 +3139,7 @@ compute-cb@7 {
 
 					compute-cb@8 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
+						reg = <0x0 0x8 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0308 0x0040>,
 							 <&apps_smmu_2 0x0348 0x0040>,
 							 <&apps_smmu_2 0x0368 0x0000>;
@@ -3148,7 +3148,7 @@ compute-cb@8 {
 
 					compute-cb@9 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0x0 0x9 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0309 0x0040>,
 							 <&apps_smmu_2 0x0349 0x0040>,
 							 <&apps_smmu_2 0x0369 0x0000>;
@@ -3157,7 +3157,7 @@ compute-cb@9 {
 
 					compute-cb@10 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0x0 0xa 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x030a 0x0040>,
 							 <&apps_smmu_2 0x034a 0x0040>,
 							 <&apps_smmu_2 0x036a 0x0000>;
@@ -3166,7 +3166,7 @@ compute-cb@10 {
 
 					compute-cb@11 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0x0 0xb 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x030b 0x0040>,
 							 <&apps_smmu_2 0x034b 0x0040>,
 							 <&apps_smmu_2 0x036b 0x0000>;
@@ -3175,7 +3175,7 @@ compute-cb@11 {
 
 					compute-cb@12 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0x0 0xc 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x030c 0x0040>,
 							 <&apps_smmu_2 0x034c 0x0040>,
 							 <&apps_smmu_2 0x036c 0x0000>;
@@ -3184,10 +3184,11 @@ compute-cb@12 {
 
 					compute-cb@13 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0x0 0xd 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x030d 0x0000>,
 							 <&apps_smmu_2 0x034d 0x0020>,
 							 <&apps_smmu_2 0x036d 0x0020>;
+						iommu-ranges = <0x4 0x0 0xfc 0x0>;
 						dma-coherent;
 					};
 				};
@@ -3235,12 +3236,12 @@ fastrpc {
 						     "qcom,kaanapali-fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "cdsp1";
-					#address-cells = <1>;
-					#size-cells = <0>;
+					#address-cells = <2>;
+					#size-cells = <2>;
 
 					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
+						reg = <0x0 0x1 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0701 0x0040>,
 							 <&apps_smmu_2 0x0741 0x0040>,
 							 <&apps_smmu_2 0x0761 0x0000>;
@@ -3249,7 +3250,7 @@ compute-cb@1 {
 
 					compute-cb@2 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
+						reg = <0x0 0x2 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0702 0x0040>,
 							 <&apps_smmu_2 0x0742 0x0040>,
 							 <&apps_smmu_2 0x0762 0x0000>;
@@ -3258,7 +3259,7 @@ compute-cb@2 {
 
 					compute-cb@3 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
+						reg = <0x0 0x3 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0703 0x0040>,
 							 <&apps_smmu_2 0x0743 0x0040>,
 							 <&apps_smmu_2 0x0763 0x0000>;
@@ -3267,7 +3268,7 @@ compute-cb@3 {
 
 					compute-cb@4 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
+						reg = <0x0 0x4 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0704 0x0040>,
 							 <&apps_smmu_2 0x0744 0x0040>,
 							 <&apps_smmu_2 0x0764 0x0000>;
@@ -3276,7 +3277,7 @@ compute-cb@4 {
 
 					compute-cb@5 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
+						reg = <0x0 0x5 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0705 0x0000>,
 							 <&apps_smmu_2 0x0745 0x0020>,
 							 <&apps_smmu_2 0x0765 0x0020>;
@@ -3285,7 +3286,7 @@ compute-cb@5 {
 
 					compute-cb@6 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
+						reg = <0x0 0x6 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0706 0x0040>,
 							 <&apps_smmu_2 0x0746 0x0040>,
 							 <&apps_smmu_2 0x0766 0x0000>;
@@ -3294,7 +3295,7 @@ compute-cb@6 {
 
 					compute-cb@7 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
+						reg = <0x0 0x7 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0707 0x0040>,
 							 <&apps_smmu_2 0x0747 0x0040>,
 							 <&apps_smmu_2 0x0767 0x0000>;
@@ -3303,7 +3304,7 @@ compute-cb@7 {
 
 					compute-cb@8 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
+						reg = <0x0 0x8 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0708 0x0040>,
 							 <&apps_smmu_2 0x0748 0x0040>,
 							 <&apps_smmu_2 0x0768 0x0000>;
@@ -3312,7 +3313,7 @@ compute-cb@8 {
 
 					compute-cb@9 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0x0 0x9 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0709 0x0040>,
 							 <&apps_smmu_2 0x0749 0x0040>,
 							 <&apps_smmu_2 0x0769 0x0000>;
@@ -3321,7 +3322,7 @@ compute-cb@9 {
 
 					compute-cb@10 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0x0 0xa 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x070a 0x0040>,
 							 <&apps_smmu_2 0x074a 0x0040>,
 							 <&apps_smmu_2 0x076a 0x0000>;
@@ -3330,7 +3331,7 @@ compute-cb@10 {
 
 					compute-cb@11 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0x0 0xb 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x070b 0x0040>,
 							 <&apps_smmu_2 0x074b 0x0040>,
 							 <&apps_smmu_2 0x076b 0x0000>;
@@ -3339,7 +3340,7 @@ compute-cb@11 {
 
 					compute-cb@12 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0x0 0xc 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x070c 0x0040>,
 							 <&apps_smmu_2 0x074c 0x0040>,
 							 <&apps_smmu_2 0x076c 0x0000>;
@@ -3348,10 +3349,11 @@ compute-cb@12 {
 
 					compute-cb@13 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0x0 0xd 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x070d 0x0000>,
 							 <&apps_smmu_2 0x074d 0x0020>,
 							 <&apps_smmu_2 0x076d 0x0020>;
+						iommu-ranges = <0x4 0x0 0xfc 0x0>;
 						dma-coherent;
 					};
 				};
@@ -3399,12 +3401,12 @@ fastrpc {
 						     "qcom,kaanapali-fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "cdsp2";
-					#address-cells = <1>;
-					#size-cells = <0>;
+					#address-cells = <2>;
+					#size-cells = <2>;
 
 					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
+						reg = <0x0 0x1 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b01 0x0040>,
 							 <&apps_smmu_2 0x0b41 0x0040>,
 							 <&apps_smmu_2 0x0b61 0x0000>;
@@ -3413,7 +3415,7 @@ compute-cb@1 {
 
 					compute-cb@2 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
+						reg = <0x0 0x2 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b02 0x0040>,
 							 <&apps_smmu_2 0x0b42 0x0040>,
 							 <&apps_smmu_2 0x0b62 0x0000>;
@@ -3422,7 +3424,7 @@ compute-cb@2 {
 
 					compute-cb@3 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
+						reg = <0x0 0x3 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b03 0x0040>,
 							 <&apps_smmu_2 0x0b43 0x0040>,
 							 <&apps_smmu_2 0x0b63 0x0000>;
@@ -3431,7 +3433,7 @@ compute-cb@3 {
 
 					compute-cb@4 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
+						reg = <0x0 0x4 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b04 0x0040>,
 							 <&apps_smmu_2 0x0b44 0x0040>,
 							 <&apps_smmu_2 0x0b64 0x0000>;
@@ -3440,7 +3442,7 @@ compute-cb@4 {
 
 					compute-cb@5 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
+						reg = <0x0 0x5 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b05 0x0000>,
 							 <&apps_smmu_2 0x0b45 0x0020>,
 							 <&apps_smmu_2 0x0b65 0x0020>;
@@ -3449,7 +3451,7 @@ compute-cb@5 {
 
 					compute-cb@6 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
+						reg = <0x0 0x6 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b06 0x0040>,
 							 <&apps_smmu_2 0x0b46 0x0040>,
 							 <&apps_smmu_2 0x0b66 0x0000>;
@@ -3458,7 +3460,7 @@ compute-cb@6 {
 
 					compute-cb@7 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
+						reg = <0x0 0x7 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b07 0x0040>,
 							 <&apps_smmu_2 0x0b47 0x0040>,
 							 <&apps_smmu_2 0x0b67 0x0000>;
@@ -3467,7 +3469,7 @@ compute-cb@7 {
 
 					compute-cb@8 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
+						reg = <0x0 0x8 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b08 0x0040>,
 							 <&apps_smmu_2 0x0b48 0x0040>,
 							 <&apps_smmu_2 0x0b68 0x0000>;
@@ -3476,7 +3478,7 @@ compute-cb@8 {
 
 					compute-cb@9 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0x0 0x9 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b09 0x0040>,
 							 <&apps_smmu_2 0x0b49 0x0040>,
 							 <&apps_smmu_2 0x0b69 0x0000>;
@@ -3485,7 +3487,7 @@ compute-cb@9 {
 
 					compute-cb@10 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0x0 0xa 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b0a 0x0040>,
 							 <&apps_smmu_2 0x0b4a 0x0040>,
 							 <&apps_smmu_2 0x0b6a 0x0000>;
@@ -3494,7 +3496,7 @@ compute-cb@10 {
 
 					compute-cb@11 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0x0 0xb 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b0b 0x0040>,
 							 <&apps_smmu_2 0x0b4b 0x0040>,
 							 <&apps_smmu_2 0x0b6b 0x0000>;
@@ -3503,7 +3505,7 @@ compute-cb@11 {
 
 					compute-cb@12 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0x0 0xc 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b0c 0x0040>,
 							 <&apps_smmu_2 0x0b4c 0x0040>,
 							 <&apps_smmu_2 0x0b6c 0x0000>;
@@ -3512,10 +3514,11 @@ compute-cb@12 {
 
 					compute-cb@13 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0x0 0xd 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b0d 0x0000>,
 							 <&apps_smmu_2 0x0b4d 0x0020>,
 							 <&apps_smmu_2 0x0b6d 0x0020>;
+						iommu-ranges = <0x4 0x0 0xfc 0x0>;
 						dma-coherent;
 					};
 				};
@@ -3563,12 +3566,12 @@ fastrpc {
 						     "qcom,kaanapali-fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "cdsp3";
-					#address-cells = <1>;
-					#size-cells = <0>;
+					#address-cells = <2>;
+					#size-cells = <2>;
 
 					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
+						reg = <0x0 0x1 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f01 0x0040>,
 							 <&apps_smmu_2 0x0f41 0x0040>,
 							 <&apps_smmu_2 0x0f61 0x0000>;
@@ -3577,7 +3580,7 @@ compute-cb@1 {
 
 					compute-cb@2 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
+						reg = <0x0 0x2 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f02 0x0040>,
 							 <&apps_smmu_2 0x0f42 0x0040>,
 							 <&apps_smmu_2 0x0f62 0x0000>;
@@ -3586,7 +3589,7 @@ compute-cb@2 {
 
 					compute-cb@3 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
+						reg = <0x0 0x3 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f03 0x0040>,
 							 <&apps_smmu_2 0x0f43 0x0040>,
 							 <&apps_smmu_2 0x0f63 0x0000>;
@@ -3595,7 +3598,7 @@ compute-cb@3 {
 
 					compute-cb@4 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
+						reg = <0x0 0x4 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f04 0x0040>,
 							 <&apps_smmu_2 0x0f44 0x0040>,
 							 <&apps_smmu_2 0x0f64 0x0000>;
@@ -3604,7 +3607,7 @@ compute-cb@4 {
 
 					compute-cb@5 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
+						reg = <0x0 0x5 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f05 0x0000>,
 							 <&apps_smmu_2 0x0f45 0x0020>,
 							 <&apps_smmu_2 0x0f65 0x0020>;
@@ -3613,7 +3616,7 @@ compute-cb@5 {
 
 					compute-cb@6 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
+						reg = <0x0 0x6 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f06 0x0040>,
 							 <&apps_smmu_2 0x0f46 0x0040>,
 							 <&apps_smmu_2 0x0f66 0x0000>;
@@ -3622,7 +3625,7 @@ compute-cb@6 {
 
 					compute-cb@7 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
+						reg = <0x0 0x7 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f07 0x0040>,
 							 <&apps_smmu_2 0x0f47 0x0040>,
 							 <&apps_smmu_2 0x0f67 0x0000>;
@@ -3631,7 +3634,7 @@ compute-cb@7 {
 
 					compute-cb@8 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
+						reg = <0x0 0x8 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f08 0x0040>,
 							 <&apps_smmu_2 0x0f48 0x0040>,
 							 <&apps_smmu_2 0x0f68 0x0000>;
@@ -3640,7 +3643,7 @@ compute-cb@8 {
 
 					compute-cb@9 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0x0 0x9 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f09 0x0040>,
 							 <&apps_smmu_2 0x0f49 0x0040>,
 							 <&apps_smmu_2 0x0f69 0x0000>;
@@ -3649,7 +3652,7 @@ compute-cb@9 {
 
 					compute-cb@10 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0x0 0xa 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f0a 0x0040>,
 							 <&apps_smmu_2 0x0f4a 0x0040>,
 							 <&apps_smmu_2 0x0f6a 0x0000>;
@@ -3658,7 +3661,7 @@ compute-cb@10 {
 
 					compute-cb@11 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0x0 0xb 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f0b 0x0040>,
 							 <&apps_smmu_2 0x0f4b 0x0040>,
 							 <&apps_smmu_2 0x0f6b 0x0000>;
@@ -3667,7 +3670,7 @@ compute-cb@11 {
 
 					compute-cb@12 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0x0 0xc 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f0c 0x0040>,
 							 <&apps_smmu_2 0x0f4c 0x0040>,
 							 <&apps_smmu_2 0x0f6c 0x0000>;
@@ -3676,10 +3679,11 @@ compute-cb@12 {
 
 					compute-cb@13 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0x0 0xd 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f0d 0x0000>,
 							 <&apps_smmu_2 0x0f4d 0x0020>,
 							 <&apps_smmu_2 0x0f6d 0x0020>;
+						iommu-ranges = <0x4 0x0 0xfc 0x0>;
 						dma-coherent;
 					};
 				};

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-nord-extended-mapping-9382f824e9a6

Best regards,
--  
Anandu Krishnan E <anandu.e@oss.qualcomm.com>

