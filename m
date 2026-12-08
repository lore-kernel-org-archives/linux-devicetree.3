Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725465;
	b=KJf3qGCieVeKW3F3ZnAgTPgKgeWXtDtsRPZhJqHll1rVMVoyQz3ogZdxsHdMalhTa4kC
	 Dj6d8Uq5gz3IxjE5rqW6Lj56/SZfI2alXhC0SJPpZiB/BfeKuPxQ5k062SCHweQz7UX+S
	 UEXqvZazvCqjrYiNm3y30QhG+1MYp/khJPaWAjp5vNY42kF4y56JIA0s1HFfLUg3VGPDM
	 o1OhRtZTd4EJSp/GCXhzNWJU8LPnYvGRtxBWsATA/M8mb7C2nBvaRpp54dNVLRRLce3aZ
	 LwufgyebupYcutEBQFCqkUMM2vviaUmvq0f11/JgpBHofy0jO/pO0p2rmQAFVJtg3AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725465;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cKOEWjc4+gfeuelQg3/68dT0PG1c+Sw4p+EWTVEDmVg=;
	b=Jk+e5V/sl88WRJaIaT0PttYNYMkhDi7TLK9xCxVOJ+67QUOienfSk3P/TcaxMHhyWIdF
	 LxVJd7WOarVkeC3cOlBBCskdUbgZZ9bAprB+USiYzjL/pW5FmNB6/Oqm0S8mWv+SCowxZ
	 /jB9WuB+Bs/HE137ksQ3Vbh/kB9TShCNWBj9k3t41z0RivCYhV4wI5i+RTVOrP8DOMgVD
	 5kfP7M+Xzwhf+OmJGni1Qf7oKQHAkFXdzEJyko/R88niaWwrZ7oNU+nU5YOnYNQRcKW08
	 BVSz3bUNxTYqz94sq3XTKGUWgGLf/UqcTY7Motq7FgShlWR72ddwuDmzbz6IKnycAwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWDHv+j8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yfkj817G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9919606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9919606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWDHv+j8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yfkj817G
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87ovwO2448699
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:24:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cKOEWjc4+gfeuelQg3/68dT0PG1c+Sw4p+EWTVEDmVg=; b=LWDHv+j8+aRaFsOP
	wYOsP5ZyV8FKAcBqRM+1itAjYQVdtari10237js5pa0SU3vvu0/jnTpO/ApgzKwn
	vAYuLOmp7Ps7hfX24qnOsy0RfKPBVaBENL+bhlIhmbRgdU5L6dA4KWuTW8/FkcB6
	co5Ll89hg4x/PQZGvKMdcO0hevnDF7JuCIjOqAJ0pbc9MJJt6vdNdLWZgvDVcCOL
	KbNUl6t1v33+nY6yDABHFV1UN0SqiP2n+t1xcV/k/vEJTulzc1leTOndqXkzi00L
	EAed6/E7GST3cFARBVBWxIpmXpMq/loqgUHodYB1GGv7VJO14s1lKISE97XmXubp
	GoKx/w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68jrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:24:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e411381aeso74125431cf.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725463; x=1797330263; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKOEWjc4+gfeuelQg3/68dT0PG1c+Sw4p+EWTVEDmVg=;
        b=Yfkj817G7xa9iDcEINIa/VeeQLi36v9HcUTsh5aUwsjZw+m7n44Hxz9MwQNC1OBAMe
         2c1xMHVdCtnZNTanQ56dXPiZBmZb0gmhTaN6793ndTfE86l6cqJ23ifgDkkePQ3BnI1I
         pzdiFtv3ODMaZVz7xc1xluY+DwnqB9J3kqE1GhUxwe18psSOnJTL1+CihVCi9+QQ4N5/
         9VX8j77CEBkYojBg0ZuONJW9fdcW2a1PUQWb5qh8lb2liW+wV9o3LJLNU53ox2fc+Lpg
         Lvx25Yo/XxB573MKg/BsVyTWS5XBgCsGkfL8Nw5i31sKAUcE+pmdtvYrx5hc4OXYhSPf
         VQgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725463; x=1797330263;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKOEWjc4+gfeuelQg3/68dT0PG1c+Sw4p+EWTVEDmVg=;
        b=HjLfk8lQWpUlOU8+4nLHfQUBb70f3f2Eqez7yVDa9Kih95wGMso43Jvb/3/O6CDJYB
         EzFji8fh34zrG4diI0EPERzGM2Z71GSCNhRPmqhNATSWLpVglcpLXxPQwzef28JJ0QxR
         AggIVyY5OFhZAqFJabFOzNGaw3OJsvcU+RPz/4xeQq16N/fsbKC1FAK7rH2p2zfB3buk
         QhmD+n8khZB/RPyYwhy+QPLOxnS3TDeYw3SdcFFPvCyRN88OoMtguiiBOAumIyvSgqmk
         f8Hvu9qzYe9d1Ax6UqdGp6qLGUJzaOfQbmYbHyos2nnsEa9YBmV+41Yq7lGyHtS1AU2v
         SKrA==
