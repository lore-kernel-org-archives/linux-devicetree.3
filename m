Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380820;
	b=CsU86leGFV0O3HRuDHMqmRE6E0G5Lirx6Mehwh9kSAkDcXUtj0eMx4W8lxHMBB2UqUoa
	 haOratKDkLSaQAVTBq6j1vNLNIcDGCd4HEzmV5FqRlMMpZNQl0dYd5ECw9nZoTaiseryp
	 VnJ/LMN0Rs4nIlpKnhYXAo/E6xf0srE11OfXTn6zsyrlBzqNw8CNK4rubiFkuf/jR9dua
	 lH75VvdE1lLHJOxtclYRTHDV+fia1JvjyqF1CY2gR9G6d35lndXjlGIKZDV6TslCQYOQR
	 obO4qfFbxbgqKnGH34Pv2G098X1GNe+ogvirZxNO2i3lZr7h7rbkiO1Ih7wJmDrN0qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ALl0UT+Ih5068pcR8z9yXRmPRD0aoUgCNlUBRKol2uA=;
	b=0vV5O35DgO6+IQWW7rTbi75KdjpGygp1EvONlrNGjZ/z9CzpiRmX10cvu0sz97vGXiYf
	 Hu/LXYwAnMCGCXnZj/aYnQCzvtAGK6RXSYd6Ojl+wvLwXWCNjiepULQ3nXcpUiIeyddVl
	 XAgAebNhi/dlCpfFJaMhslmZ6k5aMhrPRnF+vk4YoYybrXtkHOAePebcFounzjp6XhWFy
	 AuzKtVb745HpVEuTdUAZkrbcrGwBWP5ad9wh7oNOh0lXU4EhIjrlYOizAUqrCZnG5sdAu
	 vfQ4KJ6AJeZfCand166njFHeiH6CR4RQmcMNjWLXkmHAF5Ok89m3SUHwmtxXad2VR0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2YnQmtH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfjD6l2x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D532D606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D532D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2YnQmtH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfjD6l2x
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGruA1462202
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ALl0UT+Ih5068pcR8z9yXRmPRD0aoUgCNlUBRKol2uA=; b=R2YnQmtH3p6FJrpT
	qCdEqhzvlxdB8mNfRBHIpS9pXjvpRosBBZ20t230nOBNNqMKYhwikKmgj2ah88tT
	2O8gyWbYgooJxfOpfBlax1Byiq8TSCBEsmuhVwhJKz7OzmOu53+s/M6x+qeTQpN5
	PL/4SsKILfSTyQrCwMh9szFhUz8uH3mK6BerB92cZXp1i9Yk+uSZuEgRo5bIjWS0
	PdGZhbhdDR2OTqPSQyOWuy0X+ygadOoBwdjsRKnzInG1t2oBniC5aa8Ip+xv3hsC
	rLK1iEemIXSP+LL11nSW06A0l/mKq9xouEBD0ZoS7+MmQ8CagR401xN58Na4bFB8
	d1tWzg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m49qt6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:59 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eac9b7e31so17710361cf.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380818; x=1797985618; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALl0UT+Ih5068pcR8z9yXRmPRD0aoUgCNlUBRKol2uA=;
        b=EfjD6l2xxFjbcrxsidYsYLj4lPWHgAL2cI7Y8b0uFs2KfjgC0W1/FNRm9SUqaTQnTg
         qfDPL0DF6HIgr90kcDsV0o8RYrF9yAACsTT1SYYsPGwN/JlkM+EhiFhsIplJocrAUSAJ
         HsMguFlFSvP/sCIGOVKSJe6zA0dvaOcPrtKsaxWKOIg7Fe4lWI7/2x9A6fUmlmcQxXLp
         rVM14d407nnX0V92pHrKtt3VGRPvpcQwir1PCMJlIdadafaZ/o7jxeQcDgzaMacNRtta
         dbiklxCUN/Enl2j0szRBylAOnOpXlzZQ7joBFL8hBwAITmBgeNXupfXx2uvBkgsmoj33
         tkDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380818; x=1797985618;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALl0UT+Ih5068pcR8z9yXRmPRD0aoUgCNlUBRKol2uA=;
        b=A/E/ZA0omKMku5RW2/THtrEGZNYxfIrRwvgvT6PHlHI5kEZX8/a/ZSlnC2fV4E8ePm
         d87NeI6I1IqN4NAMaDUCxnrFoR0h4MvtV/CmuTYhgLA/hE88ZfA10VoAZB2NDhApQ/Io
         NGk1uw0FmwcIxjy/SNfSy3AX6+K6y6SJaxgXdzOxXes/7EIs277IETdKyJniahFZQu3u
         AkbpqZGHqMo+2+lv8XJGce7sCm7mwTl/AIypuq8/tUgigw/l6/Oiepw0HNRW0ZVIZbAw
         1TLUMa69wXL9SKgC7YzBK8B8ArWiMiG0L7kVA/Uy3ASt6pRcbaiMYVOLtmXrc5jNQvuB
         VUUw==
