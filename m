Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635191;
	b=fsyN1tnexrKiTxwJnTHduKoMLGj0dKPOV92WHLnrMnjZMcaHttKvOgSW/4teWyBMnkuo
	 p5wJcQcMW5UK2IH+UiJ5Yr44DaLbukwKX8YxSyx74Pr3apT9cTzngIQ0BCAqhgj9HOsCl
	 cuvwNtafr6QXSAMfd7vv5N6lCCSHTcw8Ebtmq3LKpPR80R0MNGeoWBHPzmFPTByP7ZT0o
	 pa0skqbFK3/sttSZUkjqS7x31Ns8Y+NZPFbdSm9d6F3bdv3ITixogwQ/zRg6E9gwK+zwi
	 M1qX40jApeLX5w2onMF556SEM3jRY01L91d1RY6ytpaCOkAF3IlIZKp/MN4hz4Y8S5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635191;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
	b=oV6UWL7+6Ev4WGHoNr57OMilyfnO1frOI5FizHEBZv21OtHSByl0PnzYHeKvtWli3HRe
	 ST0FQwG96c7K6fCXJP+5SkdYdztj0n7Vm74xGmj9ViEWsdDksBrHkXr4gP6qIBWxM8zdG
	 DRxBDB48MMWw0rD/euRWkqHNAqKFepf8CHdUs4oxMWKBRTpKZ40oE+FwROh+O/QYyuifx
	 6R2k0eONaE1rY+2Qh5gG4EdTG1zWkrwNEpNIX2bk4fdLqjOBzAHj6BMgFUCIZtGFNYwVh
	 GgpByrWWk8opHpARbRXwVGZ7bfiJ+wjgcRNXIFZk05LGqxO85bkODs2HeWNkmPM0mXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="N/IiOqvH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1xGwQkg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C53E606A682
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C53E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N/IiOqvH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1xGwQkg
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXOZ331598
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=; b=N/IiOqvHfDvD/NUx
	U6A2X7C0bLY0Pj+Xr/VhdlDdzFG/FRbvubHj1/a/ksaGO+QvyAHBP1kYx1zXCC5C
	/v1E1a82kU9GMMMEenXTf7OZ7pZsvmwl00fgJujC2fKO+KZyX6x4wCVyal0hLwys
	3xCfx2886r+gL/WdXZqQqC6kybNCWeL0vxkTLDNY7AvlO7XoPPFqHs8UbdLkCrp/
	FCuLmtll88ei0zPuGsFv958IJaLfoIlIxOaPwzepN25pcHZ9xUvJKvS5UcyS+K04
	V1jsnGc+W56KNyGDBZBnEEiQ68CBYCb60SIclCDLwR7P06Gl3ALJAVwrIjnnPF6C
	sKlYTQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrk7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:27 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a18d4e2c18so394940241.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635187; x=1798239987; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
        b=B1xGwQkg24KIRwFVJIH3DXBHgbLOpMzhQBlGSkS3Pi97y5+1BQWgDPRmtwN33526NL
         JmqBQAUyq0VqtRVPf3ayMxHX+XC90LmF9O51ssue40Yz3GE02HMKVcThXyxn9Mjzhuvx
         nF0iPfvY6UJIGoLO7Sk0SH6YiHym62CHTI4DzfHl5bUZyj+nDbfr4ZouAFshETf8C7uB
         rRCpeSs0h9uVSfLkT1CvkN6XljkoksOT7uwluRCdSAtA5Evb45/UiPQJXq5q0n5ffUEf
         mkJBGDoviagzblIYqBEbJ87PM6snBwMQJjoRAjbwo+KOgupvSzxsXubT+YtwtLdiTIe8
         +fnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635187; x=1798239987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
        b=JogcmYnWbcpzyEkxt2TLL9rk7yA+iKeT2nEC54CyYEkK9EZntNi69DA0uFIrfwkQIf
         N1MS07Q4J+9aztwzLAW32BGYhCz0L+JC+iZsOSSfpKXpc0/D4XGHiQL4qKNcMM3M7tPl
         43Qjv/WpUJVPrhWi6C5NZVFJplstgmrmNDs4yR9zsL/G2roorzyPV/JOP98H7Z7N3+32
         LBYuF5Zd+BTBmPd9Dc1NStdttcMNR23QlQkv0AyB4MfeccMBIE5J2VSV/7VaKHdqMuga
         RX74czssnB79qq2RUPVMwDIqJQH21X9cUcXNP+N3HNQs5YkoPo83jjWoYgveZ0LL9Ouy
         8f2g==
X-Forwarded-Encrypted: i=1; AL+hErFtP8fZqD0uZncF6/lLZAajDyPAIl1y6VxxdZKO+8JtV6bliyiDDu1dyMhH1VPNkzKlJKS7w+MFp4YG@vger.kernel.org
X-Gm-Message-State: AB4q+uFVEErnUy9K5jXtRu9FDsUOWB9VY58N1wqjpJaqPwH7E2hq6Qs9
	hYPpNp97NU92ED1J/DOYBRZXdFBAlzaqRk1ivOwXpWu/s2HO2c7s+XLgVRm5EXYFc1zQEFtqTgc
	nOGbZyfLqFpqa8TeC8YwSJKgOy3Fc7/LA6BYjylA0Nhch9VKlVQfFBCXILNcH3xL7
