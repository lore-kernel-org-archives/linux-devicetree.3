Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354898;
	b=ZjSciv9XMPwSzEY5Mxt28R5UzM9ukMm9FrdiQjlCjSkUA/NHIdy5f7W4jTUZYRze70+2
	 p//N+Jy6ifOpB8cUSz9CZj49zU9zk9Tbu/vjITX7Xfh7A7RfdqtI83xE6zjOGxsEK1N7J
	 5+av1kjT7UFv1CBb8yQZLihHc+8iYYkPTAqZEi2ZZuVeIzGbU6Bx7XpAxjDZ0pQaByqRM
	 ZCzlxJpNfAmjDZ6SyhwB+ddoopfoWGEI458zb3UVcFQzjtVjrFG9BCry1ZNWel5deDmZn
	 EQFPweD/n5T3Dapq2dVn8N8dSySzf47zUroigt+QbYwsv+JWFEosEGkJcRy9+EK+rqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
	b=tdHFcgjlQXHR6BZ0BgolrZyQz38Q3HbRNlOiJIqKZSXxjOiDzA6gVT6UVmS6Egg0ZcLt
	 QkwpJJplKf+T1Fno/DlQoDi+jWir5hYsR1O9f/Ov5bQwffO0oPOF8z5iSv1lYZDI3tk+B
	 HKpfpfSplQZ1CX8hSeZnCmb+CooG9Xp3hbAUlpfXKkjQwW8EtcNqe+g2hRw7CpKnpW13z
	 2YH6hIcTUhKdqxPXkpY2tLDbte2SR2LqMkr9sI+/u7n3iqnR/YZatqD1M86PAVZKepFnM
	 MXGr+ni5dVt7xacf8NEEWrQBqx7eepUWbeTc73wzAfbWBPLTk6xoUJFrchQY0kSF9Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSHcs1A8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hUTV9a7g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D276C606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D276C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSHcs1A8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hUTV9a7g
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGw86j888899
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=; b=NSHcs1A8MdaYJN1n
	PsoI7XHhgNHbYXbSkmRIwnc/jlohvU3Vb5sQyZ5QwoLMPQ25BlFO1ElRm+q7ig62
	h/ZUtJ++nF0Tw17HHe6QPWU58pf66blgYCGGgitH1PqrfvrMv+0MxvodtTXlXLR3
	yxK14Qg72yXwDY+h8P+im3EF7aZx0D6M4TUdTL+3g2B/3rp7hqEKkbPItU87TOfI
	2rCrz+GYH7eUKx2EDHw1sjtCWyQkHtZ5k2Ioslm2M541VuNpjBJ95LZQesgfWTu+
	QQDObu4Pj6D0ElRW012qvxe2ibNAXnW4LhKcVrzfIymUps5yzTnrBZ8j6keqlF95
	byEg7A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48axu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:14:57 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2c7428eb2so145611137.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354896; x=1797959696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
        b=hUTV9a7gxC6jw0q2AV77V6jv810jzuNMg8pU8fK/BdSh8izBvjd+mLPIrqkLmoxjkB
         JO2LDNsPYe7JtzhR0RUDzCR1+FOjyAPoKG67H8k71aZpC32Qk2LA2Xc5GUu4kadef6VE
         SNREwOJW/s3oE9Xnvjp9PxAQQFodp1KfH1HPjZoCz3gKUJnAmCJDpGy0N2ckzLYwkjeM
         6VCjSSrVKFvpSYGITSy3l/gGI9m6LCITtjk/zpQY2BZVJSwunPU0QsadJbAgpOxUwjsH
         OPp+L/MT4IVggdly5CzADIbK0o1ptOy4njTjjvxcVIpGjazdBPgkXYbb26/CUeiDmaMV
         VNLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354896; x=1797959696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
        b=yCBFwI9NMK0UtEf4yNlsGjmukOU5x/M7WVsR0YJyxgPnui+R/8KnBRtkYWbwpclUrf
         beJ9Q+RTms+RG67Xb1lx1NXOzBwRjl69kXDKOAYbHPG11WgN2egpH9DKfB1XfBwv6yaH
         f/9KqjVWpU5IZrhtD+Q7ePPD3Suz1DKKBGwiyQRC9oSRQ2yG2z2+y2DBN66YZw8ye0Wd
         bR3O+x10MIi2vbGZuVOy3qldDnkjg704M3ZHrfNAXLdiiLJBoDfAm0YZnqg2iT5earHo
         1Y3rVJ9dAvt7Yqv64zH2pijgpEgkTHdD5gxG/ZPGf0Db5oJ0vx0ugYQMc1W0SaVeaZXE
         iZ8A==
X-Forwarded-Encrypted: i=1; AL+hErF7zLALsKWb0Uezm0kcCFw3YxxdrT2f67TvPCnS4YgUSF7P74VHlpa7Fc/SU19FBWUIT6LlRW0dqRg3@vger.kernel.org
X-Gm-Message-State: AB4q+uGdW4GinikR2BjIQYzT1MRmGln6zVA89ZkSCBlr1JIvItfK7ghM
	SbcY6USCTytbyVQsJWwj6I+ysXUrADuAC2xeanTXL5nsAdn+bBqJ+LGRLCmvJHOL79xRheBCUin
	1yNvcFl9m3xqjybPpHNGD8YN6VrXC4QV2WkFlmdCTYD1CUJyG3lSVNJTrdExO6oWK
