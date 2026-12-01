Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129964;
	b=Bgavx9EEbOfWX/i5IfBTOaNolS4qaEaZF14b6b/X1wc16nzRszHWQ0JmSoFJ4taGCX+J
	 Jg2eIxizAXwwwnabRf/5LaofzDXnL/fNyA6WhYYXPyIbKO+tp8TAxusVDXE5wKiZcg3//
	 AJw0QZ2E6Ef0umIVOzpGM6m2sNx9xQCFG3DW890yUiuxP4BzC5uZr/UIS/xkFV51KL9am
	 Ep3FuFPUEUd2JaJHvj795dmXFJ2/Cde6T1CNL/92D8yfiqwCFN3F7SRQCLV/gxJPO8gHB
	 u79QYLgNl+iuhO4u5x+K2PQshB6SsnP8QOh6Ye5rgzL+t6AF9gcF5F17rudrlOiSTFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9VwRyNMnAYfIHAxme1KJHNbS4HCkaIyWE51UFJW/WuI=;
	b=G4E6VIm/98E4vg/zQLyZswNN9YKVt2sGXmJmoSslciVkbTeWb7gJem9rQ3iyDZ5LbyTH
	 rGXODRQrjI8xNQ2/WwX6z1RitybJnj7NF+Jud4Sxz9ePlMNeOXeqRz7MpJxJOfM0nGQzn
	 CAmXAlpBopmqh2UPlHUsDYhfVo72PaqqmfHwpEM0kElIltzFR4dLKtId6oJmjCSdt8twf
	 CKqDLnxBy+P+rFI/YtcBXzaFxaBiSvvzP7/tUdxy4H9CiGQO3TyCrHKqJ3qC+1TYrlZG4
	 6dA25GU+NRsjqsy+rF3hHOz9TeizWQdZbF6NOP4ai9ZF21HZWtfbUrKdonqtsMQVNTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XdwWVqe/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYYBkik2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB25606A32E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB25606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XdwWVqe/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYYBkik2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQCtx1099172
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9VwRyNMnAYfIHAxme1KJHNbS4HCkaIyWE51UFJW/WuI=; b=XdwWVqe/wOR7uSCX
	ZYvsAe0U6ZFGU7vyaQv/wE5oMUjJ97NgD4HotxzHKwObmCism/h4ljIjmX1Aj3r2
	OioT4FfQIkZE0YLWoq7ItTMYKzAO2pO93vzuLTQw1wnz6I2A5+yYoefgzoUAJ9ZI
	nrPdMWqYxSakSrRYi3gVLAPxs7oJFr4TXBbdqzpVS0kqn/XoFhQW6ZYJPFFvVMh9
	At6Sk3OcR4sipy71SazCRtr/RYlMEXLxvaHkxUQCoV6If1WxJpQKH0TuqQjyMWdg
	mwouOyIhnwSteIEHTBnrjXJrew7BeujAuqUsFAhLEdmbN9YqitAZe/YHYHsu1JwV
	91zxxw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg92ak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:59:21 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8aa185840bdso8681940b3a.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129961; x=1796734761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9VwRyNMnAYfIHAxme1KJHNbS4HCkaIyWE51UFJW/WuI=;
        b=fYYBkik2as6bCcnKQftYec8FKQUebfv2QQM+5YsOR6Wpkn7NRh/4Gx8TYHZxT6kuqZ
         7CtrlCIo02ptPDT79SnbLcjnU4vTQ/9Q7DzMV6XebgSOCT1KGHw4t+SmxKKeSpLCFzJB
         MWSxYasEpV9/wiWr2HZpe87WFvffQLhZDKX9PeMYCazk7rijecsu+i2c5zPMnNpXTQQJ
         7bXQPnOAucIFEmNfpCs+gUhxiEAFGpLfA56WYl25BPU2+UtZx/KRlAxlNJGDTTzSCIud
         nkQnO/mGPJRIdTAKPs9S3qZNc0U3RjrhkaNB3Ute3Fce3D+O4zovbx+ZNRVvSVU+Fb4U
         1vWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129961; x=1796734761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9VwRyNMnAYfIHAxme1KJHNbS4HCkaIyWE51UFJW/WuI=;
        b=EZG8AJVzS/YB2WBOzNelTfvJOKU5ePhFlu+udq6m5xzA48wtLRmzVuyMy9Ogc5zrjx
         NAEWqXyRkJH9q+qeKeZM6xu1Yf6+h9g/4/sCkQoers5woe9tpIPPUBjgZe1VRbRlrqF+
         pZJPM9PEhWTdxbup8cCpedeAoRtB/vTejAHJFqTzTulgaI9hmhNkl8aOgH3YdTL3VVnR
         S6lLynYCdbrOo7Sw58RVx8yCkLQbdzblfDdLOFoxfqbtToXv57I5LNOwOqlw1MLw7e2S
         ZSCpKentSbkcLPEXdH3Sf3v016zpKqdZxMqhRNSj/DYWHqn9HXCm7Tb+XqwBBnr5Lwgr
         fduw==
