Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653824;
	b=47yYHHOiFwCvJKcZ3QbRZLsewQ9u9W6gkVuBdR+9dCOaNvZ+XL07vdLWtois43adX1rI
	 4EC9e83gZQLHqzy/Bpq6aHJwX8lRUhD4lYcg2m3rd80QEoQMG2dlY+yGeGcwjvGl//EHk
	 Woz0MIWHJWt3KYob3eAK8d9L/7UmuYcPuq9RQ1UIMiQs0Y51kAwES5j38LoPq9c5rCHRT
	 7jPSe+dTtxlOfZhDfRqGu2LcO+ITPRJO9vZ65m0FpUpkiuDN1rOy1ylqokxMUww9xh/ZJ
	 RUqsFConTXoh+TbmXqWuwl0lmfaNHMVQ/fOqCowvolYjNr09QLXI12/CJ5FzifU1MAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
	b=IKrZiUBY+IPYDJnc9HYru4OKbrWp0/3gJIa3VXms0XtSwfJIJJTEa2gF2vmjMhbRI9YF
	 hwhb3xENmqqntHrkL8qoHdT5iZjUV9Vxqz6z+7qU6huTK+Jdo+LQUCttQZoM+IGhGG9cK
	 tKz8LjSUxMD3OcHPuHZO5TqUNwqXdUhxGH0y8sibRWlZStOjyro7jjVTvAw8f7czP4/5I
	 2qJiE1Au30MGeI8LKDI4DtZgsBXs6mnziFtN82pLRwirmAnGMNPoTs2aSX1TdwkqLmd7u
	 rThl4KhICabZFNZplpQ1yTgKT13+iBmMYjfo0hJykR1Sz+Oxo8gDZojfAC5zaojj/0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MaRcdfyy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6AQ9dTi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49DB606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B49DB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MaRcdfyy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6AQ9dTi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2l0jm2496038
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=; b=MaRcdfyyCveqPRpE
	pNiwHkMcP2fNDaQb7F028+e4DSHQZWcxO17g6iZ/R08j7rH4c2IJ/Oi5jJPPXCcj
	TruLqZHF5SCgNVJmX9xGiaw3C5KLYx7HzWAqTvS0afG5yBk2xn9I7WTIqyw7mrfT
	n/HD7mYjaiyQOGMXmCFtrgaoitnq9v7+dMe1iTFj3qx8O/tdcwElkEv4uh8w7Hu2
	prMtsySi6Ho/0BlpxUqEAJjjZdPztz7HFTdN9xlxggbY1ppmRdeACzUi5GhwV26z
	Lrtpg21YW6OgOSp+uz1IYNvoH1sTetKWz3lODXOIRwNvQN2OXiRozQgoXK3AEnFP
	8qjg5w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r1a4d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:17:02 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so4341511eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653822; x=1798258622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
        b=J6AQ9dTi/b4GYFkmeFT7Qhpd/xKkj+6VUhRwwAdnLS5WqXBYLSaNlQI3vqL5IYilBB
         swu1vORJ2sI60KuqPu7dUY+qF71CZC9KqqRsicB6y78Jaczb5ibg879ECjNoG4bJ11Oq
         mupKQWtk9ZZkBdfYohJrcdz2661SVT4VaRabSVVK2qLHlpY71nmIlRzTUFQNMfZHbc6j
         40YpVnMDV9Fr/e6wrbebqR70dFo2P6XYyNpfDNCXTdhOHw4QvRyRv2Ukz2Xi7/8xGx8l
         yHZAfSAXHVBN0J0ipNJdOxvqW7MGOgYKL4Nayu+z2slstXzz244tVAQ1wRDQkD18kSA9
         xoKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653822; x=1798258622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
        b=IMiC4LjFwMAdykC4z7GqMjOfl5f6oLRUs4kzz8ORVRksP8MI8Y2cNSsyOgcxY8OXUH
         MB6iM76hHzBcmJY9IbxNqlvgIBnNtNWMjbS8b5hGECAa2Oz8ftIECIDN8ypmrFcGmlHp
         YRJA4yA9c/qaXV/K474TtRK98s/gC+MCPL95h1fCFo/v0sEAW47pJKlGkreTy7Kw/2Ur
         8TDSjRf8Kh1NVD5tLrCe8oaDzMWQnwxpdah4Cn93cdoNoljtGtJ0z4NfX+8EYWnaDt2V
         VyU41wJrR25zXknYrSS0f+vwdteJps0LwBTOsqcYeVacTTFmA41DwcFvbLLwJfdkeXkb
         yTaw==
