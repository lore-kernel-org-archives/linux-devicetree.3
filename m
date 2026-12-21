Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833789;
	b=DLTSx6btXUBVs9XdEjDaSmiOvO0opFavrnYI+YOoWWVMwX5wD0YYzJDmDVGgMU5ogtMt
	 R74CFiOF0viap6H22j/f715h0LLMV28lXBF767hO5bqhUbWTf6Y7ZY10aVitPSBDWy4Fy
	 wSA6qfpy/vmk75gFDyLvHgKKRmZFWtO5+wkVGDC3zq6aFnaM31ARvrj0Ary0pkXNB8rtc
	 qN0AZjqs5NYFrYFWto2jLO2aA7hOfDU02kpAo2BOWJKbifGwJL0AWpTx64LfZ1zZKKqrl
	 PTTrZP6i1trk+/QIzfy2fQpkmYz+T8j10SPKupefj4g9AStla2vx+QtfRLjHck/V3uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
	b=jzu1lWYPx+YjDxmNplFsX96b6zojoc7GppNPzR+cRbS1IWCL64IGPu9g78DQ8BrCc3+5
	 q2T93Of1RdLYZG62oY3N34HbuRgqUCSb7MQuIl5zwuHX6fLKUoOSbfVcON39lbU9pj8iy
	 gdZUW18eE62ri/ixS5hfMZvDrJB2kLt664ajBsyNJNSvTD9nXumNB/ZM2exKAuqsohQ7o
	 g9HmcOguZMZw1NCnbuhAVgpd55XPjUQ6I1M8Vu5Xlk5yU0IAvJrrYyIKxVZAtCIT6YGd4
	 KxaI6/AsQV3wd3Sc//kz3g/wnGNg3xHXYo+le/cOiVR3Vfm+saSSomnk5pxJK/xuJzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqicViHN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDogwpEf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1370606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1370606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqicViHN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDogwpEf
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aYE62309276
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=; b=DqicViHNU1C4KbgU
	wOkPDlF+Mi4MExTlBNXKmkq87r9vREw4MKQkfM/KZNhFJY85Z1kwCbz5m3LtdKrf
	wm2qcwXI4wLsbqhD0ad6QZse+JXaqcYxEB2WdDi6JfqE0H5AkP2zLgmPHo0iO4Vx
	JBQbEumJB5eWboPrwKNSOduqJlLwXw6tAQqB5s2kc0t1WWq3TGYiLXeXIfAjvnah
	OL/gKRU4inDQSfpTTKtlPv1QHvZUZpJqs2o9RtA06s8p4OESXA+xGX+AejmxRZiD
	gt8S7ajaQbQRmw+dMWgewSHDVW7ZqOyWmF8D8vS7Ogz8T1X8H4Nbps45yifKbP5S
	psnl0A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmew9sa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso3140317a91.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833787; x=1798438587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
        b=ZDogwpEfOOdBGOP06Eec/xcHZUtPLxgfKiIrdJ7XRuNHyOOLDT15exlSrmZz0CNjfv
         8rXoiaBT54POBbL+hyvhV4cGSoUeae5FFvnQ4yKpk/wA+UUsR2ZnJbcri69fkzgfQI1t
         EAbfoOzWSsNjbZ5CL/mP2bnSOOEOaQjVOSsVBUufHehQmsbvQY1uoiyRYzjqZyX+4j5V
         5ALaAXnfpgx2nMMUDPRV/rqkP5mYXUZho/xNQ1fu0ccCwAr0GC2feezSwOITRzTJvSRi
         3Q70T3ZOV7wYnwiHTKQYIsJ0mS8e4KYjtR/u8vaKlu4PZSxXpQW12dPrLMy7/afaR0Rl
         94Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833787; x=1798438587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
        b=Dov/n0I5BKP1g7mRsjLk4WMJ8iBTheKA7qadK4jx4Jyn88GiiEgWGSfDZkI1p+iUoR
         pKDB4btUpQ2TtVNmNdusDb1CHBYT022nloagZTCmF0aoXSLl5AYpvXnHpXPtY2AYeaZe
         g5Xv6eE/Sen4Obd5s2BdWJdAm3/h+P2sYrSEe1NfxPb93Zw4pPlk+8nGqFSsaJ7jJT8d
         7io4zXuUQaxbXudxPFneE1zVaCPXY7YXlghz7qS8CR1W9+SQEk25pY/ENfFrBUprJg3L
         whNh9/VZIPy8fWDyWYOSC3DR0xwIQ0jLEGaw9a94dAFLo5j3ghjK4exejpSj7N1HdddE
         tvbA==
