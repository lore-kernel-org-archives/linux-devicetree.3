Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116703;
	b=pCzA46qg/GG/40ffdJNDblkK1IWVR54daQLLkMXuo3rlRcFLtp7fbNs/WXpt+ezGweBz
	 uABHzzzNFlB3mQ9Af9IO7x+xUwcUPokTy1bA9vvfPSEgkW76Z8cCSZO/9G1IW2G45kcP0
	 Od7CY8DNX1Z/vKnP5e/jiupSu5UE7ap2TO8mwhNiFJpgam1yRafr+hQixS8se7VAdhhFb
	 YHUUJ/8rAUr6GfvAc8d+LS0L6A+akj7lzscxl6CPikNb4PKFbEyocJx0WDZpnX12dJf14
	 30B68qQyt6qFO88e2ef1TzwpqNlEn6gx4Yz6h55a9QL4+oAuTwm37RQcABmlvY4lX+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vvs5ARioV1PkTy6O2yJfqj8uloW7COq3devt+e43r3E=;
	b=Z8fyzE/Af50KWma6bptJVd6YQqshdeo5rbjZN909VWnEd8Ty4Cp3op+E+GVpLsyLWAuN
	 8obv7LG8LfhVlJJMmSjkHsEBpmsSRBz5mcN6gBx3hF6jot1YiAS3sqqHXjn/ogmeQQQV+
	 eeByO5ZtpmIsfTTpefWDJO+OQhoGO+mGmtYAMrouWpIJfrkUL2dVsl9Cte0IlaeCOVm5X
	 +DgDwlJGwv0bAillqz7b7BpgeTSibgQylsh0S7GFNImRcv2W6MfKjf5xxkluiirSH2rhA
	 ENrwiHWFzW0Cp3MI0yJDJ+4QTn682dErEjQD9bMwhwo4h3RRUP5rhq6HczgUX7QONTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IjyXsn0G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J74oisj1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10486606A6A9
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10486606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IjyXsn0G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J74oisj1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B188vib2580330
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 09:18:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Vvs5ARioV1P
	kTy6O2yJfqj8uloW7COq3devt+e43r3E=; b=IjyXsn0GE6hQOhXBuaolf/25NdN
	gvLJXaTn2tb/z66cgRFNjPZWawdupb9zF4m/7BGCgx74fm9CaFpSiTK7LEp2MbLP
	8IoaPZGtsr7DVjx6v85tFC3n+ZBcLK7iP+ldlImpz9grKMlrU1mM8AZCQGAL9PKe
	xBLYdYqdwlLXZ5Eb5djns3eiMLfQdswyYzu3gvwcnmS/vOGmb1AhAiy4Xy5FFIg+
	Jz+2RUbJQ/GVxgLy4KD44CuoKhLIjTPwLoAUbx3DlDqpiob6HMNPzMnQPapmo9n/
	w2K3RGF6xr+XW9Q4+hwKNzPp9MAH8m31kZnLydCp5p6UzD0kKO3RzfaFSzg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3knb7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:18:22 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so7669612b3a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116700; x=1796721500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vvs5ARioV1PkTy6O2yJfqj8uloW7COq3devt+e43r3E=;
        b=J74oisj1+dTZM+TZdSnioxRDaIEsUEPCYA3gTmY8t5MlQV0ZjdVGIivsYtAssGIPCH
         r4bFRq8nfBVqlpVllTWY/EAnQArff0Je6lCk4QxmtFgb3KgJi4lPIa7th1SM8I3WBlR+
         CXN9d4MQk1kMsoNLOeBtO4XU9Q7Y75l2kX2Bi9sYzU6nZL16gpEDqH+UzNEXliPSwRKz
         g7VJdr8e+ilVlizLZXCPUs+urUhp4b89Ogq0KrXFNRsjvo/MUiTnqh3uSflzd+ukwV4d
         u9b+FUZsbaj2bbkx8TSutjbLLwn0yiuUtu1FTqhiHr/UB86OPQ3JCdSo80HfZdV3gbVw
         vVsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116700; x=1796721500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vvs5ARioV1PkTy6O2yJfqj8uloW7COq3devt+e43r3E=;
        b=k0GOGix2jqvC2BZ0j0bC9MTefVRZgWIe1fwsJolLbJaUOxGQtG5OED9G6STtnJfo89
         JUH/GmAUx33JK3oGiulDeUsTb3a2dFury90jOrV8ARF1QBQOz+OfifppRbq12OHmiHhV
         cyLj+f25MvzFU5wdi2cb5ggLYfkzdq7YRLJ5DhrODO2n8v/FefZklUV+F552s7fT9pr3
         sxQJofZgGxsNPblIqj0VuObbY1Pe4TQ/MYupgG6WMpEd1BwC3fV7AttRI5u4R2RAFF/9
         xfoLKeYF7JHIWMcPDowEvFf7Qxg52089a2McgCaDTuDGcHbttDmJnRbRIRjlxBHSiC9V
         c4Hg==
