Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205755;
	b=ThpsqxzdaS7IBxeIvV/+wgwdftqmRGo8LlvvdkMDBY6beR4YBP9hi1oyBQwxG/KzTLyR
	 fm6gkTjffA8cQn/7pLpGmdPzFz+YWqqvJQhURi3J4HyCcXHiPwk6+wE4DqZ8uFQr8CQTq
	 1zkTkB6M2D0nmcbNLB4S7lXs5syXEOvgIbH/1ViRm3L78MHRm/YLyTsVF69QQXc+wwX+K
	 CWy8fWijes7YWTyLctreC+ciTJ4sHUO1xJprCnJ2//QtCP5q9IJMFl+GcZCGD3foEO0ng
	 +zQVREY2MhcpuCvzJZb6s+eyJM4FfmcTfC6jIkhW5Lbhwl4r+punDT13SXtmn4D+Mgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lH0qSuMAjY7vMi6y1j6WLXxlun1SZA/7kPXEvqCw7R4=;
	b=pvyYbv8Vub5ZyTNzMbxFAIbtZN6PdRHobX3T0wV3D8OES4/8Q68qJohNxyB3QKY1dg9q
	 3jxFptnBUehJpmi5g1+ha5JFbUXwpy7zLBEF4O0a11qsIbaeP1lSdoqMgyGuEuwHIdw+l
	 H2Pj5U7Kz0+J1KRsyMBY+7NXo4L/7YEzMLUPuVSdkmWKOQ9NpoHMOp+n+oisNWUyOJD8N
	 U2QbItkbSL1CrsyFyIerLwoiAQKEXC0IT0/KLdOXyuFQdnpWWJTnyJ17XaXZk6AuKhMi/
	 9E1dP5cXs06OqJWQQ5FwVRBbhzl62gqXALcFXmUCPE7fh+ABjeMeJ3h6tXWVaIkO6cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTCA9tQu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S61TrzjD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A74606A333
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A74606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTCA9tQu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S61TrzjD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qBEK1566313
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:02:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lH0qSuMAjY7vMi6y1j6WLXxlun1SZA/7kPXEvqCw7R4=; b=GTCA9tQuu+HzMb+X
	6lzxhVY+KVUCM7BLuwR5D9RkshGRAK3wjMzm4MCmjkdgc5RCcA/ZhtDIawUCR73n
	OtgctsaJEvH5kii145Cnr82j88JHtmYAyro7gnj7+UGV+zLvY1FtRFZ5zmulA2hY
	haH6n5c9j/XKfblmIO+eEYsvE1Sq434YlNu1t9IVFp0YIxmSTwXD0Pahwj/AORHL
	YbSxTQAS4KvKu8mq6sibdHo/HTV9A9ZCAipVspFqEfOr+CqHamZ9SYdKvWTZ3Mja
	nH7rtHkhR6yorFf0w5ZPZ6CTnGrjI9yQiDbAHz2QkTUjYYq/p34tH/YUtPAy+6kl
	ZS/yGw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8axe4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:02:33 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94961511b61so2036946985a.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205753; x=1796810553; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lH0qSuMAjY7vMi6y1j6WLXxlun1SZA/7kPXEvqCw7R4=;
        b=S61TrzjDqstZevgsdG4KQ9397XC04pRNhHrxON5Ar6xFAkiY+gEfHTa7GjxIO6fhCg
         Mp75OEtNN75ZP0vsuiKyBuQWfF7xrU96V3yzIqbUOhhQzXfyxwD+HxJ0+0ILfWBeHc7k
         mOXiFBy50xf4WTafVCqkODCvsoBm1fuHNySM1aA1AlCB9hpcRpQ0wsy3YvCn+bod3w84
         C5DkkKwmbyPGBFHsfPt+95VX1HmXXW40fsIgsrPur2c+A216UY2FRp40xfx02nwBIY4K
         3zcZE9tk+m+dgIMlcSfDNLt+N/1b/7pGiGYD3t2uDGq1IdTgmn8PEWA4PS1p2OeZ4aBY
         nVnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205753; x=1796810553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lH0qSuMAjY7vMi6y1j6WLXxlun1SZA/7kPXEvqCw7R4=;
        b=N8W+DwgWRwp9VPN6zDri6Riboz6hPNNF+J4eFwKkzRgdRXlXZKZnGcph43Kxy6thaC
         o9tcKkpZgbBPsFG1U0u/+lk13p9/x6NataO8KNe/mWuljih0UNLO5rkY0F9ESBWdVNsS
         K5rpYiE4G8y4RD6JGyjn41BOzBrP3ljzo5kC+BepwOR3EQAxgo6chyfT5dGnDh9Ts2Pq
         GpO/Bbi6QTXmCuIfcUGF679PIxGg8+lmKyH9dkZukyuN49nDTYaxIsLLksS+ONHrqhgr
         wF0nr8E/u1g4S5tXoDqwvBhLlkggc/zQ4TY30dJOImuZ9wZEA89B7uEhaXPsLmsXNz/K
         9I1A==
