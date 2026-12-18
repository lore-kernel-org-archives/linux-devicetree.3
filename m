Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635212;
	b=sxSIZlPAmMzpmwiJNZMFT844cTgfOk3HljaR4T2zFG5eT+WkH9gJxKdcqDEYOPugStp6
	 8P92Mpo8WEjAgnIK/uhne+WojsHmzsm3DN6YABrgB7SNcH/9JHL69EoEWO9pQY5S3pByN
	 E/ZCnZnkewXZ1lZH6jiC0FrCqFc00g4fMEbzQ/i0cPBU5nKRTxio6akZfQ6M2ZSkwm1sF
	 R0TQRc65x/d1L3U9UtJW/RN/lEPtSriXU27Z+jSxBt5DQZBOeF1rKPNXqZoo4cIC6pEzp
	 iUrV79EsOHeqhWok8f63KE2wb+3FfVVS4zwiSE6ssRUW1r8qJaJilvmMcMbimQehu5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=;
	b=gSfvnxc6QQgE9tNAcdz8/WdBq2mJ8MkTegdzETRpRbVh30Zs3hb0Bc2n3AUAwsYfttRx
	 YJVt+1b3q3Zwj/5IFmehXWsfwRwn4snXOaPHiPENr7jvuQLwk+Oaf8EixjTBytaRK5gRb
	 oDKk6QPHLt+iOQXhKR6R25biyeFm1ZPlY4NJHN1TByDTQSHROTFFAr3xd0uqI/8H9330+
	 SaW4yDLFtUX6wVPo7+Rqd+wBKb6wdHZu9gKmcqI+2GMGz+6pJf8P5Ak9HlCMrRJAehn1Y
	 o9RdYXWeCnYEZR11ZDq6Rx1PTzXZ7RnW9v2AT8Ruplct54kfc8ItSHQkDnru51wMgCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RhWg2NMT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dnhcsMJK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01111606A695
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01111606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RhWg2NMT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dnhcsMJK
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXZY2144160
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=; b=RhWg2NMTLYtBB4RU
	lRgQhvWC66OidDjV0AK7RLB+OHEcucyODVIANWxirBHSoSwxX45eCztmeLnWM91T
	Qx8R5jkP64uvCkkZqzkYa2WC8XND9LJXk7mYKXh4D7U2idkiAKSYP9+z5/MNytYh
	ikDamqYAM5SaCBxttyk6DtMZ5Xh91d+hXkdBp6fwSbZ4dRw1FDhva1Ye6b0Xwkoy
	APHXRlJfSfeuUgy17+zfK1DHbjPiXGYVCDCaGra/qJyHdA+6ypFJJk4+ofS3HkLU
	NQ8w6Lkwt88B5HwCWmvhA5CHP4agV+QH5o7hfqHgH1GH0I1qS00L7dwL3LxttD93
	7/IJCg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1es5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:51 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c92342b0dso350235885a.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635210; x=1798240010; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=;
        b=dnhcsMJKSh4+U3OCVkeBX8vPQn/682DNFRpNStNIbIO5iA7GCz8VekeXSz5tFrgar8
         CEKwwN9OtdDOzAV6Fr2cV5i69REl23mErW5aXqEPd3mxXHEOxE9MqQgMzThfrQmbbOqP
         9YBTbm5B1PXeR6nly7N+kfTnfQEuHqE3Vf/IBnUy+sZPxLJvc7FcYWfnQBz/Eu4NVbYb
         hh1l6rZdeMLRIfMBUEeEhpJOa8hgxmTpjYvPl7IYAfJzk4LPjMRxtJOdInOpkBVn0Jk2
         G6wvto8aSmgomAcP7iQn1MRk48QWOiTovYSGycVBmnG88cbYFXUyxTTzLuHzAWYe/mEy
         pTUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635210; x=1798240010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=;
        b=a03LIi2debGqnqHex4W2zxgLI3QjO6RM9FBHtrvq5f9049vo48ZOl8FQoW8r8vgnlH
         mxepUdPcvoVf24iBzUSGfVbj/fSALSOCzn6QwDfqoRIhcbBAybV/qLnDLNP8PfVNoHQG
         Zde/PzaC/agRkkr1y4onAVAqd1QG9bvggNBih63D5mCs34CsImMs130OQhnon0iO7Wz+
         Wtykwgo2wN8jMcbHcIIvp53A8U+bXv3B3drcIGY2KOhnldH8f0/hfMjV7r/LAmkKz3Mc
         RPi9u4ab8jl1Yfv+sQmo/zgUss2570jFNODf3kWMH/JVRjIF3lSEVDHaVb4158MI+eyB
         2JLQ==
