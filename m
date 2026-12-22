Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929502;
	b=ntX1e1BTnQss51B9DMWJC0QaJk8peoQOT7s2k/ldz6uTayOPdvglUuwrLlDGyO+jU6tA
	 H2qgl3l03bVKGC82kacMsTFH3/aDt44vVwsHe3omWvROhoQEBt/rGmdgDXIZiGjrGb7xP
	 g/OEPOpZ3Acb40fywG1gsZC5GJhrK9ynOjTUfuOD/wmDVRba+7bOr6ecQyCxxOEOZPiJa
	 NQd1J9UQ5fPukNy0mMf/iFy2T5fGqpOHxTizW0Lc76rzGE4huih2YG7jBJi7zKrmV0EZ1
	 bP1ylenfkkP33dBPNXrkODkHjCw764VolJWImfIgudJNOmf5bIjQVDpa8WLZviMxBNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HWhsNwQBX0dGY9CBEVN+9o0FxfS4qf0dSoepadYw0kY=;
	b=aMMRkETzdFpXrup8WJxZeqYM+jaIT5rMgCBlTWQfSFkHRj3OdH2FVjspWdXG8nuWYq9E
	 ONLcGpTDtVTdzFPdIZK5iDFANtJ5GLCPmezbQ6jAeI634J/cTnaBPHOsRvzjmg1Z0a9fU
	 2DJLt0qj2RGcOAq31S5TLcHHPOwUcohoCkOmy6ft61ZdRHvEpPSv8hXONdiwImxfoEs7M
	 1S6hCFlBKVaVlC1Q8CJZBJ3Y9zpveyT9D2g9D9mX6cFdcOIpY3bCQPa8PPOdXNevtrYyR
	 FmNh3x59V5SKPvkz1qN7AQnH42p1fIFXTFYmpPxasQwrp0bioZZoWnjxjzkQadAHBbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R22X3gwA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fkqicYOC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D519B606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D519B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R22X3gwA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fkqicYOC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VS5t2289364
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:51:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HWhsNwQBX0dGY9CBEVN+9o0FxfS4qf0dSoepadYw0kY=; b=R22X3gwAUySE0Jsk
	WLKp3zbvK9x05A6Ol+BzIs684jGa78ey+ic3Q985W/TlQIcCgY949YbhYy+sIQKm
	ggyHyXG/kokVsOORAiKQ9/ib+DXxdif83ullCMcZqT7BI0FiCwJ/JikDQYIMeLU6
	RNUF5aCcJQQkC5bKBorvWY/RbiwKpK8JgVSfxksfhCrOMb+26aFZc9ctwgtJCpIL
	B56JEePwR/DR5C7WvU1gB0RySz6cLOZeVyvKedMFY7wqWw40SDGDjmY/Mu/YxXoy
	ug/q9zyB8aPVjoAjoyYK+yYVreHCwlTatL099HqAf3meI3C+lUh7RjJTv22CUanV
	mI/VbQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6j705-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:51:40 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f246e6eeceso527833b3a.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 00:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797929500; x=1798534300; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWhsNwQBX0dGY9CBEVN+9o0FxfS4qf0dSoepadYw0kY=;
        b=fkqicYOCSc4P6IdAbzLbTTJd8oM6sD7WWjbWRP9T0DNedLPXWUqD2dwjANc58lQxwH
         gJWHDbwi2FfBwju3X3kxRbTNlueH8wqo/VI5/ltDdIFdDOL9MORBkF4rlwfIqoe/Dw+r
         h6RfBfMjRFb0cQ2qtGem1jZwG35aT0gc1MOu396cHG3sCUbh3rnnVKyTJ90v5uftaTGb
         GCUpkdpisfNytjJUuUppiM8XF7T9Or3rOFX4Cflj4nzfZsXeYV2ouoLvIVUWow0mdVHF
         pVrOcUpLxX5eDew7BKa/f2gtlKtygBBLbqwr3EBTdtbwWqHoFSlQFBYiQNjdsJM4YkTm
         tDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929500; x=1798534300;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWhsNwQBX0dGY9CBEVN+9o0FxfS4qf0dSoepadYw0kY=;
        b=qC/H57iT3a2gkpV9jQjuJS5Pm4FGIdbQxw9ViY5dDIp+I2BC/qnvIY7XE37FSA1/zq
         71JWiWRA5M2DiKUBhFXhrkhjcX+Ko+up+dyvl0M6OoiWXbh9JfysVsAm5mMmckz06Kfm
         PbgacZhyyTMvjj5wqEuw6id6eD1uaxWW5SmXK0h4muNRBkqjD1CG3LdSugbuFEIzK8Rc
         T73F70Q91/zDfG0BPLDElg5iN43rzzCypKc2abGP3xNPq4RVSCtdueRCTYBdpWVBW4Wt
         3C5EFL8/8DTUm/Auu4ZNnlYV+YgwgS6NHZu5NuJD9shPf3PFgGvIPX2Y6QpfOevpF1oa
         DhRQ==
