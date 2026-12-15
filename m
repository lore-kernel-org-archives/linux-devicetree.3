Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347688;
	b=tEzj7n8tctLsUIUhTW42ffWWd673tJ1z61hmWWhNzViFiQqKwk/hU9AuH5TUDafA1uUV
	 4mhkxxoa2w4Nn2LsCDgXLoI5ftpLYkH3DDPc0LT3X3h2mUOLpguNHRxhNZLc0h2bzP4FF
	 nrm6KeM4xskVwxEL/CUStMxXbgdTlqcVZQL7IbZ4+yAhYEMwHUED1f3pe6C6l4WnzA0q2
	 LLa3lTNdVfT6FKF4RT6reVTMdkg3V5Txnz7Nbke/2uia7T9GVfCQRzkDhPlJ/VjC70obW
	 LnB4I+Yatm2JgIgwR58hcr9swCtkz5mGxg+oU+zTBA2gjMX6w3kMqxa2xenEYg75uXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
	b=0iYv50C9+o/ETw0T5gtgRUvqivu44JZh62YtZaWw6E9PxJ8HXh7Ie1lLQL6LoRaeyE84
	 P2lb6t4RhEHnOq/9F5oXA4yC/y6deBJXNcr1PgRpdeDifUx9JY/HVqgi/8VgEu0TPrYyc
	 68iSQW4OUPlCAd8fWhr8looO/I7CW4Dov36dMagyVIUlUGm4aahZqnYzgzXoU+3GkClka
	 Q75GY49R/UkAumSiitq/oC5NfGFAd75FdM7ASb7BzwQ6jlF44a0hQ/Hnm9rZKZCQvLHZ4
	 Ommz/BOHbV0qbEywXMK3xZ+lcmLYgq/aQTj0Jv9QQHiPDrf2G0QEGSWVjSomkJA7H0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BspAZDGS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsleIXze;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4AB606A33D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD4AB606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BspAZDGS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsleIXze
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1D9J2602872
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:14:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=; b=BspAZDGSUYIJxU83
	QqL1h/J4yt2XF1RK+kNl+9rpnMvtAzAPuQJFxw02d5WJNKkeOMKnz78qoZM65PsC
	CX3N1d1sT0TyMKBOr0Iokk5PiWX3xiX8ENwd7PDpvFW8vIR4H3ipD00ehmvHVqbK
	VngGO//qi3iUOxgYwdyDFjbjoFm0BhTpgUcfjztu56h+Rtl9XY3gaTkb4zUedwEH
	OxdLRJprRHpJZDu3qxYYvCfBgYYDIFFzpaLDHeRHhQALHG0BONWLpr571wqGiyv8
	PTNyTxccsKfVyG5/37+QHMML/xL5DD5qKvlIxJTQZCtxYtQa9dJNuKJdrhJzafI/
	aUv0xA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma27nn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:14:46 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4dfa4b9d6so8190485ad.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347686; x=1797952486; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=gsleIXzeP0M0BVdkL+Hf+iWirt3Ep7ZYQgmVTbTQtYvcOnmIU0PN7khSNblxpANYk3
         k4NtgzlsFA2hKN9xkUBoI/NNz6i8f3XyMYXlOGKoQLL6DWy6p/eJFUfxuUNLzwprkL2z
         myvcmw8BgA1sBCFex1PqHY5r0d8jEiDtIUTNqgJVJ8uImzQA/EZwVmbLkIyUFJgV5b1z
         pEfyKkoyAlQDcM9sbBJElUa9/sf9jS6kQVioQt7BWlCsRoov3AEqJSWTTozZes+Fy7pk
         VU8Ddz2DVwHeC9zoXbL4VAXF4AIeJFVaLvlXfqvqXIDkNf4Qxpd9MhdxH2uRPo3lIx0K
         gEJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347686; x=1797952486;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=gy3NlUALcnKMBHNQD1YYUZ7WaAuSEI+ilRpahnGSoyQN/Tv6VMDhdQLMZ1J7eqvgdx
         ktzI6gwyglTzX+s9cWjlvxOV3ZcO+mWp0zljkBr3DiCcxCCVe8MqrJa3BCpUvfIKccnV
         JK8mc9vUh/nS9ny9Lcr13H68f4eiAdGe3kdBiwaxh3HD9YIf1zd95UveGQYsQrl75Gut
         9pjcrhcz+pBpN72lbGDP+/oSDmnkzPgwdyDmFE9r3b5i0vDMXmyUvCWsw2EZGjgd1zxC
         6+aewGqoFbPyQJ1OvYw+gp4uL6UuTDbmoDUTjOK/7IQB/raqSxPz/lmncG1qwygrxseV
         9VNA==
X-Forwarded-Encrypted: i=1; AL+hErGPlZ9PICigVj5cc7QheQfcZF/G3uolG2db3k6OJ2dy5nhjph8L4vJ5uYnZaoDW7FqLk3sfhKnWSSur@vger.kernel.org
X-Gm-Message-State: AB4q+uHyyN4bYC7U+mUK0RLDjM9s1s6d95DzfHsfGvyKeDwK0UI//+O+
	kC6gjRxiOgZdoWSJNEyJMd5lWZrP0gpFdf1/HFio7UH1+uhQJrSKqlxnDXdAyegGQk+1rf4cAi+
	D3eqYnjxlMqg7sF/JAGZecZgEBvqVCI7468wJrn1OyW2w3VNypIi7Qzz1FfXjOn/P
