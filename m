Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730447;
	b=jW0dd/IJX3EfbGS+GMXh2mp0sfDy6ejodK5vXURFDB768W1BlPqyqAzCnKlyWlBc7jdA
	 YJezgK1agw2gmNCVaQB50DrhzKm/b7xUsjVG96HHh91RIsNW2oujR+33t4elLNX5HXWfG
	 8RD1+Bnuyy88Tb28uA5qbDUCA8WTGsHMreRbYSfa8WkzB8kIpwLogZW3JVZhjwBkgaIRL
	 //0HKpu4qzR+RhIUkoTAhyftq3EHhbrZF6QgfsshbD2StBxVWg7udzbUfz8nBLbsd5gkS
	 HXBGy16+Pe31shdDZWkn3tp7hs5RSoUi7sdr24gus+v5t5X4yi4ZgVfUX4zwsjrvaAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730447;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
	b=rWEgOcmhp2bVJgGjlfyyECzYzUE49cvopnkdmuAZePIpVj5+6AQ+t9BaSeUGBTbxIJdZ
	 EgmsqbtPqp2A0NgULD+ZIqWWFJrtLydVLoA/qsEQY/G2bRSSOe8vZdgeSHtE55Rz/7AzH
	 mGIgtm4oUAmYV5WlvrCiUVfqqGQOnIkt/512lbgnlFZHHhTBqkeczrNJ+nMfSZEr7f2JB
	 YYokuyH33TbYpfFQ2cZBUy38+0ruEL5UA6s/QhUZdwcTEJ2xa5J9g+DszIPL2JbPDPRW2
	 BEUroRIYTP/FrgzAWfEQAAOkkGBHI4KKg76xVHTNbbAb9iPftHlNHuPy9D/73E5rVtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZhGweNi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QD094gnt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9255606A68E
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 15:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9255606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZhGweNi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QD094gnt
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCflUd907637
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 15:20:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=; b=hZhGweNidg1LOBCH
	MvsP9BHI56wJG9pW6ZOfE3XE6zUpFrA2/8/6egvO7rP1YkPG/nSjKpCiuoaBGw20
	WRxPJa0Zjieg2rJ/WhmKaDsdf6SvV1mj5CBWH0JJ+K5JaOcf5vhuix+oBkV4CGhq
	phtPx/5TWbxhjjmDP0cEt68KCTgTx/i+GDSWSiIEtr+VMMfx9bYVmYrQjW/4ny4x
	SNVT9yzYqW0+x4XM7GJHs8v6zWE+hluU02jZDmMMeqQkbQuPPOenDiN/v9dv2++h
	0jZHAdQ7/iC0XykydlNamc4P9Brezzf9hjebXfkdlmZBVM3XSB3Ne7c6aghACo8s
	3kazbw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7gsn3b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 15:20:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9538d0fc59aso1604670185a.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 07:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730445; x=1799335245; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
        b=QD094gntMIg99lzqCzVSEq/zjAdWmvRiOmiDI4GsCHaT6EYN2SQb9qVQWYj2OmEIdY
         tLI+YSrvBDd/Z045tjuDShjPg+lCBt3ROIYeb4/51Nes3UCqECall45yECO43yIdh2vH
         hmkzrsho1NhFxF3TSBITFXt/Sn7b87KiJpklNWRv3qMI8AJTFcYQXTqiBFxx6Z5cuWD0
         dyXwKPbbKOYWg7WNixcDkUP6XPbEdXGSphI981Wll1IMMZav3rdXRs/Y1rC0J6JmF4TU
         L9tyZ+JLcOSICTGDQr9fvtJFF+Q7dYtiRB5twiCN+NG+078JPg/5wK+X1b8CT8u2Cftu
         40JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730445; x=1799335245;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
        b=R2Nqf48Ha3HxVKgu4BTnCFfeAFL4g8724p6x88AALDtS8veJNzGmq3xlhY1jRxXzmF
         0ncrGo+kJtxAUJhTEUpcbMDGEaeW9sgBWzFB5IU51a4NmIez7ZBrdIUeAnmn6FCWGTT0
         pov/X3E1UQVDx3zYSLHbQy7yNejM/UsjhJBMl4z4xKiBQB8rQs7lMxudEahqnUzf4gDx
         oey+zuBMT9+UnaQo7H5u63giW4QD7JsNCP/dT2KfRm7SnDbkCiLuQDgYPzm2zk8a/5V+
         aqJTtuBZCC+Ef43HtxUbpPhUjrIjEGXv11lDLbrKS9+YXPRlmKnQfZT7hbEV0wTaF+Z3
         CERQ==
X-Forwarded-Encrypted: i=1; AL+hErFtx8EmBj8E4p7LJM0GcZJlzc1B1+SWNtAvLvQr6NpCnec3Afeh7AKO7nufwagrikl5G5hUFhzl6pFR@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ0WeqKTZymRI7f+Ic7MouWZs0nA6UXwHyIR9Qytz5DqwX2kua
	I31JysL15SCFNrF/WjNEFeT4oEaLotWHGTWUyqrmx424FFNWnD4paGr1aNuO4Q78zSebhPTKm7j
	keagWdFIDdDEAasM5vQ16RkkCzrXiWuDIIVTMwQBq+SaCOYgzI2DOvaM8AfJ6eEs4qFR768Xi16
	g=