X-Forwarded-Encrypted: i=1; AL+hErFgkGlEkdkZ7PAqqx7irRMPFKiv+qGmEnMQwJ7u+EaovLn+56nBk1juPbXRwMstKO/yl5NeY3+fa3XQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGBvgZFzAM4zDbpHI/5qSmaI6ttSA/fEXctEY3pBBL5VoWQWixm
	bSR08Ti/0ucuVy/yY2M5GdGmrG6i6Qz4ZHBLv57wYOyiOucMmcXM4z1VkrCoDNVT9STK9JJu/p7
	lJ73CfSdMmNku6xTzd1Es1BMK22lUc9bTOYVqRec9sXyUHbBPunEwsq5JGDlCkdBK
X-Gm-Gg: AZFdTZex2GP8Doj3cBEu1JaEzqDGT3hE+MAAqThrcJ2yyKAQnRTXODYLP3sat+gGLK4
	rnXlzSf21X2Q6oGcErpt2k2u6FeMP/UCeYp9nJeKHrh4LFkQeOZUpQNcF8eLU15NI7QEwFcDvzJ
	w10wZrwLKkaoKrrXgoJ7NkZ+Ay6vVetcniiZdA/+zn+sbWOsobAQsYzqq4CQAJ95roRgZloiBAO
	RrckWGUZJxIRBaga3VDe7J+i6k3kNW7NyAluyrlyKbzfoWxcNOZll9cCAbAaQMAdwF54cmzZHgG
	WAM4Ep4Kq7tsieq86NgeUzafzVydTyE/Q6AHjdNuH6QEkpAwB9fbBsFDunqb2ZtBCWaARsLnd0E
	tZYd5rHnT5lEdtc9jlNwPLClfo1lkrdSCKsY6EjicxXWI3/d1Iur+bNgJob2ReWc1anZmykoqka
	zZ7JzErapLrteAdtA3jLjrGluhpUQWbLBq1CiYNeUO7igLE5C7+h4oAZp/fIBUIJwKKHp6XSNl
X-Received: by 2002:a05:620a:1995:b0:94c:96de:9e64 with SMTP id af79cd13be357-951dc634259mr11932685a.22.1797635210269;
        Fri, 18 Dec 2026 15:06:50 -0800 (PST)
X-Received: by 2002:a05:620a:1995:b0:94c:96de:9e64 with SMTP id af79cd13be357-951dc634259mr11927685a.22.1797635209796;
        Fri, 18 Dec 2026 15:06:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:01 +0200
Subject: [PATCH v16 17/70] dt-bindings: soc: qcom: cpr3: add the MSM8996
 CPU CPR3 controller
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
Message-Id: <20261219-cpr3-gfx-v16-17-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8217;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jvZ+yQ4ZAOKRwoi7kztlSzBAK9MMP93IeLrgMc7hiao=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwmK5Q/aHSIVYVMmy8SngkL6MnMEWT1Ycd5j
 BggmILmDQaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JgAKCRCLPIo+Aiko
 1ezTCACNeiwgjdsDsr4AgqFpP5jZRemMOHHKJuEY80HBPMpju8MPKZadL1eFLvdWpQNlXMwr3Ef
 ZaQYUaRvGj8Y1udHf8CJkNNmtAsRreiIIeIVWAHWJ0jPFMaZ5B/evAB4y6uHsN6qzYV79NwId/c
 3KQeHZdevpJmb3BsRh//mn6NPQs56q8KqhIL81BD17ME2QgeZeQSWVDimKf3K5Y76ay3XsZ1oUn
 cwjoXtIx4N842bHazXFzUTUEEYefD1e0xJ0ebN43lq8gFNysWsXnW878W634+nko0OaW1IRAZ78
 BBkUQmfa5hWrfFHbjL7hJaULRab9lRdSCDQ8SxIOmnYTgmDx
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc8b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=nQaLDQB76sZDYK3c7YUA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: nOuIaCucbBCoOOYEayzzcGx8eF61mcem
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX368BkDxmMGuV
 hHY2n4ZuESlU7vb24gukat4EqjOAnmX1d2VRJ8FA84LEHBM0yQ5TkWhUXXYFzTJST54A6MiwfB5
 6XnAcLloN2d2Oxo7d6gtkunpP6Z8xShhYGQTrp4oayZ4gnB+3LmeugfZK6gZi6XObLAm70laTTH
 gyFS3vwVdF0KKF2h43FgHr7YBDR838eFlDDKTSKd/IKd6hO0+livmzwMHKuje13nV355oarxnNg
 idiPKcBPtsr/Olel1OStZus70BlD9ibnOPFbRZhIRqBRq/vkOyZ49A8ZZRyhQVUikA7BlA2eUyU
 0Z67ln0fAtWnYG6NVYnHdZqgrrX67poFMxN873xfYPBPWy/tXBxetrRKYep600ZYSADzxMvgG5r
 0OzuktutRtsVA0OxV//dIe2O/LC3bZGz39LcpwmWJWVUfUtGzin4gB3tH+5mseUk/QDJCdVLDvb
 M6icBqR4qIDfSeGsOAw==
