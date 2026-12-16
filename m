Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404878;
	b=SfVWQmAPIAh+7RQmeqLyZGb3OGkf9yck7zyau3F4PycEFX7DpSgZ9aFJIJJqq9kA69X/
	 urj+RoEZOHZsYKVRUDA6gtoDuqT3E4QnKcpRFEslrFFcUXaj2G3NWr42rrMpHgCB1wUzd
	 FrVSmGJGusrSNJifsAIreWK5ftRlRARgncMcxe38km/NVqnkmCQxRUffcAqN0QRdZd7jZ
	 r+lKgoKM81E2pLRCPzT+3JTGmetIdhMfNp8X7qDShsIcgx4c7jreElt2zf82ZIOoFuiuT
	 B+IILQnQ6Ofc1beDBCMVzy6QwA7VQKW37wh/ExbtkIi6tNAzjbP0swLCJlFOZCRzz7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+4Fh13TfQax8O8ifbdfIVkMuzQcIkq/uZPzYnPJ6MwM=;
	b=E3wLkXAvsL80WV+PEFSfZ5JqAqz+CQpwQXvujpmmHztzrzP1qaXibIXbyWBqwsXVy8W9
	 8n7MYzMHEy8ITd366K4SUlLY5bL8xz2nYu5Hjt0kGLTNDEJ/a5lja0olno1l6Vrvj0w7T
	 0zAp0iA8GXetviABkc3Q4MVP3d7eKH/iT3garN+cUp1D/Em+4qpzU2ZCc2+7jq+k6TbE+
	 jIoRczynDOGVBpVbbCMZswHBbi1iOhh9vhlp9ctBa8UlV/FoxgzYEvfpjWkLH9FJIl4sw
	 gUbj/lKZKZxgy3qL1M/uvqiWfUX7RhpXqMcdPbbh3svRoea2RQK4rLfhtln4kjQn8Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pa6YJkAz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A874WZ2P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09C4606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D09C4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pa6YJkAz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A874WZ2P
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1rJfc1779074
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:07:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+4Fh13TfQax8O8ifbdfIVkMuzQcIkq/uZPzYnPJ6MwM=; b=Pa6YJkAzE3Vrhpyz
	aPkEFNiEUTA/EVOaWBnf+mRDqP46vA+QQ+bs6SIlqvvN6AT/vwPUjtuVfgVSRxjB
	hcIroHXl5GFgrgb2XzY2M6+UvBHecHTuN+TkxtR+ObuJX8Lks/esz+1qr1JjQVvs
	e0YIF6UgIo5RM6YXAS8gJ9+mY7Us3PszQbDgcWbX/CQsGq37QzdLamXnw2lxasux
	PX5hv8SlDjSCnf1b0d/7h4In7Bw1dtNQLtWX8tIdujj01dRPk4fVuFwl9ovZouBy
	McGDQbTxpHUnQ75a80zTaMqQsEfH9w4qsWfnvtDggZTws1eJxaYhkUQOtQFq2S8d
	kjKxwA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftd7y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:07:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so2777757eec.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797404876; x=1798009676; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4Fh13TfQax8O8ifbdfIVkMuzQcIkq/uZPzYnPJ6MwM=;
        b=A874WZ2Pf5Nau99LtNF0nwWPT+Zl4LE7vMteSMUaw1w3Gp2KC/c28hzF1dlUxr51K0
         rCfPnMbKow4LxwvHIv0vnq6xAfKedIW8O1whYgQxqTxDmXDL2Wsc7qe/pqSvBaGr3bNj
         ijdlNRxOof90DHyHAAOEsyu6LKlxk5Odv378Z8k4juwTb0GtDNdG+wpf38/2gS6ONqmO
         3zOYww0YZUNXpawYRkAhNpfPlHKpFb9qYzg6SvhX0BvXe+R4zc0lavDWalWnWd0xHcag
         +wev4FJbnN5AtG2srGlEbF1Scrni8KqiPRAGul73o8wMaWgtyzmEFUlSmMh6m2MbNR7g
         I4Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404876; x=1798009676;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4Fh13TfQax8O8ifbdfIVkMuzQcIkq/uZPzYnPJ6MwM=;
        b=lSiEeLcYpD5rhxZIQCxAQPDVueMWQoiZ1QvKSagQt64lUgeCTaPq7h7uIpfHlwVB1E
         EDp2Hfu3qBnz9XChPGrParq+oFtMxjbznn5dqiL9lYGGxVOWBKXQt42+PD3MTh+kelX6
         d9qjpukXSMQ0h8rPOor4+lQFAmalUayTyTC7PkthDQfUrpzg2nqBSNaDfYOOSVE0wsD0
         u9/PmdK4aqdpMdfRmjkPXI4//X4rZlzFb3F8+emz6B4KWIkwxDuyaiiZkfixMGSVVIII
         0YXhF4OMN4MgCubMDZybP5TdRAxAJJx+yQ60krd9jqn8XBAok0aSKo3IlY0fMVlBnYep
         g7zg==
