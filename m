Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730448;
	b=LbXxgzjQU2jfQUvIdAPoTQjT6CS6NHWcZZSv62agl8Bj0jNa4AV5VCGqr3bCpBB8bSLW
	 5V/RK6s+92FcLDhf0w7QSaOCkBJ/OXz7FEcUvGz1kcB4Ax3DcgzXpYEtaeB5B/kMRWQyd
	 SbUlII3gV/1RnPzwJYKeddBlzkxA9q4rMxtipOhPyDSV6nOT3M2Eet7QKg3a2Xr493JkP
	 d7wBqTz3Y6PzsCguBYOo90vBpUqMFEp70Yik+FC34ZQJDVWfUnK/Xw/04SFE9/3afpwBD
	 Kbt9LY/1KQJrMSn3zyY56M6ViBAvKM3U/i2K9HAiWhR3R7PP31sxbNUvSAUl6bxyiBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=;
	b=LrIpyeu7JfsKYgXo7nE0jJTMcyFBvggKfDXhpszNm4859OW/zD6adahvuW5s6SucOWAv
	 CM6cRcSByE/tW+9YirpYlJUbLVzIxf6B2Dn0MlZ/KHC0IeZ4ufK2tV7Vp2r29gp2gZDmb
	 E1NtmfmGD9ngSoHWr77TX0T1iRosMB6uSrrq6VrgxutgTUBNjDht91n3E0dC71yctR95g
	 416tIunuCJsWKfn01iWIjz1eLFfubLCdAEK92IDCilzRmGePqbuWkgwe70YGh2ZP0y5Jm
	 JI/4LI7TdKsIOHGsCyXH6vVOjzemWSK0S/iUpVnfPPJU5jtPibqa7SfnE6ETUnYnnyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gnco+RaG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LIlWthmH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5240B606A687
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 15:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5240B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gnco+RaG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LIlWthmH
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfs8d2172855
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 15:20:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=; b=gnco+RaGEFepkm7h
	SJegYzYlq2NC4//0j0P3HzDXNty5VFNgX1vsxWnacl30x+7kUmMNF8O52UAI2UoO
	zE/chm3YYutmfzCyrID1YAMrUydYaR8JoTV5bru4BRzi8QsqvEaLTpwlBEVhrhOO
	cjj5GQB0YXay/eUFvuY1WL2GotbWtUZ/EImrr/j9L97HZYTN0FpHtDmK6V7fEkMR
	WE9z1Afc85+1/VooFkCb5B/F0fkfHeb9kXhq6s224qJASiJ2D3UdhpLWMyOqqfRs
	DPhn/TgmoK/znyclMUAgPPNUJO8hJdUUnr5977+vg/Jkc4x0ID2lCPLpS5x87ymD
	S4JACA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfhujs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 15:20:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9545d18b186so65706885a.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 07:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730447; x=1799335247; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=;
        b=LIlWthmHHKaJDBCO+SAv7g9qUtrOGqGBNNtLbDZF4p4xQltkV/9QpPpEHkHHjbjyrN
         LQtPdlF9l6sPfl4F390d1HFpGRGokTwGpE06WA1/jHD5KLSg77qTyIdOr3UawXKSIR+m
         9geFMWyu/KLBea3ZUyyLSajPrA8jXQBxr67Kd3XTYQOmtXG8yNEa68H5mBHXL1ogqR10
         WlkbqkviGudkM4cJurV8Yp0aDtGqms3PcPg9KM6e+Cju1YwV9bM73jKxqYiNCO+Txisq
         QpIgUF0HfdrF//Ctbt40hCk0N6XeEfc5NTnohzBS2SpQPyBsL1I0fF7G4t3EBuXBl2Ty
         drTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730447; x=1799335247;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=;
        b=aR69kuh6klrF3KqkYvXF+keid2ZC1BIqPoNTnhyc3oglyTZ10WktaVQlcXMeI+50NJ
         10Y0vTUNr4uxVq253GXsVaw1Anb27tNc+fGOK5FC9pndxRT+uQfLe1lYLMv2WHRQFQze
         tTeG+YPFGbI+pnPQyypxcNh38RFo7bx48GTGMbagGLC9+sVjs3rekJp58cOZbeUadzAH
         yeTq4J5SXOJFZ88k4XeNr7gZ3ItreGlvvpP9Rw75wCz6s9WeDHluvhUlrBF5t2yUEtZ9
         zpM2TZnUMNPtOxWnbQ2FDymEFgEf0VmawyPu5kmHEqC1RInWD8PMStF0y+ZiWw494JD4
         omNQ==
