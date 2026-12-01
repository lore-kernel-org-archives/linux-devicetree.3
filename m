Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095725;
	b=gVyLJEP347pZ9Qfm9yt1NGUHKAC9quRu/X3eEWC4Xbhflm6ZDoP+mSt79AjF0ejrJOwG
	 jh1fXHW71ibzghjNviIVJ3usodT0pvOAZsfi426i/LTGbXM5U9l4iD4g16IK/MqSobmLb
	 IOQBkc0ky833Kf0us0udahPSqnuSPOpUF72j2nQ/UfiqcbQRlo+WAuCCCVkxXDiENP9fR
	 myLJnexHAQZm0A7jTjzHwKF2KtqBCYBQeEorMCV5smAqvB7ho9J4WcA6qzn+uWz3EITGB
	 fmPRJOMf2VrxZGzPvoMbnqJ5tVdwXPspxhvZuv+RApAffu9viALBnqAOtYVHdW8Hk7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZA+7kTH2yM0MQa0NUTQDEkDLFWdCF4ExCvTV0ZLvE8A=;
	b=plIggPUkyP4eCt7sgh0nOJ+EPCXNJM3YllDUesOFEPaqfYkAdL9/eUhaItNU25yF1E74
	 W+w1XF8Dvs5o0mf4TRD8Fmecr1Uf/8WXDMsqwy1t+vfwf59jBqig8Dh1HhkyQ4ryi+PM+
	 /75wi/Ll476zhZ0fgBzbYcbqAARW402gCwdzVn3HvVayssR62KmN6ecmRYaLUsIuO3MdA
	 M8b58+RqpNw26u+FqySqRK/AXLgwk20jY0W95FSjqukp2iBgkXpUOS0LKHfY4Dp3UQTVC
	 8QtcH8Xqr7F9JHMBQ8NC2zhOSV0WQhGGjgqwU2Jlqf3K/9Yg7+rasZ8BrC6WHepmgQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fEIRkLvq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SHM3vqir;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94984606A32C
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 03:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94984606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fEIRkLvq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SHM3vqir
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LFYt3942270
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 03:28:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZA+7kTH2yM0MQa0NUTQDEkDLFWdCF4ExCvTV0ZLvE8A=; b=fEIRkLvqAZHOYlzs
	68qdJ6q8fVz+T53KnYanepwH4SQN0xz1jb1MgUtaNnAIssP3W3k8HU7IUjReDI+C
	dU/rKcaSAA2x0yAwq5iE6iRWMANnI3Olh/w02nShU8/vqQgTiHxxQk6wrH78pkpd
	g80/q/INxQQk9ZIw/FHrPB7AU4Ia29tzhPiPkZoYfsomIZXFwFysQrtJPJwq257c
	kYmxEi5/2T82/MqHqHGBb5rtLNV8Ft0bPJaDaZOyEf9qESBXYlavATAIXJjZsWBU
	GHnTOrOp2aiHp1MxNy1pQ5onAlEV53qD4bOb8iReqvIxu8t5e3XIRVYThuaXPxXW
	exfCig==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfvdv5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 03:28:43 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3e7ba879so207322201cf.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 19:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796095723; x=1796700523; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZA+7kTH2yM0MQa0NUTQDEkDLFWdCF4ExCvTV0ZLvE8A=;
        b=SHM3vqirR7ses5k53ApEiE+Z/lQBvLRG/VtZVXj5Wnllo8VKixs/QIAsHcihnolzID
         jWWmtc+PmV6fD+D3z3XodISMZwLr5HsJrb/yGDd2zd4y85sVJBtQofqYzA9JvgS4/T1Y
         VQL9D7ovA3DGUiMTxa9hQZ4xwz3Vhf+1B9TARSOCvns6wM3UpWBUqS+yjqJnAWeDOTDV
         Vzb4lyQNesKEnz8r9kYsH24QYTw2DGVHXkTPwNhvGD8A71qr+7t7M5pPHrJ87bGG9yiv
         eilwYQHACp9B2vNJJy9DIY5QjnIPj5wZ1tYL1dFcONvJfSvikznnUnoLT419fFn5ZCVx
         LIhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095723; x=1796700523;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZA+7kTH2yM0MQa0NUTQDEkDLFWdCF4ExCvTV0ZLvE8A=;
        b=cCiZnCbKBuctssW1pKsA4KIiSyRC10uAWXn6ELxIqH+wnjUwv+OVpDRZvVbSL3bxny
         dsXKdYV3mv9tcJOviPhLUXPxdU64F3S3KP/O06AYjMWjyN4xfIubPKIyec/029jkI+8W
         0mC4hEBpQB//qYtf/1h/jOjIFdkYnXyshRh6sh3k4kkL/IYY3kkUP4d8iykicgV9Gp3A
         7ErR5AaQpgGg35Q/umRAcguarsMXA5sS1K8Rzys5V/O7WseCG2JC4fMKLJHRrlwPDbrN
         RLwTzjlKllM/SvqJ1mFSZX+5KdZCJQY/8cSoAN9Pts73kIlmrY1AFvr7k3AQm/jTDVqj
         LGEg==
X-Forwarded-Encrypted: i=1; AL+hErHLmDAhNDDxLbR33WvhUhQHrXOkWHdZ7VZTdq8RC3hL7r4rgGtDtttsDyzIZmd7WfODMypBLoW03nSG@vger.kernel.org
X-Gm-Message-State: APuU4Z9/sxSwSe/Ynp6Sm3nJg6Di5Z5TYng+/woCXKRzRsultEBb2pNT
	0yxMMnY5EbTxUV/VXCiYR7Uw+MC7IZWke77PnAbK1aqC1aHL3le9rpiKSnUd4WopjiJ1tedrGcA
	Sseu+9m9NQQ0x4/KX7WAmCSts3YrKuijvaKLd1j6ggT6qMe4c9hTJj7cLaQt8queCNCDApwL26A
	o=
