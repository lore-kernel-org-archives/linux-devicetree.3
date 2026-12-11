Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998751;
	b=c5os0tct1YdIITueDOdZUU3at+9lhVRjIE1/Mx4UihWjpi9jzYYpe+NV/dppYNaigt+d
	 b6E8JVjXo7VTEMJ6vCH7+RX8H+ZTQYZFkfaQ3ZD4YBzSWmtlM1mEVWM0AtDVsQQmX7GSx
	 A72JAjiA/pw+Vf/LsZJjdCzz/ENZVqf1da+wz2AGOBq8ru2MiVH4WDEaIAn9RxieqxXRy
	 ahsK2FFBIzMnHZ9k8sDbGI6NQy5f1Isqm+hZ4yJWnGMoxdlC9pmEWFLlyBbs8spElAoW4
	 JokGILUr0Gdet6yjNU5E1MwTB9YXiY+xQ9LQn003mNocqvONEhBPdFetWEbF+iEazGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m0he+QPFLSePd9hmwK1CZsTRzY+vkYCppWpy5YW7niU=;
	b=lk4Bnbbh1x98mHq2xgqedaslUAoCYTFNNZ17FiThnuDHXbgBGpWFRKfnZWPuy98hRMEK
	 Pq7ZNvoUvqgHka2EdP6filiOZrtAcnrCwe/1gCDXlhppbIl1Fy+PxsOcenHbEiR72qNom
	 RxTpkk+XgjdiKh2w/w0SaDlxbxq3PKioyDOccT215g4+tPx3LaLQfUV9yk1D660NxseB3
	 ZMBRGSFA2rKwV91R4BRvKmZFCEvNkx8Baw/WcATaJmgkYktXd8LJ04YiiWPUsuFMw0RGJ
	 LToEF23eiJKdJdzkDmjUkms1tqxNbeC8+QWXYqtrKLLdgzkjJmT8A/sJLZZHkVKP8nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fta4BpVo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mg2PJcjx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6382606A681
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6382606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fta4BpVo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mg2PJcjx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p59h1483842
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:19:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m0he+QPFLSePd9hmwK1CZsTRzY+vkYCppWpy5YW7niU=; b=Fta4BpVoOLpj3DoR
	yCqnq28TCb0SboBukQfPUZ+42uqyILyAfqQJuKVJZHnQ0NxGxyHidHSBshtvTZYT
	i5rdN+EnDhC64hZILb8PkwGNo6yS7GJ2Yz6D1D/A8k7VHzyV3lhK9e+CHPbut+cJ
	oNAO1A7ngpohiLkTJIx4bOjsoFrJbfSlfBfIcfeZLSqVkkxx8gJckspqILTwaczQ
	Gbji3gERW07R+qHn+FceKmE9NZEYU0jXaQhE4SqVAq44p0H/mlIFfszOctCA35bs
	NfczYksQkVmjakAR6q0OUirMLQccAdhCjiR4OyrMxdj9vEWdVq1Anue0TEAfUnxg
	1+k47g==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhkqf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:19:09 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3cce972adso1004286b3a.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998749; x=1797603549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0he+QPFLSePd9hmwK1CZsTRzY+vkYCppWpy5YW7niU=;
        b=Mg2PJcjxFyiCysoDDU+xnYm/KxfCV1d3DtIhSxtHzzoh2+xRcOv/00CXNgMgZyT5F9
         TG7V4rC7sB6stK1X+dQtrNfHcTREBvK/DS3ZStl4x6q0PSVwZ/EBb1NcuibXghfaHwN6
         qJZ3+5O/Ho8pYj5J1dNQKcdLsgZEa2aNUAp1y4Gy9mF5exQnaGxb8sLTqP6LxPb2kT91
         h5wS+HGjQ+LApbT2nt8k4uDVPtb0ruHGdmqTKk1I3uBjU5rTsOSHRrMQI5GPF5VVHCEf
         oC2oDcl4RZ6hojF91u8aMjZwF6CHlQbbul31FtS7MH+ciX2yvOTlTibfqBZjLcLOV4Eh
         IAgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998749; x=1797603549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m0he+QPFLSePd9hmwK1CZsTRzY+vkYCppWpy5YW7niU=;
        b=QHUBfAns+5QemRSYwwspVjbhku+ZtA+GfyKYktTLqMbY1iqyIhHn5eKwrqkVeoP3pp
         Hqfdvb2dlcnCjCH5l+nlC1ySJVCIgITRqZjVD+akm357u0CpKAyrxKiynX5WmpoUTjxl
         08XUirsc/rq3X3LNhXL7I0MpYZ289ZqFkpQWCPQjsi5J1G2ecAt8uYM4lXM3XRyyhgo7
         03oydReCLj4ZEqNOq8zHbN21aU3hA1o7h2HJOv7mTyVyxet6+8S/rEjsNI3YUzkdGdeU
         HHF4LEPrR3Zx61bV7XvWWrIrJ7p8GmY3L2m+3OvAFBnZlCE84tlGeLsBimNwql4yPOA9
         qFSw==
