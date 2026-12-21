Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833744;
	b=fpOp2toMO29gGls0pl5H30GNSUQGF+FhqVvLP091N1EYpXqFmstoeulT5pSNJcizhYr0
	 4btgu7BhF4cIPmzQ+OLAlVKHnFZnbJ0E7OYXXtg4koPay90k+8AkfA+7C4jFG3PnZJ/8d
	 9bGdja9pQSpIR3jyszoInl+w1PMCFyRUq0Bbpw3V60Qzi2XorIjnz7K2JbKOnZsOfHc8B
	 fcQ+arRtYiUF05GzZw5IzeJsXFFDoQT5ADOHb30aDrXof6b1Evbm+C77r6zaPZWZw+1FO
	 AS+iU5ty0OFVnmLbwMJ5MvXwhc7IVmidmNiRuUw5xcfu3V8ppE1WdodEPi7JS1ySpAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
	b=RieyiaPlNjehIIqwxLCWomhOGh+xdPw3zhoKu0c77Qt8baaMZU+YQeDDNd+8ydAAaaDq
	 V3jAzPUgVYDqW4hQ3lS/+iQY9okhqT5v1UUeACyc+BfDT+QDSC0iJaGRITVXTAH+CeGnn
	 f5God1R0nuEEveNBQAtNGKpfghxd4vdMsTATNd361c0E9TTcFSVseOasdn2Tl3U62I5fX
	 GTvije9f3tMzzZBS3GJAGVuXkRCQrUIw1X/2pByFytlBx/0V1M58Ux89mTvHTLo9IDjdb
	 07NsFhCloF5DPllre7/OZMJpic/nKazg63OuO2YSSbjNVhEJ9/krGnMsA3P/FWNpTHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFLHViKV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ4ZRNcd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA8E606A338
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA8E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFLHViKV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ4ZRNcd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aYDv2309276
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=; b=oFLHViKVzoplXH+q
	q7iz3YGUIAnb46vwUHBkxMit3opJDlgBR7/ZgRUR7AUFVcU4PNous4OpT/A99JSZ
	LkzAJpZeOdCe1LK8XBXKC4glrW8uDcnrELoBJOH4cKDfkNDZXYQxchLIOhbopiVt
	QH+8diEkgoseVX8zxdAnSJSVvP364wVfmu3J+ZBmB/pPF546Qs4eCzNCzNIbOlpm
	kKgbOLf3nG2OWYnx0KgtFVHL6kgFXi2R6UFrLsWBCM31w0UQ9RLh7uSjLYV/5ckP
	GyDE2F1324nKZLZ+goelCTzNNzPzqxsEdi/qsfx3vcNfYm077hIy2ipq2qfYbaLJ
	K7pjEQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmew9n1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f56acfa90eso29255195ad.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833742; x=1798438542; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
        b=UJ4ZRNcd0LOP4v1YC6fVBzE8UqhsFNpPyTyDcNymsBMDwnVZ2w0kFWAZ3w9Fh0iBah
         xvuhjkACwPBCisqRsA96PZ1I6NVq3zPubgv6aGQYRdppiAPBl12JSZs0cjefzrdCbExW
         dAESvqGIWwoJj0JeNECsXdAKGWEpZ9FoksDA9P2zWb8w2SrWg2WWf8AQ2/HNCZl2dpL0
         NJoNEXYhiyGjFmAbfW2WTFE9IgTkfDsF8xQUGzRcnTkJvUawJ9FsoX5W3WxzI+/2PdGH
         oLDdS1OT+Mui1niTKNp97DvWnFz1NAeveIZDZY2C2SVnJpnlfNULRwUqSnIc2iSRHjsN
         54oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833742; x=1798438542;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
        b=geQmWX4p/i8sddXY8FD0iYmseQ9Ig8WA6b6flPWiYCx1DOCiiLH5zypTdQncHOVikt
         CwolqWpZScJJU6pKqUAcX45eaXcAOAY5l5ZHi3a/VEc0MYybnV4HuRq0NsvFt1SIdWw4
         1er8AhXX6LWrcanDQ3HdViAUslVSWEoU7B76vGG0fQptDBh0UmJ4p+d0u2vgL6EWpg1O
         AH3injxiohXAKEQa9QeGLy4obY6SiNNZvpKqcmcmPmoiuHl6+yTyr2E//dLCSH7pk4/q
         KafdZ5QC3GTI2ByZvqtDTU3aahtu0QdPSyoc8oHDYHxRzka6QgkNKEbnfqlgI6LGFzbI
         IjjQ==