X-Forwarded-Encrypted: i=1; AL+hErGGartZpxx5R34R/TkQQ6GayqLZTrw5tob6FREvRvP+GByhcqB74enjE2hWD4I3iG8B5Adt/nd8gCPP@vger.kernel.org
X-Gm-Message-State: AB4q+uFHorv8Iq2VL7yCO+TJI5Y5CwbjmoqXaA4XWKaDAsITascvue5C
	gqy+06GjQASoStKBqEoGiwyrbNliugWcN4jaYt3ydFrmjFQG1SChKTNele4ptDWg8Q5rg0BbiZ6
	W56o0WvFlHsh8zjjTEMUqzFs0A+D8Yi92Y5JYtfjXah71sXBYyj4ho6hffUbSJZDK
X-Gm-Gg: AZFdTZfgBiI4NUKtU7CPMVdb3ylv/sxFb3llw3Q7P0NpdkL9aiOEx5NEqJ186Uu+rb4
	kcMRghKANHmrs14ROPzfZUCouo08+9en+7ZAsHgV2/Ol5OVLb1nxPWaSbMzE1rUaSgMoIK0J/Df
	4QD36XppjqPuDdSEY7ebJFw7wHSTKnA1WRUU0x5luEdbBdLmXZlMsQNa1dVyrqhVBeStl1kgyM4
	2XsqaZsNfZnnA1PCuYEIaWGJSoK/GSKHU+R0V3la8qNatmAIbjKxN42I3uhBSQd9kAyK+iJI1fI
	jid8VtW+U2drc9KzLDS3I5VbwQRCLFYZxhHS/ZN4B59RzC6PNoqYVzdO0RvupirOL/84OAdP9Rk
	5E8bcFMuz72tnQu01qkvJU8BKKi6gJshpNWfa2YIr21lK+uWCUoeLkJwCD7M3OOcok7eYs8PePh
	7rcQ2p7ENYm3yDCXzDwIU2HQnV
X-Received: by 2002:a05:6a00:2d14:b0:8f2:3b33:59e7 with SMTP id d2e1a72fcca58-8f274e1df60mr875955b3a.25.1797929499637;
        Tue, 22 Dec 2026 00:51:39 -0800 (PST)
X-Received: by 2002:a05:6a00:2d14:b0:8f2:3b33:59e7 with SMTP id d2e1a72fcca58-8f274e1df60mr875927b3a.25.1797929498909;
        Tue, 22 Dec 2026 00:51:38 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm7938876b3a.35.2026.12.22.00.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:51:38 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:21:19 +0530