X-Forwarded-Encrypted: i=1; AL+hErHB+lRzrKhOlCqn3Oy3hd4Xut4ZiPvH+ezBYsp6XZMfKyIEXU63kREQH55s30B6sXOg9CbulRXFJ9fR@vger.kernel.org
X-Gm-Message-State: AB4q+uHqCyZtNTERCOIkaeGjLiKMuonTgbPCcAKq4Ipga/hI9evG6O9u
	vnv/o5eyNexFedjDpB94fRFvW42/QEzSIwDe9CHmQgV8xEgaFcjkxj1zTgIYjUGeOeOJRMf+ig1
	//YMeUTrfDKatCH4snlJhNlXAfwG2t0VuCSqM73W1aC1gGW37joY59NJYNNymoTCq
X-Gm-Gg: AZFdTZePdK2sobN2sOR/cWL6h56bW0iXr9Ugp8r+OsM6cHm+EWRz5DXlyYIOFsiQfCb
	bHN8RzMpc6sx5op2lg/MEpgj5YD8Rj++u5eeQcRmSTq7IM3h20KBRGSDKIKX/9NGga2Gu5VzpEn
	NhEPTxA7mdefTY3Bhgq8opTnM+w1dBK9BUGv+7fPX5ptPmmVxfgz9TvZIsoTEKEDSJW6RfYavZT
	K5b1EdU5Snr+fT5uSSmlk+7N4vIyghtM4vh0bOzxud2o6oqKzpJYcaBiXmmAuA3797x2xjSS19z
	r6/bP3k0kUJX4y0znr5pe20rwpoJjdXOgOg2/LZSn6ACAcGiwbD92Y8NuFkNPLgsQwkyyKR2g1F
	/9IRQbrAqKb137BZWT7NeD9m4mF1vi+llqKUYewjpyoV82LO1FnAtOYu/ffWk6UwySuxm4VJfnw
	AVY+KxkAz5rxB6uWUjaGl4U2HUolaDzHGmsM2V6/TrGrGRJ2o=
X-Received: by 2002:a05:7300:8191:b0:38a:5f34:8cf0 with SMTP id 5a478bee46e88-38a5f348e62mr107013eec.18.1797404875466;
        Tue, 15 Dec 2026 23:07:55 -0800 (PST)
X-Received: by 2002:a05:7300:8191:b0:38a:5f34:8cf0 with SMTP id 5a478bee46e88-38a5f348e62mr106971eec.18.1797404874831;
        Tue, 15 Dec 2026 23:07:54 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm1948721eec.21.2026.12.15.23.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:07:54 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 23:07:47 -0800
