Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833782;
	b=tvMzdYq+JvGF1lqUbzhXP9vt/M8qZs1YwLcUqFSQm9c13p7D/IktjEVJtOySndUlSXRW
	 TQ1S4jlv5juwdN+F092uJIXodfaoGNXTEsYM7wbcdKC9UPEG9DCrcNUurxWgPhf9kXefm
	 s2jyVKEc2KAMi10ACqVB3XrTDL3SoRdk+EzDgeX4h1ZSrGd1vhmwvhZUWegxjTZK5MNTj
	 Ohu+eJs20Zi7X47VCjEHUnDcU5kmw2PTCU8vN9E3wXm1tabCNS3h692Ql6/PpgnXRuady
	 focKmk2QoHRm5UL3dNLTd9o4366fd+rNs6AzjQfy30hXVKiDpUMwx6msiU3/gT7Dcdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833782;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
	b=TY9sNYvwb00n2z/cEjs6SXUViC/xrnFaErDtqiVMrTg7zluSY2iwWDtBG5KGvy1ndO5S
	 Cx4CWuSAriIBLdEUgm6CXf3xP2GlcNtif+KIER1jwhB9v6viyCj3XJTjEjsQhow01FQ78
	 sIljnUiKCaT07xTHUMmfhiWGI2WDt32loi5t2zFKBymEmDoNmZQajEz1rb4c9Fryp9eWZ
	 yxk90m4U8DetwubG5mBf4fIbRQBHVoot85TrVG3MRxGR5MI0cFSrya157GWZwI6WBMpzJ
	 d9l5UYitCq7MmsmhQYXTa61pmjHyf6SvC2ze5/MHqs6aTyoQHM9S9UEiFPVAfjuudBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UR555cIt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Or4SHI9P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459C1606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UR555cIt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Or4SHI9P
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aSMl1986084
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=; b=UR555cItt2oF/HyJ
	wrxoQleHtaKEsydlHsDbb+Nq6BGT58HfUblb+nYRcARb29hR74Y5tig3l44bkU6O
	N090DFaZhkaiu7IP2+BX9U22kliSRX5yYJryr+nivQ2M2+p2kIVHs/expX2zZyIr
	y5ptm8JKgDRCEJaQmagLSx+IgI9Rdp+5maBmlBzAx3mKLBQWABwFElnJ0dI1hMB1
	tEOC/UKnMiLjZPqWJ/gK73Prs1KQRFRv57VpRxFfFXEwLjZTQRLVgzJX9D1Idlfh
	X4+4uByrb7UonYSabB9DqVKzyKjMM0ekkWe+iV6jWQYFPkru5fm/dnmxbrPGvlca
	PG5h6w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrw3t4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:21 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f53a47041bso30947275ad.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833781; x=1798438581; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
        b=Or4SHI9PrpJto/PimIFjfnz1WlUoCzkE7dV+OGtANAAlVM/JTpbEP5yP/6mku/v4xQ
         Tlzu70/k3LUSm6mg54GaBXUDTpDt8Jyoxokl9ec5qV6cXhs9W5J8RiSGkmvhnKKumGIE
         E9cH9UzUWHDhMf4HvpFPXVXP1E04bZOfmUuEIrLjkCeaZsJO5qaZHnjisT7cvU+4b8zk
         BLm//wNaSiYnfp8a1jJJHFI4/iGCbSPpoyTErAwis3+FkKOSdnrQAh0d+u+FwdtjsBjJ
         5Mkj1Slwy8/h6IfcXdd+To2Jzz6JHbXm1LZzdcUWu2BcyPO/CwtnnWceGDkfziKLmXM4
         df0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833781; x=1798438581;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TbZYPd1MqffRFjMFxIuB2KI1xE4csh2izywPdRj2B/I=;
        b=wmEybyi2Y6ofj4CFHxRZpse5+7Zu+cRjqDa1QQfGFCwieXS6AoYENW/aF05WRsM0nr
         zlBgK0jSg7w26haCljaILn1niYU+wXaaaq8BIl/8SXnlkNuZjBQH0yx0o5JQp+lDWQnC
         hHIrGPiZo9vsJJYEM7Iy0VL5D2ZpgmruRDgv/tif4+vnxH+dLL5EYSe+yLGSsVRtMR86
         QD4gh8uI7g7X90zAZpWbVtQLYYsEekNaa716z8fX6Va0QqhI4WkhxujVIN2KKV42SqCs
         yBec13xBmCNHA8Q9pcqAyxCpKwjvCtVGV0tSxpepinGSjXomQTS9k7mN5uAvvfEU9nOt
         i+QA==