Subject: [PATCH 3/3] arm64: dts: qcom: nord: Add vdda-qref supply to PCIe
 PHY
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
Message-Id: <20261222-nord-pcie-vdda-qref-v1-3-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929479; l=1448;
 i=hariharan.sreedhar@oss.qualcomm.com; s=20261127; h=from:subject:message-id;
 bh=TeLNfr2MbdXbtWTnBDy6u/8F82Xc2rryZZjFJmbqKNU=;
 b=YmfjsosD45gI1qOXX11t1AKef20PG6NnqiuaXeHECWRq6LzjoqWZ4wj+BfWXuf+aURw2ULM8w
 g/OMe6D+CUMBAqw5lpdFW75Z2S44JWJXSByaPatcj/sooFoTax8IvC8
X-Developer-Key: i=hariharan.sreedhar@oss.qualcomm.com; a=ed25519;
 pk=IQIpQ+cgN/94LwyXI6ZP0PWPyUZmrnRMQYkbY4j7yhs=
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a3a1c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=hTN1O8pZ8yxOeXiBAugA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX8NHb3oxTOnml
 kHpnJEooiIt+N3uFkp1j6ZJjwbUO8d3SWkq7q2LdLmfhIDUY8uVKGYG/DWpYv3paiv3hMhzvCdP
 lTkVqte6t2qogxpcMHNjGhEr58TBYLc=
X-Proofpoint-ORIG-GUID: 7OlfXkGR690cCP2v0sPmuVrZex81wJv3
X-Proofpoint-GUID: 7OlfXkGR690cCP2v0sPmuVrZex81wJv3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfXxc6L4mQlkHIm
 V+HpZQv92VBDBd+WvS93LeGqV61ntFOYzZFc/BQAI9bk+JaoxJF3YuLy8Xah3ZW6ZmzJ7xnLqAp
 X/6z0zPNtN+Nr90LD9fCwAL9s1ErJ7jeiyGqiKr/ZEJGHXO7c/dzjY9b65ce7FUAVNYgMPDOmIn
 sVGTSkdg9b/Rl/VA6nRoSOWje20luP+50VDtVGNif5nFqH1Izx0q4QEUDoimKvjbT4BR3CWSKCD
 Z1znZBaKyZ1Fm1oWt/jt+2CwkdVQc071pXRrt0CKcCDaM23pvQGeTGR1077MoISeM75S2RRwOkL
 jVNi/LU7wdt1cEO9bJKE57l7aVU45ifULY9maH5JBFt3yFGVmn9QAcW6VeTrAcxJs0K2XUXzEvR
 R5OwTkFJvO6S5BY3o7voOKZns2AUU73iVIcTUyUEShw0oVccwXH0AJcOXEXgqRnLJXtijaQkVee
 MbqMo78P+RIPU65sLYg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220018

The PCIe PHY on the Nord RRD and Ride embedded boards does not describe
the supply of the QREF block that generates the PCIe reference clock, so
the driver cannot vote for it.

Add the vdda-qref supply to the PHY node, fed from vreg_l2e_0p9 like the
PHY and PLL supplies.

Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 1 +
 arch/arm64/boot/dts/qcom/nord-rrd.dts           | 1 +
 2 files changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..2cc20ff58321 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -631,6 +631,7 @@ &pcie_phy {
 	vdda-pll-b-supply = <&vreg_l2e_0p9>;
 	vdda-pll-c-supply = <&vreg_l2e_0p9>;
 	vdda-pll-d-supply = <&vreg_l2e_0p9>;
+	vdda-qref-supply = <&vreg_l2e_0p9>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..d5dac8f3f864 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -642,6 +642,7 @@ &pcie_phy {
 	vdda-pll-b-supply = <&vreg_l2e_0p9>;
 	vdda-pll-c-supply = <&vreg_l2e_0p9>;
 	vdda-pll-d-supply = <&vreg_l2e_0p9>;
+	vdda-qref-supply = <&vreg_l2e_0p9>;
 
 	status = "okay";
 };

-- 
2.34.1

