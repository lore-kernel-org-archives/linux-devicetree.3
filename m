Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795939771;
	b=Bu0JRM7qgpGAJEzBE/0+CTQHnq6KjrpHw5Ql50pZVtEU2MuY8uHnkidm5oBnTZReeqqC
	 IWpJUxGLl+Ne0LzvTgHuA3E9jSaEnfUDedNWeSyldMsEEEnVG2vF0TQWzDD+WS2ZQdPZM
	 iv/zTxy+eRMMGE/MBlV6nuEPAPDAEtK+KTquFS2EB7zv9J4NrEa4w0WS2NW2FJsP5B86I
	 dWvXYyw0jrd7UXBEhEAQ52it3jyyeXEpAmuzs5aMlkWx7y1s72dN6z//MJ5HduzqCYFmr
	 30BauZLfNi3DUaGUHx3mCT6XlS6W7Gvx7OgH1pSqG63Rk6OmmFeEImK8mbapKGbgCQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939771;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vUoAb3goy3xj5VhXsMLl0fG4sIHp7YiNz4bC0UWCNQY=;
	b=ZJodQ0IMV2y1DPTSwtPGycNzTZg79B8H5Qo/HQuJfXytBqmmZH1HrwLQHJGIDppfl8Kf
	 2JLbQGJ/qEFdjZB5VxlgZoLNzMIJ9BzeTmqYOAMPEL5Kt0z8LDv6+m4/2uiKizjvluqun
	 uk8MGLrlkHQ9HLL23F/6JDyjqLKP96lfw/LjO1JFoTZHGoW7daSDlw15i3jA0UxzFX5kA
	 F1ZyUL5SYqjS/uWvTipucg/5h3YLw65lmC3A9LTOB9yj2+28rCJI2rHcSyNWNw0R5THpw
	 m8rBYXfXtYbbzwfEVytGDy6XlrEQTAllatK8AMzHjIB3Tm4Qwl7nijym4nS5ppoMU5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FNpR9ofh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TXbvx9Qk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1C8606A323
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 08:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1C8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FNpR9ofh;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TXbvx9Qk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4IMna2579785
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 08:09:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=vUoAb3goy3xj5VhXsMLl0f
	G4sIHp7YiNz4bC0UWCNQY=; b=FNpR9ofh4xKUiQCJ9I1T4RFvblLDSgVfOaE89d
	CZmMfUYYcfpdbmA5WLxXQkecudlyOSdz2cYBfnrRcrPejHIiXw/+Zc6aOo0K3yFu
	Kft3C7iQi6WHz0JfY6PEex7nX0q95QAEADl8WGpkhqudgAY0MWvt+a3UrFlEQrBu
	v62hBql+HTl/AenD1JtMbhyhJG7JmM2gLppDPffXCtrQ6vB6gHw7D4ZQ23iRGpDx
	soFHEIYH0JSskMcbkAp0wM58fcbIxASbPyvuhAZPT7wpd3RjZnBVxt6etOOfuIiz
	HBeqv6eZjPUPIFeCHSQtVAYi7hCRKTCay4c7yPa7xMy99MXw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7p9gjnt5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 08:09:29 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386177b0516so1194983eec.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 00:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795939768; x=1796544568; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vUoAb3goy3xj5VhXsMLl0fG4sIHp7YiNz4bC0UWCNQY=;
        b=TXbvx9QkDnLYDCrzKryG+xA5bZctu0SGv5ZSLbASeh3cZRvbj8Vm5I280rHXmlpTaH
         wUGxrb/XJJNPt/svEgItj77GkxnQpEhLeohOL0boUCC3geH6ufZtLW5o8I983otMx1XM
         fQAXkyl68lsRvwus4NQ2p5uhDTzbtrZBU0yGM5IEKuYod9O/9iAqw3GTvBJy3OiIPesr
         6/FD3mo3MBkOnhEvtJy4HbP4GbX7SAWAbd3gOp4/BrA0bsWRjlGmZpjHmnH9oKmHyoAn
         FKJhALMoo2o+wEcF/iGvnRyg+9SMlaeBB7e3puFlCcueKG/VyRcZVyNMHK550dphsawE
         FBjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795939768; x=1796544568;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vUoAb3goy3xj5VhXsMLl0fG4sIHp7YiNz4bC0UWCNQY=;
        b=xWzBsW2zWSDPLbvm1pZeH9WNoRS/aNpo7xcfVBdvIfAIuATLUJfTgc84MUfvUMF2nB
         rZQ2CCWVaJVKIlf9ujdBvS0g9j5nwomvb9rThxO1zVjHMyTePA5gIUbUwBCuqYJNeceW
         ySiahGyqRIbDaQiUBWptUYgyW25YnZU7xTd1i9lR5HerpU5+rrY29fQdTQulwmqF8IES
         vy1H7kdW2qWbKv8jptdxATjFFvA2qhRZIxKplye7hu+nF7y3lGT06Hlk+TPjpQU4XOcA
         2fN3dgh7h7YqnPYfth3cecKu6ySPtZoiF48vURC4BodLcYvbejQfU/SipfADoW/9YYX+
         Xtdw==
