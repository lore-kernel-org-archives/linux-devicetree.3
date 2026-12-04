Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370845;
	b=kxUfVBdo0Yct1YUgjRiiOhKnkaE1r2oMUZspfm0w2eDVFPUX+WLG53cnFhLVXiXJpNtK
	 QhWm++AHCvg/v0koRGR+SMrWlgloinEZQdhKFPqU0sZWg/L3fSmvzUuptLxWy3IpAI+My
	 JA03X2AfBXGL8+8V+52GvkGitleKz6sQeem49pQtBTddQUXOW2W37Yy181JgJ4n2zt/3E
	 Y1hRAsUCDp+mb8rE6CdgLt4rag1Lt0hHaLYkC7vfw7L5oMV/+6HxQ3tlXB6yF7gcJrLpT
	 HARsT0T5EMiP2EWPndhX6M0MnZrsr7rpCULbXV6mvEKWjf1NFrBHPU8GV7UrXRjozAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J77vPqD8T0UyU4WFKsROyHObYSSdOslKbja5aba0tNo=;
	b=2fxEMgzF3Xegm5NoeD1bx16vNwx9G9z3+LKEfk9QTYT/6HKinfnDc3kFzrazLJq0s3U7
	 v5CSojc/CDGo+fo+eEe9wtKVsNl7wA8AWHT6zwweJqWOiqfXGrNXOmvTf0jC/iAaEaVkn
	 xftGPQ5y7PduVfmQwzyvPcTM35TWi4PcUrJsMlfZUDxtxlpnMv9Sg1Mkm2bctBQXg+Aky
	 7mTUljI7EB0NAOvXqp95zJBbp47qlWEB149pGOfiJN6nAzsarRJIHVL2UteAGDIymNMrv
	 PJZLIA9xShPlFn0Xoy4lfQxDu+CIFU37Qg+2rGNfje7Wn1n6AEcFClHBfiqYgu/VQUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NFNEkftl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv00wNfn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9FB606A6B9
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 07:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9FB606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NFNEkftl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv00wNfn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GRHd2912115
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 07:54:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=J77vPqD8T0U
	yU4WFKsROyHObYSSdOslKbja5aba0tNo=; b=NFNEkftlvZqHFWg2DsgynXay2B6
	vQEhFnJZkGK/VoM4T+Z8HsrIX4G36LtImENBO9KhkQtpaN+Xo4ZJyLXfvsUbZ6i9
	MhXeE+CbALb5OZzJ90VJbTkRBoFHFzOROgpaB2TgkYkcozx1wEkERd93TF2EEhjI
	2oEw+pJxgGrHOU46U3PHOYb2WyxKJ7PGT25BRWOtav2TYAj5czP7SnXKye7lTB+W
	VyWlxfqyaKozO7OU5r65fJx70S/UTo36ISBM3Sgu28V15L6VV0ONxmKGuiemdJVK
	9DWPBMbxVJDdq+9uVFV3VaCzEDhPrsFWpRWMO8s3S4i8L7tRXZ3w58effHA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qreqm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:54:04 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99081ea787eso460142241.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 23:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370843; x=1796975643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J77vPqD8T0UyU4WFKsROyHObYSSdOslKbja5aba0tNo=;
        b=Wv00wNfna70A9by84r+bVkhK02e6zNsHX2zt80oLZRkKNdVpujZsbz81iN/6EjMXk+
         J+D8wWkUbjyRsRBPEx4zEN7l+EwGaSGzi0hJ1qGuFy8JC43DKxezIblqtyg4IlD253jE
         Ds8U8mHaUxFp6UEoXXMi66dSewZR0tQvmj1LTrC+IRoIbrFztEmgddT0QqEc60k076YX
         yz12Npz7wnzbFPOOOZ4/fMZHz0boC82wMu9TKMolAn2FfAdX06XrMatr+CBzSwJY29tS
         mJVt/s/++g+THl/nXEyd/HKh38k83JrRP7wATT/+gOQ9L3JemT4VNbjEHjDrBk/t51FH
         gHfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370843; x=1796975643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J77vPqD8T0UyU4WFKsROyHObYSSdOslKbja5aba0tNo=;
        b=gum6qaxzwKzhALNhTug2pzIqctfxdQF1FUGSNzO6iKdEsLGjeOl37TLNkTIZ0PlNxz
         w6AjOtljHZ4sLqBIElDYp3MIbF1tKiXo+ZQ0Fo7Jz5QcwpmVD/rPQ0QR/Qhk9Z3vKgCf
         OABHZaTcTDuUUFSjUnf5wA3esryjFqUx+fxiluro5ZsakzFlZ7w4gHi27O08P8T1QdmT
         7rGbfmV/tFrML63TmopHyT3D3/xKAetkWku7ef23baLBCXh+pmzkSGucEo6wIIQ+gy+N
         zjO+boO0p0YfY+FYyoQ51p3feH7v/xPvA4aTM7BGquDWEDMBrblvLFfuYW0RXLcsJzpU
         Wr2w==