X-Proofpoint-ORIG-GUID: nOuIaCucbBCoOOYEayzzcGx8eF61mcem
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3Itoucl+usB0
 XCIjiRYFjwuFd9cxojM8fItecwx6Z9s7KhSGXBGuqftTLQ00simeNlMno28VYjD6ybAly/dfU02
 Bh1My/6zC+ojJE5DGvbelCHhF34dAFE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

On MSM8996 a two-thread CPR3 controller measures both CPU clusters and
the CPU bus fabric, which share one rail, VDD_APCC, in a software closed
loop. It switches the array power mux and the memory accelerator in the
APCC global block, and each cluster can run from its own LDO instead of
from the rail. Each thread fuses the ring oscillators, initial voltages,
target quotients and quotient offsets of five fuse corners, which some
parts carry at a redundant location, and the initial difference of the
aging sensor is fused too.

MSM8996Pro has the same controller with its own corner tables, and also
fuses voltage offsets for the CPU bus fabric, split over several fuse
rows, so it gets its own compatible and more cells.

Describe both. The LDO supplies are optional, as a cluster can always
stay on the rail.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 166 ++++++++++++++++++++-
 1 file changed, 164 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
index 0c5462898a12..d678c3f6a313 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
@@ -23,6 +23,8 @@ properties:
       - enum:
           - qcom,msm8996-cpr3-gfx
           - qcom,msm8996pro-cpr3-gfx
+          - qcom,msm8996-cpr3-cpu
+          - qcom,msm8996pro-cpr3-cpu
           - qcom,msm8998-cpr4-gfx
           - qcom,sdm630-cpr4-gfx
           - qcom,msm8998-cprh
@@ -59,14 +61,21 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle
     description: phandle to syscon for writing ACC settings
 
+  pwrcl-ldo-supply:
+    description: LDO which can supply the power CPU cluster from the CPU rail
+
+  perfcl-ldo-supply:
+    description:
+      LDO which can supply the performance CPU cluster from the CPU rail
+
   nvmem-cells:
     description: Cells containing the fuse corners and revision data
     minItems: 6
-    maxItems: 40
+    maxItems: 88
 
   nvmem-cell-names:
     minItems: 6
-    maxItems: 40
+    maxItems: 88
 
   operating-points-v2: true
 
@@ -106,6 +115,18 @@ allOf:
       properties:
         '#power-domain-cells':
           const: 1
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,msm8996-cpr3-cpu
+                - qcom,msm8996pro-cpr3-cpu
+    then:
+      properties:
+        pwrcl-ldo-supply: false
+        perfcl-ldo-supply: false
   - if:
       properties:
         compatible:
@@ -113,6 +134,8 @@ allOf:
             enum:
               - qcom,msm8996-cpr3-gfx
               - qcom,msm8996pro-cpr3-gfx
+              - qcom,msm8996-cpr3-cpu
+              - qcom,msm8996pro-cpr3-cpu
               - qcom,msm8998-cpr4-gfx
               - qcom,sdm630-cpr4-gfx
     then:
@@ -161,6 +184,145 @@ allOf:
         - interrupts
         - vdd-supply
         - acc-syscon
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-cpu
+              - qcom,msm8996pro-cpr3-cpu
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+        clock-names:
+          items:
+            - const: core
+        acc-syscon:
+          description:
+            the APCC global block holding the memory accelerator and the
+            array power mux selectors
+        nvmem-cell-names:
+          minItems: 78
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr_limitation
+            - const: cpr_partial_binning
+            - const: cpr_redundant
+            - const: cpr0_quotient1
+            - const: cpr0_quotient2
+            - const: cpr0_quotient3
+            - const: cpr0_quotient4
+            - const: cpr0_quotient5
+            - const: cpr0_quotient_offset3
+            - const: cpr0_quotient_offset4
+            - const: cpr0_quotient_offset5
+            - const: cpr0_init_voltage1
+            - const: cpr0_init_voltage2
+            - const: cpr0_init_voltage3
+            - const: cpr0_init_voltage4
+            - const: cpr0_init_voltage5
+            - const: cpr0_ring_osc1
+            - const: cpr0_ring_osc2
+            - const: cpr0_ring_osc3
+            - const: cpr0_ring_osc4
+            - const: cpr0_ring_osc5
+            - const: cpr1_quotient1
+            - const: cpr1_quotient2
+            - const: cpr1_quotient3
+            - const: cpr1_quotient4
+            - const: cpr1_quotient5
+            - const: cpr1_quotient_offset3
+            - const: cpr1_quotient_offset4
+            - const: cpr1_quotient_offset5
+            - const: cpr1_init_voltage1
+            - const: cpr1_init_voltage2
+            - const: cpr1_init_voltage3
+            - const: cpr1_init_voltage4
+            - const: cpr1_init_voltage5
+            - const: cpr1_ring_osc1
+            - const: cpr1_ring_osc2
+            - const: cpr1_ring_osc3
+            - const: cpr1_ring_osc4
+            - const: cpr1_ring_osc5
+            - const: cpr0_quotient1_redun
+            - const: cpr0_quotient2_redun
+            - const: cpr0_quotient3_redun
+            - const: cpr0_quotient4_redun
+            - const: cpr0_quotient5_redun
+            - const: cpr0_quotient_offset3_redun
+            - const: cpr0_quotient_offset4_redun
+            - const: cpr0_quotient_offset5_redun
+            - const: cpr0_init_voltage1_redun
+            - const: cpr0_init_voltage2_redun
+            - const: cpr0_init_voltage3_redun
+            - const: cpr0_init_voltage4_redun
+            - const: cpr0_init_voltage5_redun
+            - const: cpr0_ring_osc1_redun
+            - const: cpr0_ring_osc2_redun
+            - const: cpr0_ring_osc3_redun
+            - const: cpr0_ring_osc4_redun
+            - const: cpr0_ring_osc5_redun
+            - const: cpr1_quotient1_redun
+            - const: cpr1_quotient2_redun
+            - const: cpr1_quotient3_redun
+            - const: cpr1_quotient4_redun
+            - const: cpr1_quotient5_redun
+            - const: cpr1_quotient_offset3_redun
+            - const: cpr1_quotient_offset4_redun
+            - const: cpr1_quotient_offset5_redun
+            - const: cpr1_init_voltage1_redun
+            - const: cpr1_init_voltage2_redun
+            - const: cpr1_init_voltage3_redun
+            - const: cpr1_init_voltage4_redun
+            - const: cpr1_init_voltage5_redun
+            - const: cpr1_ring_osc1_redun
+            - const: cpr1_ring_osc2_redun
+            - const: cpr1_ring_osc3_redun
+            - const: cpr1_ring_osc4_redun
+            - const: cpr1_ring_osc5_redun
+            - const: cpr_aging_quot_diff
+            - const: cpr_voltage_offset1_0
+            - const: cpr_voltage_offset1_1
+            - const: cpr_voltage_offset2_0
+            - const: cpr_voltage_offset2_1
+            - const: cpr_voltage_offset2_2
+            - const: cpr_voltage_offset3_0
+            - const: cpr_voltage_offset3_1
+            - const: cpr_voltage_offset4_0
+            - const: cpr_voltage_offset4_1
+            - const: cpr_voltage_offset5_0
+      required:
+        - interrupts
+        - vdd-supply
+        - acc-syscon
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8996-cpr3-cpu
+    then:
+      properties:
+        nvmem-cells:
+          maxItems: 78
+        nvmem-cell-names:
+          maxItems: 78
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8996pro-cpr3-cpu
+    then:
+      properties:
+        nvmem-cells:
+          minItems: 88
+        nvmem-cell-names:
+          minItems: 88
+
   - if:
       properties:
         compatible:

-- 
2.47.3

