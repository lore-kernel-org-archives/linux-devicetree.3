Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360721;
	b=3hn4s/kKKCfHh4i9hO8r0kHnK/u/HY9nT2npNA0DimqfgU7mtXFmUve6Or3ymg3sym4p
	 6rkZeJHyQ5gv8VHJMk7uJkMGjuVyFCCKbjz0nuqxzg7l/DTctG2JMk64ZNzD40L48wDJp
	 UPhuh7Z0NPgcl5lvDQrdoU2qBatr+vbF6/FxRJFAoQddpFOVNRMRZeX+t9LCj/Ya79M/X
	 sdMKTWstQzdnNb6Vp9q/2SR/HYLHQV7ip2W5hAy7rFZvEYVT375q5pL/2qy8ubG61/g3+
	 gHd/NPAx0+O1qr5/enMPfIwYw3hdp1cXI+CVsQzw1ojEeS+lQDXmB9nb59J0an8sKrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=;
	b=kGyeut+XtyQ+cQNhTTD+EjD5k2/VIrSxyHPZ0pY5P5vM0vvdgY46Rmlgg1gtnt9o4Mc1
	 Ft/zFKhWcsX4A26oVMiNmJv3rFrAwQAjn0CbEqdLCNkuHmHeoqi1C9j8ieGv4rMkAjtEO
	 JaemuZLA3hQq2toPuZlCtbnLP5gYQIsTBUx1SB3VY1VSWmCh1RGrMjGb6na6lKti06kyV
	 MiL72VltEkiIvsNW7seWjPXPdDmAoJt4gUASekrluwgpwstxRydYq/QVnG/5zephdt+Qb
	 OLIk8sqwuJ4TTaTm80KdifdbqpD+Q59i84EcQdnS4PYyGi8TqU/5REew7H+G8S7Uwow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeuI6Ukd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XSkR6Y/F";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D05A606A32D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D05A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeuI6Ukd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XSkR6Y/F
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGw8mx888880
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:52:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=; b=DeuI6UkdhqsxbyQ2
	pBDIdJhKy1FHniCCZR+gGZjbabV5LLF5PejGd1vfmbLDnkGiTOpFdVAxjvWZ7hPv
	I+g8aBX8+eViRIIN19QqY8EacGs8QfFvjH1jLbHeP2KpE0tkBRF8TAVeuDrUBCI+
	sGjGw+wWbxc6MUm8ZqRIvQgn8lrnlmkEMCROA+AS9ypFz02li688yaPgWEHqu/Fz
	ckR3xHYWbhxKIlrSpl+VxNXASEJltTEepl1sx2xTFaNtnkhCqb+0JhLFpaN2HZff
	JekopIZEaCzzHa/0t5V4ptx0ZoZ+w176s1Ce1PMT9h8O9040oMeZ38/Wlypl3w4w
	0EEPGA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48pxx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:52:00 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece60633fso18141411cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360720; x=1797965520; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=;
        b=XSkR6Y/F9qSmPRCKUyoNqxkTDvdh3ZuFyQFdXtrmQPQXROhqDUfbJE9xbFXM+tmbwY
         ZcaX8QAsVSWb/4tqiH9E7B+qyn38fh5A6LiZGv+zaF/JpsIT11Bc/8zA15k34VAAViaj
         lDJbaYTR9LEwByhUiSX1aNREEwtKTqPBEhpVwbmOTIllur3cAQDk7vT0fNXO/dS5eH2+
         YiAQsJPdpYrzJx7g4rOHxXTSeqTeOX/NnqhWgmgtA15XtEUWWBq6LHfcssFL0sDZuHDU
         Ca292hMD0ElFVf8D1N3f42MLIoC0VxFseG7Lfln4tEkD4rmm3B7zCbOm6hQkL+Hjx6BK
         mYXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360720; x=1797965520;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=;
        b=zaliZlpxHogVdPvrpTyjh5zJbGTj3SqcTx7xEgs05PL0Cdo3YNr1Tk/H/Scl+8xdbE
         O9k/IqgJfF1cLu8DEPhfI1EuiQUj2Tx/z1t7B09HpDJWcebCx4Wve6gDhLGxgzlXZypV
         UoOWcuHgvXir9EPUd5PnBSgCCOUD6I8KM6a/yS/FuwHHQRWRB9XH93y43cLC+IKviCyT
         kwj/IRT2GiFUPWh2c3+K7kGayJ7bDmC221DDzqyIJn4o0tDjtnTxV0pd3St+HhvFzJoM
         xqpIzJDcBPP74fpfPa78WPHpEC9f/jnDmMExucmSaqgNQ15ZeOeXTvVnWPIuPnP0gjvT
         CtQg==
X-Forwarded-Encrypted: i=1; AL+hErGqvlg5YjAyepVSDMVaIgzZrshv5yEPJMHxuxGo9mOWx2KMmQ2eex3lSXdkYOfw/HQ9ksVEKi1tq0un@vger.kernel.org
X-Gm-Message-State: AB4q+uEB+W2gVehOiVkMDng2j4UiFOV/BPh27QPhUH3CHWogEbFjjPQX
	5XXG2ESQR+5odEdpmLg/6XHWL3Jg3bKlU/GbCRMV18uIfkjs3HKI8TjVQuNsjJJpZKpaqg6UOKm
	Du4a0FIVUXtBTR5hApT6G6ypn4HzjJx8fPjQGYNsxsT1sODRMBdOkhCM9Ubqhj6up
