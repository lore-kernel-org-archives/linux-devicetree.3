Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004615;
	b=q0biDXxbmE7AXsvHoTCHs5VWH84htC1ogPQRIhvlT4JZTwsmxG3Mu31h6TkxAcqOWrHC
	 ojGs7posHxhpf4GTrWBGsbL0bmeI1BW9En4GVXrBc5OHKZsFipnwzbWuHw9F+8KAMtjo4
	 BiDHp0dPQDR20IBnEXUM7zxW2/ZQT6FRihLEtYNuYC+l+82LLty1rMIi2tmlxqz3fKwj6
	 +NleCS7C99Uk36IHROoCTcwQnPvggTvcqET9zY5n51yS5Di6gY/U/xFZf086VDdRChYly
	 E8saHPlq91YUc9SBPz5RBh7jU+yEPZD6OIUH1RKo58/HSaOU8SwK6MmRXdlszxUcXeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pJ4nCsxephVdRVu/ma1CqtuFgwfWk9CE8qIrfogWOL8=;
	b=lWaZ6MenfBgbtagiMphc36Tw8R+kTSLnczZr1x8By60Ymmft8FwzE+88euSdIdl1tAkd
	 lyIZlEx8UYR1jE7moMfb1iRfLj0sODks/FXIIrKpkHKh7kWigKC03JCTFITTE9tAhV8pI
	 9qUhCSNeCWIJu4iBJBO3e6GB1Vlv47ZqM/p36146+sOmYQJJUEql1lOM4fwmL15dIL2FX
	 CqmxVLuGb/hG291M0VqtdzCTRietZqpyuLXVUSQGC6UqzXy7Hue7mF8zPHx3CKLafc1Rh
	 wN0svPDmxOOYzsgsNgHNjmhk/SwF/hPvvppyfhZeVS+9gfa3EDnEaB10GKUCWgnv+2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OwyXLA3G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GvsLe4vk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE3D606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDE3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OwyXLA3G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GvsLe4vk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41QOF2528456
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pJ4nCsxephVdRVu/ma1CqtuFgwfWk9CE8qIrfogWOL8=; b=OwyXLA3GWJ5rhQAU
	VDeKmQxu3OI7saGOEXUBdbGprvhl9yAwCAZvj9F2D3VxRC/VykDSXo+scqlpRSft
	KDlJNFutoW3aM4YrrHd4lR7ujMSaF7S93mFMKEuvTuECTIzSVvGCHB8D25u/FuJb
	WaY7o7F5wMo529K5hHAi4ilVrcqCh/ZIiGzvP50TcvfJrQydrs7Mf+qpqA3cjM2D
	PdmHK01mpoemrH4vDSr6EznedDdTXIfrQkHB7ksVWoYPSLf98gIzAAMjbF2HihP0
	c083pEXw1TuI7e92FDDcjV+Sf4/GSLVB/lDYbDvF9LLGzp+VyI8HxVWiIldfY5Zm
	xqiKwQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0dufn9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:34 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a9d455ee4so3407405eec.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004614; x=1798609414; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJ4nCsxephVdRVu/ma1CqtuFgwfWk9CE8qIrfogWOL8=;
        b=GvsLe4vkZMMDeMfZlJsrScpt1BquzAMZeX8Nz9rU22Q23PSwqcEAVikTGMsaJqsFX1
         ArGXXBZJVZmifKdURNLDbF8fiLatuPUXU+sp8mmL8tCrSqbC2RhLwJ8ocxMte+ZNi4J3
         JU6SBrdOLd4yyvf6GVKl4AQHQAYPiI9xxZ56JvScddbwQWe8pli2f5nuNvW5zbdHS936
         1tiT+Fpo53Nx5NnmKuX54qRAzj2pqw8vvPsjTgY7d93fYTZaRB371vW3uF664/fsMkT3
         2VMjLAq6D4AvERpBo7mMjgTXUAATUOBI6vJY9rg8pNi7JolQDmjB7/5rW0P+YnlEGOpK
         BPww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004614; x=1798609414;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJ4nCsxephVdRVu/ma1CqtuFgwfWk9CE8qIrfogWOL8=;
        b=otMoz7Fwy6Loh2d2/BfYgDX6VziTz0kxNVUNJdeBe52ckp/eEVo6jCCfUICWh0LtE3
         VWDk8Ffu+raq1DcY7ET5O3J6+e8yONuDhlM840V46tXZKveSOJresWNPeNqEu0zyWCvx
         uclN2ir0N6jNiAxBPAFUPC3Rdh10C9Em1ej5MpdKDJjgI1YCKIUZNcMLeIFo7gIx0gC9
         B/o6HizJYRk1Bo1dPTHHWZT17Ub8i87NvTY9yokMQuddF4Hj8JhXBT+hj/RDfwYwBesX
         Xl4AAuBCyQke4XiyBOAuf6B2JwIPuf3SKKNqftby7v6xyNZxL8eHpmsn5wVfq7w3cYkQ
         1s5A==