X-Forwarded-Encrypted: i=1; AL+hErGi6fRnIpa1IPHL57B0lJ54fozK6E1z8n2f/1KO6QNZNKTvKwpznQXzpKdWfqIRQ/zt6ORItl7UvrKG@vger.kernel.org
X-Gm-Message-State: AB4q+uFCDcRKRw9TpBOqYvYqBkx4nb05aU1c68GNptC6IKJiMg2PAd1D
	UgXkhzFRxlfehYrCBTHwvKH2Wb70nDlgBtpOVDL5MdrdH90oWyE2y6ZTjUcHA8YBFbTym32eRUY
	r94IlgUbKUUPfkvt7p0uPHqB9heM9RNBsn3NJqDaEQFoYA/qM7OA96ruq5w7+hctHxbukMbEc
X-Gm-Gg: AZFdTZf3mKZqDxhAxm+YusFQ2sVJy9ZSfWfyEbb0pWhGugy+aGw2BktJltq8JDPXURc
	+Z9HVUJSUOlhvh9tVKaQudefN1vRwXogBqxRE9Zvag9UwhBFfFMlAxM9JXMFf/ctACiRvtyWgja
	KteVXFi96kiOhm7BxQWYYC4ohL48akPOPVDFzercKvXc2R+a5GTOATArG43kpH92kZDUkptmEnX
	7GC/yX1ZZ6isKu6GHvULPwzkAK9prTVcyanJNIhUVJbOm8WCQo+TzVe62iWTHi57YmHI6NvUh1q
	H6G0JZWvG3KjfOhu3Hr0N3jLZX6qjinsjtBBJnkJ8e+vhB5MXzbu6ZbWQwWfkJBHPHvRMQVvMTN
	O4vFhPuo03ahs6zkJ1ZVeRC+2FKoRr0DW6f3tZP+Z/bkbj3/pjd0Cz0xq3AoBLEQdegSypD6JEx
	5MKxsIFDCp
X-Received: by 2002:a05:6a00:1408:b0:8b1:e8dc:c894 with SMTP id d2e1a72fcca58-8e7c469c24fmr2945905b3a.5.1796998748631;
        Fri, 11 Dec 2026 06:19:08 -0800 (PST)
X-Received: by 2002:a05:6a00:1408:b0:8b1:e8dc:c894 with SMTP id d2e1a72fcca58-8e7c469c24fmr2945843b3a.5.1796998748036;
        Fri, 11 Dec 2026 06:19:08 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1897141b3a.10.2026.12.11.06.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:19:07 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:48:49 +0530
Subject: [PATCH v5 3/3] arm64: dts: qcom: glymur: Add SPEL node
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
Message-Id: <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998730; l=1198;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=lqaA7zaXycrwfdcUL1gQS7G5xe8tsgeoWJjBlPG/qlA=;
 b=mZSgF3+FDOAA/CFrD9BOvlNIRKbniG9kw0as87f6PBadfG9kAlcpLam4W9YSTpQXG55nVViEq
 US7cxhoQsH/CkhGBOF1Srsj7eFRIwDij8wHzG88/RokW5Y1TdiFM2Lz
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-GUID: AlfSdGXmV_DC92D9T5ttAhv11tCL3Esy
X-Proofpoint-ORIG-GUID: AlfSdGXmV_DC92D9T5ttAhv11tCL3Esy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX9Dxb/o81ibDD
 LkBrNZAYbHSKObfluTBvW3IK3O/BZSQX3+HYkNLDwOwAZu5zoyLEvEQiePIUp7SbHLMjM8+j53v
 ji6xSIzbtAmjtjzKIEaEotMdVaOW2F/w0Wl7N+rDpMaRQHAyQmKFezpLxQu+UC8EBiXEWNWANJC
 vsMk0hMpC06hKK6hXv47NJRXYPwF/mNVbaeCk6BhxUYWkLMbNfXUQnXiKzVpYq2f6GJKAY5GP0l
 +KxlgJPofcEOjCDZTttPtCayDKtSKlIbCDdvBhyfBLHMWAPioPIVwoeI9NSzGOmXgbjrSZLMzXe
 Ue91eatFNoeBeF+NGExhn034c3eF2UkhqW2o9bAdbtGE8JaeI6wFuLDr6OxVPYNC40Neg4Nwyg4
 k76kZrG5RWhTbQYjepaLNH4tuBobFW46OWI/3ZiNGIanR9JhryYZ9fXacUcqMnWVsYuujnBBskK
 CAsx0oKYBtnUfyF9JZg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX0mLiyro2ipSl
 HdwENfujBfMGI6nlDFf3VYFWL9hIQjbg7ZfabNC3Dp65T4HIVaSl7Gp4UXb7p9A6j93KsBVRB9A
 /sSLymFp28X0yR8CoILRFfPpZVjfd4g=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c065d cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=O8dm-XbEgrUGq90DOXoA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Add the power-limits node so the qcom_spel driver can bind to it via
the qcom,glymur-spel compatible.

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

