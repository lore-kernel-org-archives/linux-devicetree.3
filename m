Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361217;
	b=RcqkdHrXwYnTEhtl7DC2fQUt3JFgFloarS43xdr5I3uFCRPqPRGvrn0CG/L+0w1sH3hm
	 l489lNC2raAp2WE+fG6B/PK+8kHD0Ax8nNtBWH5aQCNWwtcsLP6jpUWn+pnn4yEERToVq
	 AvLZ6EPjEFjTiNV9Ta5ZGGO4Ebn98kWy+Vd2FbxYzWdd4/2YVFT96AP43N5yYEetNT6kh
	 HmuekBmPYAO/BYsjUBJAhTsYD2nLpI29rL52diG5jHePf/hBGxfFKiLaIyyoWVs8DVy3w
	 JVeybMZ/JwraPkMzBHJ3+xLV+uQfmZxhJ369yliTpv/GiGa5sJBflGIBv8ttVOtmbBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n5N5A3wkWnja8McAMMfIUmaTQ173NB6z6sNaaBEqHsE=;
	b=3/zCPKa7q+JaVkLjbenhufV25UeNvaVA3XmXmZ/W4ktWJwWI17sfvgQjrpLfWbExbX0j
	 t5MsJu4l54gl8u8RtcNpfDGa5ve5Zigvz1Ahx98MWBqmixSmBtoYi/7m/4FXuG8TWNAsn
	 SXRLW933IcNI/M+8dEyeKmtOxAmVnpjVWdtQ1mv1PD9In9i2kApzRvapqb2t22MUgWBjv
	 dXDu918SZO8R76NTytHyy4BuiViu2B8fW+X0LyOmZdD3ckPRdXK97tAfQQIKb+oPdVT80
	 U0zXo74YIv7l89kpFUL/EZIHVzxf9pUXgDxpDB4KQQUJF5Eo0sgT1CKEeu47CHBTmmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhkwepUE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvg04KWj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DE0606A320
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03DE0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhkwepUE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvg04KWj
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR802je1817945
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:46:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n5N5A3wkWnja8McAMMfIUmaTQ173NB6z6sNaaBEqHsE=; b=LhkwepUEujhT567B
	iOoomzT6QwS+/Sx89H7ON0yhg8IHi51bqGl2j6P/46gIn0BFNU9gs5N47NdqAk62
	M1HD2TsfnQJ06aZf/ssKHmghJD74BsA2O6MyKT1UFhTlGwzG1oFALOYVxU6CMyKv
	E9cKHr9hN4ZNxX9nOQUoDyR8mkaAnKq/UNj4rGdqyJpBausFtWHCgfnVfZ9XEHY6
	tg0/cZ6rkGATIzAehm7sRNCYT7ftNs22+PF2nl+RAICSyTp++i+RB71qFeqIN5o1
	pH1vyQsO5G7i0s7HlLNc9YxHjr+yCUm9CK9AqoNExompqzKudSfVwMhVjKYQ5CxR
	UYqTiw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp2dnt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:46:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953fd87160fso850243785a.3
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 00:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361215; x=1798966015; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n5N5A3wkWnja8McAMMfIUmaTQ173NB6z6sNaaBEqHsE=;
        b=gvg04KWjV7paFMOjwGTghS2SVicWlgGyovUBnFLJljnfV0GfSxw32v9PXPX8A0PDyW
         H+qQGMWGCjV0zBubjgMoj1iVXEQDUHZARS/y2rNwYXnKKt9PdMEICzs9+3G8TDutx6rO
         /mmqhJ4Epgfm4YrDH4HG47llIHzae6WLYXu0yvmRk7YTmDF40+kMvWiw7lxibcE+vfZR
         BCoJbPgbDFpIhgZi+Vycizq7jCbo6RfEPqHthxQI6LoreCp7kqhNCOTOZ6cgZD9/rgJ1
         c9qMn6MByWvFHjaymqRo+9jY2J+nqfwTF0igisNGZuXS1QJpY4FI8LI6VloTzcMIagIu
         0t1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361215; x=1798966015;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n5N5A3wkWnja8McAMMfIUmaTQ173NB6z6sNaaBEqHsE=;
        b=q5v2OGAhwtry9+LNR3rlL1joVxHneBxfx+UzA/oh70ZdSZPhgITYC2yx0FCKEJeLQl
         mEdUz6Kw47iNh3e+qwSxRvQCuAlMxi1A6zxBh4a4aklrbq7uvhitj5fkIwhqgjGF/wvG
         AeSWKdQgPMwm557RDZDzw07M7c2qahUFJrbiIAV6QYxeRUGLTTZiYXds20E2iLRwfRz9
         w5y+F6MQ5mH4MlCpEwA5Nt4sAAg0vidQtfiybNJA0y7UT1sY3YStGPkT4/lf1gKQ9KHk
         IvaIPKrCfKhsFsWrJaQpa9a8b+MLLfVPIMUlmOpOO6MXX0YDM9gCtoiChWmh7cxvoXtm
         Oh0g==
