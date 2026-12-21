Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833757;
	b=aMXkEi67yV4C/P54Ndr7esz2Rp1ob+VlayjLOPtRAQ1zT8xja9uVbouIYdvnY/pcElm/
	 GsITYqhE3kod/kXVUVYLJb6a8UUl/5zMZGSwm9YYJ+M14Zg2hsIBKzg409JRcVE1bwG9L
	 PJU9X+/VYO7WGynb34SkR1zwiNig5/BOknAAi88BFKOXqH3SpCfWQEO7a3z/TurRIBjh2
	 OSaiXyU5CnPHwejbNPy9OMalZszZFHjKi3bh7w0b7LQxqozVMHOT6xjzKHa0X0Wj5MQja
	 GMmaT6y5RywFoPF0UNV2Qf78XeQ6n5Nlb0XjxOOv5GwVzEGY5mh9+hImsFyBWyk63NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
	b=Hsf8kzC6BxyVylt6ghozkggQZ208Vy1sSTwV/RggTXgUUvVyFC8niFPuvsfrVBa2QG7U
	 Jc8iCqy7yt73xBgwt7vAmE3+c8yvjqbyTkOtkpcmBouN/WkabQqbohVcNQ+VoxVh5z2vd
	 ifm7ybBIlOT1VGFVOH4cYg3GD5DSKfihAqvRzjON5jG4vuAYvZ04H1VCnNCqzznofdS0P
	 Cic4+7mjCwFZv0z6N6XYVYHB9Tr+ipDX0+g1BzrxbQbZgCy8vibW/DmSWmXOncGngXlKh
	 3c89+goOmDY/3eYWprfEmbC6yxTh1XQY7j9CU/KqG4/5DO2B8FoATC9Zafiwy1M4ZWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqDM7BPZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEioJrMm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5C2606A335
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5C2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqDM7BPZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEioJrMm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4afkn3602946
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:15:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=; b=GqDM7BPZ6JnH7/UW
	MJ7BGZT3CAhskJjP8EIOv28bM/p17pi7ml8jWzq9+1YY4KxnnA4xdk87Cp6gyhpy
	PceeE5BIRbjGySt6mi4v+LB1OXRFF/JmCDZxAdmbSqdr2GQQBsmU0aS20beV2OeH
	PjE0wX+itfOxT1MWxa7TLbem7zRj2GNbIFaflYxyc+RWDDRk8c+FmxbFzfEoZ9x5
	rSIwTp8LMFaphs4WacmprKPBDyDqAd+EY2y52rrCCq9Mt4GUOSL6ztx97H200iLh
	72esRrxvH6zFkJuSOFFU0zi5KeMuQEjIf+xPVpnDIFNESn0/voJrhxdPVIBc5xTf
	WhptYg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4ru8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:15:55 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0a5868265so36964975ad.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833755; x=1798438555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
        b=CEioJrMmlBjX09HAO69WrvVxgIFTIhd1CEGjxBkNPzfnYAxmk05Y8UgTiEzDF2K1bP
         4NK06jySm2tPxXhXYmsymIt/x1F0fwErmvt3S5nys7OLy4TzU8vQWZuGHK+VnTv53hw8
         VrgwHkqvH4LV4htf60pnTDRMD4cn8jyvMS8QSF3kEGpbmda6RLYakCb7UF61yTJ+uy6K
         ErcBRq/Q6GBbxV1Bfs0e0+WPKHU46aGoISplEXIuDACUdvHfQuVth/30fDaIUpSFxfoV
         ivPKRXdHdt9h29gVGujZZty7pzbeHGnCqdMGRTZXVhpRRPTWFAQXVK6fA+ZMi4jVYgzt
         9CRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833755; x=1798438555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CKfEGVBCa7jO+ZA2Smq411DcHjBw4QiURsj1rLr5zP4=;
        b=FY5lK5UxajjpEG/4KufGgzqTH7/0FaLz0Mw95hR8bELHWEVb4+6Z/eylKnhXla0oOX
         O/vr3AaSWt9P9XqKeuqEf6LBvLtkCkYDVcILAIUJahzx3xDPUqrHDoklE0KnxYI2AfLR
         EnSFaHHVllwr/cGCKPAnxrDbBo8IGbX33+It9B387C2sEVvrL64mbk6u0qpJwGVPzOUP
         uWukPSmoPVUOlEm4G5zxBfUk/CGbBv7KNCbN2W76cjrz+XKkPIrQmA0pQdw/W5y+3uwi
         ORDxSr7BUl5iDSNX23wzmC/Stit7GTLDMqt2vf8YY8PaMasuAV/IRt0K/VlwuwgZBRbm
         b1XA==