X-Gm-Gg: AZFdTZfhOIpufzFIultoAMEmpjV+MtCJFq6ecr3HKQT5OwVmpwV4R1gul5VeTIYTbYn
	tzpAdCEpDFYflu9krrJdXo+G6cVBKgyGS90WJRa2eOjdQ/STZXwQCLmz7lYhUPIEstWqeYGlQtC
	hgoztDtyh2a+embD1oIJ8nyakin9KsJso0qZoDMQGMZtsJQne1ZGDuzH4EdL6t02HrvNWgsiVoE
	nz6oKQV+zuij9csr72vtaVgNFaR0chAY4tV0jGDEare59LcIRVRt0xaepK6OmEoSqSs9zG+cnxN
	6wslLC+GJm1lToy5nPkIEDqkgJEwMejUQjNTFLaE3BlnMAxHpi0ozry0OMKQNGgjADvCl5CreLi
	5Tw0Fajbel2WDpZm0JrG1b1olw9DSmGFcD7etKGlsKStLpyIPQPHhXSYd0keo8UJWxBa42rd215
	Cf+Ni1WUKVTVi8QcV72jJdzkcVttMfzAKXUARO9tPjJIMOBqUWILZKXnmECKv46z9/aOPGHTrY
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd908971a4mr53526137.22.1797635186498;
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd908971a4mr53513137.22.1797635186020;
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:54 +0200
Subject: [PATCH v16 10/70] dt-bindings: mfd: syscon: add the MSM8996 APCC
 global block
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
Message-Id: <20261219-cpr3-gfx-v16-10-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=983;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qLxAPvJ0EpGqyBLpyvRcbXuuq2tiZ6yUV2qnKHUKSEM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwi48lcDkDUh7l3gx/XT2OW4B2MY3usiFidR
 VXSZTWP9UKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IgAKCRCLPIo+Aiko
 1apJCACX93NeZyhSbFMx6K4LWwuE5Np+DGnE+0ECIGSMOidFoApCwVh9byr85YK5VB6Mp4cFdxB
 lExs49fR3b1PK+QfUBJ3MRnKLlBuLch+1/rOh9ia37E6IylEkRKXKAXpVGQfZI7I1k+BpLmnVKq
 q5mvq1dCbAOS5ZMue57GTL9DOEx8yk2SpMJpBDakxx4D1lyQsX8OMoIGfwfsNbLs3bNASZX6dZ+
 KSZKApbxcLhD/sCPMdRkq0AeBUzK+7cSPlcz8JbYmyZ/aELx+U+m3XHfTur5D4DzRYLgEOFidxi
 SPzNkWdGzvraF7ge6AJPMNW6vCqN3PXyycQB7xuQ48pLlatc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Q-7iABz-_8UNHzoa7PdLjkZKvX7NKWU5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxHPUaJYb6KFt
 zCJcfBNUmazMwAvDegFboUBL1IksIQXTaOh3+zcx384bk90h17jvoO+fAaSzs2z59AlPdaGaBt3
 vmdEQcGiNGt3uSokknLK2VaMQhkdGVY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX839URmoMPxRy
 zACmjWVuIR7pp6AWebYjobx0OtfMgt64PaHLZmHwfj1lCgPYpUdyaHardlSw6nlOd2Jtbgst9ZB
 Pt1yauSH5ky9DpVquy1B5gGtYW1K7L7V49Hi3sAT4aO5JPcB8SRMPji8JTt3M7X+qauQ1hEukVD
 cmzr9GvpeJPu3E3UzSMspC9NuA4Nx+O7ReE3iGXIGDeMhNGjNPr5+yD3BMnBdu84BhjlJ/SPUVR
 pJApjqetB27AGEjJhS0Yp4js9j2luTYJMw4J5O885VpfYICdUGqdr9TuBHS43bDwca95g4L8fqx
 VuWn+df9nwAkP/ZyIw9DrhkVzAO6uVnW+aWmwtJENe92Q0RQwJI+d01nSUNHhi9p/W6M8cMgSFe
 ZQfqBhoHB0eg2cmMyFOGSKmFjE+lW7JYYuKenmeFvZH7W8W3hddV3EX/IvAxL64aVWUV7PIjxrh
 syUJb2eUsGCTiQ8XpXA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc73 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=6yU68FyUe7NTxhNvBrQA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: Q-7iABz-_8UNHzoa7PdLjkZKvX7NKWU5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

The APCC global block of MSM8996 holds the array power mux and memory
accelerator selectors of the CPU subsystem, which the CPU CPR switches as
the CPU rail crosses their threshold voltages.

Document its compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..4be7edda3ff6 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -115,6 +115,7 @@ properties:
               - qcom,apq8064-mmss-sfpb
               - qcom,apq8064-sps-sic
               - qcom,msm8960-sps-sic
+              - qcom,msm8996-apcc-glb
               - qcom,msm8996-saw3-cbf
               - rockchip,px30-qos
               - rockchip,rk3036-qos

-- 
2.47.3

