Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354920;
	b=eu8oigX1Q1yrd2IpKTR0ZmHVDb9EPYInMVpTkmybfgtwTZ55/Evd184tcQaJnOpkIblK
	 9eLzgrLGiiS5si3AHeon6dBtMi1SAR5Ue5lQ6G0Adh7AUE7MCGSikmQ34cKFuKVulNnxn
	 F/K/mPgu7Uyi3bw3YSbWD8N+bAg2YBDRMplyfgI4DtV2PEtT4EIeR1P8svgu0UM5YMe2W
	 msVQ4xnrOXph+mYW0ZJSQ21yPLsFHmMunB7XdALFDCAzAcFwPYE7n8TvV+1q3pHQ9vrdS
	 63lfqAaDUu7tXUlPY2WQqszUdCRT7ZCqEKynBLn+ar8Djj1ul1KjESLg1KJoo9PTJYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NnFalApsB617wgmQR5juv1TbNx9AcZ14fnX3i7zhbM8=;
	b=N1oV2BTXzijSARJ+tNmlrCjGVdJuFNnjS7X2t8Jpt+Ohbfy4eF7dcbzKhOdOEYV56STM
	 RD55/ewotHHMzBW2eusPrMkzBQqlK+WPk2Fqw6H8OWGGYVqoqFwJsElAXYOIzbwipa9m+
	 THX4GALgyWMvBVMvsbgy/99oWZCBxk9xG1VsBAm3EnVYVWEtHx1eYBO3rbB4sjHG7Xtu0
	 yJqpvwgIIFPdIHDtlnaxrWeNRm3JrBQoob2odRvR42b9Ey5LskIh+X91YR7d7Rl/5GTud
	 OhrSvJ8SPcu7PHp3Jwy4XBWDctDQLE48/VmjzT0j5kD4qo49xhhXeRN34ukzw4Wz8+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvGIRZec;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dQhdJO/7";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D86E606A32C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D86E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvGIRZec;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dQhdJO/7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwqiu1777928
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NnFalApsB617wgmQR5juv1TbNx9AcZ14fnX3i7zhbM8=; b=FvGIRZecHVs0XsJ6
	m93OE1QYzyuxNTifnJgTavHvd7Ub51oX68ewV7wIoimRTdLMmbf5w+oelhK83rJ8
	Qw2DvwD5U5oP64X/9oQ4GNFJL+PLOjrrSQCZf+ntipQE3N8+lN32qUewmjavQ3s9
	86f3QL3cU7x9cD29i/QcMeaZAEBDwy/qV/LenhZDt6s4WcbeldwH+SrbWTREh/SP
	7341l0XFATeb4P+Q+AEdqm4kDuFqrgRGQu5an7n6+1ztBgt0yTy9x+/GkHGMGBLA
	MtwSStBStzHrxikw8NE2/w8CuUAPtbIO7HhtamzxJpDdxclglaIeZC7cQ6oJ3Nny
	6cTZhg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mk3uf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:18 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db153cacb6so458017137.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354918; x=1797959718; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NnFalApsB617wgmQR5juv1TbNx9AcZ14fnX3i7zhbM8=;
        b=dQhdJO/7ghE+DAeYOivOcRumaeNKx5XlrIWr4nXSsPiIpzuD9frpxMrN/+uEDxLBUh
         Xxho59hkcqlp7UMuv6OwtGWRxmvSfxrG0Dq7+NNExr6SYS6cU/xPoUy2oFKeA7Ayzluo
         AX2xIRV/4YqY277YHvuhYPOy/ilSFk2c0v+TqXrraDoaOiIb2bYCQeS6Evmn6XWAeQrZ
         VQuLvgquJAaKZS2DDjVxA4j5KqFX/AWIBRcefzZBcVybCqACE5dlYD5eZF/SahP7pLAm
         ieOncaHitY8uKWw4T/lULYQ6qyI3GZDwgXn9qQzmtRnXasfI+eQ0K8pvhd1o+A2VgMzQ
         TQAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354918; x=1797959718;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NnFalApsB617wgmQR5juv1TbNx9AcZ14fnX3i7zhbM8=;
        b=j9WLbi31w4SAcc5s+5GsyRj2g896JajGlUMK/LG6BwAQJaWV6gUDl8yHbeN8DMPHFO
         O/g05i02PuJybzkS3bGLMiGhNwXDbo73DDgfUnH/1h6JuSu0OK9MrAFmtYhwqbYVikwU
         4dqbN+hoejyOu++w6YzaphQu5k5oqKu1vrqUmG4eaucGESGI+rZOYXyenoiH0h1kKEll
         r0alJIyfvL3wDTUIEtE9UQKG64zk36HQhrJiGRJMo24IrYrvAAyV74e+9tka6k3KVt0c
         17iDI6nXW4fE6+pyqgnlD/utQp8TjX7Y7ySJzIw+8lCJ6wJE3piJj/QWo+lf7tRpggS1
         0EiA==
X-Forwarded-Encrypted: i=1; AL+hErEx7R3JbO5/l7UcpzATqAAhKQZD7GK6MilQDYNna4oQiiWcF1FsJXKKWE5Ligp3CZw7fBpCpjm+DRCH@vger.kernel.org
X-Gm-Message-State: AB4q+uHSn/IOLzTD/Eg34FfyJy0QfRA6sZiQcHCAVRao6c3wRWruMZlu
	5RN1M4IvwH0YIocE3TCFh8HzqMCsZE9EAMtEedO2yRDTIZy1YlWTphupaTJYy95cCgjPaeqCrk1
	CyorDQPBLIWjpckVpH+ktuf6clA2IZ2celJP9n3RCzKKBn+jV32Q9lxZywBWCh2Vu
