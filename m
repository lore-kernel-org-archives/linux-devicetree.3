Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929497;
	b=HVbHHZwYtFmB6nC6ZaSxb4Qa8rC5fe8vEnbs3FE5OjoIKdzdK3mgGOxuz/6vlEpiqRdr
	 +0Qn0lfiqW8hzMpFGRDKKDRZtIohjVLiob2sG4E3ysua/QQKR2Lbi/2Qw/V+uqgivKoe4
	 oiKr4xPL2EasWYybBJGGkdXRCpsDkjpx8a2FOrmCn+/FDAqvq/SKGTwStKkBRT2z4/rl1
	 KqXwN3l+I4tFXZPvqRbIUUTg57ppGebxQwBQm++1PWqGXFe2ahYD4wN9qiMfMIZEotN/Z
	 za0y8x8btAvM9O8FplOUeR1rsIpfCaLQ6RhOCDIO8w/ZUItGozICYGWPrKbZM2MS4Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o56aHiupDlaQMCWJC0rWqRf1WjlrZaVGcCjZ7G4rc90=;
	b=E15Zg9BeKizB5Pmee754RijQR8FLe+LL+Q5Hzk9VZx6WJxg4cUcbHeAyUDv4SbUqHfKB
	 BIGowB20z4YgaZlVtwQ8BgpoJPU4UdtULBOzK2kvtug/V4tAZwnUqu9fqRwUsJqE6qmKl
	 w7JPVoJi0Ou7C+Ym8VjH9ActlsjCYOTafO7dmH5TOYESZOojbjEcVT91lcHTn+bH+R3Jl
	 JRf42y0AOCrt4SbnHZ1suSPKryu2toJfMtC2Gn2U1xgwxindAGsKS9jOD0fbGwAhaHFrt
	 WwDWRCz4ajbP/Ko3UQv/Jqyqs87K4Vy8P2lhfA40UNwxRXqpILr+zKEG67Ezge6DbGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j5R6yqe1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q7XeGaUX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788EE606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j5R6yqe1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q7XeGaUX
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5Ur1P2516085
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o56aHiupDlaQMCWJC0rWqRf1WjlrZaVGcCjZ7G4rc90=; b=j5R6yqe1CaspUmWT
	KTW1wt8iNHUFkSM/7KEBj/5ZbFuaan5FutY9TD98sqosPRSUTATqILPCnmRgvApn
	MXruLYbxKJqFn95X2ONks+R3VUsiEQm4J3Q3DQccK+8rrCel0n7M3RoOPesf8uGB
	z3/M95SoIk+ZFFC0C1IbOSOId35LAyOVIVYSTM53x3URTj+O9/80cjrRjSj5isbZ
	DC4clU7sntQuhoX4wUOTs7Tc7rwEFmW9W5iXNhQBjxCuiuOeZ4+6PPXRxubItKfd
	eByzX0Uj/CG87Ca1THomUQ+MGxY8xIewkGo6ng5No/Pq3JKl14ZlMZmbiDwyqlFm
	XyDOrQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj298x30-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:51:35 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b60129a46eso783604b3a.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 00:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797929494; x=1798534294; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o56aHiupDlaQMCWJC0rWqRf1WjlrZaVGcCjZ7G4rc90=;
        b=Q7XeGaUXXA/TAAGC8Ya2ZzlJuMa5QeLiWOwg4AWgaJDKUUYw0Rnv5OADTy2t4I2bpK
         gSkuNKiB5GfkWgGHmP5bjLQ2FY9ceyHppckGZkdig9D/wKwGPpxmi4OjsvYFSexDV/j6
         TlwIbx1UguirYXpDSMlbr9OQ1i9noVOqYRLUK+Xvga6nZQE/+CXozRJCBW6Shhsn7Ovv
         RnLP06/DzD4DTbSvs1RsTtCZ6gzX5SMq5Rj5AaFUJeiF7Fw/YDBR+es7w9a11dly0M3e
         mPA4hIcVd1vRdOjyYfTzC6Qe31EDzG403Tzkw2bWuZvHyb8CENhF3SM/gdT88ojKCC+7
         NXKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929494; x=1798534294;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o56aHiupDlaQMCWJC0rWqRf1WjlrZaVGcCjZ7G4rc90=;
        b=KeqQf4RvtIOgPq9vVFy8/A4pA+URtxSgd5AuyL9XBP9BZCwbbxQdz6rgMvti7kAsmH
         dKRL7vPAFgeFm1xU4dRKGs14z3Q2dK5GoBCG65EzXZzdlh21z3w6EkVg/TWoD6WSee1k
         Ry3lLLO+65W6meMkLyGCLP2Ec18KrlWQkolG0lFS0ULdmPFSlyUGAFgyeAZNd2m9cA0c
         Nvgs6By//+7HlK5lkhHNOW+Iai8k3vHe6w0AAODfHTDA0hh7uLEZkqxwwpy/bjiCwILx
         RV154xzCiOaYBvk+lSEPvuJ1er+DtlFLGdukM2N/Fn0aetrmNNACSTvqDUE99PUf/BaS
         QU9Q==