X-Forwarded-Encrypted: i=1; AL+hErHHP6VOOFayEtl0Jav+jdBDQ7aunIb2vgB1OLt/pcJ14EIf4RwngZxR9ljifu9KEcmIWXFDbyCuD1VJ@vger.kernel.org
X-Gm-Message-State: APuU4Z9UxucfqBGLlljbHpbA/JfUuq8BlcAX6jei8j6aCboNIaeTnrSv
	TT3dRkssOVHCxGAyIKGyOVo3+Vr5MJzNW/bUrYAYTgIlJy6+hI07nRr17t49hzkQX2LJaejhKhv
	4NERKKjjr1F4VKT7E2Xtlrf0VwVlcNOECRCHdORlrCKIGqlwe1FjvX3KmGfrTUGlOe95IxgCgYn
	c=
X-Gm-Gg: AZFdTZedWIVCQldwQYwn59Q6C9KPO0biavQk0NDuY10PspOPk6Du+ilxJnTTlCI56RE
	0idb+7bdJKYN2G/zWgQQmEJky+yXuvBCZn6yqF1RLy9tUzzsIsi7q7FHntXxJ2wOq7QbakdLXMR
	WGJEZp9ZHQMsVUjiSthGXSrtoD9tAxcFaAF8osTD+yd/YRJ25cx3ab3qtP/aFyIWEwfyp1bAzLs
	b94MONCvXaBnZRdTIZT2s/nDGYSTj+zl6MNCDXf62X2548nHMs+CZWqJh0jQl3JD6zDokv+SAh4
	waRqeMPApmvytpFtIhWJFzgNh3k8gBwf9JsxVQug+74/3UV1qOZ/zNUoNhBhPhk1NGb5eN4T+Ac
	HwuYZSsVe162M8Hidir+1DRv+zgzk6IeXGPD1uqxJ+mswt256Fpw/MQU++5j9Kg/sFlxFaxj6t3
	IzV4aceDqCGu3dTJoTrDipv1kGgjsIxl7wlg1+hewIZA==
X-Received: by 2002:a05:620a:46a3:b0:949:7069:3fab with SMTP id af79cd13be357-949bab3e9aemr7863091585a.83.1796205752840;
        Wed, 02 Dec 2026 02:02:32 -0800 (PST)
X-Received: by 2002:a05:620a:46a3:b0:949:7069:3fab with SMTP id af79cd13be357-949bab3e9aemr7863086185a.83.1796205752376;
        Wed, 02 Dec 2026 02:02:32 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:31 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:51 +0800
Subject: [PATCH v8 19/23] arm64: dts: qcom: eliza: Add CCI definitions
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-19-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=5382;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=IyBXZ3VRCJPnxxP1oWbeplSc+T3cPy0QL8fmLZDQsUw=;
 b=VU6aCBmqJUdL14PRVhT4M7arefUINuRR1rLwIAKZBzP7KRITIo3v8VOvJaYorX2PR3OYN3c0T
 ko08rpeV6LXAFhzbDsIqY9+nBc1M/KsgoJd8ynQd/GmCIsqAMHgGEhu
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX59p0VXzfhclC
 2A/CAaUH7Q4WgNuHune3eaQglcEk+BVKKfkB8UcNwgBzfWmyHqkoRZGwaeFkyObd959rvAtXUl1
 ij2ZNMrZTidAEDApDNesrmSHVh2BoSs=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fecb9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=hcSdZqVZxIdZ69JYko0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: JFJk-AR8yZKvvppEjfTnbQugauJinhct
