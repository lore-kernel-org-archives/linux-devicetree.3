Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536749;
	b=MVlWFb2l3gfliR/2vM2pKMFL7EeV3jpA8O+EEgP8acSCYSkXczEtTDKt3vkZD0jRCAhv
	 9l1GBWsVSx4v8IpdcAhxYGTDU6yAC8IgOMTPWxRhQyVnb1nUgrFl4HJDySQNtHJrV2T5l
	 CNrAPgMF1INzvvnxqyo05q32NSBJkbZXZ+OHHoIyNMAjZqrOL10RoWz2P23oRBOtITE7s
	 IxdskPKfY8jHnVPOpK3MXiOBAGgrzOAu1Z41D/z67Tca/LyR4R2maxr+SVkf4M4Z0/8Mt
	 MigFADfnUUVQ4aQUgIiH3w0XBOlRNMXD/kcJZwwiGXSZVr/LWiGoM0DIjtv7/bmTfLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=;
	b=3UZuD7JKEiv+pEznBxCCBmzOvf3g9CgBCvu5q8x/i4HQUluGJrqC7/k7IDxEu/yEpDg9
	 KBRNkbEkUmF02RjqzP/W5QjHGCr3eYYZb0kngbWY3OtahYDh7I5vDZoeLAgAkLacHn1q8
	 BG80h6JF8dr7I6UnUy/tBZ10yM8+jWxyYrQOQ6Pdfj80+6z2zq6QeNBJkj6m0EfBkZYje
	 XAbLuLN7NXxUM1tFXFYdXIs4eLfakqbjVDf8mI7D0DRAxJCgoOXXtGNKGXZGWWMyxEIF0
	 BOCMwxHftgAE5sy5WISQt6ROmbFm7RMB13FUDU15voxOgvXkgauZcvZo2Vy8E86USkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWLWj4dy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNEnh9vc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE28606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWLWj4dy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNEnh9vc
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJbD0A392416
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=; b=LWLWj4dyAIwx9XiF
	Jq7mflOhlxFqwEFAOE16fQHwunTc188ZYywFP/R3W2ftUPXF10cKFttDxVoxAaD0
	v7Da3QQJgosGEueBCxvN6asdmgWrvgbnnX9KwfvUXG0ip1pi8YgK0v3PN8SMYybM
	1hz/+bmuuxiFQTti+GuXWFJXDWXvV2BMTRVtlvIWO2LJyYi6LDZqsU09dFQLa+rn
	IxnRmU5GiEUUxB9BXbm5/5gr3GgkU9cJkOEP2NDbri25dPjSrno+AnvXc8kDkoKy
	hJY+i2Z+Dhc6lN7Wk1Vq9o+3KdkydCQ7I4Sao9oX3MxtX0cZyBm/1paAGLzHmPYW
	36R7RA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgkwbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94cf0da7f56so253176685a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536747; x=1798141547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=;
        b=eNEnh9vcnAiCFqeYtQiVCFvrJIgtV3mAySHipqHUdMMSNGx/FwmzyAtWEOMMrQuKlQ
         f1EO7Knm8bvGOhx8hOItmIzyPwA29uG4ZyQK2VBMjxzggFxl9zvY2Ce/eK1NW/0oyOvx
         dVYTLennythSIxrhJFoudcWGknxBukKfXW9WV8a+vyLeL+JzOLaDgY5q45ECWaoF3Hql
         gOM3V0MUyd9VXIA/TFlNNI+YilU5rBY9hqLVWg2CrktpobxfCGK7ldSAf4dP+RYwuYZt
         miVgRX7F7aEYOrJDeLSjNT4c9hcCG8phECeBjJXdmC0iBHkNBm9ghiDw7sMYgbYXWguM
         BTOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536747; x=1798141547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=;
        b=D+07UWfuZvOG7B86LjOOlYDZifNnQkKSN2DHFae1Bn0HRUBY9pFWLOJ3Dsvc72ZKHr
         CizlYrNbWuZAPdmfrhsD/PNQMp5gdiNaaDlAv3cLaGb5HmzVqbsUkaRs9HAKFfJkIlpg
         ODBnf6IgugZmb/8Rb2V4eW4sxitI/2ZUwb7pwZFC0CPs1fX2UA1SP7eurHQTovIxZi2w
         rKKgwQuV/bas+OX1iAtpJ6sm9W9tSuAF2RaFXuh3Bu8velxCK5eHDCl4FRAQ/gk5HLeZ
         7Liwmpz23NWLA+0kuCMARuPlTe8Nh9LnaEkUHdOvn/4L0M5evnBSsKqP9lueVlk0TAKr
         kBmQ==
X-Forwarded-Encrypted: i=1; AL+hErFAu6EyowjD8qSthSKPSTRlhiuOEzKSip/bjht1DJ80g6/YaoxWw2GgM4ILxgFkbZXc7nXPqjR+Egob@vger.kernel.org
X-Gm-Message-State: AB4q+uHACHhB9K8XhTdF8VnbOqBoCDwocOqAY30hpZ7L+m/Fwqb5rQIh
	Pne6QsO66kuLkip1ihFTeJwFlO/M8irCwQ5zWiMY7vZyVSo9w3bIqSyxqB3+IJlNSe/k4f7koDW
	oT4Eb55sfRT4EL3KLOMvg+EGTXVME3wyPXDCgM1HTIBTBv6Wr2KazXqgvcqKUteTA