X-Forwarded-Encrypted: i=1; AL+hErEw76ZFQ+OupK874ypj0frJstb6JdI8YOuN5Buit7HwMp6dZJGK2ibOim/JE1E59ihbjp652MvO3uET@vger.kernel.org
X-Gm-Message-State: AB4q+uE0jquKqNA3hpRKM0MMXFHwaKWPGg5NBidYUYTqQFmO8d3Bt9XB
	Gy7E5A9Y5cG9gg2ImZ8mOP9aSjXxnOoM+zrf+XGRX8dPoOcl+KpHvpK9Ez6YK56KJCzFDGqlpYT
	usfQFclJ09+EoEDYQcdbhmy6GMQ52WTC7NzNVVjQcBgN2S2PDvceLiqq3Kt5lLBHZ
X-Gm-Gg: AZFdTZdEak/Lb1iraitE3GEymkwHKgABRoDgluB74dzjbPnhe8RuYyC9yQR+E5e8C94
	DMXHoz577AIWl9tGlLNVNclf3jJ4BWEiF8jmv7l4Rcbt/zRiLUAxWfc2wWPk5FlMrVboszTwiZT
	GqGwYK/UTLcbiuonvZRqYY+2AF8muSsfO/Ii0i5Wl/1VGk32MiuOJ+073Ii4zpvDI4/1vZC2EJ1
	TvYY7OGzkF/I0TDruZqH+QNhqOK3YkEZuXfp+NVHnA33+TkCbty/p4tW74Bft4+Vfo3ZZPfZiGL
	wnB90gJX2OXNtHxaB24ojwKC4i9KqzJq5duFqjBlxVDF5pHltMcwO5yNJux57STzj7UIPgUqKzy
	ttZeMyN0OEO4x6W/FT84G92sXQtoQIudBjW+N9EjqzFXs7I8wA+aPZ7wBRfzZue3OHvc7mCIGSc
	nMWCfNcIeo
X-Received: by 2002:a17:903:37c6:b0:2f1:6c6f:a685 with SMTP id d9443c01a7336-2f590da8d08mr52211515ad.39.1797833741815;
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
X-Received: by 2002:a17:903:37c6:b0:2f1:6c6f:a685 with SMTP id d9443c01a7336-2f590da8d08mr52211135ad.39.1797833741306;
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:03 +0530
Subject: [PATCH v4 05/14] arm64: dts: qcom: qcs8300: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-5-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-GUID: DyhDFUX1MrgHGeEJQCXOuK-ZUHE2830D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/pWu+xwectHA
 JVPN77UQJ+YhREdH/+Y9f2tpOmWIC1qKQiMMXqJSNtS5cE9q7lFJyUtwTgKj6inms9ipAoc6Roi
 JQSb9+Ke7JEB9R77Tp5SVA4MyERSvPVtM7PI459kSiGjNutXgPKiPzoqWsdrRYXcQKvzKBcQiGv
 eC+DiufF/Htjt6a+9MN7Zqqp3y2ldsN2oLtIWlZuw6oglbgAt+ehHYNCYLB8NyeRJvPrdO6fldQ
 AlVNZhInpuGh2LqNbWKSSrbh+Tl0WVgPZlPnevjg8phI367pL9FExDTc/KU7kvP1AyYoncSLuzR
 0Mq5OlSb+2lcMCST+yPokXAt4IJf3JqU6S0um0v4UTw8aAICBOY2i3Of5N9uVrO347fr2r70thW
 XfWUBR5O3njPiQ4igebIStLP1/Mli/UWsywiIvFFsz5ZYc+XGYqD+zPjmr6uaamXNPCy0IgZK+M
 MBKvXJErvqrP/HdLlBA==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b28c40e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Ue04sXPMQslyJZwQyKAA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: DyhDFUX1MrgHGeEJQCXOuK-ZUHE2830D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/LwYLvIqVwQa
 Yimi+FVK9Avt7SKaTxEHRHjUnGBuaLRoksB6eMXAwT4f2zVsNtOfe6w0ajc9K8LBmBaxjm3JaxY
 xxSI8YVEEQWYqpCP1SSotl6nFaGctuc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for QCS8300.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio32.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..1c903b145a841a283f64f632912ec572257e9627 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -4947,6 +4947,20 @@ sdhc_ice: crypto@87c8000 {
 			power-domains = <&rpmhpd RPMHPD_CX>;
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,qcs8300-gp-mnd", "qcom,sc7280-gp-mnd";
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
 		usb_1_hsphy: phy@8904000 {
 			compatible = "qcom,qcs8300-usb-hs-phy",
 				     "qcom,usb-snps-hs-7nm-phy";
@@ -6513,6 +6527,13 @@ dp_hot_plug_det: dp-hot-plug-det-state {
 				bias-disable;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio32";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			hs0_mi2s_active: hs0-mi2s-active-state {
 				pins = "gpio106", "gpio107", "gpio108", "gpio109";
 				function = "hs0_mi2s";

-- 
2.34.1