X-Gm-Gg: AZFdTZevcBC2+9Hd75f/VtG9mCiicEdzZd+TrAAD91OMVqJf7uJcs60JqDRQuLCVOJn
	rGdTWnS/JrTZUcVwSDhwnPdT+BUrarqcRRlxROnEBPPYPq2udYFD58fXbm+wl/b1H7rwKc7T2iD
	ldnhtRr1oWN7C6KXzX4rdSkZLq1s/6LT/msyrTBi9W+sD/FPiLJGgbqcubklJJKV1O+xGJWJFzH
	F2UIcGPdWefqhO2Ea7RTfdzx+6C609yykU+T69uY8z+PzrA6SyROU1kq4eGRSZcVhKzr0HGsLyF
	4Ixg2RYQtq+d6PMAC6BrhW0afFvdseZGHje/quFtyuS3BHRpa+rW9FvYKpMoKPL5lzJEcJg9V3m
	7JaR8yOn38US/om1SHjofQEJzuRqVvcrpFw/YaQpc/VoTqhZMy9hpWt42p/YiczlksgkGeFmSOO
	y3caeNKTw2
X-Received: by 2002:a17:903:3888:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f5047cacccmr24306645ad.45.1797347685849;
        Tue, 15 Dec 2026 07:14:45 -0800 (PST)
X-Received: by 2002:a17:903:3888:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f5047cacccmr24306195ad.45.1797347685081;
        Tue, 15 Dec 2026 07:14:45 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm23329355ad.13.2026.12.15.07.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:14:44 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:43:59 +0530
Subject: [PATCH v6 3/3] arm64: dts: qcom: glymur: Add SPEL node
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
Message-Id: <20261215-qcom_spel_driver_upstream-v6-3-ba9d6842bd2c@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
In-Reply-To: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347664; l=1404;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=o5c6aNZGog/aO11+ekr9N4Xp3NVBr44m3ufnXA85N8w=;
 b=OYNYK1c05UiHU9jI7kfgV58H1wyhPF2yCJ4Ja5XYJinnXJI3ONPR7CFIaG4iVQey8J4mRZiRb
 ucVtEKE7he7CBlhnogIH5COqa50xoXfCykWbhxj4UXuPfgK8MiIufrl
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX9S86q48+SsUH
 SrsgISrXJtfFICnX+sayLD1HsHIL01XxRx7InCBlYFlDB//C89vA3hwZuk2KTi/j0BqS/NCbW6b
 0qsTAbQw4v5J/FIzR1eBibicr4HzOIY=
X-Proofpoint-GUID: fhwy1uXDk3iwV928dTGO7cKGSt0SJmWr
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b215966 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=FqZ5f7u2PA-rt58npOUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX5A+aI+2prvSR
 lOrftWA3agkUou/moTHb43Vq96AeGM6RTASO0i6ceQ8PFvoboBq/A2X2oPCQXOBiSFAsH3FfJZy
 3EuJWUAUD8kKK08UgGH2MYib0+dL6+6L9mxdGpu48HVWuL3DsA509FJoyQQoUTUsWYnrtuo+a92
 8qlRLni3RnK+mANnQLDeEOiWw/zGAfVR8cGuh8fPxxI2w5KG5Y+A6X5qIBjPztES5/VDKhYKwL1
 745lAdbpWHsr7jHeSryAkQEwzCoffTbh6fD1oxhUsBgm9INBlFYihftr6RCaojdc2sgXUFh279F
 k/jszn+IdA38o9BHq3xXtG1+yznUtSobTvtQioGKm1L7yhU8Rx2/nRTKwnKEY+B47u6QSYtaudh
 JHL7B6Sd3kgBUdufbAO/M5y3gtNSWWChBTyujLV5dHqxrjv73CQBA+pm+jpP3ITZRycPbfcw5Z4
 4LQbeftt1fEChMqM8rQ==
X-Proofpoint-ORIG-GUID: fhwy1uXDk3iwV928dTGO7cKGSt0SJmWr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Add the power-limits node so the qcom_spel driver can bind to it via
the qcom,glymur-spel compatible.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 9cb7506656fb..a4dfa01e55f0 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
 			};
 		};
 
+		power-limits@ef3b000 {
+			compatible = "qcom,glymur-spel";
+			reg = <0x0 0x0ef3b000 0x0 0x1000>,
+			      <0x0 0x0ef3d000 0x0 0x1000>,
+			      <0x0 0x0ef3e000 0x0 0x1000>;
+			reg-names = "config",
+				    "constraints",
+				    "nodes";
+		};
+
 		tlmm: pinctrl@f100000 {
 			compatible = "qcom,glymur-tlmm";
 			reg = <0x0 0x0f100000 0x0 0xf00000>;

-- 
2.43.0

