Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004659;
	b=V7yXX03W28oVVUCpgtwVGJsoHo/yPrMdq5+eEzW7BhASHXvRGWvI6CTDuezVohkVmLbh
	 FMXygeH+VSgFCvXfj6k1KyGkbrEdR22F8DYeasmWY+/nvveGYsVRqecksni9vxLrc4A/p
	 h4n6FCUwNfXhENK/Vsvy2ELQguvB8DfQaVFOmOoXDzPtJGbMh3y6VlOyXGirvnhXi/qQF
	 mxEmUf1VWfuZTZu7zutnIKTH4QR5V3r3rBPQ+mLAQ0t5A6BItwML81UC7Yj5LFOv4GUKy
	 EoJDD79OUGrt4EW0wX1y7K9vOftD0XIM1qXxHfVp0H725AcdUBr4yVXOdPV6LeKAUwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FOD1lpuYeUOuNIFZjKpr3EJnJ4xyW8FvXdkLgpmmJtM=;
	b=tPuh6iqZAH1dTa8DbB5EZKLTX0do1lzpfvo04GY/SOb9dnqbDN5YOaqxS+81UvCcAVHu
	 jyygr9Cdr49C6CuUcJUP84acTMFyY/qMd8FnsftOM/xHhyI7DbzJHrMzIxuqcPrNLx59J
	 kAo758rU1XyoYVmauJPbVoCULy/fqY33TZW/NDQt/yJ0SpDBCHoHP9/E5A/KVDox0l0bw
	 tS/ukJ2UfyyAa6phP8PdA6sBynE7MILlRRUJ2D3UN0QoQnfExKpCJlrud3VhcALFqnjtD
	 Bcin2XHKk0RZwm/Fl9ZWryewnzua0sKzzBNXBDtx4R3pRmNmXAHxDH/0TJGHrPcNlAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VgymCDIH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RPzlojAk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7AD606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7AD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VgymCDIH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RPzlojAk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41DW91349529
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:44:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FOD1lpuYeUOuNIFZjKpr3EJnJ4xyW8FvXdkLgpmmJtM=; b=VgymCDIH31x8CbPp
	ef1ma0ivHqqG9FeZsDv/DXpAHHZJQ6WoxaXoTc0hdTadSKXwiEcc2cx+5Ff+3ngy
	uvMze/V2o4G4aQ5UNmsg+VfAo6ecowM9isR+kppMAIn79qSNJU1gtcGS3/tMe6Nu
	AldbI0jLoMdXA0DyLBqz09nSEf4NIDngymz5QSprvOtoLTtm89iyry7uvvBKSmZ9
	p3Zy+GFzo90/Bii0AertWkXAa6UXBYvl3iLErdf2MXWgfZpYNDCDZAY0e9C4b1gE
	9TmXqvg9Ho2kl4pPalbicBLg+wiOZHBtuhdkjlAoqoHZgAK6dyE7dLQdFg/04hVF
	7k18yg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg9jwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:44:17 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38d06971444so800123eec.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:44:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004657; x=1798609457; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOD1lpuYeUOuNIFZjKpr3EJnJ4xyW8FvXdkLgpmmJtM=;
        b=RPzlojAk6sV7HjRw6e0/M38XSZdz3FpkQrWN3NMf7CA/5sY8bz1rmG29qRVYlURVz5
         lmfRGtFzjSfkAFLSY02i7TF6Sn+0CuMGuxsxdtRPHb5FjxkASCKLKSSBIl1l1879ZvIt
         FskJwuY4tQCE89lb1awaVJXT/5FpduogodOOM64GmZZflEq1rbTzqBBUUCi34IWwr6cy
         BGFEyeb25hOVzgfD0HF8HydeEOfuYklWeEE2NBld2ye8lHC41LQ16/WembzcDWHh7HW5
         bKUCKau1sGOVWU7y3DYrdMJoSk3Cg1q9Dg0j4xabuSRA2EK0AGQChcNPPQR8dFfRxLcZ
         kk+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004657; x=1798609457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FOD1lpuYeUOuNIFZjKpr3EJnJ4xyW8FvXdkLgpmmJtM=;
        b=JFNZtK0kBiuLXxjaFGg875+ywFXg2WHDtbySNh3WgxC7Opi2keva8QmTeovq4ViWtH
         g7fsmimtRNZ8MCMXk25a3jjVz7cYwTQ0K5uLI1qpd35bkemk0KId9XVf9+EsYA1abao9
         K1JQzbHjj4j99NfVb004QCmcJSUGd/eMt1wGxv73f3SqWdJG29H2dFbEyKYBsI14/9V7
         D4LVVkmVXiT5dVw7QVu2hKdzTaD83Mwxsg6NR/SgGUpPxbKWZpkQavWSYo4m4/V7Iuhl
         MsVdeMJg7lxFS3gmHutH2Lv0wtYW+psle5Yrhe/NDqahR+azS6V0x4s0wTsBy80+IH6C
         bCUQ==
