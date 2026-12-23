Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004631;
	b=WRvNFCoEKOKzs6Mzjy33acCh3sS5hf55NDWXNlfR/CoUg7xzvR5J+r6xvD6jnuqgHAeU
	 huDHEmDpDJ1ikd9K83oRB9axmGbx4AU2PMt+bR9EMxnopE+5AEVBsQt5Z+XmSYbAC1z+t
	 5+Ht9o243/7utC09Jc1ltfL5n+7RDncqhC9s92KyJvg8d0HwYW8sjOlGUsZKQudsr1wZK
	 ucotDWrnqbpCv5KElPUqh7xA9SmuUWhmhY9hod/ayLw/+jgnobggVDizlgi7ZV3p/gRC4
	 OspLx5mya9f4VizmrH2cVwfsOgopi79uoZnW46Q2bujVXC4nl+5BsFeAuqqm87tpuiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004631;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DMj2O9dPlAdLi14FAsoUZKWoTJhdl54LLr8zvGIx2IA=;
	b=uvRg+PDfs/zmhCNfVDsGhPMKY9pnUmwDkL059OJjMljBM1JJh3dNrwgIgvcrscPFr0E1
	 wmwUcQ13/JV8KRDynyNkblnLpAxRR1k5jVUobM8bl1XRWiogYeU8x8cP7zhHIlaJem9Kw
	 t5Ibyp3Bh2w+W+9HyiVMgrefMnStW5BksfXnBSnBBT/eOvciswi9noleo9Wm00ukmDbMg
	 j2XnYE6DZusreDcFGU1hz8Q0DOZo4xuQBeDNviqfL2UGPAj00X8T8wndi3OQv0OcyF+97
	 +itZwPJHh/y6rQbnGXJW5r9sWrXaQvb/lyAGv6hJNC7JQ9TwHYht4/1CE5mkgQ4f0rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AEeOubpQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZQgc4Td;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06E3606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06E3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AEeOubpQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZQgc4Td
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41JHk3597314
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DMj2O9dPlAdLi14FAsoUZKWoTJhdl54LLr8zvGIx2IA=; b=AEeOubpQF9vIVpDf
	XsZ9fwn20Q3ITmUnYHofmMBtFQaAJa2/NYQfqnFTzLtxP7o2dQbExCwAHw9nn92H
	UDFPyJUhberPOQ2i7DBqYitCfjWtPureAK8jkmaaYPC5dGydhEbnOtodVvBzD01R
	NJXOJ9YPNyOdWDPHYm586h7RjnxbXW1ox7z9BzWxSVKrV/sz1BFv/cxggQ3ha/h5
	5UdRMdSv7Ek0g6EhaHs9g8B/axKdEVggqEcie1UNQq2VTYL3btdKYHGP9QLqZt21
	5VoQxVHWhUSeiVPTooFsJ5F2FAE+dzsoRwyNsM7lDFzn3i730L6RNf6mSWVF9n/3
	i6SDqQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqtwym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:49 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so1637522eec.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004629; x=1798609429; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DMj2O9dPlAdLi14FAsoUZKWoTJhdl54LLr8zvGIx2IA=;
        b=SZQgc4Td0qs9vqLNzwwSEu3zhMn8VKsJ71+MF5259yOppJmD+IBLHDvVs7j5XnLyiG
         sqas3K9hM7GloozSjMAWNsM3AEhKEJ8aaJrgY1h6NqZZGDEerVRDQTHQDjuvmkN9GNyQ
         2gt5MtHG3dgvXeplAabHXES294OmbCtZSciEMoKPANckzUP2y6tR39AuB+LUAdmXxAX7
         EhWt4WwOtCrEoYhtPDJWHmbNl41lVnyb/gbgvik9KLXGDiZGhUHDKhrCjP6CNb8wieJv
         DHrT1/nLF1XUrIpjzG5WmruUFgw8TvzvJ9pSnB0rXbNbHLkx19SLCro/yQ8QflfTbYZl
         OGYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004629; x=1798609429;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DMj2O9dPlAdLi14FAsoUZKWoTJhdl54LLr8zvGIx2IA=;
        b=DRNy+ya9Siy7LOUwMqFYUUYbc3M8PucZT0nFIv6p50jjy9wcy74j7ou892tIygrWJ7
         wX2ODRynpOGWsIj6vwRC2QmzYAIRrOnFXb10G/3LOQa4XopUUMfxrq3eNfB+EP9QhjbT
         7Z+zHoZhZN/4xetVMWcXJbWRX8Hy4JNUwYQLSRbMBQpJy9D7DEcc5Ab2Pz+dalJ7BS2v
         km1vxD8oA/5CJxWgx6fSMuOUlONpVmf1oz+IQMkgAXf4K99mIEe158BaIu6oayjBCNoA
         wMgh4OEcJDJqfrl1VWo0Rv7D5byoUC7FOddzFuUJj2kkN4u820mlg3rakwv9jw+GlQVg
         CvRw==