X-Proofpoint-GUID: JFJk-AR8yZKvvppEjfTnbQugauJinhct
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6yGObFm5Ukbj
 GU9i69IpEMlF1P06lwhL3yxu9OchqS/1kDenamuvh0wgtal+Iq/BAB/Kr/sXvi43rOF+XwvUIfJ
 sYcrUEV3F/n0bumgDpi+wpErlZqZS/L3ZRzJkKDpm5SV6XogT4nuOP0KWBzcTxvUePu/HeDOYz5
 CN4Z9SvXU8nAMl78+XaycXG+0/GMUtLz+Z3U9VMbYtXifTwAZdDd+AzPKC8/ymUy+YpnlRRaj5e
 FAoQT+F3a50ufXQYJhZdNrVf/kdrQlLGzCt7ccAxxseufjsUF6vr1TaPkRai/GXPtII42ucbF0L
 naMqTOwRd3syR7oxcGRNRTTe2nwxRXn7IkxBuYyYCVyjxfe0FqIKZ2fVFVwHfuxmA5SEfs+qvUA
 GyrbQFZJvje7Bx9keKUkRjMklG1a9LmPc+eCDbVMvSb5FmUG0msnLAcLNfnbYMz4l4VGoaAaN+g
 tkLY5hOKEcuYxE+Qvlg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

Eliza has two Camera Control Interface (CCI) controllers, each with two
I2C hosts. Add the CCI nodes and their pinctrl states.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 202 ++++++++++++++++++++++++++++++++++++
 1 file changed, 202 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index dd21cc4d267787db3d8741f8a8970629bd20d0c4..3bc3c9413f57546c981622f139cc533d83a030e5 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3592,6 +3592,80 @@ camss_csiphy3_in_port: port@3 {
 			};
 		};
 
+		cci0: cci@ac7b000 {
+			compatible = "qcom,eliza-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7b000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 426 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci0_0_default &cci0_1_default>;
+			pinctrl-1 = <&cci0_0_sleep &cci0_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci0_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@ac7c000 {
+			compatible = "qcom,eliza-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7c000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 427 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci1_0_default &cci1_1_default>;
+			pinctrl-1 = <&cci1_0_sleep &cci1_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci1_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		csiphy0: phy@ada9000 {
 			compatible = "qcom,eliza-csi2-phy", "qcom,x1e80100-csi2-phy";
 			reg = <0x0 0x0ada9000 0x0 0x2000>;
@@ -3953,6 +4027,134 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 186>;
 			wakeup-parent = <&pdc>;
 
+			cci0_0_default: cci0-0-default-state {
+				sda-pins {
+					pins = "gpio70";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio71";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci0_0_sleep: cci0-0-sleep-state {
+				sda-pins {
+					pins = "gpio70";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio71";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci0_1_default: cci0-1-default-state {
+				sda-pins {
+					pins = "gpio72";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio73";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci0_1_sleep: cci0-1-sleep-state {
+				sda-pins {
+					pins = "gpio72";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio73";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_0_default: cci1-0-default-state {
+				sda-pins {
+					pins = "gpio74";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio75";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci1_0_sleep: cci1-0-sleep-state {
+				sda-pins {
+					pins = "gpio74";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio75";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_1_default: cci1-1-default-state {
+				sda-pins {
+					pins = "gpio76";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio77";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci1_1_sleep: cci1-1-sleep-state {
+				sda-pins {
+					pins = "gpio76";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio77";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
 			pcie0_default_state: pcie0-default-state {
 				perst-pins {
 					pins = "gpio78";

-- 
2.34.1