X-Forwarded-Encrypted: i=1; AL+hErHSs7oiqB6VwlpzwK9TK6qSlW98EBLDduIG4fDVNQpInmTAgpco13JOPVGOZDNZdhocWA+9Wgzygwkq@vger.kernel.org
X-Gm-Message-State: APuU4Z9PVMRRHfpBum8S65jsU5DMT8FKagAc3yrSM/lvYuHSWGNXuuh4
	HkTGxNY8aM1d1QEWRNRdXvwUJQkio0sX/DoVSQO4L190M3k/OeEYV77PP95AuVJMjT4mhLYtn75
	7Li9xlzkLWBHD9JezXvrUKzygbsz7d6m8OFZVYRvsHtEQsrUH09tcEutKwY56TGMY
X-Gm-Gg: AZFdTZe+EJi/PneVdo+m38iFa59XESS9nYO3M9Gx4LU8KDAIY3Qk6QEa2DNPifzBzCv
	Z8sh1c51MRztvNbOD6b2X01a7kUVUH1YcxeVdX8vbf0CzlINICpHtkGeTNZ5QoO0xCXjtn/UFBM
	bXb8dOi4D/zkz5Ef2TzqJzcDxeDNp85MjLet0wlq4aoYQZte4XoQH6Z4z9OdnJBZYv7OuSEw7Ny
	Jekosy0+wK1IeB/MoB4mb8YmBzhAeqoQR0aOWyQgvRa6MXL0ag7M4OeIsrDlCOtVAZDn8iUzrjj
	EbaYqbQVr25xI0N13IExprFM1A2MpTdgTaJTpG9F9OtUeE0SCemtygeAv/QWkh3Zh98L3h8JvYV
	vGl/6z7h+lZfxScPmGe+SoToqxtdhbfKm5LEy3Pf/u7BlrcIG++1bRRXmxztd4/mls4Y/S6ezpP
	s=
X-Received: by 2002:a05:693c:414e:10b0:386:a1ae:6762 with SMTP id 5a478bee46e88-386a1ae6d5fmr26595672eec.36.1795939768524;
        Sun, 29 Nov 2026 00:09:28 -0800 (PST)
X-Received: by 2002:a05:693c:414e:10b0:386:a1ae:6762 with SMTP id 5a478bee46e88-386a1ae6d5fmr26595648eec.36.1795939768021;
        Sun, 29 Nov 2026 00:09:28 -0800 (PST)
Received: from [10.213.101.15] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm93178554eec.6.2026.11.29.00.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 00:09:27 -0800 (PST)
From: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 13:39:07 +0530
Subject: [PATCH] arm64: dts: qcom: mahua-qcb: Enable UFS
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
Message-Id: <20261129-mahua-qcb-ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAKLdC2sC/yWMywqAIBAAfyX23IIKFfYr0cF0yz30cimC6N+TO
 g7MzA1CiUmgLW5IdLLwumTQZQE+umUi5JAZjDK11sbi7OLhcPcDHqPg7whaP1DjlDKhCpDbLdH
 I1/ft+ud5AVvvAE9nAAAA