Subject: [PATCH v2 2/2] arm64: dts: qcom: glymur: Add EUD node and route
 USB connector through it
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
Message-Id: <20261215-glymur-eud-support-v2-2-74c7dcad717c@oss.qualcomm.com>
References: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
In-Reply-To: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797404871; l=10199;
 i=gopikrishna.garmidi@oss.qualcomm.com; s=20260102;
 h=from:subject:message-id; bh=yCWX4EYaWHKzATSXvStlZcRpBHMlcfgYzPoV1tB4iy0=;
 b=vHgCYt8EFgjyXTpmKBJnVBzgGH6mEk+72DsRq38I2Hk5MLoJLvmA23+IwA/tRv+oXFMwNUNz3
 JEckI8SeNf0BHH5XEJNnXs0LpA3eXPApg9NATXQdEjEgf60NN+hAI5J
X-Developer-Key: i=gopikrishna.garmidi@oss.qualcomm.com; a=ed25519;
 pk=TkSjNEhrfsj90i3wkABTZtAjLNr2cfYsujaTvyOIDsE=
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2238cc cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ZgJuXyVn4dQ3ZFl-5V4A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: u4Jpx799NnTHWQmvJeiXUCCpwLuH0RUD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX+VrAl6Cenrt/
 g10m/+oOvuhgryjl3kdsRZukQ+4ch86iO2r7vTsgYqdlLhlveN7YyIN/1U0qvOh8MolT9nXftj0
 tfQQ02byPXWHS1Myy2mJgsOFMDA+uA7+v6vt3qdpceHxnqdp11lBiUzO9+rrOnpgojcAupMQ3eX
 NTv5/ctg4XHM1stVDAarcn9fVBnmAyZd0sVgBGek9fNOJVXEhQ9JGAikvrDCtoBDoDpHqPpCr5y
 4Da8JBH9E1ZSu6Z6tRzL0bJX+gKqk6Js5TPEYE8cvyKCtAyClJ4m2gYDBk9wxEiKBIBQbelR6+q
 9d6gPpVJDsZO3K+UEvbhFk1HDlQ/NrMye1ZSlAQm/Xk80LAEO263/myCL+4RI+YHrNeOQJ7KLMX
 46xFpsjf6inAd3CRN3taG7g6rPK2ci2KkC7gDnx8ffrzxUpEt9Hgt6QrH0Ad8TBYW3zPxeSB6Az
 NFjl0LhSaHzdAi3KHew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfXxQTBod8WJoLY
 1jdHAr071l4Dh0aiLg1Yp3bpemPcow5VUi90YOtt5BOYsiURt7USlDRwpO/HSib3Pkv9u/yYsQ1
 2gXWsIR4ZjmrUv6pCf8MLCwZz/llVng=
X-Proofpoint-ORIG-GUID: u4Jpx799NnTHWQmvJeiXUCCpwLuH0RUD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160028

Glymur has an Embedded USB Debugger connected to the primary high-speed
UTMI path, allowing the SoC to be debugged over USB.

Add the EUD node with its register regions and PDC interrupt, and
describe its connection to the usb_0 DWC3 high-speed endpoint as a USB
role switch. Keep the node disabled by default, because the driver fails
to probe when the usb_0 controller is disabled, as on the QCBs.

Route the Type-C connector of every board that uses usb_0 through the EUD
connector endpoint instead of the DWC3 high-speed endpoint, and enable
the EUD on these boards, so that they can be debugged over their USB-C
port. DWC3 allows a single remote endpoint, so all of them have to be
switched together: the CRD and the laptops based on Glymur and Mahua.

Note that the connector now gets its USB role switch from the EUD, so
these boards need the qcom_eud driver (CONFIG_USB_QCOM_EUD, built as a
module in the arm64 defconfig) for the UCSI connectors to come up.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 .../boot/dts/qcom/glymur-asus-ascent-qn10.dts      | 14 +++++---
 .../dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts  | 14 +++++---
 .../dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts  | 14 +++++---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           | 14 +++++---
 .../boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts    | 14 +++++---
 .../dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts   | 14 +++++---
 .../boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts    | 14 +++++---
 arch/arm64/boot/dts/qcom/glymur.dtsi               | 38 ++++++++++++++++++++++
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 14 +++++---
 9 files changed, 110 insertions(+), 40 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts b/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