X-Gm-Gg: AZFdTZdtcSLIpjj3MRU8FGgXzDw45QcnyfZD9ipveloCI4YRSIAGospG7Dyoe0hRfcw
	8Zwf99VXvyAjwiZEKtn2Uc70ykNW1LWFlGFh3GY4e8ljDzGMQp27lJ+oG/Kd8NsnVjftGezC0bp
	qd7aaKLmUzQ0/ACw+15504W7gfyV+rnfgM7UNkwwuKFVO7sKGkNrytp59BSYz5u4wUPf4bqKd2q
	8UvqhqJh1uOEc59GK8UMvO7paPiQTMwL81NqBDnCWrSfEwPUcgYZO04Auw48fJyW6mrmL6aVHzI
	7p5BO7KCvCZRv8vAxlUWxGm9NMnHsGcDJgazhStCYRa3cfzr1XcARLbQFZpnQFRrfTkl+nbfX8O
	eO0uYRRty5aaR0q5Zgf0eZkvSezU0BIZNRSlykP8Xz5IYHEUbY/lVK6bJsI3QsSOsswIVHhd8kI
	0VvbBpsFMvsVYbu/LRlVSlVwGem7Ju1OcGTBMLzrjm4LZFW6ragdabmWgsMGyIHMbswCM9GSFf
X-Received: by 2002:a67:e7c8:0:b0:7db:8181:f6c8 with SMTP id ada2fe7eead31-7dbd04e364bmr11797137.34.1797354896127;
        Tue, 15 Dec 2026 09:14:56 -0800 (PST)
X-Received: by 2002:a67:e7c8:0:b0:7db:8181:f6c8 with SMTP id ada2fe7eead31-7dbd04e364bmr11776137.34.1797354895556;
        Tue, 15 Dec 2026 09:14:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:40 +0200
Subject: [PATCH v2 02/14] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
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
Message-Id: <20261215-msm8974-usb3-v2-2-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1140;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+KuXjLmD3YEaAKbZt2yVjOhYNPWF8c4XqR8W6lCt9kY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWD3qOS5/NJZRzNkU2fGqQJqhRvVNBVt0kcb
 IcrY0HokYeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1gwAKCRCLPIo+Aiko
 1RigCACXwDLrMPur7qC4q6CDCwF1vnQP3uFvIJ9P/SdJEeCBu/GKqX+2yEbmNWZM1qbTAvyJ/4y
 Tdzum9agKpDcz+qlDeIJ7OPjmz+uyciGmBXsk6zgN6kNj7qlO8zbPeVcvY44jQ1mDM6wVw6Nc91
 1XXcZRTIiksb3DJXvY5Sfxzw5kK6NxL6r70k9W7/KdcZOrIdCXQ24AjLOxOiTVInN7L4cArz/Gq
 Zn5vpAvMYxEzYqaxAk30GptU8Rb0rM9H3oCDNQw7f5u1JUK2sP84lGxP/qICl7g42bO5N3Y6/PI
 LZ6n3nUlWjrgrLIv70KcfP32+bBTXYufY6Ljayp4tGeXgV8N
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX7vRg80ba4jEb
 Ze0+gXjX0Iq/1FAW42LwKAnhl4TYEjCsH8qu3xkTPqTncACAYe8QIq2MD/ZG1aWvzpWTe484dWR
 aBJORwn7K9MNS44L9a0v4Z64T2KsapU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXxUnFSZJAq68t
 2sE+juz7l+801JPsFf5hV6zgeIHY69rF6vHOhIrpAyVfXVcyRKnpAK60Ek++LYPEEnXpzNukJ8E
 KqBIFlfel+ZnLQx3MIeeQ7C7A+mj1V8nJmpf6mL65o9LOZiSA2pATAyrt7DYik5gxgB2YwSzPjj
 qrqeJxwKf3QeWTe45b3QH/f2y5Fw4hzEuPOQY70yhIRT6pV5Fq9oEAkhGLykh5pA5iwCIDPcDm2
 ZEryZeq+pN57oWEQl6Rt/4Ly6KwaNwcWEbm6KmuBE4Vx6fVPZP0FuKI6Zc2Ip5vlIrVoPd1BdIs
 ppFqkYJupT8/5wpmRTp+oEOkzOJaq/EcCfd3BcLfndDkpci0j7OuTWc9/KXMnpO09fdqU5PeFTl
 sFtC4lVG2Qm6BZx6Pemuk0I6nHpSDPuJ60CT81P8bKia41tsqzemo9VhlE5Mutcg2x/pF1ETR4I
 l42RCBhaJ8qSAHn8GGQ==
X-Proofpoint-ORIG-GUID: lpTgsGo_vayRp7wWrdgZqaqWEOMPh26H
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b217591 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=kaDxNF_GQ7L6msPqR2MA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: lpTgsGo_vayRp7wWrdgZqaqWEOMPh26H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

The MSM8974 DWC3 wrapper contains the same QSCRATCH-controlled
SuperSpeed PHY as IPQ806x (SS_PHY_CTRL at qscratch + 0x30 with an
identical bit layout, CR protocol port for the lane registers), but the
binding only covers IPQ806x.

The analog parameters programmed into the PHY differ between the SoCs,
so add a separate qcom,msm8974-usb-phy-ss compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
index 6cf5c6c06072..67f86521c580 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-ss
+    enum:
+      - qcom,ipq806x-usb-phy-ss
+      - qcom,msm8974-usb-phy-ss
 
   "#phy-cells":
     const: 0

-- 
2.47.3