X-Forwarded-Encrypted: i=1; AL+hErHNJbYh7ocrwgZWxXp0ux/MimUrv4pC9u7ismlTqanv+PCQzAunRnLmHt9hm5PlCm19KcKRjctmuzGj@vger.kernel.org
X-Gm-Message-State: AB4q+uF76/ROBC1x0FCnpk4zfsvX+tUo5Jjx1Mmh4lH7e6fZLwSopk+J
	EM/FZSTVgrcp3DB4zc0mG/n32kA9Ropn9LH20k0ztGxEgP0mo47OUrONNXMxh43+kstF6bvnvcK
	Obcd+Q+r3HAVVwrB31r9F6A9Pc2Ij94Y3/VdKOzMyv1TtSRBfoBa1o+2guX57pvQU
X-Gm-Gg: AZFdTZc+7da7yjKQeKitNPXUyZWlbd7ST6Tg/0nIbIxY3uefpCnW75t+ahCViiQ+1Bi
	2wDTgEVb/OAhwQe5OwnhE2voQIdjAs6zqnKKSMqH/itn/UcBqYmTMDvskoPMBKmKFexDRVBvWYW
	OMA4M4kRsmoMxmAFWcb/WRR2Wz33a88PQ2pGNUPeMyqMSozz6fTINONVpfpm3RCInEIL2jofjH6
	mhLryOenkUOUU229v4dXmTQEZW9TSCl6g/b5dBiL0O3ENbur9KuYR5qNvKTyjf72coV1/jIs1dS
	g4NW7fcXYvVDjrhuOM20UUI9ta7l86zXz3VHWSzDYlCQfGFNFHyTYcVI5+NOBHyR4SyYchX3E7c
	bxErBpRgBFwxn9F13jVbxs8V6KlUsOaBH/onjJPo15P4rqcwoDpcd1rdGhJnCnCkiekNNDjfi+G
	D8+/4FaJVbCqV46rTh/LGUEV9gBLx+RkRhVVmRZsoMW/+KDVL+yTjmhd5oFW6XNoutDzbP5KhD
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr20250721cf.25.1797380818270;
        Tue, 15 Dec 2026 16:26:58 -0800 (PST)
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr20250361cf.25.1797380817802;
        Tue, 15 Dec 2026 16:26:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:24 +0200
Subject: [PATCH v3 17/18] ARM: dts: qcom: msm8974: add the USB3 controller
 and its PHYs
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
Message-Id: <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3713;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=N9MHP/z+g/E2xmT3yQNpZpAaqQELM1EtOQjZj/cmffI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdquLBjfO56MtTHUMmNsUa6SrnJq50DHdAnG2
 Q89xAVsRp+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHargAKCRCLPIo+Aiko
 1SC8B/99STxxvPBKvZFXRDS36z1xu0FtjarMjLjVvZ1xcAeNpfRoAziEc+fDCQpiRcq6ufa8dXq
 Du2azK88EZgA6OMjl8q+Wp0+ZxG9v00AK9E9wjVec2k7KsRYqbS+E+AoxkEBLFUItRmqnZY8s2r
 Xr26b7zhh6tyoKMO/nEOEnt1lH3JdjY1EdzK1dqhMnY1kRoXXQUbSzWwMdjk2WYsZenVnKRiwR9
 t60bK1q7Yle++taSZ4nHAtftZtogD8bVJTHQHK9dl3zz/NmLgz8tU36V4RssN6O3RMliw+mQYor
 UbVjL4rO3v+frUelRxC+RDX5Vk4iuxg7KtB9YiOn8vplGyGs
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX1uUVXVFDMDhe
 xI0w/PFWYfwJMY4PIMbZMEaNTrXEOKwFlko8Iq+4l+vDkTAVIjmHEsncBwHE4onJZKJ2ABYodb7
 FZ/2KhbQDCf4/6yZzMmw1tGPNsj3IM0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX7oFEAi5pmc2b
 mqom0EaEpKS/HPeZuOx2nHb1RrcalZ0bUOJt27EyKM+CPbStH8U8Xan55uYhUab1Fz6ml19Nqvv
 XaH8e+ZuU2K1lNE0McPlvZOaM3Hunied1K/y+t6WxWY6LOBIdsYn7QK8rmJNZJYJu7nytxVfF84
 o9PJ1plSEW6feKK61pPkOW9N0IiTMCI8GrueepezcZ4tpydyjVl70dlUkUXtXrAjCSJqEvlnwX0
 w+dMqgohhA0PwSlPRIIagEpFslbBKmMRtRW2PKwLo8yf3rbJ6Wz5nshKtzUGikdkChyOHYMobn7
 oJ5sjfZVJFQQl+lN6/e8WykfZuHbOlPm/Ty0TzVRUXHShaWqENZV+EDl4uQxg6wgL+Nv1pxZ6uf
 9zRiEOJrg5doy7VVx988/s5+uYXqu4RxSZHySSwDUxgV9wBToxqX2ynjFr0y95A5rM4CNME8SXr
 9iDqpPHpqSkfa0EX25A==