X-Forwarded-Encrypted: i=1; AL+hErH3yOytN537hIyG2oJyWrWX6hxnBLBmOVqNdxYMZllnIvVw14RzInvoLeGlYR3xRkKc98XzuMPAs3RW@vger.kernel.org
X-Gm-Message-State: AB4q+uGcUGEr/mgdkTZJbvuRKpujHOd+A3P4SenVf000fZ4khJWPg42X
	AK+df+ncFJSrWm4Jm74eQfqiJxQoqk1Y/JYjmv2r6E4nlEUR+iPJtFn6Kqn/B5B9vFjfVK5NuRT
	AUKIHh3ibNZPqlPBuy7H+msvovNjwnqOGrJ+CDNAuwnxrlgBfQJcgex3chQFtJfdx
X-Gm-Gg: AZFdTZeVgC7vLuRMurQbcj+tcDrxHV3U5wyjKK5qIijvOMTuWIa+dacXjmkFagI8A5O
	4YFGv+SieFejdwXk/lYCF52Gruypz99hin3fVb1UrstZAjrYHnMypv6fmlqX8svVb9TLO0Mb/g/
	VgeATGoQBrBYu/G5jeatCwouqSV1pmg+KakR6BY0ZcAT1zkjnrWG0QGhXtA6DkRPnIE/aTydEry
	C71Io+uUF09MfwG6k0upGrxX5P8fRCrlY3TL7Cu1SyXyEEGPz4P9SYMI7OPuxF0eGxJrHfxeKlE
	zScbYBbCZspSWkg1FvJGRciPa1Lf4CezBDFjomVtgQlJuSB2i1xP/U540oH4HhHlzD1DtHjAHlP
	xdKtfREqwPupajscPU48UR7u0fmFTYwmlOoObEV73xP+Vq2Y51P/BEsFY+pTeC2rWHeOnldwH6g
	5qnx49GNHCMcIEUcm8A/PICqio8kuSj5f+fcMTCxmzUf8SmNQ2a80JsiV6dtLkSfL7Z6qCPpLG
X-Received: by 2002:a05:620a:17a0:b0:953:9794:2968 with SMTP id af79cd13be357-9562c0f88e5mr3184623385a.46.1798361215209;
        Sun, 27 Dec 2026 00:46:55 -0800 (PST)
X-Received: by 2002:a05:620a:17a0:b0:953:9794:2968 with SMTP id af79cd13be357-9562c0f88e5mr3184620285a.46.1798361214647;
        Sun, 27 Dec 2026 00:46:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:46:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:32 +0200