X-Gm-Gg: AZFdTZdN9m+17pUkDygRQorwpvidOZzr87PhbQZL15iWll0ije6UtvePK1oNvd5osNB
	UmD8bVbU8gOB/6XYJHyo+856wlPKIbnPMSHsC2vneVASbMAuwbupu2SjSYRMMdU1vyyu9j7PFiD
	uTUW57hVVOckw6rPhuNvcl/FMQcf6oLaAFRlYmPA3dPNjTDeResf281cYCW6yc9u8lhprAPEzIW
	PxOp6XDFbwJyhbkgOfln6Z2NYlnzVQ+UlmxE5LQj5A3s8vuQCmjtDLH5PEE2SouM8nkzHT8LmwO
	Y2WkwnZUUKCFTVmGixfzS0sJ/j0wqoNca0q43b7p+soL48tSgWJvK1s+yxilWhh8Z1S3tqkijgB
	7ljfaJvJVAjZss6Ly78gZTwQNEd5u5IM0mWSdm/ENTBwXCGC/D0L8xrojfOJyMufsuZGkA1cKk2
	okT6GZ/gI+17XhCOFeB+JACsNNX0vj2VET32osgUNLK67LVsN/us/o3WQ2yAM+y7kZKo2ohOhy
X-Received: by 2002:a05:6102:fa1:b0:7db:1584:498b with SMTP id ada2fe7eead31-7dbd0373f2emr56633137.34.1797354917615;
        Tue, 15 Dec 2026 09:15:17 -0800 (PST)
X-Received: by 2002:a05:6102:fa1:b0:7db:1584:498b with SMTP id ada2fe7eead31-7dbd0373f2emr56608137.34.1797354917060;
        Tue, 15 Dec 2026 09:15:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:51 +0200
Subject: [PATCH v2 13/14] ARM: dts: qcom: msm8974: add the USB3 controller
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
Message-Id: <20261215-msm8974-usb3-v2-13-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3588;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sF/x+3IKMUnXSO6RV6vALFogHKSGDpJmjhvucTyIfog=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWJqp3dSiS9i842zUCR367xx3kI2Yxggagkr
 E4YlwgXRiOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1iQAKCRCLPIo+Aiko
 1d5LB/9xo503j+eFHSLizMCtvERv2xV5XvMrmQBFXv/tdbQfR2h793X0Umx3uos9x6xP8LB/6l/
 qPZUZtH7C3GnL6jjtiX6jickuTfmP63uPGUE3NzneK5kzxeseJ4JzfEp9tRvXRtZWZMPG0sdYVr
 C2HZrbBPZllnqUr+vKzdvR9bzYdd7Vd9KbqwWpbk5itTKMZ5oiAmqVoiB/lGnRu48T7mBF1WDx5
 4sT4fCEshLzi/RkoE4QzrD03+PQlA9vbpyejiG9Ci34cgqcfZFvmUYWxkCidnWsFv7RwBKcR57x
 Z3qep17Ra2UEXeY8rg45d1FgAQxlA+lDxCWmIBv6orOadGi8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: EwncVqQzMGBQuKUz5v0NvebJ2BpMkJXz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX+/zAAPj4fUd/
 Mh/+iDFgfNQk5m4TOt9e7lEODRXzKrI1LZomY2BC1w2YmaMC7rAVV5cR3maH9cZbsBXWVY+suQ/
 fYKKfm8xe/68k+zv4vtVIfTzoeVbJXlKc9lGpvZIyKQmISddL3PdcJoq4umWwHsMN6i04EfGaMG
 c6XWX2k4N6mbs/K1by2PZhRRBSzum0aKgk6f1qxpcBvwq9ZUiaAn9jdmn1FtNCQwM8lYUKwG3/T
 TYKyorDUrxs0UGPsXvbgDq6Uq8lFsNdmdOKE5dnf9oOF4cHu2iiLCHWNQa+f33SKxznLFkQWlW+
 WhDBfioHjMCw+pE21e/Imig9LD2rHMXmrH1BGuWHcebhVwTdRkQM81ZeuLnwXeXiqlJvBg2JJPY
 8uSJBYWK+P4IscZfUSzuCK5zgyhYkyDjdTI8anOhEOrYT+rjCRNTRuAwl34oTFQN8uqY4vjiZA3
 fa0wG0PBj1SU4Mb8RGg==
X-Proofpoint-ORIG-GUID: EwncVqQzMGBQuKUz5v0NvebJ2BpMkJXz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX7DUDeESb0bD2
 z8COYAeSNPdkDnvY8Z7vHe4qtUOXqgmZedcuFvpAdbm+JLXrYOwguQIHjmcZeej8S4EqYrEUyMm
 33pI0ZtvhzZeKBVUcoPNpxCqFD/0Nzk=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2175a6 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=QnswvV2fMJ7hIk_PukEA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068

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
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 65 ++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index e405cf754c57..f427c92eebb0 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -714,6 +714,71 @@ blsp2_i2c6: i2c@f9968000 {
 			#size-cells = <0>;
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
+			#phy-cells = <0>;
+
+			qcom,rx-eq = <3>;
+			qcom,tx-deamp-3_5db = <22>;
+
+			status = "disabled";
+		};
+
 		usb: usb@f9a55000 {
 			compatible = "qcom,ci-hdrc";
 			reg = <0xf9a55000 0x200>,

-- 
2.47.3

