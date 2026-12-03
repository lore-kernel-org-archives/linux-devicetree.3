Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273630;
	b=hyrhZFwMYhAsW4hRx2/CqfuNMHVmeEYO53OJ+vsv/HAR+gO85BC6E3GJIxHgXQnAgkua
	 MpVOoOEiQQOeEmjD5iO5oRaluXTujMuUBW8L9iGsj1/c6ZaarMlxYMkG4O7ElIVRF+7NS
	 hGgBjhNS3HJCQYuwnQ6VfwpZAOty6wGnDkaD4UO7C5AJBKwyJ04AXOUn4h+Lj3w8SpLPL
	 WoZAOo/i4GXmuE22+IZVPTI9qwpQgxF0vzM+tUDhg0mejsuwvKQkzKz3VrmdEj5lc2yGK
	 588PrNQAKwzEoa7BcgUziDm2p8thgo3Q7Il9lDn0BHcp4HsBXkLV6Avv47QPlkNAhAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273630;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fd0jxurE3HPPkHm1viZ9gMzEQ7Es2WBJfOTLf0sc+RY=;
	b=0UrTEhh9NfDhxARX8EZ56dyiFJRrEN1JXZdhomygofImfPT4s0kdsMfeFiAkjwJwGnBf
	 fIJUDQ2BoZ3GCKxqy1Ne2BIxCc5J1ERpEr8WGEoUrGSdotvgFpSa0p9kggjNynyfSay36
	 r53kM1NrBCGEHgagaMP19Uw+27sBgRInevM2dEf0jlChP7Xm56nnHtOosfbGvPSO1L38H
	 jyPuoCL54sJoiL8yzhy1vnzDFMF5XsmSOwbH9pd7QTv9dX9PZR8vbwFrSn9+hrnqzsXAw
	 ddnrWt4z1wfPVTpgJQiGl0qQO5zcCAEe8xRG9K3giafx2mJLsyelKKR8YfS5gOQHX/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ln9H2OBh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5HycPGG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E9B606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 04:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E9B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ln9H2OBh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5HycPGG
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3364nh2727173
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 04:53:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fd0jxurE3HPPkHm1viZ9gM
	zEQ7Es2WBJfOTLf0sc+RY=; b=ln9H2OBhxmC5ZjLcvZJzjGWf8csJWKFBYM8goV
	1n+KjYlTra/AfSfbduO/2ParX6Yhs2iqZbMdzT+jDqdExx3eRv1OY/eKw0lwCg+K
	l9ggA5DYo6ZV0/Ct6RylNCkG2bq1nEGf/LBz5P2CpOTKmbYu7aq1pnee9nAI4UDf
	piluVv8jAKo9mFMP1kfUNqTdbLjdjNevFPDSBzL5NnJVgW1vjjMH3QGt+bbpaCSV
	lGLMuDFBTMBpYhnTHG5kednYXmD5N16kM50kreGjVEQ+unMdl42BdJn50CuNlyFQ
	yjxaOZzucbkDt+ianMjCqGEPYNbLJftRlajt/Whv9XnCAQ1Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyudju-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:53:48 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso20409946eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 20:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796273627; x=1796878427; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fd0jxurE3HPPkHm1viZ9gMzEQ7Es2WBJfOTLf0sc+RY=;
        b=D5HycPGG+RivlK9tVjMqjYjCjXcU4PSt+UGt0kMijPrVgbp5vYncQlBMleX2CPZeJZ
         jYgIednbEcE/wRD045T6z4QG05y1KHkKJ5RcU7nc100yh8FkbRawHVxd6T/sDpcB2RpF
         DmQ5rMnA/582gCwUrZRRpuAaKwk1iH+Lp/wU20U4B60pspYy5LIfnAv86UtRJgnWmPv/
         7QZA6pGYclCp7mB4811WDu2o36IepP6sXCvJw3mSKKfg9zadR+27bsqNlg81lLAiX4eE
         Vyo0NFkmBNxzl9iA+xOKu+/+SB+j+OOezMqMvlPd4s181+VMEatKyHZQNGj30Yt78eLb
         4wdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273627; x=1796878427;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fd0jxurE3HPPkHm1viZ9gMzEQ7Es2WBJfOTLf0sc+RY=;
        b=inVfYjPo4DNXdm3qx474VftguyanIkBIpp+ZQeCF8DuvQcWWBpyTkQbRQLkFH/aFEi
         a0Rauzrd+QmNcEWp21yyxwt+kjrEKcGu+bdXfz8+sTeD2Lmir0C63+ZD0wMid2zqV6DL
         DiCyjUBskvTYxcn4wRXE8OALbeadRfI7IGLnSVXH/4EPpIQyaHyORkWgFuYjgPg7uSH4
         HHg9UNOxhQPKppRwfmkvu7Ll3TFngt2PJRzJnnMhnHHS6ng/0VqyJceSIr+01PAyuHyG
         WrAI/ujkY2P4s0OLcHLpIAAVBH+dd3lMRsq7jwVUA7cN9MiC8PKouubgUVBfkTPDj6CT
         FI5g==