X-Forwarded-Encrypted: i=1; AL+hErFFJHAY8UL7QbdTY74qsjQWjkFq8UevNoaycCwB+QFBE3Hsr0wRxpcSsl0BdM6Nhos7eolb2h4TBtNG@vger.kernel.org
X-Gm-Message-State: AB4q+uEoN5ODwlBfgGV/YPTPrboZoTL2PnRvc8ApNTeHFVtrwFYASggj
	vvu4DiHmM8yUzCNBt7im0ACr+uwV7cmuuNxOpZYwoMLse9m3lnV828gcbYyu4u79Xl2sVJuM7NB
	dQAHMzciZeX2hKyqLuGjFnckG4qtkqDxmTOZqKWMDke0b4Ft6TSEkA+8K6SvHZsrU
X-Gm-Gg: AZFdTZdiKAoSmmZ7Q7KXliPjqcj04SQ5ZZYry0tj/8G1WgQa/5dJUHqL+eP96lZ8T69
	eWEYoazCD/To8QWM/2HNScnzjXCdCDz6N6I1IYj/qfAW6OBxyBrRhN/kh/SWVPIAdQfMnCl3Om5
	bMBBfym4iAUc4BP4Qys3qPhi/taYdr9fe9/7N8SQ3aNsXXWgu8wzCtYA2vyOKRQtk/IAGbczoQN
	nRZOI2trXJM1j3WNIblY11DBKx58ayMHxzvJEYldnlH+o/KxbK/XmaSNdTj+6IfbBVcwV34F0AI
	LIEeKZa7vHi2809OTejCvMupajtX44Xzg6EwXAoIMDTI4x8QYepiEba6k3Zb/KbJtXpgW4uOYc0
	IgvQyDZ3jYnslofS6b8Z/uSSJa2yDp6AZLhH7BCXfj7tfrGpGAwSlRwRvENJGBt3QQPTCocre6b
	roJgtaXg2k
X-Received: by 2002:a17:903:3890:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f58cfda200mr44590615ad.20.1797833780897;
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
X-Received: by 2002:a17:903:3890:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f58cfda200mr44590285ad.20.1797833780459;
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:20 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:09 +0530
Subject: [PATCH v4 11/14] arm64: dts: qcom: hawi: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-11-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXzl2AVKiN5juE
 Ib+pm4FHpyeP+8nh1R8uQNuoZ8sFB+G2vcFTcZQ3QsWIarj3o7ZmvynW8+NEee9hI47iv6TiTzN
 Vqd2vEX5HQpRhjTac0n8F6ZPF1w++nNTPVkuts9JU4ACy8I0hAO2FsjtIPGnH07t7OEgZiCTuTn
 xnM1vfaam9PdH5lh3dulggEKmcK7MROBeHzECMhNMnX3c/op7E041OZQ+B4EhVjfIPL7XXLvlNS
 Lf6O7jRZz0ExZTe7nkinUeJ3Qry//G9cTWaM6b+JUlNfdezblTGF7UOd83RA6v4or64aVTyE9gK
 pxj28q6kbfj3ILr1fjRIP+4zLChiaepW7byPbpdfaVR0fPe8elmUH9VYclCNK5PQfEY6eRQiQF5
 vcSLQ7JOS+BiX6jiLAVTO9WzSqh/1GJ+8QsqhtCh1UZuMDqkRq2iLYt3ma6woexKHykHEX3Xpcd
 WeilWS4MSrOzNC40i5A==
X-Proofpoint-GUID: kBS6oDzXHHXF7OVBsr9rE4wZ-TYr5kGv
X-Proofpoint-ORIG-GUID: kBS6oDzXHHXF7OVBsr9rE4wZ-TYr5kGv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXyrfFJryNnlSh
 /09FqfnI+Ph555jCWiSscMD8d/u9SpO3gE9GP3GseXjnYsD/Z21RzpQXwNJjmCeiHYDIcPAzaqW
 khb63U6ndq2ngIbeI3w/1XKSdHcGadU=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b28c435 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=CcgRtDh0wOWpDZ8DwxYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Hawi.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf74a1471a8cd25102f777aeae32000..b0b739a7cd377eaa2a708d6c64cebd2e62d98161 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -2018,6 +2018,20 @@ cambistmclkcc: clock-controller@1760000 {
 			#reset-cells = <1>;
 		};
 
+		gp_mn: clock-controller@176b000 {
+			compatible = "qcom,hawi-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x0176b000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		mmss_noc: interconnect@1780000 {
 			compatible = "qcom,hawi-mmss-noc";
 			reg = <0x0 0x01780000 0x0 0x5f800>;
@@ -4657,6 +4671,13 @@ qup_uart5_cts_rts: qup-uart5-cts-rts-state {
 				bias-pull-down;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_uart5_default: qup-uart5-default-state {
 				/* TX, RX */
 				pins = "gpio54", "gpio55";

-- 
2.34.1

