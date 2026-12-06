Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558218;
	b=REJoV+eugdApWc56nzQyC7Vx8S1OfwviMyI3l1seliTFVL9Hor3iQcB67RtBFj6cKhl2
	 GhB+cFSxCA0J5TeuTef1FTtJZf2Ax0EYf7MpvbLz/bG5beY3qCOtjSdFXldnvRnZMGdJK
	 WKpOMh7vVeGs+wkpT+Vn4OESUHBR5IKTq52/sWd15OeJ+cfn/87S0i5ON6CArMBCrhq0j
	 5f2AHxLk52P9TX+0HyhzcFVU+87JRQPSxFSz6S2hbcxJl1DDzGPnfOkmrMqpv4/ky7XdX
	 +y1LtrXQlApPGi0oSDOsahtVdPgip9/VDJgZpd0SLN3VwquM0XcLLPO+I2uvr+3GqaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558218;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=;
	b=2KFaR9CGWDkJnnDZOmdaLWJdgVecLkXCm/3wb5mAlPGoaPFIyet4KpwfanTPiH3gQOpz
	 l1f8fFc6fE0ngL57uFXoD1WOh0Vhv/VviwF+Py+/6KjyqbC++wDyMpsekVJhSzUm8yDur
	 1K09ypYjYWp4hSx1PzttdGPL/KtmZOjiSJ9yeFHlZ5VoCWidsRwbFYgDXayjLHKkc3tBC
	 ql+YhBHZUoxq6GHCt0lDYfSOI7KnPnvHiNrKec1FlIZYkqEOPhcqN9MK8otrlFhUGt+eY
	 6EJjEe0n2l+e4ZEzjo6W30iYmu6Fbug/JpDiUgdamwO7x4W3+By+9myENcMrLD6e+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdynGLZ2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q5tkaXRj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E153606A685
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 11:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E153606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdynGLZ2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q5tkaXRj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALPUT3925167
	for <devicetree@vger.kernel.org>; Sun, 6 Dec 2026 11:56:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=; b=IdynGLZ27yc2Yrdk
	ybMkN+Ce6tp0/xMyKY5u/bDXxOzx4pwL+Q3+hUPw+DQw5srw+1aNgeJgPGhoOf5L
	ZGQ9oZNBfDFhlD6UDMftdOg2jhrgpt5NUP8iXsjAF2pNIPatmiPN0dnwNiqIx0KZ
	K9tDu/7CgW6BiAc65kxIt/P7yhbJnuaGEBMdGDqIuf0nF/Hcc70hjmMS5yUsZ96b
	GMd3A2i1a0ira7r8hmSdZKb1FkTze6QMEld6Xl4deUtsCcqnSfpe1YhwEeSAQBTm
	uIgISoq4WAtJ8Vl4eLjm1e+oF/10gDNJ1eoLifwJQ9OSrs5hsXPyvj8hdFfSn9FY
	kN7x8Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs3ftn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 11:56:57 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38751f8cc15so7075499eec.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 03:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796558217; x=1797163017; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=;
        b=Q5tkaXRj4XYGi2mcb1GG+L8UPLnV8573MFy24mJAdsLhyB77tAZFmnM0+JaMpe4+72
         VUjYbLi7xn8tJV8yu/BH6u8DbfEKVWRad6XnMgLLB1XsV3WSdjUlB0dBYQC7CIYAtnqX
         j0764G1UWhq3cVRN2Dn6b2MH921fS85J1f8UKYIaO0Rgqqsv+web6l/ruyULUpTcBA4H
         sCOa8obFxTZZAq5UJbhy+92b4s/s210IAk7T18M+JeN6OHhssE2BrSLO3jBV3IzysyoG
         GuC3UYoaoHqnDXUjIa5xkoLt9IXbsbojtT+MTACypccELj0ZfQ2nKiWrOqZmn6jjlXly
         716w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558217; x=1797163017;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=;
        b=gp/AaN1TVbVK4HmA2PCDEAklgCqS+qYx817mI0G+qr7Pfx5b5WfVWru33kCi55lufa
         VW8Hw6CGDG4uKlSV/F193Eory2BQYQWD9ROh+lGkDAcQ1xKNopXSX2yqZQWhs3YsPjJy
         6bHDrpY0P/2J+Lmd7/nT/jIjNPtYUoqeADfq30COZJN/sQ5jvRcts9WPFvYVFoYEXQm1
         uNmRA7zHNQ3KNIXpwjXwFymMLdWiM8uHOX3cNoUagmJjXXZ5gd9J8AH18UT/+1ratnwa
         9Dq+MfpqN9275Mg4hlMN7fVEtqolmcQYQAnfNsBNiCvaTeT9dUUsbnQw6+mEZ2UJpoLI
         5V4Q==
