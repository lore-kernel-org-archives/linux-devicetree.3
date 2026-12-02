Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222552;
	b=T7wIpX9EDBk2yAlezmlxvqIYp57h5wwe5Fot91Jq+lMpNHXli+EvoQAgk8Xk/uY7U64g
	 eC48HNdZZBPeNbIARJNPWnEEtpph9bLCmSQfMiy7bAJ1dkYdrHQRbn2ifCb4o/SpAufgR
	 n/90xpKI+19eGwKHZgqfJPYFMnQMFs2qL6VcpbLKsv29/oK2GV6duBd/tdDR0GUWGWIkJ
	 onvPoaqweOeT6+0CS8BWTX6qik9+eEQGsTz3SASV8nNAQxaJ8W+6cSkpSnS2a0UTAmIch
	 jz2iroWSMwbMAFTTS5Gu8IP98G/zROcfr0tBRY63MfX3cnbWeOzCgUnV+taQV1F092Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222552;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=o443dWc+BzCjVIdqsUl0UpaF/SY6kb4wZMFvpXquVBw=;
	b=qP6NKA6xIBOks/LqhqoKTsw5u6Rs5uwznRYGz2ZB8uRrHbAp09Og01KfClszcSNjTt63
	 K/2BUycmb9jmAFITPKQVn7qSXHCUIvKMSvvoorR5X9SM+G8+8MPBWoOetfVdFPapZTq+u
	 7K+X+Tc1YneAMG7IwKOf/qCrooHOByXZucuqQ4Pzefw2RErwNrdXBfjl3FYmb1e3jiMkX
	 U7QBKexEmDK01Y35klvPGRbqDIFE8bSYKABSFTXYJK/1vHSiptMMa23C+bkPbmGw/P+2E
	 qlw5ornU0/lmVhnHptF8irEcNF38PoHxy9vflCpWP2YNXUPXHu2IbHZn2oqPr4x4JcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b/uhrHxr";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iC4KSlko;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33F4606A683
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C33F4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/uhrHxr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iC4KSlko
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQD5h1304554
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 14:42:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o443dWc+BzCjVIdqsUl0UpaF/SY6kb4wZMFvpXquVBw=; b=b/uhrHxr8WYh1ChN
	+rsoHglaA4i3lYfOn3iLMO++3iLo+tIxVDQmk8VUpjRtShFTa33oRrgohFTGzfLb
	0MmJaSlsGsB+ezvs1mNqodEAejm0hS7eeEu3e9GPoEu1fhUg4dtCJIKNyEumrg2r
	LaUoTFBFGVBYiR9BwIXe1fFlwMcTm0bN9mZsJ+OZc5K/7tBdjqu+em6hrYGeEx53
	Vmw4q11jqhO8QYVx1K074cecNvzn0EhkbuQ2N9JEgZmEQxmA+xVplBjS86vGOewA
	YVbQ0BvF1TItXXHPB5aM9qufpbezHR3wHA6hFsZ5dD4erDjj0xYHnvw++x3egtH6
	XX+9qw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj430uub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 14:42:31 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so19526785eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222550; x=1796827350; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o443dWc+BzCjVIdqsUl0UpaF/SY6kb4wZMFvpXquVBw=;
        b=iC4KSlkoffNrgcorIO70+02qVB5l7WapUq8ksrLqn6V4HMTImejYHRtljxPF0Z1zaJ
         0uqj83sGemD0H2E35uT9eIMQ9S3dRO8XY+0UPJ6e1UeBPcziuZD3Vi0pQ26MZz9fMVVJ
         UYICtYzI1Q2jvoLOjgst3ZQz+cEcQlVb/QPKn8wCxSfPTOsh1i43uSdXgWN9sCgbqTSl
         28yKLbqKA8uu3aGtUQH049blepM1/VsINQJf4rJg3J+rtL4TyOZ+8Mjb1htV+vNLjBvf
         FmxoZde/kqZJOmEnEJOyjJjfbF/Byd1PFwDEQMfAw4Xxxu8IRTao6A/lX/nuU0c3LZKS
         1mBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222550; x=1796827350;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o443dWc+BzCjVIdqsUl0UpaF/SY6kb4wZMFvpXquVBw=;
        b=OWo08hu7UM8uO5XpGmfOsySBD/rbI1TRpo6KodOBhaok4yGsISIZHH7PF80m6D58nd
         6lLEvGHNkiULWklXxYfWY75ifWUtEsrP1aiwYslawOm7Vd1HL7LuEYfHNL+HS8Nj0aJP
         6o0Um96TzMaN2i6lzSMpbqoe0OaWSKtI6eBxeUmRLzhI74WfZCeWzQueGBIO05oSzKek
         yzjLG15wnJMJ9dPpEhvF4e0qvPIImO37c9P+Yt259XbxpldQzcTiPR3jOPFCFaR3KV2z
         Bq//A+0DCKH1vPRKXHXf0zhYFdE+0L0/srryjQJvCn1MBxDvhhpGnZefMAmu77kcDGzd
         hDBw==