X-Forwarded-Encrypted: i=1; AL+hErEgPNd1eRG3WsKHZ/EGwuPc/l26WaJ6Osy19mmRjW8Rv5wqZWWxfgbR050l4PVPqrmI17bTqiL2XfY+@vger.kernel.org
X-Gm-Message-State: AB4q+uHXcVrwWJQmQoD4VuQFR7nrMAFJVW3cK38i2SZVDiFmmsss1j5R
	4hMeCfvaOJUQAKPmYqCjLQ/bL8qsrUFDLbRcwrnes61/2aDQ+mTw44RfpsynR1mbN0qmLY3HK1A
	9ygi0LaCxolagrz0CDA/RCH/ctQOd3mFPJpKq2vqCmZbyKcyYbyq8ejJVoN2we83afJn7i+rU2r
	U=
X-Gm-Gg: AZFdTZem2gdD8E/h0J3SKNphCEzeq2azB2Xx2Oqr62t0QMXWB/wunCh+l8jk/j6R4mT
	mgk/b9AP9a4QtmH12ifl/n+0FpL+kee3VrfjuSHp+fyhCWtEAD9YvxVhtflGxTNXVCiS9WjhMEQ
	8K0m1fNNN4pE34Jvzi+NXoS7UKzO+kQtCViBs18qC9Kq7dA0LiE2CmehmUWDS3/NqIPx1MzMTza
	AXQ4cFOfHHBlSFwFcdmV9Tq+axBCKf0zgYlgsG+qk3djospG0RjzUYDwNwyRLRaArlaqExDW5v8
	AJ3KAfKfPukaKH75pivLNs4ZJo5UCX6nXEbLO07i291wKVWHSmqOS67zgX2AE2VGUKiOVgO1gAB
	ZhwJueYn1kyDcCVbIow0+HkvObBCllv+dr2g2zisi8107lZ4ZsOC8qjhfdZ9pfOrS9ykrsch81q
	4s49B5jf2c2Bug25Xqt3Sn76jHf24VW8CdQhNCNTwa8PqiSgGCoxoog8zr7WRjyceWOBz6ALYQ
X-Received: by 2002:a05:620a:c46:b0:953:2649:e493 with SMTP id af79cd13be357-9562ad922b8mr5408449885a.33.1798730446668;
        Thu, 31 Dec 2026 07:20:46 -0800 (PST)
X-Received: by 2002:a05:620a:c46:b0:953:2649:e493 with SMTP id af79cd13be357-9562ad922b8mr5408441885a.33.1798730445897;
        Thu, 31 Dec 2026 07:20:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:19 +0200
Subject: [PATCH v3 6/7] ARM: dts: qcom: msm8974: add the HSIC USB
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
Message-Id: <20261231-msm8974-usb-hsic-v3-6-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3401;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=acFL84l3kFbNaPOpgaFzNqpqPoY7uPWXatv1UytLK3A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK9246BpYcGk9XAd/w0B+a4GA9zZ2tU2auAM
 nU+0UywHX6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvQAKCRCLPIo+Aiko
 1S58B/9wolGqlE+XBqshkZt2HZnmhtnMsra5mThBOYHm+mRcBysagXTyhii/+dGb/p+Xl/UzGzJ
 px2Uf8xkH+ZO1Ss6KflBhj6Qty0e1PUPl4fYIz5sYE1qnN9OdpZwJX6iJ4SjNqqp5IAvLolcC5n
 8hcHu3JamUmQLaU04hUkm1GVsrF1ACJnMEY2vl4LTAqqLk2NEefn01963JUE7dLP7RRBaKaU7w1
 ulOsHiOzrjkkl93VjiECI8NTc/2lkyF90xYlOc7YYH/vo63cwSzV9JdhumofPmGuoAMIHp6AI9C
 IykKzfofmEqsQ9/Lh7lHIC9OmCrWYC5t1d01uAiXqJpQpwQl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: PexQjVPG2mplBhf2RhI8dz3WoKBXEnGI
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3672cf cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=5Fa8TnEhGjnZuDuQp3UA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX536kUZ/GzDBC
 fPl1UEULtZZEuljj1m6llt9vEExMIEdfospC1Ux+nhdvRRGZSfTHgykUIxyT1MkOodVWrFo2OsJ
 b1cDMbJ2/KlGwRea+8FY9YekDJEHz4o=