X-Forwarded-Encrypted: i=1; AL+hErEFAgXJFpiaTP4m/6wlwyaa/G2qXhFUpB0UXJHXgbf0Uwj9w1WcId2EXbcMsyORAn3vGQyPU1v6k/6m@vger.kernel.org
X-Gm-Message-State: AB4q+uHT4DsuZgZL22gyGHHk/ZEvA/9uRG5KCX42VJcTgMxlUUOhoJJp
	jhLEgLU8qSVknJ+xGyO9YP8H+YeWRXqD9HhKqD2117Xx0zX8XuMjgYih8H4tjn5wvoiKFSDyrVe
	1rncrcBq/bYBo6rnqkW8M2Vp05iQ3frMXCDz/VXNaxde6XTkxvfT0XCOmXOv0rFB8
X-Gm-Gg: AZFdTZdjf3jp/fDvZylpJspxVwr8RJCmTwqgFZ+FG2bIaHyKxo+cXp3VyIdFhgOeel0
	MT9EfxI6WitY8Dj61dJM5aQOfx5YpdBA9GZvusyrI+E1+RBc15swWU7x4N3qmZIcM06O9hAWPWP
	VV1Z75TdQUZgzjRgCBfeEO7gE5as9fQU6UYxRCRkpIrvjmntzq7TbYTk/zUHSwvBrekQZwlmNoH
	f6UO4rX9ioSyuTdFykAX+GpkuWMskVKdFZBzFnfQrlcVW6yRnTMl9dge093FeLIYfT25EvKpSga
	PoYwQIDzW0cZ49+lZk+UdunXOuCSJJRWRJ7HPOz/ECjesZDfvTppvxowZVBIPhx0BUTX1009SM7
	Thmx6RvP62T3FJb121fv4yui5rRGxbROHSsDcHlfcCaJ1ZK3Vrzi14HsLFiO1QCSKeK8EYptIqj
	cC/qcaQfK3Gf5SChtlvpAQhlJQUSTTJVvvQY/3fQQFYIfakITWEcgjOKaDFiDUOCTv9zEOsnoCf
	5KobFm6LauZi01Xug==
X-Received: by 2002:a05:701a:cb86:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c1c1fd9e01mr323646c88.6.1797653822262;
        Fri, 18 Dec 2026 20:17:02 -0800 (PST)
X-Received: by 2002:a05:701a:cb86:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c1c1fd9e01mr323600c88.6.1797653821790;
        Fri, 18 Dec 2026 20:17:01 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:17:01 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:35 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: ipq5210: Enable interconnect
 capability to clock controller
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
Message-Id: <20261219-icc-v3-3-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX54MU2Eq1GYz5
 y64e/9zaW9X7Z1mWrUbvd4Q3YxezEDEffVrC9NUwigpyAhIzkIuNplS1N21/k28b/0q91szCWNp
 1hhRoXq9Ve0dwH2kIywq19PDxy07YdM=
X-Proofpoint-GUID: I0NATdijSqf0RGplxvLr40EwtOPUJZnX
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b26053e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=JR9XVsisKQFD673mhBYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX1jpHRnSSNexX
 f0RI0TuY0+k9H4agv3Z7/uY26t0eUqVK9WEmTVuVbr2lJMw624rIZiEqSrUVqs65IBp0Y967XCn
 9m45OtQ8EvUes/C+I24BXn1WbAbVdc5tI6ugb7Tpmfya0oYRvhp4GcwgPaLvjvUy1aDrDmIA14i
 l7pCed1V5dUZCdHgkOC+T/Jy2URduty6CwWt+CRKJ7aNsQsAobPZN14coa5xMUlqJ7ttMQ7ZIzK
 ZoIIVzV/lAGlb06H3YodFwTOwtErWe5H5QBAZ9QoaMADpcw7iNhlEsdnDuNbywG4o3Rd0r/Z/GG
 QS71s5ynYBO712IoGlNAfYmF5Z/a4d1qcwpA4HFLUJuqSaac3ORzzRPBsO2Ns2sidNoGHyusCz8
 8rdZO/r39rlawjNPdThm1DW9+ZXH/qukVC/4krdbaCrbhu3FxUn9Zb91CjjrILYSHa0ke2LxanG
 PqGupUK8nln/Edr1eVw==
X-Proofpoint-ORIG-GUID: I0NATdijSqf0RGplxvLr40EwtOPUJZnX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Add 'interconnect-cells' to the clock controller node. This will be
used for enabling NOC related clocks using icc-clk framework.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 0bd878629fda..0eb8b9159616 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -177,6 +177,7 @@ gcc: clock-controller@1800000 {
 				 <0>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
+			#interconnect-cells = <1>;
 		};
 
 		tcsr_mutex: hwlock@1905000 {

-- 
2.34.1

