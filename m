Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205611;
	b=XBK1tQa8hzD0hPXKW95WyWXOVysF2nCCPrBd4rN9oBMRqG3AnUVMPn9vSBzG5gN8juqs
	 sE5HFNQnGHUjB8UQzBOwUNNayqukDfksi5fWM4gh1geB3GLokHv13lL5jXI4DNoo04dCd
	 u/iZnbeMgAAtRQHIoa3aKOQEx2zxgO049SyNTZPe+vHj7myC35kQtSXMcpRyvYMM9yrHH
	 14s5L4QvMgcHbWchpCjDTUH3LndI310bSsQe5R0KWnAseTOuK8mewGZKowkjkMoLUGjUE
	 g1sI/eCPBSnEm+fgzN3ohnzpbAKb1i9Tr/ePAWk3wh/2n+mRITimFpFHuBrrOqILnCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lLNvy67hh/zUuo17cSVaBEwBaP+1fyl5N0OjhghBW3c=;
	b=DvAtqPraWUkYuOYmCKfS7lnCXoTboYnOi9OpYyx4Mtrbt6iku0njw2wAToZugbT0KeJw
	 0WHBzJkg9LxvgkgYRVqw9eQHGIRHx2mpFuXgdumYlKeWhHOJ5bOaqimNhpco0AXW7LHlB
	 NqwXw1/dDNTIU0P5edXIp63RhhReEVZYEH20Gz4zcn0dBjng6O+piFMena5ifxDhB4x+b
	 rlg+DVB126Ov3dclCsINimEFXzLKIRnqN8L47fsn5Etz+q9w1u3lXlRBCUnYmsJK3Iuy4
	 vKdFZEhiOmECLrKCDu5+rka2DcemwxuUFaaf5b/W9DcqtkIdGiDQGB2eKXdpPKNFsEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oArmdNQz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EW//gkbQ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E379B606A684
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E379B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oArmdNQz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EW//gkbQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2jr854626
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lLNvy67hh/zUuo17cSVaBEwBaP+1fyl5N0OjhghBW3c=; b=oArmdNQzroqwcN1m
	wXvbQQ3gKoOtkDWV1NIK/rQn9MMIx/6xqmKxJryqV9o9gvr5DT4WICS52CE7n01v
	g+bV7DPZJ7ORVdXme1zDtuQta3AdmWCGmeL/rPJtVE+1kWz2edJTzb4zqoiDD+cT
	i38r6jqEyCaWKJjRJJVwNqVj2RQ6e8/DBDbQepfehnS5AU4lqlYy403QnK7F2QxF
	5xe6vgCAdyvbacF7S7HR3br85rTxF5OOkdE4lGxP+9CxscWn//prGn7CljC+3+13
	vhJcQubQbrDpo/YfhaASYMulUxpJuVKOjcFHp+EphKbpMDfrq6ddYTawwHXy3PMg
	nGF4QQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyb1qw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:00:10 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386ad819860so10082805eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205610; x=1796810410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLNvy67hh/zUuo17cSVaBEwBaP+1fyl5N0OjhghBW3c=;
        b=EW//gkbQ/ci/Vrwtc2+R8H4mJSmKGqoQL9NrnPv3npQlkUbcchgaXLDsp2dw5aoxQj
         DDcNFucpmEQS6srNiZshpW+d4mzpry4rp/5W7DOPsSkugW9+LXj3c28u1jf7tXsSYenJ
         xX+BfU8tNziJsfI7FwD9Azv8NgPb0+F+O8rY6e2Q2WXtLIF9qFnKvQHCMNjO6bZEH0dF
         IttGMX1Up9erwS0rRzftYfydgMEhQGlfwqbTAhOwUD48Xc2w6Ogxnw5aXBDM4bs1zXW2
         QqSkpta3zQUt9Su9Zw0Uljiyk/vWJXktpB9KRRrrnR1kk0gzR8zx9Nb49k0zFZQIzh9w
         y0Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205610; x=1796810410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLNvy67hh/zUuo17cSVaBEwBaP+1fyl5N0OjhghBW3c=;
        b=ARoL60J7MLI/y0WCzfVo2Dyb9KY2LU75/wAIYvTCMMYhMYgjmdXb0ZeVpvzZG98X/6
         cFTJjDLJSC0S+QPCriAO12GT/HbEE+rVGM1+DOxaPmtl4/fP6iOHRgBudR6UlOS95p/G
         5BCEFeSbj1QbMp8CHxWmV7Jypv298gLTHlQ2FWdMCBYoLChet+uoWZkwfp7IT0snSODe
         pi3/qWO1NXKaE85HyYDeveTqV+IxzmfXP5jY/Pz5gv+ooSVUEYhqOHIKjtyO7d964x1D
         jxMgllLrDL2SLvkf59lP8g7jLglFmaBWpjKwX18ULaGsyI6pMup6xUWdGqsa+9SNZm8E
         enHg==
X-Forwarded-Encrypted: i=1; AL+hErH4QX7b+IqiJ5HtLuYbR4cP3cSWFATFb7pZV4wYTMHOq8M8Wz5OFtdpdH3IDMdTHWhW6GbAiBgC6cpw@vger.kernel.org
X-Gm-Message-State: APuU4Z8zLbNVJL27jMR29REScCr1A5zJWEwEHAD7UB4SFvBnrpBxSKEr
	cC1aQmk0SHU9iKKsj/pWQC6TT1f4YOYiwaw+1lvOrv2tAkxoyrL3X3695MVv6v8G2lE07jPevKS
	V1+YiPLLKDjzhg3NWJxU7uOuBgaahEhM0BUBYFNmnFYIe509Qst1OrAPM/2FX1Xsa