X-Proofpoint-ORIG-GUID: PexQjVPG2mplBhf2RhI8dz3WoKBXEnGI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX1t4VdNLQMkQc
 FH6U4WB3KbW+JXgT6egtdVj5QrUyM7HgH0XBp1T+/RYI3BFRVvJWYSe+a6Vl3UBLf+VZ55ivJ3S
 LQTLtfj4VRsSN8O0PjsMcH7qe8LpxbSTULO24dbZikpJhOYIcrmW1vqSnkxchKPDQdqZIvrt+3K
 IpH8BPA7uypPUpxBiW6AjE6RqBHt5uKBjW0UupqWvzSgjDF7CDtzCBpklvJfpipxISG0Lhn8UpJ
 VTXPyLAU9PXiwQmJI+W50QFcySfzcoBS/Z49fRvbR7cm6wca0sORTEqdHrF7C0FKV4NKqQ4C8MR
 TeXF0rSLWOB6TyrYK0+E4M7aD7yu8EM3IKxgtI6G+iTDzP9pN3zScu34I99XqPPtdY3G6Di2OOn
 Dq1jWER6hWRg1qyOyPLBpqzr5KuIBZQCQTfmhg+PSv2ZMjf36wanCWj5wU/mZQIZsikqRYOIJqz
 /fUQH/tCRY74H2xUBTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310060

The MSM8974 HSIC USB host - a third Chipidea controller with a
dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
described, leaving boards with HSIC-attached hubs or modems without
upstream support.

Add the controller and PHY nodes. The PHY is a ULPI bus driver present
inside the ulpi subnode. The controller requires the VDDCX corner at
nominal or above while operating, as voted by the vendor HSIC host
driver; the vote propagates through the USB_HS_HSIC GDSC and the GCC
up to the CX rail.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index c7854ae0f2f9..61ec4ae39a97 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -787,6 +787,50 @@ blsp2_i2c6: i2c@f9968000 {
 			#size-cells = <0>;
 		};
 
+		usb_hsic: usb@f9a00000 {
+			compatible = "qcom,ci-hdrc";
+			reg = <0xf9a00000 0x200>,
+			      <0xf9a00200 0x200>;
+			interrupts = <GIC_SPI 136 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 148 IRQ_TYPE_EDGE_RISING>;
+			assigned-clocks = <&gcc GCC_USB_HSIC_SYSTEM_CLK>,
+					  <&gcc GCC_USB_HSIC_CLK>,
+					  <&gcc GCC_USB_HSIC_IO_CAL_CLK>;
+			assigned-clock-rates = <75000000>,
+					       <480000000>,
+					       <9600000>;
+			clocks = <&gcc GCC_USB_HSIC_AHB_CLK>,
+				 <&gcc GCC_USB_HSIC_SYSTEM_CLK>;
+			clock-names = "iface", "core";
+			resets = <&gcc GCC_USB_HS_HSIC_BCR>;
+			reset-names = "core";
+			power-domains = <&gcc USB_HS_HSIC_GDSC>;
+			required-opps = <&rpmpd_opp_nom>;
+			phys = <&usb_hsic_phy>;
+			phy-names = "usb-phy";
+			phy_type = "ulpi";
+			dr_mode = "host";
+			ahb-burst-config = <0>;
+
+			status = "disabled";
+
+			ulpi {
+				usb_hsic_phy: phy {
+					compatible = "qcom,usb-hsic-phy-msm8974",
+						     "qcom,usb-hsic-phy";
+					clocks = <&gcc GCC_USB_HSIC_CLK>,
+						 <&gcc GCC_USB_HSIC_IO_CAL_CLK>,
+						 <&gcc GCC_USB_HSIC_IO_CAL_SLEEP_CLK>;
+					clock-names = "phy", "cal", "cal_sleep";
+					#phy-cells = <0>;
+
+					pinctrl-names = "init", "default";
+					pinctrl-0 = <&hsic_gpio_state>;
+					pinctrl-1 = <&hsic_state>;
+				};
+			};
+		};
+
 		usb: usb@f9a55000 {
 			compatible = "qcom,ci-hdrc";
 			reg = <0xf9a55000 0x200>,
@@ -1709,6 +1753,34 @@ tlmm: pinctrl@fd510000 {
 			#interrupt-cells = <2>;
 			interrupts = <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
 
+			hsic_gpio_state: hsic-gpio-state {
+				data-strobe-pins {
+					pins = "gpio144", "gpio145";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				ctl-pins {
+					pins = "hsic_data", "hsic_strobe";
+					function = "gpio";
+				};
+			};
+
+			hsic_state: hsic-state {
+				data-strobe-pins {
+					pins = "gpio144", "gpio145";
+					function = "hsic";
+					drive-strength = <12>;
+					bias-disable;
+				};
+
+				ctl-pins {
+					pins = "hsic_data", "hsic_strobe";
+					function = "hsic_ctl";
+				};
+			};
+
 			sdc1_off: sdc1-off-state {
 				clk-pins {
 					pins = "sdc1_clk";

-- 
2.47.3