X-Forwarded-Encrypted: i=1; AL+hErH6NThsSkTewc9IDwc1JCWckG9ICxwIuOT0h8U/mR1azfd2OeZnp6v7BAw9xrbB1hgMTeK1dpHZhHFW@vger.kernel.org
X-Gm-Message-State: AB4q+uGELatK7FHHb8HYBLju+SpmFKHgIKiWknnJKcSistpVRvrRKVTD
	1eSLHq4tLk+4oFdMPQdZCjxGYiMFab+kTmK8dDTfnveyQjjPY0dcrikBCYwvOTnALubnX/WG4kH
	nP5rB5Grdxz9o8/cEIdOULt0KwfLp5r1HJtqk0K32/S/3iXgC2Rg3h+6WKuW6+7dknxMUDL8j
X-Gm-Gg: AZFdTZdIBCCu00/f/DXBpYgpwGYfo/2Uq44lq5qxWGze7YMOawTy2zttcnC6THVC6kY
	V7xGv2jy4BT4l8ZR5LtuaTH1RvEDwJKd8o07ELf7fk7tBLZwbIea57+N0Xq8FBUJC39c0vZtYtW
	aF0di/KgxpwyRjuF3fPtdPPmLlmqoZcpaqEfCWpSMGu2eZ6z0YlfRi+4SkrYC7ebMFX8PbS5eMY
	K8L2S/HdkfBgpKg6zhyISADgpD2XSm7CY9sgVq7BsWr5Z0w4LFZ3byH/RE7eTuAbgEX7uQgQQw7
	U6PFB5or7VxeiR3SOAqCAL9XAldhsGP9E4gYOKmbgnJzsBpGDq5diJcA7ceNR2JD+p1U3b/BI6g
	1G4oc9agdIqabY+J1Pq/wNo+jESDRZ8IZU4v3ksfbsxM+USq/CxQry1kWdGgwhoraz22iNq11VU
	uC9OqrxE/Z
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f58cfeca5emr44197475ad.73.1797833787407;
        Sun, 20 Dec 2026 22:16:27 -0800 (PST)
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f58cfeca5emr44197205ad.73.1797833786880;
        Sun, 20 Dec 2026 22:16:26 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:26 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:10 +0530
Subject: [PATCH v4 12/14] arm64: dts: qcom: kaanapali: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-12-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-GUID: W8jS4yPxLWxVihMJFGay2-8Gx4k6jRlB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX8TFD2vfbf80X
 9NqCRSBcj95G7jJ9cRhiPnQQ6J3/p8YE0Q0KqimVQZBSyf5KNNF8DWX8UQXh6cWUXcUO0agpGPQ
 FpwMr2SviXkWliPA/9re14hhjVM1lSb4yVVsoMIICwjQY3aBQJPWsLS/G6akEw6q594rbcfloaC
 j3FIA2hbSW8v5hr7Vchp8EA43hDZjFKh3+WQ2yY68PxYLys7ZBXvija6Nsco+Hls00d5iuJKH5f
 +5OV9rApw2UPjTKP7GlciHUGz8PcdxLLrFYyyZr68xi5JrHVJN66LhT3TMNSnwG7yn0aT1H9wCW
 +taWR66k7l8sh3tNr3wlAuOgA0nalNfgnSzmyaziPa5UopWFyoB9kdNfX7gFHsk+38YwSamZJpr
 hWjhUzNwDySKsEv36rCFZq9QO21dktyJZMcGDjWcoep2p3wsHqKPi0CxS88aIiJbEtNzxo7M1vE
 AkUhEbHeFXmtSqoUsaw==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b28c43c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: W8jS4yPxLWxVihMJFGay2-8Gx4k6jRlB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX53SXjiWycZIz
 ttE8KP7guu2WsPQHH8sBLdYXcDaV9BIGnOqJGA12cxugZKvBCcAld6NUqoylNQkck95zKpFIlUT
 Wd3+1h3ypHJetaemd3kRsYn6Qznu5Pw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Kaanapali.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a1b02503e3c56bbae85c764629535..9c90ef409ed4cc64fbad8e4d84c6e48f31698c1f 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -3549,6 +3549,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,kaanapali-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_hsphy: phy@88e3000 {
 			compatible = "qcom,kaanapali-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -4998,6 +5012,13 @@ qup_i2c4_data_clk: qup-i2c4-data-clk-state {
 				bias-pull-up;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c5_data_clk: qup-i2c5-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