X-Forwarded-Encrypted: i=1; AL+hErGLUqNdE6+/R+yqn4FrkYzJCK6arSfA5iIYnFhIQuaAofJFRjKZO4Q8dhyN0eh+xx5I0ybRadtDT98b@vger.kernel.org
X-Gm-Message-State: AB4q+uGYwDfotayM9seU/DOmkdeL39U2WrsIUHSjskB4YGjCDJ2/ohJt
	R1n8KkP7VDeaiMMYb6n+Hrjpc8DMeEBGQ2J0c9c2GSMJaqTRaRzipmwv1Zgg32aS7wteGr/P/d5
	pclz4FK122Uc9K2jbrwpqSp8aqckSdtCITnkP1YzVM0Z75nCiwfUAy9jaek3GIPkr
X-Gm-Gg: AZFdTZdEhaBLwQCJW7BUa3qUrvPHeH5ZJwKQY9UPGIwpTs3a7ywIfd/eDYCjo3MqY8I
	QvwYwqc8/E1lM3vBLNV9KY/LDxyJM1/dEsrrE0DBYl9mYrPlK7W9Ro/mRLrFPcokdshd0oo7Jac
	hMZFDqsStgyff/Hb4SwR5NpJJzvB8bV6ENzPDShK3avbwVkOr4EGCP0jW7AphQZfwrF4SUH5IoX
	aoICfvkgHi/nL5KtGrpHDvInx0ooRXzgjjCSe2ezzISjVVm0WeCw9B3rcPGM4D7mapLSHBm7Cwg
	XPX3dOebg4bXwbUKhXWfasv0QJS2KanUV29vQo8z+JDlinNyR31DGPeczszndm3JBPu39fsNw0B
	QpMAd0GNOMcWdhjhSjRG0HGA2FEjqAQmdDT4tmb+lahSBaLjIKQgfq77uaO3saygl0R+IaI+Dxt
	UKYk6sTuOx07hVlSxQDjrk2TbJ
X-Received: by 2002:a05:6a00:f97:b0:8f2:458c:4995 with SMTP id d2e1a72fcca58-8f274e39607mr1373399b3a.52.1797929494418;
        Tue, 22 Dec 2026 00:51:34 -0800 (PST)
X-Received: by 2002:a05:6a00:f97:b0:8f2:458c:4995 with SMTP id d2e1a72fcca58-8f274e39607mr1373384b3a.52.1797929493991;
        Tue, 22 Dec 2026 00:51:33 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm7938876b3a.35.2026.12.22.00.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:51:33 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:21:18 +0530
Subject: [PATCH 2/3] phy: qcom: qmp-pcie-multiphy: Add vdda-qref supply on
 Nord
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
Message-Id: <20261222-nord-pcie-vdda-qref-v1-2-3c60d7d560c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929479; l=2009;
 i=hariharan.sreedhar@oss.qualcomm.com; s=20261127; h=from:subject:message-id;
 bh=E/syu4Vv5X4xkqpB8di4O4GhQTaWKJurqoOmiFP+928=;
 b=mquSfkM54ALIB1xhCAsXtt6nAOS+k+MGyFoIiGiIDEa3/tBVAQjP09WGWTlmMtHl1bF/D1pqD
 MtW/OwuCRi3Bxa6ofgvPBxOgC2W7JxiaxK2XfiajV1HYn+8iKHxGIlW