X-Forwarded-Encrypted: i=1; AL+hErFXnS8z87Uyb/OLNYA1bZzMySoRJ1SalfsZ0SVedBKTn/6FxKkcWbr9mfOqWVS5y7eBq11152VEnw7d@vger.kernel.org
X-Gm-Message-State: APuU4Z86Dg+oNPT1AvQxAkC2vE2cFZuc+70Q1LzwWnhPSUB53ZKLyeCa
	0NnJB+5BxnY6esIOZc6aF48OCE5/ykcasygKZFfydx8eCFySGM1zWrpGPxFuPj2RYH1q0GyPMOo
	E37aKyepQPmKH3oaWqQyx9HgDlpCGUe98uxOSljaZM8FXhd4xqHMW3kNKan4BzWGT
X-Gm-Gg: AZFdTZfj8lVvT7UeS/BfjjY7owFI7G+pnNmF4dAssx27j9rHQx3itCgXhSrIHJAL17i
	emrbHk+5Q3He7c/OQVWVuwDuOluLxTVCHd8IVMGM2E/AdwxNCmKDbQSjD3Hoka4PkzM3dyM1s6i
	A7iT5im1oiC4FcpzDHZZUX80Lt8cJweK49eCcIZUqgDg+Et7tlL4zsiMuwJdL7Okb0x/EOQyMig
	1tG2nPiPaVLd3rkBR8fmDObqyCT6jDgETQ7tz1bDl2FKmO/qqAyz5YfXNKjkGnnsHCm9pAkn51T
	RCMXHsje9kyFT2H4JhYf+MfWnzTerZo8cOq9nFqU8H4hIrBMZobAoAwvc8LtnDN0BC9ILILhRHZ
	pR36UzjL7eIj1QQLVsuGeRMaL20+MqLwHgqsuoobQB8Vcot5X75kKMsOcJDswuCoyCAWFBzxq
X-Received: by 2002:a05:6102:548a:b0:7cc:3eb0:6ece with SMTP id ada2fe7eead31-7daec8df698mr872568137.33.1796370843240;
        Thu, 03 Dec 2026 23:54:03 -0800 (PST)
X-Received: by 2002:a05:6102:548a:b0:7cc:3eb0:6ece with SMTP id ada2fe7eead31-7daec8df698mr872549137.33.1796370842799;
        Thu, 03 Dec 2026 23:54:02 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.54.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:54:01 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v2 09/10] arm64: dts: qcom: sc7280: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:38 +0200
Message-Id: <20261204075339.4077387-10-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b12719c cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Psu7JJmxz8zWmvWn8HYA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX/V6hrkFMLePt
 C1sQzp8/mu+C3XDgd833dtYTZ4rIRuU9cg/mmxJjsER6G7berfHaol9IHz133JhhQ/Id7GqCw4x
 eTAgGP2Euls8xwcq5Idv3nfN7GvFn2XjEs9YUkcswq1EE0uPVdv26Emlj6apICvHb2O5PhT7i0H
 7zTJbLKwctQZVDmRtRdrf20nVAenXIKTdFW2AkXvTeuJ+qo0Z4xjze27xIBd8cZ98nSTs4pSEUm
 HtgMSwGKZJG7uwJqhrc1O33vrm9rBSIuYmS9T1LxFkt4QP4H8/3F9SyZ7DWMkZsrdfo2tn1AsT1
 zW4czRoObmoXzmf7oAdJIz0SHJmmHUG8XTzgX4KiAcXvG6U/4wT+Af2QYfx48ydqg1biwRQSPnr
 rvbiAZ4FzvYPRcgFjq7Q7ICoGQlR/qb0Wu2KIdE1WXyW6YjU4jNtALz+Fd1QDcr8+CoQO4g4MQh
 7/HIehtLp25ED9qj68Q==
X-Proofpoint-ORIG-GUID: 8KwcocrZLuBSafWYQAVWnr0pKiFtT4cq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX/IbdukH87kmn
 hUuweZ8zfWGwDgu0XmwjOpfvoGY/M0jii7x8TJJtdAD9dSIcrTZGJRJrrcoM/yXeDTYYCTtVkgb
 4vtPNOrOn0V1CMAgiDvmpEFcsQsosFw=
X-Proofpoint-GUID: 8KwcocrZLuBSafWYQAVWnr0pKiFtT4cq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 61 ++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..b331a4461719 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5179,6 +5179,67 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		cam_icc: interconnect@ac9f000 {
+			compatible = "qcom,sc7280-cam-icc";
+			reg = <0 0x0ac9f000 0 0x10000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "cpas_ahb",
+				      "camnoc_axi";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SC7280_CX>;
+			power-domain-names = "top", "cx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &cnoc2 SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			cam_icc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-240000000 {
+					opp-hz = /bits/ 64 <240000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+
+				opp-320000000 {
+					opp-hz = /bits/ 64 <320000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+				};
+
+				opp-480000000 {
+					opp-hz = /bits/ 64 <480000000>;
+					required-opps = <&rpmhpd_opp_turbo>;
+				};
+			};
+		};
+
 		camss: isp@acb3000 {
 			compatible = "qcom,sc7280-camss";
 
-- 
2.34.1