X-Forwarded-Encrypted: i=1; AL+hErFCVoOkOm/d+tdhsyvEn0vN7lcp8/tmRb49X3zovyrdCA1FJHyZRhnxReBrcnzZjKd35X+jiRL7Zc8B@vger.kernel.org
X-Gm-Message-State: APuU4Z9zLoT03jlZm23LDET9xwDdm7ZyUOI/xXLbE4zx+yrRLOcJUdtk
	EECBwHQDWydPQ7fUk54GFrvLarage8bx+l23ezoJHFZVdH7wevZ5V4pJ70SUz8I68OTgJ2rfdBN
	dQBBul3xTI3rZG+mbIYHzucj+phS9WuS7a9bFmXSOpfcOyfbIC1TX3qVPn+iLrZ0R
X-Gm-Gg: AZFdTZeQPWhLDkCBY9Ypbjp55XT5B6nvri/tbAe63WNycwv2z/Gwh+4SaOtVEpcB13U
	aDli38PspdgmKr0s/YEB4VBfil13UjtQHPvnXEbhUO8ucVxY5HQJ5sqZ4xdeWJw9u8hvoGKTfch
	8salQughI9tMTIlwOsOmU6phsHa9Sc4AFsoVKtszHMZqLYVruxz5otjAmy/W70YEYSCjbTEZzap
	6NHK2hfBD+uovDWLx63qPRzfRHvF+QWIiP0rBlOGR0MukTK072uyv4VasQ80Zpx24rL7kVA9ED5
	mMJKW65mM9cpNLDnq6h8cA3NJkp59hPJvcLFfzfWK9Ru7kxQ6Ao5pYqGbjpxqaYW3oYkPRY+DNP
	zTle16N5h9IKCpJLHFdW4wVPkhZyrDeyCtNdWcM8L+nSOQo1IeVp7ZwqpTr/Z2rwcOr8mJoh69j
	mqn6aoCgdcXE6P6+beHSXC2Wx16G9TGmVl
X-Received: by 2002:a05:6a00:2d8e:b0:869:9298:ba59 with SMTP id d2e1a72fcca58-8c876741225mr38738256b3a.0.1796116700530;
        Tue, 01 Dec 2026 01:18:20 -0800 (PST)
X-Received: by 2002:a05:6a00:2d8e:b0:869:9298:ba59 with SMTP id d2e1a72fcca58-8c876741225mr38738230b3a.0.1796116700090;
        Tue, 01 Dec 2026 01:18:20 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm19583190b3a.17.2026.12.01.01.18.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:18:19 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC 3/3] arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc
Date: Tue,  1 Dec 2026 17:17:27 +0800
Message-ID: <20261201091727.415871-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: gslVwzH__nfyaVNYo5IvnFRPVPrPWld2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX/VmTcBoQ0Twm
 AEl6wkS2mXR99rCqB+EOdqQZY3s+po/si2IvYFr2N0MfQqelsijUoyyoqSb0QNiSw9f6FLCjxem
 Tsa7HvMbx8KC1dnOKKatcfITsYN3G5YK7mYmyfxfKBX18zW1xLALJNBrHBSiBEILN1HwIhHodsw
 35BoPCg+4wajNwDPndEPEEV7cSC244qNg30LQikstZ8c4sWr1kON1pjd/eLI9k/UykRiwfVv7lj
 Oix251pPN1HHT4BTQAXbCUXkNO/POZ56JCfgSy56/8KeRIptpSS5IffAg1esuaM8RbDjuBo5GIz
 vu3W0uOoOJ/1GK8htztR/QkrxtTWqXD8x6cHDSA5DQhTWrJ8gMnNIplLo0PuqxfjIRXYEWVqou0
 sXHwSrgLUaXZwIZakKX654yAO/1hRq4wau8K+1Zl1T0V826g54Mes/M0VIyfUyY2mpSeUOcxy0J
 pm7+66nZxKTXPoMgFnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX3/aAF/OZ1w8w
 zohsNvNlmXCU46ap0hT5y077RWS94AwOPDArsPK0dzLA6c1W+Qtb6IRHlAgBRUHjmGddV1uV9b3
 tX4Ai0hbrpDNGSBtD638KgefvenYLr8=
X-Proofpoint-GUID: gslVwzH__nfyaVNYo5IvnFRPVPrPWld2
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e90de cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=eVStAJjhTAOgR7liDhwA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

Enable ADSP1 and ADSP2 remoteproc on the Nord Ride Embedded board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index 3f764069bf1b..96f87fb57956 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -553,6 +553,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