X-Forwarded-Encrypted: i=1; AL+hErGEVP3lHE0BTtqeTeN0zUZqaqQeTS0ZCjAvlBkF/nyldCST4esC63+oU94rMNVABhpkfD4Ikqe/8MGZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFKjPycxjN3qBBcEaNfZ6c10x+mB4JOYDOmohhByfQwLnzaN/VI
	LRmfz4QqHKZ0YmgGJ1O6eZnx4G23TByjyXWOf2Yznim57/erCIDlkxKLlsSRXDXuxkcqeOAh9oy
	Bfu0A0klrddk84eT9haEG0QMz7XoOI39gABSKjpg6kQwtCFDwgzteSsdLZ8coNcXDiZQVQVLr
X-Gm-Gg: AZFdTZdJkFL2tauVrJFv1XIpC8WHWBPHW1F4bhj5dE+RH+igxK4TW9Cf9QYlRYIkrUK
	mPYp7Ao/X93/A9lQwte3L3iPvfzUW94QD0aQKqD7pH151H7vbab4o7WJOPhHIMm/a5qlsGAZaSm
	SnXMWxPqLu+AiJx3MegDAJJWDY+ht46M9g8CLB5y9M0+pytTtYij1cncGJbkWGQ914UjyRNFLb0
	s7isxl8XjeuNLj8cXzWTJZDzyD5zWmppwGx4bTpZ5QZCxusJnIL6M5HTRqVh8F8Hk1cGWq/bfBS
	R317lxqT0/gohKDyCbPOFiPXTjyGHFd1EnCTVbe0FXL0Sq5e9er7aoZ1dUekB05vFXxcmXUKk3F
	bW0GcEp2EZVRzAgCw5zy1w5HrkwIdzlT9ER5UxmZaJWrpIIy+I9DRZIhqge81OGOv4AEkdqizYn
	zoTeZ8O8S9YypJVPEjmM4=
X-Received: by 2002:a05:7300:a94e:b0:386:a193:7eeb with SMTP id 5a478bee46e88-38b27904de0mr6088752eec.30.1798004656881;
        Tue, 22 Dec 2026 21:44:16 -0800 (PST)
X-Received: by 2002:a05:7300:a94e:b0:386:a193:7eeb with SMTP id 5a478bee46e88-38b27904de0mr6088411eec.30.1798004651465;
        Tue, 22 Dec 2026 21:44:11 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:44:11 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:13:05 +0530
Subject: [PATCH 20/22] arm64: dts: qcom: sm8150: Add OPP tables for PCIe
 controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-20-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=3556;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=0tR6VAeuv+FQcs+sTm3vi/Qo9wox3XlIcI2rlD+2OAg=;
 b=xm0DCxJxls+agbNg/nJ4ectviL65N78UaFxrAE4Hn1lcgdxTstDXeGZsSTjO5wCuUULP9lcB3
 QDYcB+HesKbDyHbOWUYnZ8fFO3SLLLDNGnAModqAHN3wLL/mIs+miPG
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: ldrk-iOPAds3uSUoLFnC0gUgIwK1wEQ2
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b5fb1 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=qQkGquXN9PvF_GGjQ98A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: ldrk-iOPAds3uSUoLFnC0gUgIwK1wEQ2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX8MTg6HOW5jzs
 Ui46D94b5YvI/XBkdf/eH8/CFiUV67GSS6bqtRvpbFt/ljmIE6Bs9fjLc9XcfkIt3buJB/116Ir
 V/sWnKYjpZdNiHeg8+fDcU1IivmP9Ic=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX9wbUgKEPvoNC
 NffpzsTNjD5iTOS/DjgfD5tBE/zFTs8AUGv3nDEf5/+kT862ljsw2DgRyyRUMNXL8+RNs2K8Kv8
 vA9/0Bb3pYr+Xf9Yg5qYra1ZtRuaZOtADJt0KaoOthFIfI/cL068Uyq20lqPfTXm7yTM9sGg905
 DPq5yL24xRbNP76OOO5GhQPvsDkg0ApymeDQ/9YuuY/S3DJlaELBO6G+r28AocuEMkTMlWUUJQ+
 UBNtBWtLPtDieBAng3XBaa0CFO/hyvapM7lJG294ZOylmtKbOqt3YvVuQRqQnBR17mtUzYHAOY6
 vqQFEwZoQkz0UeGqa7NRJSAl0a6aucAc3Tg8RkKPE4zOmZMJy4hE0XVcW1RQzpCEm6i8OFbfD28
 9I5rIDHr1d6eblVOT60U7hot9dStdf7EgLZepAiMvvnk0T72LbCjK9lSWfh1ZFIbJKDqKJMqi2c
 m1XqkM3+T8PJdB5NPhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on SM8150 to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 84 ++++++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index aa76d7ac3802..f79ca01fee67 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -1852,6 +1852,8 @@ pcie0: pcie@1c00000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <1>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -1916,6 +1918,34 @@ &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie0_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -1972,6 +2002,8 @@ pcie1: pcie@1c08000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2041,6 +2073,58 @@ &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie1_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