X-Forwarded-Encrypted: i=1; AL+hErEtKzIwlb+1JjcW/6wfxiQMl08l1ekFmz+EG/nPJWviPicJrsrpOE+wEKFjbjdq2p+aUOcU0B4ANXqd@vger.kernel.org
X-Gm-Message-State: APuU4Z8E0AEbNUTe9wzHArkiNYD79x+loHqhtl/PYQjXC8NDE9hvdOjc
	0yCMRhKYjaoBJXaxDrUsAjO3JvYcD3V0mAH7xRHapX+eQ7u+LvCjyconTNuaiQ7axL3U6ZzPUAw
	GTylpKb6yy5tk7CNJwO2/cZl6n8euk3uKLvDtsIw78rUsxc4X9PmcMrrObpoYNfjw
X-Gm-Gg: AZFdTZfIzgz22LImwGxv9dR/q9l4/VMNxgbmFMV2al4r6lGBjUNv+8XFrr7q/GVxwU8
	wqlIHbfFfVbTgHN5Wu0N292zAi2QYdvQSC3QtIDirDRMq3orRZHqTqBRRHa8QL0lXPv2fNs9xzi
	SnxCEK6D7fuXmTvuzFwGBTUeqZy9MumA5F79LZvn4aOkJNtJ5pPwumqN9AZKdiVj+Ir2MKP4pyR
	z1LfSGQKm+mQxZPsDDnhEe7I9N7Mtm9oFT88+er5X/M2BJ+sPvJgRd0lQMb6IH5I1kjUHc8K9Y/
	tX72ERkUspmy7Umh4aRtKJ6rgT16oFDJjAZbi6ND6DvPSr9Rl3jD7rRPGHLfVjakRDmqleMfjn0
	kfhjskWoqkoe8g/iY4BkbUnVHOoEVoUr7EwzWRMn/xd5leZzavvW25z6aR1cXcKZPCQOdpPJWxS
	DJcWjXY2rP8rLG/P5EQ8w4hXFYgyWIx93MgxT62eZbKcYh73ILCwSmDgi3Ug0=
X-Received: by 2002:a05:693c:88d4:20b0:386:a8de:2bfc with SMTP id 5a478bee46e88-386a8de2f67mr32077047eec.6.1796222550208;
        Wed, 02 Dec 2026 06:42:30 -0800 (PST)
X-Received: by 2002:a05:693c:88d4:20b0:386:a8de:2bfc with SMTP id 5a478bee46e88-386a8de2f67mr32077018eec.6.1796222549528;
        Wed, 02 Dec 2026 06:42:29 -0800 (PST)
Received: from hu-hangxian-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm147714345eec.10.2026.12.02.06.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:29 -0800 (PST)
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 06:42:23 -0800
Subject: [PATCH v26 2/4] arm64: dts: qcom: kaanapali: Add CCI controller
 nodes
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
Message-Id: <20261202-kaanapali-camss-v26-2-1b7285860a7d@oss.qualcomm.com>
References: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
In-Reply-To: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        jeyaprakash.soundrapandian@oss.qualcomm.com,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.1-dev-17221
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXyCRNq2nY/zfw
 Mdh6E2r1Ox1BzbXj60u5wiQKBi5BQ5QJFYMxE9mmm53mZ97AkpEVrwYKkBtyyHz1DKqJYFWErLq
 5OdxPYK/Clx9FBPqQYHJWfwHi4AHHgzGpLr9e6JNf6Uvv4+IW3VDYNMPBZtnyVD945b2SAFjC8I
 hYuJ6DcCbpr26Kfuc+C+4lyXL83Do6EZim8IcWqJUnyXPPhA/+NB74q/wSLaGCzrHHrdcc0BFei
 CZDCnsPx/de3S+J2xQLEYxbLpreadtRYaNIDcQZxo27/qhe6ESlWlP9o+s69M8P/O96DV05akfZ
 ajL15S5FOsMh0TvyIcuaK3aqmBtZKdLeJiK15OFDvnK9+UU+6WJ1CQUyKY4sMwnm/BNqW32ZNUL
 FgtiiQB5Xe8DXRo616kSaZWL2G54BBUzKSRjsn06xL+A8FUyBVm9dTR0ePPYxkWptIlFL38IA3S
 rLc5SLNOp6lqtBCh0SA==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b102e57 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=09nyjJ-fxQ_OzqxZyrIA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX+QCvqItLpE75
 eviwG92HYJMm4ZFjHFBb02wmn01xEqZzV7cwMo9LlCBaroq4tGdiA2NnmucfsBmySnY8KRQ7gvK
 k1hus12jc2rejwRs2G/THTTgerKHWoI=