X-Forwarded-Encrypted: i=1; AL+hErHII8oxFOjsn2nldKH8z+Lwy4JHSFPB/8BmI1glceON0QhDQHnDN8LKVAwYiM1I5NzrbLp2zMbFFPmf@vger.kernel.org
X-Gm-Message-State: APuU4Z/vjhO3zADFlwbgYuluYACuvyBy3PUMYFVoUzePZX9qqRJPupvG
	d1+4iJVS7dg4eVsvjBmu6WnH4xR6VnwXBpL67fH1JrGdE5O1/v7YDnxJQQ+SQEEGgHl6D7RyiXj
	LISW+ZukxUzwxaYHcepZGhRFG/1QBh2nJzeovLMngYEg6fLaTf+ikVZPWR97FI2Ji
X-Gm-Gg: AZFdTZdFm2Tx/obEWga+Rt/D+/+0TstQxIJYfy3q9l30SvJFrKedVBb+uH15/RwRIuz
	mE1Xk7ioSa1a26IK1eeDj7xoduAxWMxi2vaGpHiQo0BpReRt7QBa3Sr+LHjpReDVUPvwjhK3Fs6
	OWLtPxWjjth8bq4b0h6H8dL4qEvguwPuQibO/PdaCcOLIbo0Rp7LOd7in8ziOaFobHAnLXLWHxJ
	FSlw/89whyLRgXAXfEXqcI4mKMaEn5CxLnlQDVHdLuxyEyhKg8Vn9bjzpr+ZNEJiukep81L4ubb
	r5gB+semXONs1pXnUwXBstIlOan5KN7BbhKrp9hgjCcNn17dr4jkjjIm5gJfatBzhp4ZN4WOh0N
	bjzGQmbS7vhDgYptEpkx//ft4usJv/0cg3pg3ImemsL/CQ9Sc8aEGprQoBivI4M3QyUI4Jtoi0a
	S+w+27
X-Received: by 2002:a05:6a00:2d8e:b0:869:9298:ba59 with SMTP id d2e1a72fcca58-8c876741225mr39262601b3a.0.1796129960936;
        Tue, 01 Dec 2026 04:59:20 -0800 (PST)
X-Received: by 2002:a05:6a00:2d8e:b0:869:9298:ba59 with SMTP id d2e1a72fcca58-8c876741225mr39262567b3a.0.1796129960457;
        Tue, 01 Dec 2026 04:59:20 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87420be40sm19539289b3a.57.2026.12.01.04.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:59:20 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 18:28:56 +0530
Subject: [PATCH v3 2/3] arm64: dts: qcom: nord-ride-embedded: Enable iris
 video codec node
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
Message-Id: <20261201-nord-iris-dts-v3-2-70f2111338b8@oss.qualcomm.com>
References: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
In-Reply-To: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129947; l=1022;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=3f/TKIuHesYZU9TLZcTkUD4yAPks35/nwbxYhtbY9Ko=;
 b=EKDYBd7cJG7E4ntFff2rRgwh2zzBflCx1gEbChtfzGpScCw5DCp6KtehONyjLglfzed6inwUB
 1P1myNnj0qVBz5PAaFwaBN+4N1W9Z+J/X5L7YlxhH232STJBJw1xbJc
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-ORIG-GUID: koTvLmJU_2gmjEf6Gq5Kdiho9-7XkWX0
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ec4aa cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=2Kdgl9tpF7yuq2k2qQQA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX2O8Rq7EYOoAq
 VnW1r98crOtWOo9LEvVC0lbi1C4/BUNgemxwbLUW7Eu/LllA76ZCNNafd0b1/7bbu4q1KHSgpqq
 hfPoPnIuchaSS6czSnhOuqI2GIZoTcwiYKdiokA+qnOQbMCf5SMp1El0BPiZQPqazhkaCNIK3r0
 X+A3eFUoweUmuqTv1cC4/kwS2NCPtqOEMa+ZN95g58bX9T6l8DugqED9hXZXF5hKTNDl7qnt5kI
 pVG9IyuLoGUSsACHpK7afwrRO48BfwEdHLjdyoA7KGpQZjjMnkV5SLrskxUeVQPcfnqphP3yg9J
 wivRrEG6A5DDoI090CU7UEAMOEnys/uJPAqD2Izh53THDBSVw0wLT6ZFlrTPDTW1nGgqloZWd2G
 Drm2Ma4zDRy0ofnawSkbyA4w2h17ydEBtjwByG5Zfq+WPhhnS8qySWDnYQvAYUob0XOD/iqvA4r
 FinjSMiVwvXIg3Mii5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX1pnHr2Xd+j5b
 xDJqVwHxIVjNCkZ5OHVvij33HL9qrrEl/aj7b19ypVsmyPLEKbNj3w3iQTqw+ZDc7nOdalygwmz
 olxwk9TU/VpILHoDhU0FIvJJAluaX50=
X-Proofpoint-GUID: koTvLmJU_2gmjEf6Gq5Kdiho9-7XkWX0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

The iris hardware block is described in the nord SoC DTSI, and enabling
it here allows the media iris driver to probe and use the video codec
functionality.

Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Co-developed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index 3f764069bf1b4..b31c30f460b7b 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -464,6 +464,12 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&iris {
+	firmware-name = "qcom/vpu/vpu36_p4_s7.mbn";
+
+	status = "okay";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;

-- 
2.34.1

