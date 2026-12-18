Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603450;
	b=nOv8yf4k+h2+uJNFfLtIgxY+w/hb/j7eDyIXPcMskT53gL4KBAvs9EVhtbqGsurnerqL
	 t3YQQKmpe3pFE7+CNC1dm+l6QTebKsce1gAfc3yFHJuuXFvcX/S9nsfkzBZJFJjjpeU0q
	 xIVu83eEiMYgfHtjO22RbzTcb7jzgIrgO0nShlvy2LEq2tbEODbgNOuSG+Mg7Odstph04
	 lpm9dTsWF72Zn2X0AFf27xNxNt5TJg5VoGOuXNWvKUbcSdrh90qO5CQHkTXIqxZC6dwJv
	 ejU/7gIUUhuLozTQ9V8T3JotOpPQ3erPJKoxSIzZmnCeo8VqayhvZ0akP62TefUstFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
	b=m1jo/GACy2+KNylzViGOFTCPUsivbShCQcui1Q82LTAY0XgCClsPxgaOLuRcYNc05wZV
	 aVn0ggE54BV/l5UQfTmKwxn05li34GlbF0aBF5A0a221ZgtRJ/V+Syfq57/J2u51Wbaxs
	 oQnNhStnXB81TWhuZZ9QyI3x5sQFGBilA99/i1fUZYMKlOq36NCnjcDFseyq2busvuSaJ
	 zLcoj08FBkaUnr4oCUOlgMpAoinyIXwpo0JQxSbmT9fkBEnNeyKVQ/C3HsGOr0EwQwvLA
	 h3WoisB2ErMqcqJZR4DHZ8Xs28oZ7cZuKnuH5CmQrXg7pR32jZA0vLacZ1goWIB1lpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDPsj74E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnInnSmd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA836606A68E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA836606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDPsj74E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnInnSmd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICS3Lw1633332
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Qu8KcTVqZ+y
	hZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=; b=UDPsj74EyhhXAdU2sL6NEAqlA9Q
	CS+C7yr2VjdVqPQrLsh5+Ucr7bHso/VmeNLuT8Tncg0aG3oaTqpRQ6B0dPR3BrJE
	CqONAvhXhHe2ZbBV4wcYoWNYt/25/bYuq/ADtJ2r7+N9UUs9VzuWomUdvybjIcwk
	nYcb8w692cOqSTR/Q/yyiB5C5mQlij2spq+NggsAzAU9Cr2MqZVNyGcqo56Ubj9Y
	jbyRWFqs8zaWgimJraI9WMy3rRB6JNW41JbM8rEhWDj/LPgAwsiTcptbIZIsR+Er
	FE+Vo2YxdBz4w9x7FJG6iZwigmw2BbGvCxdmTwtVaktVxAcroEyGJNwQRaA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3rd7c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:29 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a187274d2eso1556546241.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603448; x=1798208248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
        b=XnInnSmdDv1rIs18Eg01tk++S7+/dv0zoSpcTWgBW+ngNjz0uRjvUt3v+5hPngAcMs
         FhNqZZMEYSztxLVg/jjVqlfdzEKutxv37jOw4zLxR8Zgw87e5FWWsIo5xMNJi/RPtalb
         gaFDDYDlHNpLzr5dyElF1VXMj6WUXrIivTE2/mzG3uqcJnVbBP6NYPD2Vy3d7R3xYcYS
         TgbHYD9u5qiTBty+ohyGg1KkcvXy31JiBS8jsxNrB0CiT2/FH7JTpbPrbXZAwm4vhQSZ
         pNcVna6BE2YqTssyENw9kxovJQImr2VbTC3Q4DexKMTcdFlHSd5mXowpQvD650tZYeSC
         RIdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603448; x=1798208248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
        b=h7U4eudXRHEXYy8I2Pov1TjHWCUFJRertdg8NYYMk5q+VFu4agXvM9m/O3ZyYXMseJ
         64AC5szZPdBhmHnkjZX+teJ1Wj6x0S6TVgy5uEPAu4BxTjfsKF+BC+Bd8wBB04Pcp1i3
         3hPe5e37qmJ6geBYhPINsR4qwtDD1SBDeJ3MJhVqwQOorJZQEEiQnXpRW+FT1vtlat6z
         yzFGtKXktz4SdX7T/gqDetFWof0P8ojb3YRW1KG67E/lmpFl3QIwN4NW4lov7MvOYs6e
         DPmtDqgIeUJm7KrRdQUn5VHaYMNQpqHp5ZsoG2h9FTF2K/R6FCowT3thd7Lfz0sEIyEb
         iNcw==