index d2989f65dfe8..e833be842d57 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
@@ -98,7 +98,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -227,6 +227,14 @@ m2_e_uart_ep: endpoint@0 {
 	};
 };
 
+&eud {
+	status = "okay";
+};
+
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &gmu {
 	status = "okay";
 };
@@ -577,10 +585,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts
index d8cc291c00b0..112aa6965279 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts
@@ -147,7 +147,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -339,6 +339,14 @@ m2_e_uart_ep: endpoint@0 {
 	};
 };
 
+&eud {
+	status = "okay";
+};
+
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &rpmh_vregs_b_e0 {
 	vreg_l8b0: ldo8 {
 		regulator-name = "vreg_l8b0";
@@ -843,10 +851,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
index 39d6706276b2..48293f3d2fc2 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
@@ -154,7 +154,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -500,6 +500,14 @@ vreg_s8f0: smps8 {
 	};
 };
 
+&eud {
+	status = "okay";
+};
+
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &gpu {
 	status = "okay";
 };
@@ -1090,10 +1098,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 5960980a67dc..09d398c365ad 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -83,7 +83,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -453,6 +453,14 @@ vreg_s7f1: smps7 {
 	};
 };
 
+&eud {
+	status = "okay";
+};
+
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &i2c9 {
 	clock-frequency = <400000>;
 
@@ -1065,10 +1073,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts b/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
index 1fe26850f490..077e2046dc4b 100644
--- a/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
@@ -76,7 +76,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -285,6 +285,14 @@ vreg_pmu_pcie_1p8: ldo9 {
 	};
 };
 
+&eud {
+	status = "okay";
+};
+
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &gmu {
 	status = "okay";
 };
@@ -670,10 +678,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts b/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
index cb74cc310c39..3cf9c297c540 100644
--- a/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
@@ -79,7 +79,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -315,6 +315,14 @@ vreg_pmu_pcie_1p8: ldo9 {
 	};
 };
 
+&eud {
+	status = "okay";
+};
+
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &i2c0 {
 	clock-frequency = <400000>;
 
@@ -714,10 +722,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts b/arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts
index f2a318abb246..97055ec1a5b6 100644
--- a/arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts
@@ -100,7 +100,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -369,6 +369,14 @@ vreg_pmu_pcie_1p8: ldo9 {
 	};
 };
 
+&eud {
+	status = "okay";
+};
+
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &rpmh_vregs_b_e0 {
 	vreg_l8b0: ldo8 {
 		regulator-name = "vreg_l8b0";
@@ -930,10 +938,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..357457ac2064 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -2550,6 +2550,43 @@ mdss_dp3_phy: phy@faac00 {
 			status = "disabled";
 		};
 
+		eud: eud@fd0000 {
+			compatible = "qcom,glymur-eud", "qcom,eud";
+			reg = <0x0 0x00fd0000 0x0 0x2000>,
+			      <0x0 0x00fd2000 0x0 0x1000>;
+			interrupts-extended = <&pdc 15 IRQ_TYPE_LEVEL_HIGH>;
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			eud-path@0 {
+				reg = <0>;
+				usb-role-switch;
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+
+						eud_usb: endpoint {
+							remote-endpoint = <&usb_0_dwc3_hs>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+
+						eud_con: endpoint {
+						};
+					};
+				};
+			};
+		};
+
 		usb_0_hsphy: phy@fd3000 {
 			compatible = "qcom,glymur-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -5227,6 +5264,7 @@ port@0 {
 					reg = <0>;
 
 					usb_0_dwc3_hs: endpoint {
+						remote-endpoint = <&eud_usb>;
 					};
 				};
 
diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 574992103161..1551ed6da3a6 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -114,7 +114,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -413,6 +413,14 @@ m2_e_uart_ep: endpoint@0 {
 	};
 };
 
+&eud {
+	status = "okay";
+};
+
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &rpmh_vregs_b_e0 {
 	vreg_bob1_e0: bob1 {
 		regulator-name = "vreg_bob1_e0";
@@ -1028,10 +1036,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 

-- 
2.34.1