X-Forwarded-Encrypted: i=1; AL+hErEzImzhxuH6UHAilq+DYsc3NcEFCyX7KTu44yoPzI64ErxTH1RrUzldOFGTML7TUEvodx699xow7Dxj@vger.kernel.org
X-Gm-Message-State: APuU4Z9aBW7venoiD6KZGRi91jPTVkG7dAKI0G84pyofIOykGGstnTU8
	ofK9BJZ5SWIzfPzTY4EmADRB1Ez9rUwzP1l9nupeUK5FS+lNom2CATeOQLyI/wvPRomIvpp8XJ+
	PCw/jrmIxs3hfdrz6VAdXkPhG8TCaBO9VByL9YrKrH2g0gn9g0mHb5OfdQPeKuJWa
X-Gm-Gg: AZFdTZe58OTFLDo2/vr4o+xPTWsgo1CkODaS1awbu1XaryhdwBTSpIIcE9t5Y7doRvb
	fqKBKhAY956hDL18m44e9hx2YARqgWOgqosYW+ikU+aN7V+kNXbDkfFXkOv5WEMECCs4V5ThTYE
	7hc4cQoaWItLFaKBCFPB8I+xZ88KUbYHYevcwpnJYK7/8Xv93t3YY9rRq3/aZfAP0HK8+VBjJUA
	/P78Pv/nVq6PjpGNxNnTAPilsX41Ar4tZCAPQA9I0ylRMhT10eoPpTk2t53KZKnrvK9Gil3DkOZ
	dYeSgkjz8Cpi6KfBVko1PfKk5vPWkvUwG+1JhX1f8qizys/pLrTDoDgOHB6tMoZwWj6hOPNccvF
	DZmgnzDlCLQ5oRVBMDR3qZMhfwMeKIiXJ5rGaKh618m3/QckUtEqrKC7iHM70BsFjEUmpGzoXGP
	vKXeyKgLPUdK0obRN3dXsGzyigB65/226o6tqiTm5cuw==
X-Received: by 2002:a05:622a:138d:b0:537:f05d:abef with SMTP id d75a77b69052e-55e38d79538mr195944321cf.54.1796725463315;
        Tue, 08 Dec 2026 02:24:23 -0800 (PST)
X-Received: by 2002:a05:622a:138d:b0:537:f05d:abef with SMTP id d75a77b69052e-55e38d79538mr195944091cf.54.1796725462845;
        Tue, 08 Dec 2026 02:24:22 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:22 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:51 +0800
Subject: [PATCH v4 01/10] arm64: dts: qcom: x1e80100: Add CCI definitions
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
Message-Id: <20261208-hamoa_evk-v4-1-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=5345;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=QiytpKJYjCaS6tORqFpNNlWXx4uyclm68Qn42fZ46cY=;
 b=03Uxne6biJruPBATEBABjQ7DsDRjImD30d8q/jCX7hWggQx2HVVRIfW5U7D7VO2v6nEtjQkTA
 C0uVkQ979bkDdYZQGtMb0yptHB1F+ni7fG5wjzRB8kUbXYzGpJhZAQY
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-ORIG-GUID: 0Sv7HuYKw-YVf3eld7dv1PnTkBhhvW_G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX/PtVX1pQgS9v
 mZWHiD++x3RVLxxyyeNpr3jQs7XHbf+ZCgrgLZiUNHGxfwVArICKn6XPApEqoAHxr2akhNfCS9C
 gHDXigeSDFU6Mc9i0YfS2Z2i0uTm77E=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17dad8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8
 a=WmOiiMwesccOjK8bHr0A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX6zthoT7s0Erk
 jXnWox0DeHnylA1S+0fJZxvDtU1HFW39ZEHV0Qm6xWZZAzNEJtojus94uxoHgY3Yg8QqQURHmVy
 OiDpcOIfe5snka2ieqbh2jcMZfSp01diHkLu1vFv/lopwHTl8lKnIlRnpRw5W9mC1FvFizkxZJA
 wn1mcQpdC+J4l+Ejj2WJdi7OnwmwrVbpj1f7ZLcIrrMSctMTQLMSXlQS8CayI/Gc+LsVppoPPUE
 Gq9uJEgvipYLIdws6hYdB+RmGXxNGnIKxz/RXe+wIeMm5gn4Cx5UCvfr4zlVaUfzlEhgZoSD9iY
 Y5+ynaLgz97jTFvklLLHzM1qU5gLNJqQzo1Uo+JnPfeeJfV8KC2+ga19eCVmi/Y2Wno6t/1KgC6
 cjREcKLasc2pSKhOIYS65DSr9QlMrH6AgPXCbo72UuKZ/XfxeqQ8kWGvn2M6kvt+0ZSvGF5rkeB
 dJYqz+GJrO3lM2oxlJg==