X-Forwarded-Encrypted: i=1; AL+hErFbcIvBxHWAWV5I5I3RwgNyRutSUYAWBRaEXROKAKVQC7yNOClWuKiahK82ZTuuxHxi0O/olM9c5PAt@vger.kernel.org
X-Gm-Message-State: AB4q+uG2oFyS5e2z/NYgBj1bNnmcu1HBLervIf61H2j5eF7hGB79Vw2b
	se/71jJDGGmlSrUOfpgarvEGf0Z941HYUlUIE5ZnJ3cVUi8R4EiJheXs+MlEnlh9MaEYXeJS+yY
	Cqm/ZxIkXRT6EEgRLMFHaLltUjyg0H+C0awNiSrNOgqR7dJiyZcDDN/tGchOx5JGb
X-Gm-Gg: AZFdTZdCHlyhJ2OPdvUyklTb0E3GsfY82HhFg90NGTbnvUerlw7+j8mf7mtqa55/kRa
	DKurdDDg2/+16ZRd9h0xIAdDKmSfaw0JhLOJF0RWBxGvDjyLEYzvjz8tS+olV6tk/0SZH+xpBlO
	a5aTUzvSgl6JI+lfsu0jkuB5sYTfqkCoTkejcOYkSwAZgcWL5ObdNE0qANr2ZbAbrx05EneVaYG
	fQvRj9djE5YultdIZdb3bHFFrrtmFWjnKZce91S5sKFGXggmcy4O7t0pHtaBdUSW8y7BXA2C3En
	vg+NSlpl6i7BbUiHOPsv/QdDt1zMB8X5RiN8GLQG2fnUD+NwhJeR+AcvWn+Yf/x2z7oeWoMGc7j
	pOG5jzb0ZNfHn6H/hXnb5GTfB2u7Oaia49Ldmz8J5cO6zfYyQiN6TeBiMNCBj1fnveErpyKRiTZ
	NGQHiKiemZ
X-Received: by 2002:a17:903:1a6f:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f58ccc54e7mr48566275ad.34.1797833755058;
        Sun, 20 Dec 2026 22:15:55 -0800 (PST)
X-Received: by 2002:a17:903:1a6f:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f58ccc54e7mr48566095ad.34.1797833754664;
        Sun, 20 Dec 2026 22:15:54 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:54 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:05 +0530
Subject: [PATCH v4 07/14] arm64: dts: qcom: sc7280: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-7-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXz9GTxMfT2CzI
 9gQtJQAQRhEcAbOOxBVe7aiXooSCz4Wk2casg6spMj7+SVgQ7qsZpbmZcgy9p/xq02S47XN/VCQ
 lZPT9dFkFhKMX9eremZgGLKNR0pIKwY=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28c41b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=55rzOMT110cgr2862UkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: tAxa5QrSfKAUAvrqPhGuhbVof7VKZe91
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX1xgmClyE1ssk
 Vu68AkEe+l59AJLR7dt5q0wGWQKzRcRk7d/1GVYLYif2IYTdsaBxlUHVZOffh06S7FWpLUAAAO7
 EtvrTYD7UpIXppMX19AGExZcb8fS76BJ7Ja8qXlJl8ARqvVmznCG2DngxkyrooOOhQ+OMHbpiyi
 1mvVIoGkxA3QS9O6CuTvQ7Hy0pmHZcv6QBMZq3syGrBgzPnCVVu1Pq/lQ0wLVmF1WQmuufx9FjK
 dVtzvqClMEihZFjIDEQduAoG8Ve3GQZAFbrN8ZOpiDkMen4b64r5OCtd2XeH2sk0Z2bqPBR9k99
 g86uU6U7hsh/iAGYwheB6oOSY/MJoRKaXpCJz4q0gV+i5z95/AJFy2hLpX9CBd/0OgV7P1QgY2N
 uK3l6NokVFiNr0kLAZvTwnEgijC7hCrcn+NqhRyfsLJ4so9Ip5DlbgSY553a6yOz4xC1ZGW7Hi1
 h1vuQo60O2syNYzt6vA==
X-Proofpoint-GUID: tAxa5QrSfKAUAvrqPhGuhbVof7VKZe91
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SC7280.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio60.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e8e036f5a57b25deb9555d6a3be32..dfb838a0239f296a73ece2503811a09470229110 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -4459,6 +4459,20 @@ usb2_role_switch: endpoint {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,sc7280-gp-mnd";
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
 		qspi: spi@88dc000 {
 			compatible = "qcom,sc7280-qspi", "qcom,qspi-v1";
 			reg = <0 0x088dc000 0 0x1000>;
@@ -6689,6 +6703,13 @@ mi2s0_ws: mi2s0-ws-state {
 				function = "mi2s0_ws";
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio60";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			mi2s1_sclk: mi2s1-sclk-state {
 				pins = "gpio106";
 				function = "mi2s1_sck";

-- 
2.34.1