X-Forwarded-Encrypted: i=1; AL+hErH+6/yLcVrGv0tBnc0sJN5Uy8gi18ZRopG44AW2HEeyD+kwyQsfELdyt8+JRRIgIomhltuKcaTOFFTZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEKch0gbrm5IuI5H4nau3iu9ikROer/oeWCMmXhkUPeby3+RTe6
	B9eEWgljjoro0yCIDnDno/+gzfm5aTwy/+uNiTGiSxBU8vamRt5Uds1nxwDa6C09vs/h4QwsFd/
	lboNl+L1O47AnPGU+fTckBxEmwmJrc5/KNGctc+3dyYdo3uf6QsrUjHDWRBr5zj6a
X-Gm-Gg: AZFdTZd+8xLIMscqx4hyDQjd0a+Zj2KG2fExaFtwp1Itjfc8rBEWGfwpJCG5v4LlCID
	k49ABVeSMJidHLl3yAphj4G/NhC/n4a9P8DQp4ddKFbOx2Ubrt0VXLbKF+OAoOyIq7AANcFKafk
	gcDlmzu+u+mCj1wugB+5d2qpVQBd235tie+VJqn2B8ZZVtAaQ9YnVm2HdsP7/1Gtl6MaB1OreLT
	WPlYJr8nzHWLwUB3cO8Uk7IWoydd+ZGS9IfVYkWJPUTSUannyaiC6BLIOzN9uilsru1I69dkZw6
	FvosvSS+7EqET2tbmrz0uLkUkhQWJegTNGvZChhnnc99mxoTnMxyUKWWTzGlazN+GY95M8kdnD9
	7K+GE48vGPP9f8c4mVeAHzEx5Gt5dJ0pPiBo0KWC1jA2y4UWrriTdKvlzfUelRwW9IXuE+f7PLD
	NGnS+iqKMUMvtsmJWi8ag=
X-Received: by 2002:a05:7300:a199:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38b27addb65mr6869913eec.15.1798004629174;
        Tue, 22 Dec 2026 21:43:49 -0800 (PST)
X-Received: by 2002:a05:7300:a199:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38b27addb65mr6869876eec.15.1798004628564;
        Tue, 22 Dec 2026 21:43:48 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:48 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:59 +0530
Subject: [PATCH 14/22] arm64: dts: qcom: kaanapali: Use per-data-rate PCIe
 OPP entries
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
Message-Id: <20261223-qcom_pcie_opp-v1-14-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=2348;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=MeyjmY2MgxnNvTmWrwL3SjVn0YsbIc5DYpR4Bh93Sqw=;
 b=CtEFk0PTHWx410Yca69gUHHGMltc+conzl9hJIm1+dsZFywVOkulg8TB+CYra44XiB5doOmGm
 kLN4Mh+VPmeCeKMgTN6ijF0x2G7BeCnm5njaX5MhYZ8Q7lSfoBoV5xd
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: PHqEUm9d_gRPfcocVbeX86e8vMTM_c7m
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b5f95 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=bvY3E1ByFFb03tV5gjAA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: PHqEUm9d_gRPfcocVbeX86e8vMTM_c7m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX31RUDidEX/qo
 kBBvwlqMAlxl4DtM/4GdhJ4hmAisMApefrIcfFZzf2jXbWfYrrB7aeISFlG2yiINIDYVi3PpGz3
 SSng4ag2vRIMy/cE1F0zJ2Y3CiKHl6I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX5vV+rxLyIOWu
 cQ1ORZNqHerMHopENevB4t+69P5o61RVAMzBrU/KRJ4OAeIKdVuR3frT7BqJtaKIOPeLb/5WEcp
 ocJqYlw75xXNbwSRAn39Bz6/m/SFjQXL0w5jCIkN8BQXdk9lOGxeCpMow90WqwQ8JiT3+yP1Plx
 Qcphfhq774ZBKL7o1qM9IYN54N8awt3GUV3iKlilN3D8RTfsD0gYtTUh4G+DFtc+fFBd76GCS8d
 nH51kGZZaDiP2qneF2ElPQ7xhhCubUrsnAXXTJCxLT0SiN+oVmmyxe7g+rezzTGvgus97tWfC+o
 lK/ab+HDlBGgWfcDSX7Iwlx8Y/dWejswkNQOapgX7/sA3NKwJiJT2zmFeciCxzS/S+ntOgn8mOO
 ovkJ7gHQyPGr9ocSjFxNdQjSU13b9dRlvczTQ9LAiR7r981w6Vafkzoh7PU9JQfhBldxlQE1zj3
 5sP9YOgLfX1RLYJHAmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Split the shared PCIe OPP entries on Kaanapali so that each link speed
and width has its own entry, with opp-level set to the PCIe data rate.

This allows the driver to look up the entry by data rate and apply the
power domain performance state for each speed. The voted performance
states are unchanged.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 33 +++++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index e48a179d0722..a7ca43ee7346 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -2414,39 +2414,52 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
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
 			};
 

-- 
2.34.1