X-Gm-Gg: AZFdTZczwpgWEutrq5QiuH3xdjZk4IRCc7J5zozZntureDHSg4eg6mZ5TTG+ECnBYEq
	jcbky0C3AOC4AACDybLNE+JqCSCVuu0mqunZhMK/k7JW2bbqheYdodT1sMQguFzWcYVkKThry3a
	4T6w0cMFGySRC8VvMlTQ7eXWvnvKt9L9jCPTYONH0v1Um//As2n5UXqRrS6pOsxMxert3Xags6e
	RaEXQwjw38Oj7opmB/YYp9bYVRAmEi9WEC2jb4S8A2Y+c3elP/pBHC1bzWIBgIZai/teO0n5ejs
	Mi8G3qjvCxtR44VdkVn3ttn6scwgVgitX9vHd45VaHKGko0aD9F6MwtEHUKGplGN/8CV2JMh5/t
	iJ6LlU6WnO7aovmviUXFLm23y9ne62/3Tw2otSr2jnpiLUyADrSAjOEfOrLEEegeexm3hvtKRh5
	B5ZjLmSFE5NMZlU97kG0U=
X-Received: by 2002:a05:693c:41d2:20b0:386:ebc5:4747 with SMTP id 5a478bee46e88-386ebc547e4mr17856411eec.11.1796205609554;
        Wed, 02 Dec 2026 02:00:09 -0800 (PST)
X-Received: by 2002:a05:693c:41d2:20b0:386:ebc5:4747 with SMTP id 5a478bee46e88-386ebc547e4mr17856360eec.11.1796205608990;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm30896170eec.22.2026.12.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 02:00:03 -0800
Subject: [PATCH v5 1/3] dt-bindings: phy: sc8280xp-qmp-pcie: Add
 vdda-refgen supply for Glymur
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
Message-Id: <20261202-phyrefgen_1202-v5-1-0b2b82abf684@oss.qualcomm.com>
References: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
In-Reply-To: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205607; l=1801;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=b92G5NczVP+u6lrMXts0b8MbJ4fUEmJ5769gnZJqg/U=;
 b=d5FJxZ77xvZlbF6929IwoG0VoJXD+HUJ6heUCoVwRv7rgSI5I5gB5vD3n4NCVCt7mrJFkk6hf
 /LAbOSJ30xdD+nliS+dxj7o2+nwquB7+IhJBddOi9JamZP4/qMM5w9A
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fec2a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=neprlRFrkYi1VxbfstQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXxWEeD7HvFyKw
 vszEguGiJRN07x/flpvxCAv0K8fNMPSf5PnQ8fRA53iqihcez/KPDP/K01hsAQSFtQ9aWQl9YWC
 NrM4eLOvQ/yC+14yv1vztDgJS8T94AM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX0QkHVrUaYzz8
 ypAIAekfz1cvZUBkAOuW7xFETJEPxvB3vIA4rd5aoVLZW3lGioUYU+dM+DoNLA5zJmm1KSn7Bui
 P807zZe6Wnqp44eyLb9jWtr3P9O58ZUsDMPAOpgIZCVt0eBhvPCYwUdCdClAIQlKDyCRgWBN8sz
 64WhL8HnJ1t37vlr5utaNWu+lea0V4kiy4hm2Vt/rpdjpzGx7NAv+uOAHDH8gLAKwu7LxDTkWiU
 xQyVaiklycbj73KrTZfiVlOZSo/QWDGMzG2Kri3N2JCcrtP7XpPO2ppG1kMScywvYV+vfF2plrz
 JFVqm693DzZR9Cc0nLn8gZI5ZRJj5kuWeW+3+xMgC4Eyx4wpwtCxUQmgxT5wiYU+l4VCjcuEHE4
 Pf80z7fgKoim5pGMkuboCN0muOptmKqbcpOJclAs4qMPkc4M46h7HzVCYK1Roh1R1kzBGyKenzd
 yGTTWauE5knU1N21+mQ==
X-Proofpoint-ORIG-GUID: tfzrB0wFs2XDt3mCabb_SHdnrlGv5PhA
X-Proofpoint-GUID: tfzrB0wFs2XDt3mCabb_SHdnrlGv5PhA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

The PCIe QMP PHYs require a stable reference voltage provided by REFGEN,
which in turn requires two separate LDOs to operate. Without these
supplies, the PCIe PHY cannot work properly.

Add vdda-refgen0p9-supply and vdda-refgen1p2-supply properties. Mark them
as required for the Glymur PCIe QMP PHYs for now, even though it breaks
ABI; other platforms having the same requirement can be added later.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 .../bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml         | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
index c0a3e1f160ad..f827abaf22ef 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
@@ -104,6 +104,10 @@ properties:
 
   vdda-qref-supply: true
 
+  vdda-refgen0p9-supply: true
+
+  vdda-refgen1p2-supply: true
+
   qcom,4ln-config-sel:
     description: PCIe 4-lane configuration
     $ref: /schemas/types.yaml#/definitions/phandle-array
@@ -280,6 +284,18 @@ allOf:
         "#clock-cells":
           const: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,glymur-qmp-gen4x2-pcie-phy
+              - qcom,glymur-qmp-gen5x4-pcie-phy
+    then:
+      required:
+        - vdda-refgen0p9-supply
+        - vdda-refgen1p2-supply
+
 examples:
   - |
     #include <dt-bindings/clock/qcom,gcc-sc8280xp.h>

-- 
2.34.1