X-Gm-Gg: AZFdTZci8NWkQoO3/9imOZ7RQgT4H+b6+hItmpykZ5Kpcp+s4ba7kLW6u2nASGLEEuh
	rcEuVFZT97axLJSsO7GPeQ0Hd5Aw3rHjSAkudGiu4G5TIWFc8XQXpK/zlrBhgkG4lp8n+oslmUv
	8FMjGWfg85FCvOxdChA6R+An14cX5IR0p0MFbaunww3GkzQfFrYTHNzkoPd1mwzD3gYsfzNiF/A
	ji6eHo1pzbRgbXIV3oOaHTvREK5J/rK+UNlL2re4GaP8GWVFEQzstsP5BoWe4BPDpFfQEcg7WnK
	zU5dkv369u4+oGTDnnnwnSJfOKTg/7NwgK/kOYX9a3/4d4CzG508amlBLI+gHg0N3gV2ScJzWnN
	JDRuVoWCofiXe+Q17DrNvburdlG+dnBD+RxIl1LAJ2m5jnwIyWfNlSkJ0o4CruGWpNTEZuFEFbu
	qWA8F+1J3M8wmtHZrVyc+/HYSsteMT9VD30YP/S+bbpafTrWVGlLDAMCuebZ3L3Cb/kA2HMQu+
X-Received: by 2002:a05:620a:170d:b0:94b:3ed7:2002 with SMTP id af79cd13be357-9562bd1d758mr5664406285a.59.1798730444201;
        Thu, 31 Dec 2026 07:20:44 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94b:3ed7:2002 with SMTP id af79cd13be357-9562bd1d758mr5664400485a.59.1798730443570;
        Thu, 31 Dec 2026 07:20:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:18 +0200
Subject: [PATCH v3 5/7] ARM: dts: qcom: msm8974: attach the CX power domain
 to the GCC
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
Message-Id: <20261231-msm8974-usb-hsic-v3-5-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Gq5qJwIu5LefEpH9l1fcEyGbtG4u4S2ksd9vc+owGTM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK86XbFgDvZEKTYxDKCXeQfWyw/KyKQYNZYU
 ai6IygJYyGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvAAKCRCLPIo+Aiko
 1ac1B/9u0dtFM92p/GxYbuxv5GL9LQwZsc3X82a2GuKOmFReNsIG1YJduFuuk2Ej9Gh9zYNcFl/
 82wqJqkxueHikBGLO9dafkCALaPPjKOuB67iOdQcz+ZUIKnsasPewQmijYIs7HPvX5K0zdljUqb
 s3MRIFHwYpngvNPj7ZWnMSaijeIAwgnJLZWs49al6ibTSR9AclOghkxdT8O6GYUj0fnpFXs1Z8w
 UEMFhq80aus75yiTGfhrd9i4aOHJJvVQPi1uRdC2xIddTDVgbraWgoTbycIsBPG7s8bA3VptDT3
 jnKwvyztuW7utm5kubVos7RAgMknfZcuHYSx2SRQoqJsEUZG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX4QgG6QzNnJ55
 58I04h3tq/pZuEMYChnFVHAOVwewUf+XI3bFjyOShVHXdOq2vrzL9fR5+sMSkSPoHcoK8h60kTs
 JWQ+QdDY5Rhc70FTMXK0eIrThMrC9k8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX1OR9w0ZoTaPt
 xy6vOTUsQxnDkw0maaH1iZR7nz2i2pUeFQOLK0gu3HDrmfJtoFvSXCUVBPh9ZQOkCBt3ZPpH5Ix
 l7Km1I/ddtSWNVLISwoyptTuPGDMZoKDhgGSOwMhSzJb8yP21LHSIkv3y2Sm/WKEbbMKDao0901
 XlE6FV2kkwKRxhUAXa9SnR9m3HVqe4e8d/f5MqU6gqRowa4tUqO65CfgLF8StZnggWshAoZjXMY
 mNjIIGhYdteShztPql+751qYYWNN4rmmHGZWNqqImWMdw50G+WPKi0QOfosRM2f7oYx02N3fg+u
 fAD326vXWTiBilMHhl379vmHyu5SIFlJHF1z5XO9+eCXFLDPVNcl3z26m3XeL7mE1XqZqC1Trv4
 AZ8LutSybcLbSPhnaQJr1YTV7q2+FkUkT6uuKds1eWRUc3WdYuvCu/sn3PkXxR2rH3HMyRECx6P
 jJk6QvNb43BwMaB88zg==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b3672cd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=EszvqpDiBnmCf9ad25UA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: FlEdtdOsgBRsqFPC3s5BrYNJjRlPnQnj
X-Proofpoint-ORIG-GUID: FlEdtdOsgBRsqFPC3s5BrYNJjRlPnQnj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310060

The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
the GCC node carries no power-domain link, so consumer votes on the
GDSCs cannot be translated into VDDCX corner requests towards the RPM.

Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
propagates the required performance state of any GDSC consumer up to
the rail.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index 75ef02f2a675..c7854ae0f2f9 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1201,6 +1201,7 @@ gcc: clock-controller@fc400000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0xfc400000 0x4000>;
+			power-domains = <&rpmpd MSM8974_VDDCX>;
 
 			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>,
 				 <&sleep_clk>;

-- 
2.47.3