Subject: [PATCH 2/5] dt-bindings: remoteproc: qcom,adsp: Describe the
 SDM845 SLPI IMU clock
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
Message-Id: <20261227-sdm845-imu-clk-v1-2-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sYaIdoLxg7onhm0EhegrUpcYr8owc9/fVPeZWm/VgWM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBsnU1Smwc2bkrysVF8K7cTCCFNdRSt6ov7P
 hbOt+Yw6lCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQbAAKCRCLPIo+Aiko
 1WJlB/9bDdwU9lNcx+JzZiw50sL75m6UEEJHYU4EA+kX3Sb0TPRR8kBk9UvvqqO6O7yE+ABTNR1
 6Cplq8Q11NSNJL15bMVrJOJ8khchuvWu3DPI3iB4ZKvZQCgFqntljaKn3rjgkASPCMzXOZTbSWu
 PD1+UG12bL+BalQDeK008v+SxWWBac8uE7PW4SYPaZVuABowtOt9H6q9hJdoFJb3FLU9Gi2PvbR
 kyfyw+NqFtZzH8XlHFPAe3QFrlLD5QD9FMZ/YpMh18LWyupwNEycdQ8XNmCz5nKRaML0OXuZKLd
 4FzdOUbFyzTEhXjW/bbN+h33uuoxXvs8atLcc90sVTqigA5H
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: yCIJu9NMac35Hr0pNro-4LuC0DnjrcQ6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfXzzOJOjCU6a/l
 rpiS9MctGPmuiNqcVme8iEtnc5DR7/Pb4TNHeSJ0wkEzdf8wPJLCzxCZWHxzgf2MOl9VDlgX4jv
 v0iItBIVb9RimEg+EFWuZq7KqXnqVk5oZIF2qeaanjHm4/eEjnmN8buNo1fq7u96B28C1jz5rJk
 f7zlHiHaE65UNZMVhI9d8n+DgZPFS7hdEXwpBajJ218GWMFtSw9btq3Bkug/gHrHMmelSeILeDG
 aOSkPcSnj0Bsvt9ECHayEQLEyCSH3EdkaTeeBjvFWehJCH5hch5sWDzEFriwbWsh0G2PuStKURs
 VcHbIQZ9oF8j++cU6hV8q63h513BCo2sGEEBY3niqLx08oLLILYPZDbaPV31rz29oHwuB3+avYk
 j/NdUQPhJX9DqOtpe4Foaohs5pZm9omuUPtdvKdmQSj21gcH43RG/XRZOgsM6KnMaJql8SjnGEt
 E+hDIwfcIeYMgX9UQNQ==
X-Proofpoint-GUID: yCIJu9NMac35Hr0pNro-4LuC0DnjrcQ6
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b30d07f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=tgZ1VJ_3aWoJtRNpfxIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX00lcFulRUgwV
 4YwUyKdZExhzEpdYtZtG4Me8WWvlqJtGIlvzsxtY6iTwfTBD8ibbJCONtDd+M5IymE961h2Nqzj
 SGHIhUoUtvq0yAPiDcD2nQWUrXEVGsg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

The SLPI firmware on SDM845 drives the IMU attached to the sensor
island and always programs it to run from its external CLKIN pin. The
clock for that pin has to come from the application processor: the
firmware cannot enable any GCC general purpose clock itself.

Allow an imu subnode under qcom,sdm845-slpi-pas, describing the clock
fed to the IMU while the SLPI runs and the pin states used to route it
out of the SoC.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
index 6cac1f77993b..9efd8f80a02e 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
@@ -82,6 +82,31 @@ properties:
     maxItems: 1
     description: The names of the state bits used for SMP2P output
 
+  imu:
+    type: object
+    description:
+      Inertial measurement unit attached to the sensor low power island and
+      controlled by its firmware. Describes the board resources the IMU
+      needs which the SLPI firmware cannot provide by itself.
+
+    properties:
+      clocks:
+        items:
+          - description: IMU external clock input (CLKIN)
+
+      pinctrl-0: true
+      pinctrl-1: true
+
+      pinctrl-names:
+        items:
+          - const: default
+          - const: sleep
+
+    required:
+      - clocks
+
+    additionalProperties: false
+
 required:
   - compatible
   - memory-region
@@ -161,6 +186,7 @@ allOf:
     else:
       properties:
         cx-supply: false
+        imu: false
 
   - if:
       properties:

-- 
2.47.3