X-Gm-Gg: AZFdTZdm9SOyNT1c1vyklPHm4EDtQsAp7+zfn2Fx/1ZyVILxmB01grCYJE6K1RBKi+y
	5I97zI3XOp6asqD8JJ4JYGqMiOzb/6+WHWLcnrhKJ7revSpIucNntI1HDPJ5sGv/miFHoTJcNe+
	rWuI1OmmDRKFJ/JKcezAbwV0Tkimk9Fdh3WhWBvMLMMiLXZ25o7BcRDpwGimg1Qv4fnEPyASkWM
	FFqBHQ6h/F7O8OWFZT6IHzRKzbcTAtdBA2GIdzX+yDPeVu+ostSP9ozqjrMsMxuDxhKuc1+RMh1
	4fuiw3RLFNnYqoXLujBFO3/pxqMhxE0b2lY+5FCSAe++d/Zbdr2u34KGCQwel+HLmtpA9WMse4R
	oj5g4vCfBYs/8FnyAJIMty9B2/PqMxOdUxBYn7GpqFZBw2/nV7fBnYt589CSeSdqvFvVjrs0voA
	qCTSXN64HRgoQ/TpX786/a+JU3alLW02EoPCiy1dQL
X-Received: by 2002:a05:620a:6011:b0:949:733e:ddd8 with SMTP id af79cd13be357-949ba9ef1c1mr5830383585a.54.1796095722870;
        Mon, 30 Nov 2026 19:28:42 -0800 (PST)
X-Received: by 2002:a05:620a:6011:b0:949:733e:ddd8 with SMTP id af79cd13be357-949ba9ef1c1mr5830381085a.54.1796095722417;
        Mon, 30 Nov 2026 19:28:42 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb418241sm2679643285a.38.2026.11.30.19.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:28:42 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:26:08 +0800
Subject: [PATCH v3 2/3] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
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
Message-Id: <20261201-hamoa_evk-v3-2-d3dba76b3267@oss.qualcomm.com>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796095663; l=1848;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=pF/Tgx8ats0ga3dV0XaXVtRiK49jFy3qRrcqgWnVl9g=;
 b=+ssITW4r/GIYTEkvVQIID+9WNDQY8NQnRk66psFvhakfKGjx1UluzIEHEsIiuFXxwlCnUXTgY
 G1jsyKA90dbCHq+JO5MjxCN0lrVpky52C1Rc7EdEs0GtH5EoxI9WzrQ
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfX4iLbF6n19EoM
 OSqdaMzvuoNo1QH4rrAP7wxkQMFTO92Mw4DZzYpwUe/EH1zOtNRtiwwZi3r7zFMdSQrIbv9yGoP
 JswsPL/w35fIJLkTnkrO2MASUUmlsEQ=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0e3eeb cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=RSBLeK-T4UO3RqISSHwA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: eAEcxFCQ3ijbVRN-bdXfzuvWiuuwfiSn
X-Proofpoint-GUID: eAEcxFCQ3ijbVRN-bdXfzuvWiuuwfiSn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfX0sBkiiEd3iOd
 z1X5Rwt/zU/Wg2f925BohVipD0dZALrH+7C2Wc7ypCByVCecYBt2H0vbZmt32sj6Swki2m5fQQ7
 Lv4lAEsodNgHZZszfRJ7gKPwtvHGODhbIU3ALuY9GEINnfRDi6Ej6rBlITto3urwKQgfyWFSFtA
 Dfx6OGDJ/J2ZgEG7n+VeqQ1WDvT0xloKYQD3g8PdpMVoAEbPUKtNhP0v9ou5Qz2GG2SvfhLytry
 4ZyIK/9WrUPhbJlOQLGYViVi7vVbiUXVXcLJNKqIBKnnz87yqwXKfDqYzLz95Qk1LKmxKAeMYga
 VtZySIvQmn7DS3FV322I7hyNCUZix12xV3XP6unab0wXnh2IFZmYApo5hrAAClUaNchtpcafuCB
 4Madm4S8wkycM6qG4ZnV1MrSsadjiiMn1+g2SfN30/zNXEokeZxKpMiq+Zt9bJnd1SD0GlYu4EP
 vleVQPz0ph3wiuc9rBA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010013

The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
by TLMM GPIO19. Describe it as a fixed regulator together with its enable
pin state, and add the CAM1 MCLK and reset pin states, so that camera
module overlays can reference them.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
index 484cb9ee18a22540561d1320f6921db37b849312..821d1960de6089833874419334297c0913650855 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
@@ -221,6 +221,21 @@ pmic_glink_ss2_con_sbu_in: endpoint {
 		};
 	};
 
+	vreg_cam1_3p3: regulator-cam1-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_CAM1_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		startup-delay-us = <1000>;
+
+		gpio = <&tlmm 19 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&cam1_reg_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_nvme: regulator-nvme {
 		compatible = "regulator-fixed";
 
@@ -1249,6 +1264,29 @@ right_tweeter: speaker@0,1 {
 };
 
 &tlmm {
+	cam1_default: cam1-default-state {
+		mclk-pins {
+			pins = "gpio97";
+			function = "cam_mclk";
+			drive-strength = <16>;
+			bias-disable;
+		};
+
+		reset-n-pins {
+			pins = "gpio110";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+	};
+
+	cam1_reg_en: cam1-reg-en-state {
+		pins = "gpio19";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	ec_int_n_default: ec-int-n-state {
 		pins = "gpio66";
 		function = "gpio";

-- 
2.34.1