X-Gm-Gg: AZFdTZcRAZTG8rYuK6A2Rgh/8+dShW/dVo+i+5eA8E8BcUXcBAO3r9AtnnUV1wofUn6
	v0g1pkJLmBXiJlosyYwMXk7LFuJYcs3xlHOcp7iFTrsRMJS7Xu1UlQIecodTzbIl2QE17LAnEYA
	DAudVKDMLsL+JE38ksBiFnQY2lyxkzB+btuDb3yOnDfhE+fH4UFWWFBq9carMoR8axPdbXnqzh3
	Ege5mh3zERS6ZlWZuz98vlJuDd9FTsx+ChnE8zQwuBn9AvFA+cDPlHk5MR4mhYfObR4h6e/2sSe
	pFs9alaP0qef5SO5gVklKsxjhDcb4e21YexaQadEm5xP9uiQhwSG/aaUZuYy/cIQGZgw4BX0BSs
	PEpaIhGr2p1/s8z8kMs1HO629dm73l0tOAXU92rnLZiDovzDzJBG1KoM5GzKO/AywPcq0qDBSoW
	eWRUvyPocpPa58jM/BYkGR1SL+nOfJFvPU8oK1kFLy/ldHAX30FaGudGi8xIiDexlhiqjqKb7c
X-Received: by 2002:ac8:7646:0:b0:560:2144:8d5c with SMTP id d75a77b69052e-5603dd2a4a9mr3980271cf.71.1797360719740;
        Tue, 15 Dec 2026 10:51:59 -0800 (PST)
X-Received: by 2002:ac8:7646:0:b0:560:2144:8d5c with SMTP id d75a77b69052e-5603dd2a4a9mr3979831cf.71.1797360719193;
        Tue, 15 Dec 2026 10:51:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:44 +0200
Subject: [PATCH v2 7/8] ARM: dts: qcom: msm8974: add the HSIC USB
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
Message-Id: <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3343;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MZjPOCH1WK7uz4ZHwyK5vabvVESnMhNHdS8z8qMJAdc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw+LOnHoNsmgCrgD8qm8iZ1La7Q7D3I8ukup
 nkNIuLfAU2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPgAKCRCLPIo+Aiko
 1bmOB/9kt/vsOJUZWYVZoeG9QmdKj2GN5xr1D7JaYzsWlW+ADuW2MOay328Vde6NV0MtceC0nHb
 T5ILFILohMmPBmU1Hqpl8qgohMVyrtIfTPxnrych6Jzik9H95NNTPPF9IcgDX/KqP+l0snKhLLK
 Ri+jgb3LXFPdeJoe3j8vhhXUovW6VuGRAZIg4JAPQQc+fjREzi5DiS+FKb9fHDpMT+s01kaiTl7
 nMrQ3gZRq4vJH2KPdKhY0LL0Fv8y+iO7A0RniBmdz2la4G0HO0m/HxtKlg/d5JU0rpMxXk7QoBx
 RMsT1wcDAF22TksUu1ZQttLUuA27QF92+qJ9mjnYZSdD2zNq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX0hyJSn0jCKYw
 iq3/fc0H2VEqJTZ5CBV4ferFxRimO7oCQm74DVd42oio4R2YBYDfmCxrA1JoXYbyzImNChT9HZ2
 0HQ3ZEMwgZ+14NhUSHUTi82X3pvdthk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX9QQhppu+lrTi
 PYbCxo+WtmQiRJsqSl11SrspwOuqyIzPqfKXlbe/IJZvi62bdQvN9AXP8ttykS4CNVGrWR8yeos
 hVYK/dEF2qGUz1srzYQNGcV+7HOPmNtO5C49Mq+CnPZOzIqYQ//9A2Xnj7U3MXun0B0i9x3uU3J
 A4gwZXRJwCeFmlCoQHfFvWZRyigpbbqzB26sELNX98KK+bVVkh+MnuzSpUuwFs7TQkfiFX+tLmq
 NJm97v7xh8d8bwYwK6N1mb5yJ+tQE7JA1Vsg0iRw/5Chh+NEPFdMT4f/cASwhcaXlYjV8rU6Ubp
 tnIRbK6nZt7gFiNwHdEfl9SCE0JeR0jt2jrtC9TO5a32R40y5g6qOJ2qpnJeD6pBvywq6oTra2Y
 D2lnD+97vLNt2AG8WgUIFmFsioBIKULUmgGco2RrgfpABE3/ZNzlzU6bhK9bWfm2dzRtACPneQp
 fVwYO9mYC7bq6Cl7PgQ==
X-Proofpoint-ORIG-GUID: h7RPZCBVWJ2O8CPM0HlMfTV_CoWYm3ea
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b218c50 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=5Fa8TnEhGjnZuDuQp3UA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: h7RPZCBVWJ2O8CPM0HlMfTV_CoWYm3ea
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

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
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index 4c7a46e92d13..6cdfb92ca729 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -779,6 +779,50 @@ usb3_ss_phy: phy@f92f8830 {
 			status = "disabled";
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
@@ -1701,6 +1745,34 @@ tlmm: pinctrl@fd510000 {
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