X-Proofpoint-ORIG-GUID: GuDnAzpLugeXKXPz_I7nvjumrZ_BDMqH
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21dad3 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=QnswvV2fMJ7hIk_PukEA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: GuDnAzpLugeXKXPz_I7nvjumrZ_BDMqH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The primary USB port of MSM8974 - a Synopsys DWC3 behind the standard
Qualcomm wrapper - is not described, so boards can only use the two
ChipIdea controllers.

Describe the wrapper and the DWC3 core together with both of its
QSCRATCH-controlled PHYs: the HS PHY at qscratch + 0x00 and the
SuperSpeed PHY at qscratch + 0x30.
The HS PHY reference is the 60 MHz mock UTMI clock plus an RPM vote
keeping the XO alive; the SS PHY takes its reference from the pads,
driven by the PMIC differential XO buffer (diff_clk), matching the
ref_clk the vendor kernel hands to the DWC3 wrapper. There is no USB30
GDSC on this SoC; the controller and PHYs run from VDD_CX, which the
vendor kernel keeps at the nominal corner while USB is active.

Like on IPQ806x, the PHY nodes overlap the QSCRATCH region of the
wrapper. They cannot be children of the flattened DWC3 node, whose
child nodes describe the USB devices behind it.

Both PHYs must be described and initialized even for high-speed-only
use: leaving the SS PHY dead does not just cap the speed, it confuses
the upstream-facing state machine of at least the TUSB8040A hub on the
APQ8074 dragonboard, which then connects but never answers enumeration
in any speed configuration.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 67 ++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index e405cf754c57..bc90520d5247 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -497,6 +497,73 @@ saw3: power-manager@f90b9000 {
 			reg = <0xf90b9000 0x1000>, <0xf9009000 0x1000>;
 		};
 
+		usb3: usb@f9200000 {
+			compatible = "qcom,msm8974-dwc3", "qcom,snps-dwc3";
+			reg = <0xf9200000 0xfc000>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 180 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 133 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "dwc_usb3",
+					  "pwr_event",
+					  "hs_phy_irq";
+			clocks = <&gcc GCC_SYS_NOC_USB3_AXI_CLK>,
+				 <&gcc GCC_USB30_MASTER_CLK>,
+				 <&gcc GCC_USB30_SLEEP_CLK>,
+				 <&gcc GCC_USB30_MOCK_UTMI_CLK>;
+			clock-names = "cfg_noc",
+				      "core",
+				      "sleep",
+				      "mock_utmi";
+			assigned-clocks = <&gcc GCC_USB30_MOCK_UTMI_CLK>,
+					  <&gcc GCC_USB30_MASTER_CLK>;
+			assigned-clock-rates = <60000000>, <125000000>;
+			resets = <&gcc GCC_USB_30_BCR>;
+
+			power-domains = <&rpmpd MSM8974_VDDCX>;
+			required-opps = <&rpmpd_opp_nom>;
+
+			phys = <&usb3_hs_phy>,
+			       <&usb3_ss_phy>;
+			phy-names = "usb2-phy",
+				    "usb3-phy";
+
+			snps,dis_u2_susphy_quirk;
+			snps,dis_enblslpm_quirk;
+
+			status = "disabled";
+		};
+
+		usb3_hs_phy: phy@f92f8800 {
+			compatible = "qcom,msm8974-usb-phy-hs";
+			reg = <0xf92f8800 0x30>;
+			clocks = <&gcc GCC_USB30_MOCK_UTMI_CLK>,
+				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
+			clock-names = "ref",
+				      "xo";
+
+			#phy-cells = <0>;
+
+			status = "disabled";
+		};
+
+		usb3_ss_phy: phy@f92f8830 {
+			compatible = "qcom,msm8974-usb-phy-ss";
+			reg = <0xf92f8830 0x30>;
+			clocks = <&gcc GCC_USB30_MASTER_CLK>,
+				 <&rpmcc RPM_SMD_DIFF_CLK>;
+			clock-names = "ref",
+				      "xo";
+
+			resets = <&gcc GCC_USB3_PHY_BCR>;
+
+			#phy-cells = <0>;
+
+			qcom,rx-eq = <3>;
+			qcom,tx-deamp-3_5db = <22>;
+
+			status = "disabled";
+		};
+
 		sdhc_1: mmc@f9824900 {
 			compatible = "qcom,msm8974-sdhci", "qcom,sdhci-msm-v4";
 			reg = <0xf9824900 0x11c>, <0xf9824000 0x800>;

-- 
2.47.3