X-Proofpoint-GUID: 0Sv7HuYKw-YVf3eld7dv1PnTkBhhvW_G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080034

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

Add in two CCI buses.

One bus has two CCI bus master pinouts:
cci_i2c_sda0 = gpio101
cci_i2c_scl0 = gpio102

cci_i2c_sda1 = gpio103
cci_i2c_scl1 = gpio104

The second bus has two CCI bus master pinouts:
cci_i2c_sda2 = gpio105
cci_i2c_scl2 = gpio106

aon_cci_i2c_sda3 = gpio235
aon_cci_i2c_scl3 = gpio236

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
[wenmeng: use bias-disable for CCI pins]
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 150 ++++++++++++++++++++++++++++++++++++
 1 file changed, 150 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e8394522471484bfecfd54af05dba036bd2..bccc5781a76a5983c44a174d71e17d2ab848bbff 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -5745,6 +5745,84 @@ videocc: clock-controller@aaf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		cci0: cci@ac15000 {
+			compatible = "qcom,x1e80100-cci", "qcom,msm8996-cci";
+			reg = <0 0x0ac15000 0 0x1000>;
+
+			interrupts = <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "camnoc_axi",
+				      "cpas_ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci0_default>;
+			pinctrl-1 = <&cci0_sleep>;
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
+		cci1: cci@ac16000 {
+			compatible = "qcom,x1e80100-cci", "qcom,msm8996-cci";
+			reg = <0 0x0ac16000 0 0x1000>;
+
+			interrupts = <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "camnoc_axi",
+				      "cpas_ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci1_default>;
+			pinctrl-1 = <&cci1_sleep>;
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
 		camcc: clock-controller@ade0000 {
 			compatible = "qcom,x1e80100-camcc";
 			reg = <0x0 0x0ade0000 0x0 0x20000>;
@@ -6342,6 +6420,78 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 239>;
 			wakeup-parent = <&pdc>;
 
+			cci0_default: cci0-default-state {
+				cci0_i2c0_default: cci0-i2c0-default-pins {
+					/* cci_i2c_sda0, cci_i2c_scl0 */
+					pins = "gpio101", "gpio102";
+					function = "cci_i2c";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				cci0_i2c1_default: cci0-i2c1-default-pins {
+					/* cci_i2c_sda1, cci_i2c_scl1 */
+					pins = "gpio103", "gpio104";
+					function = "cci_i2c";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_sleep: cci0-sleep-state {
+				cci0_i2c0_sleep: cci0-i2c0-sleep-pins {
+					/* cci_i2c_sda0, cci_i2c_scl0 */
+					pins = "gpio101", "gpio102";
+					function = "cci_i2c";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				cci0_i2c1_sleep: cci0-i2c1-sleep-pins {
+					/* cci_i2c_sda1, cci_i2c_scl1 */
+					pins = "gpio103", "gpio104";
+					function = "cci_i2c";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_default: cci1-default-state {
+				cci1_i2c0_default: cci1-i2c0-default-pins {
+					/* cci_i2c_sda2, cci_i2c_scl2 */
+					pins = "gpio105", "gpio106";
+					function = "cci_i2c";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				cci1_i2c1_default: cci1-i2c1-default-pins {
+					/* aon_cci_i2c_sda3, aon_cci_i2c_scl3 */
+					pins = "gpio235", "gpio236";
+					function = "aon_cci";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_sleep: cci1-sleep-state {
+				cci1_i2c0_sleep: cci1-i2c0-sleep-pins {
+					/* cci_i2c_sda2, cci_i2c_scl2 */
+					pins = "gpio105", "gpio106";
+					function = "cci_i2c";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				cci1_i2c1_sleep: cci1-i2c1-sleep-pins {
+					/* aon_cci_i2c_sda3, aon_cci_i2c_scl3 */
+					pins = "gpio235", "gpio236";
+					function = "aon_cci";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
 			edp0_hpd_default: edp0-hpd-default-state {
 				pins = "gpio119";
 				function = "edp0_hot";

-- 
2.34.1