X-Forwarded-Encrypted: i=1; AL+hErGth8gbyvzaN/0ufKV0O5tO/OSXFegaJQK1PR8QEWsBf/YZyeUf9J4SK5p1tzVPc2zP8ruOnaro7Gp1@vger.kernel.org
X-Gm-Message-State: APuU4Z8nqanQwgUCQH3fxscpTofSLr+577QWxv8oSwpKdKpubeVuDU0T
	Qr1HayHnGqvGgdt3w2GlpuFg3LVsYRvUBcDjON9cKty+bX0w+WE7ZyX5yVKmqdLfxlreUoBjoa0
	WupxgeljuCANACJK6xAxyghByv2+ztbVjvo2qhoEmZ96C0vxTqrp26bi4ZsJJD1u0
X-Gm-Gg: AZFdTZca0edgImZj+XZ0Z3WYpOsJ+MU/xiEswckevOwKsS2eBvJ7latbqqOpT6OHTxq
	HLc5Xo+s+2M2ah6mOhYtZ/Utc7jJHI06c2vOhMKWGta4y8qFmXm8MPFEeE5eWC97lFP9apVP+DQ
	tAqKTs/HJo4pB2Y50ABY8aQinYJ8QT4RG9RxwsfdIaK77qd4/d6e/YRq3CZennTxf3cEEXGLWXY
	gkFjdV0cXZEpS6o0PyRvb7vcpu5FvISuFhZtz/ho6MPAo68oLd/0v/fIszaX+qp5niJzK9Liabo
	9UoWdXlul/8iG4P1iZGMUKPbLHiVaz0/gT1XOdCGaXQ+2BL1wfPhl7IAaLLvAt2iG9iyln7PLpF
	TBOam9+E0nkNLkK0VIdCYKuA9r9jYo44pPLFLhPA/0Kw13mMXwm7iYvbrTS1Spw5LnT8XjJ1SiZ
	Qi60Et41WlIT1Fw3OpGA3iwKQfUQfj3LLyRU5VmZ3NIC+CK1GEL30qn7tPpXe8h1PzW0CwKPu8l
	LnwWE5zRVY=
X-Received: by 2002:a05:7301:1a02:b0:376:b957:c08 with SMTP id 5a478bee46e88-3856fe5acd0mr40554480eec.9.1796273627017;
        Wed, 02 Dec 2026 20:53:47 -0800 (PST)
X-Received: by 2002:a05:7301:1a02:b0:376:b957:c08 with SMTP id 5a478bee46e88-3856fe5acd0mr40554462eec.9.1796273626540;
        Wed, 02 Dec 2026 20:53:46 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm109484216eec.19.2026.12.02.20.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:53:45 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 10:23:39 +0530
Subject: [PATCH] arm64: dts: qcom: ipq9650: Set PCIe RCHNG clock to 100 MHz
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
Message-Id: <20261203-ipq9650_pcie_rchng_rate-v1-1-c60642f2af98@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANL1EGsC/yXMQQ6CMBBA0auQWdtkWmijXsWQBssA46LWKRgTw
 t0tsHyL/1fIJEwZ7tUKQl/O/I4F+lJBmLo4kuK+GAwapw3WitPn5iz6FJi8hCmOXrqZlMXG9dh
 Yq68IpU5CA/+O86M9nZfni8K872Db/pESeb57AAAA