X-Proofpoint-GUID: pk2QJYH1IsbuPdYTCYpAkfyL8m9Z3WYQ
X-Proofpoint-ORIG-GUID: pk2QJYH1IsbuPdYTCYpAkfyL8m9Z3WYQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020058

Add the three Camera Control Interface (CCI) controllers present on the
Kaanapali SoC. Each controller provides two I2C hosts used for camera
sensor control, so define the controller nodes and their pinctrl states.

The first bus has two CCI bus master pinouts:
cci_i2c_sda0 = gpio109
cci_i2c_scl0 = gpio110

cci_i2c_sda1 = gpio111
cci_i2c_scl1 = gpio112

The second bus has two CCI bus master pinouts:
cci_i2c_sda3 = gpio113
cci_i2c_scl3 = gpio114

cci_i2c_sda4 = gpio107
cci_i2c_scl4 = gpio160

The third bus has two CCI bus master pinouts:
cci_i2c_sda5 = gpio108
cci_i2c_scl5 = gpio149

cci_i2c_sda6 = gpio115
cci_i2c_scl6 = gpio116

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 303 ++++++++++++++++++++++++++++++++
 1 file changed, 303 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 807bca6d5bfa..382939c33915 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -3763,6 +3763,117 @@ camss_csiphy5_in_port: port@5 {
 			};
 		};
 
+		cci0: cci@941b000 {
+			compatible = "qcom,kaanapali-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941b000 0x0 0x1000>;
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
+			pinctrl-0 = <&cci0_i2c0_default &cci0_i2c1_default>;
+			pinctrl-1 = <&cci0_i2c0_sleep &cci0_i2c1_sleep>;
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
+		cci1: cci@941c000 {
+			compatible = "qcom,kaanapali-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941c000 0x0 0x1000>;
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
+			pinctrl-0 = <&cci1_i2c0_default &cci1_i2c1_default>;
+			pinctrl-1 = <&cci1_i2c0_sleep &cci1_i2c1_sleep>;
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
+		cci2: cci@941d000 {
+			compatible = "qcom,kaanapali-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941d000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 428 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_2_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci2_i2c0_default &cci2_i2c1_default>;
+			pinctrl-1 = <&cci2_i2c0_sleep &cci2_i2c1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci2_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci2_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		csiphy0: phy@9523000 {
 			compatible = "qcom,kaanapali-csi2-phy";
 			reg = <0x0 0x09523000 0x0 0x2000>;
@@ -4552,6 +4663,198 @@ tlmm: pinctrl@f100000 {
 			#interrupt-cells = <2>;
 			wakeup-parent = <&pdc>;
 
+			cci0_i2c0_default: cci0-i2c0-default-state {
+				scl-pins {
+					pins = "gpio110";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio109";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_i2c0_sleep: cci0-i2c0-sleep-state {
+				scl-pins {
+					pins = "gpio110";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio109";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_i2c1_default: cci0-i2c1-default-state {
+				scl-pins {
+					pins = "gpio112";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio111";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_i2c1_sleep: cci0-i2c1-sleep-state {
+				scl-pins {
+					pins = "gpio112";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio111";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_i2c0_default: cci1-i2c0-default-state {
+				scl-pins {
+					pins = "gpio114";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio113";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_i2c0_sleep: cci1-i2c0-sleep-state {
+				scl-pins {
+					pins = "gpio114";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio113";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_i2c1_default: cci1-i2c1-default-state {
+				scl-pins {
+					pins = "gpio160";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio107";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_i2c1_sleep: cci1-i2c1-sleep-state {
+				scl-pins {
+					pins = "gpio160";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio107";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci2_i2c0_default: cci2-i2c0-default-state {
+				scl-pins {
+					pins = "gpio149";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio108";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci2_i2c0_sleep: cci2-i2c0-sleep-state {
+				scl-pins {
+					pins = "gpio149";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio108";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci2_i2c1_default: cci2-i2c1-default-state {
+				scl-pins {
+					pins = "gpio116";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio115";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci2_i2c1_sleep: cci2-i2c1-sleep-state {
+				scl-pins {
+					pins = "gpio116";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio115";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
 			hub_i2c0_data_clk: hub-i2c0-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio66", "gpio67";

-- 
2.34.1