X-Forwarded-Encrypted: i=1; AL+hErH1RBFWAovolkFog5lSn8t+sA6pKXRetr+CWINFo7/0IXBFN9v7wbKnU5uku3ZO5yZLivb6M6RIMAgM@vger.kernel.org
X-Gm-Message-State: AB4q+uGND86jEIq49Q5GYDoXMm07IZfM+cvVdTOV9JmnUttoJ4uDTbpe
	xFfiY17lJSA3MM1Ezi470RUwVO6+7C255WVJUyXu2ng7KfRglUCZflBO+8h5Zp7dGMGZ3qiLUKC
	A4jSSI8+k78znx1hRy6WO1pdTOVLceaQ1nAzZZl6ccppQxcXcWUoY1MaTfeJu1qTP
X-Gm-Gg: AZFdTZc7zpVguh/gKOJesytmLVzuMlN/9CyTepzcFN3QCyqO1gDhn6BzF+9BnsW9maw
	HIbxnp001+NKI9JSgUSK4ijGaGYuOChGGYrwGGTJarHX1HZm8k2MFQtOkVnMLBy7EL84LJhDYpv
	R9RCna0YGMurVv1kpg8n3JpClspNhQdeM5z84ofA2HJjaNJb5tTd/LpmWKQjSxKqSCYyuCVYFyJ
	KtBMtexWKbcrE7AfxhKQ4jqUU4P0YdqLFut4npOPjbH0vb1HhlMjddZGL/XfPUzc556Uf/Iapki
	2YFujR4eOfYMpdRTfl286TKc/J9HUGYau1LR/Pvaz+4vly0nbcQFPDOMA2wqUkfXBe0q9pyoWc5
	bxFIGSKq9S5s5Bcds6ADP7UKx1AUouuguj19EOgddZNPAj8IKvI74NAVCGgdfrUFY/TvazPpu5R
	B8zyQ6iJijGmsHy2hCnDk=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr5413830eec.23.1798004613630;
        Tue, 22 Dec 2026 21:43:33 -0800 (PST)
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr5413791eec.23.1798004613072;
        Tue, 22 Dec 2026 21:43:33 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:32 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:55 +0530
Subject: [PATCH 10/22] arm64: dts: qcom: sm8750: Use per-data-rate PCIe OPP
 entries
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
Message-Id: <20261223-qcom_pcie_opp-v1-10-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=2359;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=XYHXlCGIHMBPD/ZyLJJ2ziiKrXbkxKW1zLTYmJ8nfRs=;
 b=PlP2AYEfEze/KQxVq1PjQVhpQHXPFoqQhNPP1r7MGIgFRR92Oy2dZFWFrfqvtL4C2MM78/AuX
 xw4h95DlUXeBx/e+XIY2f1SurwMQdMcyp7G7sXdIz3UL0q7cDZOTLGP
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: zQx8dWNzW5vdUedKyI9hlfA-WS_R7UH4
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2b5f86 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=bvY3E1ByFFb03tV5gjAA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: zQx8dWNzW5vdUedKyI9hlfA-WS_R7UH4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX8b9WQzWKTbjv
 o8wpuE7aiBoHUhgKqrEXLHddnbnkSQQuroPhyJQsntX+C2gWMzEQqj6BlShfSrw8NNKfom4dx/e
 hTy5k2wmgRYYVq+CaGilX/XHyTeHuaw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX2gpmQF21auWh
 JXsm1tr1EF/BlL2X2q3eYVRPspg5sEsempZvDMNfIYuiF39G2DDgnTXXPDsDS7n3iygRX0c8qs2
 U2aU7+iAfrgPbcUBrsfh3UINvIp25MJ6lLi03u1Ecxr5B2UUknBVAp0Tablin8vlZ0NSecnSMKV
 O3jTpI96xFlS/G3wZZ2zJcAVbW2XXtJzo45I4HK7ZMqsHDmWP9U4IPfYqPLq/jHGEpQKj+1I64V
 P8MpjBQPCRcJHBF1dqkP8O5KWlVX1lQd7hvuVXmliHCJTQ9K5bGbMiU310G5xF/fCiVsYKJf5cw
 bI1aq7iA7ji5JfoW/PEHXsAaHGh01wSVJuG+0S3mdJRW6aIoD0/Rhq3i1RYUb6qUP2IIcxXIwhu
 NWQ8FMcOlX4uX6ipFN3yEHM3WTs/onGER6fbX40ZJEJK8b9orMrGEkdPY0Sm8iJ1UAYoWhIfP7w
 gZotQEuMyDc9WxmRPMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Split the shared PCIe OPP entries on SM8750 so that each link speed and
width has its own entry, with opp-level set to the PCIe data rate.

This allows the driver to look up the entry by data rate and apply the
power domain performance state for each speed. The voted performance
states are unchanged.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 0d493359408b..ed03ce34be21 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -5818,41 +5818,53 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			pcie0_opp_table: opp-table {
 				compatible = "operating-points-v2";
 
-				/* GEN 1 x1 */
-				opp-2500000 {
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
 					opp-hz = /bits/ 64 <2500000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 1 x2 and GEN 2 x1 */
-				opp-5000000 {
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
 					opp-hz = /bits/ 64 <5000000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 2 x2 */
-				opp-10000000 {
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
 					opp-hz = /bits/ 64 <10000000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
 				};
 
-				/* GEN 3 x1 */
-				opp-8000000 {
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
 					opp-hz = /bits/ 64 <8000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
 				};
 
-				/* GEN 3 x2 */
-				opp-16000000 {
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
 					opp-hz = /bits/ 64 <16000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
 				};
-
 			};
 
 			pcieport0: pcie@0 {

-- 
2.34.1