X-Forwarded-Encrypted: i=1; AL+hErGh2bG30Xj1smdJv8sHK0w7kykmAmPRx6l10vf1rKL6KRSLht6EGdcA3Ggu13IH4fO1+NyOo8sZqO8c@vger.kernel.org
X-Gm-Message-State: AB4q+uECK0aqX295XqeLQXfbQl9yfXDnX5lOyBE8g8TWm9otJi0Fzmrt
	V+HSOExrwX+RJMhPu6jAKh4zbthVsmQXXhu6pigQ8iZV7r4YbG0L8nBQ+ca9RLdbCSFE84EMJtH
	oQ0s511dDVK1v76GUOn3Pt02muEUU5cuUjuNWrniwdRxy61TckfgRLJfhBNhW1eos
X-Gm-Gg: AZFdTZfbhqUqwbQ/MhzcTc/iaAx2Nh7j9nCCZtP9PCJtPyjtQm9JF7tGIZbU+KqhJTI
	ehB6JnNGAqs4FlHDOdZuBP7X1XEXUuL9TasIspeDYlyhQu21WlF6BiIoS6hsxUT/1gGgywSfFRs
	WNs/4cvtPMxbLf9jyE8PKa8UplTBP3ia8F2qN9H4oWk+xqLY6mYikVEq5KVC6kf1fWDHJe+fVTY
	BIhiOpOyyfEfCwPLAVvLeLxqYiryoJ4y74m35w9bUM/dWqLidJvHlQ5qC1YYbO/73FMyuDlYSyq
	f5SHQ4Uq1wgZoHzFuJUVS8qaKMuo8AQZWkBXy/6ei9IL5yWEKHsl13TbtaViJtZ45n+yUDIyw7l
	oS/UfLYsCV536sEaNcKT6+IIl3Igu5EnIZo+dwTWUBk/WTC2Vf3D+7tQgf256SrjpJ8UVceeLT0
	fyAk9n2Gy6
X-Received: by 2002:a05:6102:5806:b0:7db:7f61:7b7 with SMTP id ada2fe7eead31-7dd7d252fa9mr947302137.37.1797603448260;
        Fri, 18 Dec 2026 06:17:28 -0800 (PST)
X-Received: by 2002:a05:6102:5806:b0:7db:7f61:7b7 with SMTP id ada2fe7eead31-7dd7d252fa9mr947257137.37.1797603447758;
        Fri, 18 Dec 2026 06:17:27 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:26 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v3 09/10] arm64: dts: qcom: sc7280: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:03 +0200
Message-Id: <20261218141704.3506896-10-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: l_ez0VPLbxafYKwS3ctuV0vrmrFYZ8AZ
X-Proofpoint-GUID: l_ez0VPLbxafYKwS3ctuV0vrmrFYZ8AZ
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b254079 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=fx3xC-Cc4u6Mp8KCQTEA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX/pD16S1rV8qe
 XogPmgamGE9R0Op+CcifqUchZ/MSA9MajSjpxdkZRp+CmDdYxYhvxKEz26YtadXeUGPbsu06U4C
 LbapYPbdJuBHWhF/kBKdoODp9cpTBJCdtltpC2dKeOXD0SGeFsM3nL4WadE2+8vlLiH7gCcCnuj
 77dgDzEkPFiVnPeJv7gqo/iLWY8VspB2/czaZUp6NipHIx/6fnh2D2vYcgFIzkTJ8rMD3sxHAMS
 YmstI4QAmyQPfAOh+UN3vzT1WYEh1OlTcfBwhphna5wIH+WVys0i9h3VA+6fQ15mZdwI94sSBMx
 Vy3MwPhm/7BhNg7Ms7/LGg6JldcXMwqL0cbr+av8BVju+egtJ0M7P+UI1mNneJKGrgHfTpl27fs
 0uaEsUjaJGc4Jp5fOfSC7EEGwqvH/FqhfdAU/t8bjRSaAcZmHnucyGJp49Qyv6HHR8u+KT6Q+yh
 /vBut19HzxdLDStgPFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXzDbuiA/HPN3e
 LInfo9hGzn4SodQqNGAL3LSspVGD8bsHpOAR6LwM6Gy8JekzMPqFz8Rx5+aC9r1oTnnIIyuzTbO
 SOy1iq7KMHZKmlwjZC0CEV6K34oQzsk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e..a15f6d5c4e0c 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5184,6 +5184,65 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		cam_icc: interconnect@ac9f000 {
+			compatible = "qcom,sc7280-camicc";
+			reg = <0 0x0ac9f000 0 0x10000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "ahb",
+				      "axi";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SC7280_CX>;
+			power-domain-names = "top", "cx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &cnoc2 SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			status = "disabled";
+
+			cam_icc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-240000000 {
+					opp-hz = /bits/ 64 <240000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+
+				opp-320000000 {
+					opp-hz = /bits/ 64 <320000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+				};
+
+				opp-480000000 {
+					opp-hz = /bits/ 64 <480000000>;
+					required-opps = <&rpmhpd_opp_turbo>;
+				};
+			};
+		};
+
 		camss: isp@acb3000 {
 			compatible = "qcom,sc7280-camss";
 
-- 
2.34.1