X-Gm-Gg: AZFdTZcXhqCO9rR0dplDKeRv+u06l7BeSPVLk0IL9+97g3Zv6/us0faXjB1PhaEmGYs
	2xHrmI1QU6rl7MVGPf8u3S9jAOxD79vQwqWPkoSWvlImgDGtZyIzn7ANMbhPPq0b7TF/bqb9jAT
	x7nbEQjyHv4goXx6IdUoNxmXD0QHWfAWLuiy8tLkR7MYMri952caLNDc8/E/UB2taLIe/iQzIsd
	aThAbvpI/jDUJsN4CL41AU37o/uhQ48/o+w9/vu72UktuMPclBH/bef0wY4HJClnMXQEMy5o9Fs
	T0Lwsqu42K7cLy2xkcfcmh1mxOmxOANmDXE5KS8QGYUl1DWYHKG5IcFjv3Pu7V3Xi3WEhHttSO5
	rLo9fmxWj8RUWGr7xnKIn9SpVXgj8/qBViVhpDFSVlzya3vHCwMqkfKOkJzxv3iW8S03/h0m7x1
	wFQJt7ccQNL8dz+ZFEf/S7ViiNsD28oGSFdM5YE/5IfSSPNa1wts1D/rvKtKYagyIdDZrW8BlS
X-Received: by 2002:a05:620a:2313:20b0:94c:9c51:c9ce with SMTP id af79cd13be357-94f125d1a92mr384162685a.55.1797536747160;
        Thu, 17 Dec 2026 11:45:47 -0800 (PST)
X-Received: by 2002:a05:620a:2313:20b0:94c:9c51:c9ce with SMTP id af79cd13be357-94f125d1a92mr384159285a.55.1797536746691;
        Thu, 17 Dec 2026 11:45:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:32 +0200
Subject: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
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
Message-Id: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2568;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/ejVvuN3RT129WTBkqPPzidciSp2MtOINzQNf18jC3s=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvfbHHfyCLWo+oIzRLB6wA5uZjDjeAOlJAdE
 2BivWoK3IKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73wAKCRCLPIo+Aiko
 1byYB/sHmMJg1tYxP8mrIlpk0M5Jfrav0RBfYBK94SVducz6vMpm/BkmOr+56E6/654UrYvdE+C
 XBgC9tTlyN65jKRIV3Aln7wVGnGlCKC8SIwJesjSOv8EsAhWUzwtsIBbSUKIAUD7taYtmI6V+7Y
 smrCpD2w1nfs3eOJ1oqXgBZrzvOy/iIl+ie4K/n5rw1Twm9rb5GIf8wU1HXbDs3g2pKYkOU+K9h
 Rn/jiRoh04N5zkWvrFFoTxfj32xQOpLH2kDOufUI4w6SngVQNAabIZDcpMvAXYnFrxUs9mzG+rd
 tl4p4jorjAFT6pUnurYPeAkRajgsxgcUlo/AQyyhMjnJZBrt
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: qQ7LUzLCsljLirBwbUXX1cwSMp5oDUhv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX/BeuZjJaJ3l7
 KMFh7LMZtIVVKF/cVV1FciTJ+0OIR2An1wFG0ZRNgeIjbStwzfgAf84x2w7tw8xOtSCXgbg3SD9
 RiPCLGI4r5etg0dqJKf3iVll4ZQd0cUBbyVX+XulfaHI0PZ6rd/8RuS3OilMcNWELE5haXRCEav
 wcNhqVawskwgjr8jchU8vIU8kznKHr8GSJMtnp4lQB4sBgnggvUj7q7QtXWjKwEpom7WCBg395Q
 OVrHBWpzrE1WjeVwbwem5JkEB9HMzSM7V4pq0bEvpJaHAAklCcFxbk1LfzXt7zY0US4f6dgkxpO
 LB/II5xKJvn0hlxtsXtW8Jl/j9D5384cxH5qS6jPKXR/cIGSoOqhGSjmEeOQoQC9Mey2ryRGeO5
 6QHu5oFDNiKRjzXXizUTK6eznWqHsAVGHy+LubfbQTJf7dCA53vLkTc/DWkZUMDJ2/YeNCO7m4H
 b//b2rse5/OGEmIohbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX35tQ7sGW464N
 Yv6ZOX3Y+5pRZJL+bs23yXwzPC2SHpwHzeqRjPjlnLGEjiOtBaB8ubJQwD/ecyoyceCUtwSBh3U
 TG4QB+tIZVsLk/oPIxEzBeaQMjpKp58=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b243beb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=sO6z74UmM8PaZcTTbYUA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: qQ7LUzLCsljLirBwbUXX1cwSMp5oDUhv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
which runs the sensors stack. Add its remoteproc node together with the
SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 64 +++++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a7485b62fe3d..fad99cc0bd8e 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2525,6 +2525,70 @@ glink-edge {
 			};
 		};
 
+		remoteproc_slpi: remoteproc@5c00000 {
+			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
+			reg = <0x0 0x05c00000 0x0 0x4000>;
+
+			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog", "fatal", "ready",
+					  "handover", "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC8180X_LCX>,
+					<&rpmhpd SC8180X_LMX>;
+			power-domain-names = "lcx", "lmx";
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&slpi_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts = <GIC_SPI 170 IRQ_TYPE_EDGE_RISING>;
+				label = "dsps";
+				qcom,remote-pid = <3>;
+				mboxes = <&apss_shared 24>;
+
+				fastrpc {
+					compatible = "qcom,fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "sdsp";
+					qcom,non-secure-domain;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@1 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <1>;
+						iommus = <&apps_smmu 0x5a1 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x5a2 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x5a3 0x0>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
 		remoteproc_cdsp: remoteproc@8300000 {
 			compatible = "qcom,sc8180x-cdsp-pas";
 			reg = <0x0 0x08300000 0x0 0x4040>;

-- 
2.47.3