X-Change-ID: 20261203-ipq9650_pcie_rchng_rate-5046d0455180
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: 1fdz4PpyweiOU5Oa65vWu2oMPUqqMqeo
X-Proofpoint-ORIG-GUID: 1fdz4PpyweiOU5Oa65vWu2oMPUqqMqeo
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b10f5dc cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=MJ0A85dZqY9XjjfEj0UA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfX+HI9Nb6vELub
 vM5VhOJh16XMXS19gIii9jJk5EBzUWevcZBA53dCo/PvqcBVEcPUP3C4yDRuXSKOv2WIfCmbH3d
 KlKqFImJBM4kw4ZhstqP/dBdTlYbgIg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfXw711BYwVlObE
 nM+jjpN0BqkU7Uk35jPdzkzU5NOmzcC3ePEipfELL0dMIMIYO0xxVLMPTcZZFDDRzfY5j1x96gJ
 JZ3Tpv7uQiQiI6+BADg3uCtjBGEPK5FlYHXREzJn+sqAT28OHFgGacI6oQJVIE+teHGnvARU/Rf
 D6O9Zetp75tebgODxbwS6iUaNWSu3XhybeLJ7QE+TflbyLv4NDVT1JKl/ANvCZyspSvD2Wfbrvd
 SxmI9Og4aivXi1hVh/dYWeCcSzKXBOCq9iVEtrgvN0ekxW5AHYLttEvT1zL5WsNJKvsVeR39Uq6
 hA59vHf8Us5d4ql1Ymo+gZmdAaNlfp8L5X/XTT3l5+w1ScFI8lmV0b0eYYxxBBHth5KzpYgfDXi
 Lq9hqvXk012S5bYVeVsGDLqHpNl8Cg2zqwRrxbkFUV3TL64ZzHwruhU+0np0JVfW6VuZYyZuEFn
 QSCYRwy3xODV+co2QpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030019

PCIe RCHNG clock runs at 24 MHz instead of the expected 100 MHz.
Sometimes the PCIe link becomes unstable due to this mismatch.
Fix it by setting the rate to 100 MHz to align with the frequency plan.

Fixes: d6aeb78f093f ("arm64: dts: qcom: ipq9650: add the PCIe support")
Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
Bjorn,

Commit d6aeb78f093f landed in v7.4-rc1, so can this be picked up as a
fix for v7.4?
---
 arch/arm64/boot/dts/qcom/ipq9650.dtsi | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq9650.dtsi b/arch/arm64/boot/dts/qcom/ipq9650.dtsi
index 9ace638e43e2..59993621b86e 100644
--- a/arch/arm64/boot/dts/qcom/ipq9650.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq9650.dtsi
@@ -591,6 +591,9 @@ pcie3: pcie@30000000 {
 				      "ahb",
 				      "aux";
 
+			assigned-clocks = <&gcc GCC_PCIE3_RCHNG_CLK>;
+			assigned-clock-rates = <100000000>;
+
 			resets = <&gcc GCC_PCIE3_PIPE_CLK_ARES>,
 				 <&gcc GCC_PCIE3_CORE_STICKY_RESET>,
 				 <&gcc GCC_PCIE3_AXI_S_STICKY_RESET>,
@@ -691,6 +694,9 @@ pcie2: pcie@40000000 {
 				      "ahb",
 				      "aux";
 
+			assigned-clocks = <&gcc GCC_PCIE2_RCHNG_CLK>;
+			assigned-clock-rates = <100000000>;
+
 			resets = <&gcc GCC_PCIE2_PIPE_CLK_ARES>,
 				 <&gcc GCC_PCIE2_CORE_STICKY_RESET>,
 				 <&gcc GCC_PCIE2_AXI_S_STICKY_RESET>,
@@ -791,6 +797,9 @@ pcie1: pcie@50000000 {
 				      "ahb",
 				      "aux";
 
+			assigned-clocks = <&gcc GCC_PCIE1_RCHNG_CLK>;
+			assigned-clock-rates = <100000000>;
+
 			resets = <&gcc GCC_PCIE1_PIPE_CLK_ARES>,
 				 <&gcc GCC_PCIE1_CORE_STICKY_RESET>,
 				 <&gcc GCC_PCIE1_AXI_S_STICKY_RESET>,
@@ -891,6 +900,9 @@ pcie4: pcie@60000000 {
 				      "ahb",
 				      "aux";
 
+			assigned-clocks = <&gcc GCC_PCIE4_RCHNG_CLK>;
+			assigned-clock-rates = <100000000>;
+
 			resets = <&gcc GCC_PCIE4_PIPE_CLK_ARES>,
 				 <&gcc GCC_PCIE4_CORE_STICKY_RESET>,
 				 <&gcc GCC_PCIE4_AXI_S_STICKY_RESET>,
@@ -991,6 +1003,9 @@ pcie0: pcie@70000000 {
 				      "ahb",
 				      "aux";
 
+			assigned-clocks = <&gcc GCC_PCIE0_RCHNG_CLK>;
+			assigned-clock-rates = <100000000>;
+
 			resets = <&gcc GCC_PCIE0_PIPE_CLK_ARES>,
 				 <&gcc GCC_PCIE0_CORE_STICKY_RESET>,
 				 <&gcc GCC_PCIE0_AXI_S_STICKY_RESET>,

---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-ipq9650_pcie_rchng_rate-5046d0455180

Best regards,
--  
Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