X-Change-ID: 20261129-mahua-qcb-ufs-changes-9cbe7a002d5d
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com,
        Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795939764; l=1848;
 i=pradeep.pragallapati@oss.qualcomm.com; s=20260911;
 h=from:subject:message-id; bh=QpnpF0LFV8qyQvzVLOHNtapQIw7cNmi2AZi4o0z4yAE=;
 b=sCX+yFHD0nVR40PF0sKe0HUxBoGCTg9GqzkJRE5xghzyrZK0EHgpMwEZkt+8aBdt3tdoURf2/
 SOKCA659F9LD7N04XhpEcMQKS/fZ9Un5QfT23P4LiiQ5GxwqDztqpM1
X-Developer-Key: i=pradeep.pragallapati@oss.qualcomm.com; a=ed25519;
 pk=uyRUsge8nQMwf3iW/e/o0U8z9nWLCMm1MGKxEftztic=
X-Authority-Analysis: v=2.4 cv=BuYIUoX5 c=1 sm=1 tr=0 ts=6b0bddb9 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=WMGrXc7_98sB_1a2mqsA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzMiBTYWx0ZWRfXxhIFrfDZ6dO5
 fDhqXaWN8EJShb8JpEZg1nzjVeioL3RbpxV3tL3cDIY7pM0AVQOe3j8oSq14J9tYXXMifGTx1gL
 LKiabYgtqlM1hLZsICGBkWFCvjhQun8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzMiBTYWx0ZWRfXyBZzMeyC0Fg9
 rxkrh1MhUpXSUWqUkibq65BYnKl6i3DsEWZ2hWUpXlgye6oJRVzel3XfTT4QCPtsGZIlblnfqwe
 Hf4TYTchDyUINEbRkZQKyvJ22xadyiDMf6h41cX4vl9iGZz5lr0pb7NZZZ87BsYJHm/id2Hdq7L
 muoWnfFxAb/gPWj7onJoP8pMSv9L+9Eq3rozo8sE6OqHIJY1st+2y8vGdfmvzP1ioM3cYzOm+8V
 x21ok+2JdeR7ZmKSoU8KJAUBviRxdpjw/cPHNCYPp2X0n40BPvTalGwNEg47hT13nV0yHTZcVKh
 wgD31nhtRzUdNp9TytAoUM/i9LcuK6K6WCLaSmrlPV9rZyQafFtUOzcveLTQrr5H8T+raZwxEFT
 iix4CyAreRGGIWFJ3ERT1eWekGIar1GsuWISFIAGCSTdYnLDeebdprWWAJc6ccQ2A4suam6rq16
 by+07siiy4unSRP/a3g==
X-Proofpoint-ORIG-GUID: RgrlrSGAkdlc2-IVCqVOb1tf-96r9A39
X-Proofpoint-GUID: RgrlrSGAkdlc2-IVCqVOb1tf-96r9A39
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290032

Enable UFS for mahua-qcb board.

Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua-qcb.dts | 18 ++++++++++++++++++
 arch/arm64/boot/dts/qcom/mahua.dtsi    |  6 +++---
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-qcb.dts b/arch/arm64/boot/dts/qcom/mahua-qcb.dts
index 16ad42466fbd..3cff546cf3b1 100644
--- a/arch/arm64/boot/dts/qcom/mahua-qcb.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-qcb.dts
@@ -28,3 +28,21 @@ &tcsr {
 	vdda-refgen3-0p9-supply = <&vreg_l1f1>;
 	vdda-refgen3-1p2-supply = <&vreg_l4f1>;
 };
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l17b0>;
+	vcc-max-microamp = <1200000>;
+	vccq-supply = <&vreg_l12b0>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l1c1>;
+	vdda-pll-supply = <&vreg_l4f1>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d..9478a0b5f178 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -122,9 +122,9 @@ &gcc {
 		 <0>,				/* QUSB4 1 PHY RX 1 */
 		 <0>,				/* QUSB4 2 PHY RX 0 */
 		 <0>,				/* QUSB4 2 PHY RX 1 */
-		 <0>,				/* UFS PHY RX Symbol 0 */
-		 <0>,				/* UFS PHY RX Symbol 1 */
-		 <0>,				/* UFS PHY TX Symbol 0 */
+		 <&ufs_mem_phy 0>,
+		 <&ufs_mem_phy 1>,
+		 <&ufs_mem_phy 2>,
 		 <&usb_0_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,
 		 <&usb_1_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,
 		 <&usb_2_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261129-mahua-qcb-ufs-changes-9cbe7a002d5d

Best regards,
-- 
Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>