X-Forwarded-Encrypted: i=1; AL+hErHmgLTXx+3NAiRio+ScvTbdrKs68nemcVKjM/BtKyTzVH2j/hx/peC+uMQJfCUIzB46KAGQpFjSkLM4@vger.kernel.org
X-Gm-Message-State: AB4q+uFzoFlEejxPCRBUDRsoRTtp9BfCtut0b/GQ3/doZS6d98wUHCQk
	RZ4rTNzb0/M9yuzzw/s680XZhJJoAUbLHR7VQmNkfuxobGglgvy+Kj7W+qSLsO+lSuUgCVpf7ie
	ZHpSaRrtmbeJ6Fe18uVns2saJ2nM+Ux7G2goGbyciPIQYteDkqA2Y9SxOtf90gl5q
X-Gm-Gg: AZFdTZeJflnyP7Liog/C88e1BMQwlp0Kd/IxX1GHP9NgJ8CYpLgaJgXDdFAyp65ZN9b
	Jv93FrzbVXbTMHo61zWQ7ojw8ExicvJkg/iOeSuctEXKj52kboS4ekqJf5LlRZTtlPII3Uo74Jg
	SJVzbbq4pdeeWsTo5eX+fWxDchRiRgSfoX/zkAfJDqBfWc+lIHnZdu3Vgn3bULcNCtMDWOpt6cj
	Dd+4JfvdO0E0j7k4rp0qg+ynndxefrXanQWuO+q5raIhXMyPrwuoWU41L43iRjvq+jwiJU6iCwu
	eXenGme1lVqMtQ3cImvvDhjTWF/QVHV4G7iMG9p1/1At2iZcfgEJ6gxWOgowAptstHDhOqLjMyl
	gm6Mkth7r8yDr2zzO7LDJsCjwgzD8lsquI2E795DaNGBCv0Vi/Xjo6Ad9PWuDsKBOr21RsOzEpu
	qCn9LXefDq
X-Received: by 2002:a05:693c:2a12:b0:387:4975:eb1a with SMTP id 5a478bee46e88-387521d3b94mr8156555eec.29.1796558216876;
        Sun, 06 Dec 2026 03:56:56 -0800 (PST)
X-Received: by 2002:a05:693c:2a12:b0:387:4975:eb1a with SMTP id 5a478bee46e88-387521d3b94mr8156531eec.29.1796558216337;
        Sun, 06 Dec 2026 03:56:56 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm30568621eec.26.2026.12.06.03.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:56:55 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 17:26:31 +0530
Subject: [PATCH v4 3/3] arm64: dts: qcom: glymur: Enable SPEL powercap
 driver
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
Message-Id: <20261206-qcom_spel_driver_upstream-v4-3-168697736e95@oss.qualcomm.com>
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
In-Reply-To: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796558197; l=1092;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=DlzT47e3azpElguApNCkETjqPgaiy2OeUfKYRqqhdrs=;
 b=Eh6tu1YGWBqKp+K6UU2YX7pmplDPA6S9IKurPHEAGY9mVc7IPhrJs8rktiDi5uPSL0r2O+K5s
 KsFhRf1NVmMCCuRBA7FA9Vq9ibxnVBOZLsE67n36QPKsaPZBcJZS3kb
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX/tCzmvHdXMh0
 AGQLUbcGUgWndSyn2Zw5wauEZOP3ES2ph4WNDxvktkAlIi+Y294QHNZ3lAoPo21126atqfab3WB
 bMkY1DW/rdR891dy0Koxa+zhcvrMrweByUjq+tWJrZpqq4U0fwZlaY7P8fWB4hATm1WA+YnLjtN
 LkKNFdCnZ07E0DqbTI5QQX8G8Gxf99ZHZ+BON2mWJiUDAHpw7x6jOFiZro6X30q/MvHvbvXipw0
 qJPoleo8+R11/EU6DoKKpRj21qfvDRee7tPxKvJjwvS9vAqjxbsDuT75WEWVLc9bgUn7XvvBr4V
 qL8jjjHsQnQg48wJ/mXscZt2Yqh5j9Xg+QlU2sBMP9pSJKK2ftEKgrcen3qRWctpjVeQsID0+3y
 cs92HoWDQj/wOEkz4U6GaZxzYNA0YLU8c/RG4tHqEmaApsWpfx5W0weSv4BD6aNqxYFTSAJ8eMD
 a01288sFsvofWl65S2A==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b154d89 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=O8dm-XbEgrUGq90DOXoA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfXz8xUo7s8fHN9
 A4xTEquYbOl2aut5DXggesHTV058kKcTmBwxQ9eA+qJ+97XzvQYoqtN1ScUyYhDCVcdWj0KDyUl
 73P6Y9Ici/8dwR1jSe41GMWStt6UB1I=
X-Proofpoint-ORIG-GUID: XdezpsG5BsKmPds6JqVYc0wPnq0hDDYg
X-Proofpoint-GUID: XdezpsG5BsKmPds6JqVYc0wPnq0hDDYg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060038

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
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