X-Developer-Key: i=hariharan.sreedhar@oss.qualcomm.com; a=ed25519;
 pk=IQIpQ+cgN/94LwyXI6ZP0PWPyUZmrnRMQYkbY4j7yhs=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX09IsiWOIMVTB
 YiRmXPPyXX/1OJyoE0VhwfMC2qC+2OIhDmW294ApZTdJzm0pQ1iRh5O0mfOZmHSqq1nwfGH3Wjd
 aNxN9noKYyI63dNESB6q8rj06LEtwSY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX3xCKedgEFYn+
 O/r28utkSJyYd20IB/f4xmYk39b28sKsDT0fXQ1fDs9r1fgq6r9PeGkWSd65jHuG5ZkW5zS8TlI
 k6m7x+cpZBkTi+pGlx5tihPshynhNIuokMjCuhFBAVi3KgD1MmRi2PBx9jzUbNp6FLemZT7LJEB
 E07Yxbj0vt8GLsYeJ/X7PZcnh/q0tRWGDJ98ME3j0Wg7heBJlOtb4VgLfNIJhnul09GudLGstfQ
 sPCG0uHkKkRlpxB30BBe+GqosDpMiHgc3DoEB+aJeXFvtlhlfv9zbSUPixLjq+et/hQFbTDPCFI
 FvIapF4rCbf1qWZlmGxxibLMIib/qt4wObaqvwsZxYb8debssAhn3YdBvY+k2fMltUSYyk9k6/2
 9Fb9EisaGkaKius2LdSpJNfXjIDKseEkU5NakhjdjrXSh/3Vm4qUIzqr2WqSfq5z+MEgks//D/9
 14ba84HwTr6T5udFQHA==
X-Proofpoint-ORIG-GUID: a02UWA4lz451knHL1vwd3XUozXYgmUno
X-Proofpoint-GUID: a02UWA4lz451knHL1vwd3XUozXYgmUno
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a3a17 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=sbxl5yTq4FlzGBm-19QA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018

The reference clock of every Nord PCIe port is routed through the shared
QREF (refgen) block. This block must be powered for the refclk to reach
a port, even if only one port, such as PCIe0, is in use.

Add vdda-qref to the regulator list of every Nord port configuration so
that the supply is voted for whichever port is brought up and the refclk
is generated for all of them.

Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
index ccdb7748a9e1..0bbc02459074 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
@@ -277,32 +277,39 @@ static const struct qmp_pcie_match_data glymur_qmp_gen5x8_match_data = {
 
 static const char * const nord_pciephy_port_a_vreg_l[] = {
 	"vdda-phy-a", "vdda-pll-a",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_b_vreg_l[] = {
 	"vdda-phy-b", "vdda-pll-b",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_c_vreg_l[] = {
 	"vdda-phy-c", "vdda-pll-c",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_d_vreg_l[] = {
 	"vdda-phy-d", "vdda-pll-d",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_cd_vreg_l[] = {
 	"vdda-phy-c", "vdda-pll-c", "vdda-phy-d", "vdda-pll-d",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_bcd_vreg_l[] = {
 	"vdda-phy-b", "vdda-pll-b", "vdda-phy-c", "vdda-pll-c",
 	"vdda-phy-d", "vdda-pll-d",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_abcd_vreg_l[] = {
 	"vdda-phy-a", "vdda-pll-a", "vdda-phy-b", "vdda-pll-b",
 	"vdda-phy-c", "vdda-pll-c", "vdda-phy-d", "vdda-pll-d",
+	"vdda-qref",
 };
 
 static const struct qmp_pcie_offsets nord_pcie_offsets_v6_40 = {

-- 
2.34.1

