Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333147;
	b=M9v1axZ/xG3eMqa154cnnsLq2ZhmzrbzwJ0Un5cWPOQ8KJEpPTgkxI5I/9geN1/knK8q
	 MIHelOCRK2/7t9Xctx+5KDCjWyfykkUuB2RPSgrg45HIFx2nGH6bHsS3BmBvwq3qxc/5q
	 fLG6XBZS3/pBxf6+fKRkl/y3LY6v8KH2Z/iHvNwFh7OtPhtmnuIBjHq/3lsIvP8gZ3eN9
	 HjXy8d9+faLOyGOEZcDoFbB5vmrttYgx1FAITPoamIP2h5iGehFLFddUIIOimEqnwheob
	 jTojmwj/BdTrlz8vLRdNg9Rd7dFd4WC1d2O+QV1yJFCdbsVJQcXwkpxyLx8q2pYn7sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S2f9nzSGSMkgXMD7aT+3ZiqJGDSrpQx4yt0sBz5choA=;
	b=Nezio5d6kQIZOvCE7MqY1QyJQb/wYDYwY3swiIiKqwwfwBWANb1Fzg2Y+UFVaEXMDcnT
	 7U6BFk1sszSFyzJMhfS6asSA0TdTaYe4mprmxOe2ZGpxQke+BhyWHzvUnIN/Rb5rMgzRH
	 pXjj5EUmbtzlC7cT59OSh2d1+C4LKEgyVtHkDpwVvV3d8QY1Y4brt6TX4ndcM/gUST4jO
	 fTgQn8JAwuSdXn3550thr04lk/oodn7CekyLcrZ2AYSSuoKQMLIFlUEvk02+F8Dgy371W
	 gthQ1cYA8ZH/SPXpAcgjGLa+6DxEW5IbUfsi7CLLjZUL0GdEaZQLeMsp4fCpX3ydyiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFzMTmW0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JlK41rz3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F05606A337
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 21:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F05606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFzMTmW0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JlK41rz3
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6FZZ4169886
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 21:25:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=S2f9nzSGSMkgXMD7aT+3Zi
	qJGDSrpQx4yt0sBz5choA=; b=lFzMTmW0vajbud/vt3mnjgxbwHkuzV88PgEoYj
	tGOORJxJw/5ljy988eQOabbpfliBfVkSNrCSHUwZA2BKouaro4sl4ntPx7/W6C5L
	WWuVv39kHiwVVeuyD20hsbFDMnDu8N0N3gLyRhrC8p6n981W9AGrAt3g6GFFfgjw
	9OXiAtbJZkLNVLzS9aTekSHCdez1IwOtb0wSk53AKiTHZ/aXa69M/lY0xJ8JXSIq
	e28iRIAGGdyChII0Tb/kBwyYk5SAuGddULBDXFghHYP2x7UT1Bh3lldV5vFaUCX6
	gEXfwdsa8wD0bXprneDZgeelczdgCdTkPAXUXd6y6bqrvehg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg1yr27q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 21:25:46 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ca2a4489so86434137.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796333145; x=1796937945; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S2f9nzSGSMkgXMD7aT+3ZiqJGDSrpQx4yt0sBz5choA=;
        b=JlK41rz3ESPVxcU28Hz+/LDZ+1opKms47alfw30+Gl2V0xg6CqQK66KOCarqrvPRhr
         y0oQuZA1uHNsF4mmOPhUOje9R5dTUhzPmQBQoiceWMvLlVFa0tVlRZ+TkOnm+MAnB9iu
         6CLbUvFkSfl2TTTyv/JZHn1aBlnBX31dU4Lj40t5RblG5a3qRoAGOT2fV6SI6uzwCzUd
         WjZKYDRHKX2oizaLAxn/1gDTbcNwXv0Gs4l6sSGcYtvXtwQKTDk32VIbuvjnBrt/Fvg6
         wTf4w0XDRIVWs9avswbu6XEyC4vQ8ggYIbDnpYN1Q9RJRaYTtqJW7+UuGx4nP10ZJIep
         /ePQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796333145; x=1796937945;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S2f9nzSGSMkgXMD7aT+3ZiqJGDSrpQx4yt0sBz5choA=;
        b=qieO0aLhFIbBqx2rVREa+BNOqLnvQ19eC1Irj9BzTh0qEPIfJaHD1FMy20jBJnhFeJ
         qlufuMHgfqtC+5RPpZtGd9suCMRvhJ6qfryKyPqwp+ZHG3UINi6mD84Pi3jZzy68aOsm
         SNs50YmYtcvYlhm0HWSJ1ScoskqVvhYrtqOjGi+J4N4wVZL0B1AFdQbUTrR2kHuLanH0
         8g8qAIWWo5bxXcJev4ZBTMtYq7zZAU3TB0AfehNH6253DMJvO0k7uJe7TPSQVrvPf/dx
         iAdwW8U68XsHsuvEKewrl6V7+J4+KEfRJ9sUD5J/g6ZlYArjPvBe57OE7k9BRJCfwKrA
         gv/w==
X-Gm-Message-State: APuU4Z8woMUB7VlDOFYOZJ3p0nbj9bTTO6jCZmFpE32XaxqeLzDy9wb2
	YkwYvcx4y0Q5Tq6iO7ghIrjw6o7QZiX4js4e4N/Hk4IWv4gkWIXMG9RpTMZYj2HX+Lhm2XTinkZ
	O+0/ih152rszQE+kVOOdQAaEYEotR7f/YHElNILn21qVRmOFCUo7SjthJmEiPaKwSAlyFNYgb+w
	U=
X-Gm-Gg: AZFdTZcBM4eZw9bE88eBoZomLLJv6gDfQ6XP1a8TAuUauI1MNl6RNSDkA8prgHHdIn6
	tVeyY+ZPqPW+EuAwBOUfj7A6ka0kll03BI7cBjWlB0ZALI4qtErJIBSWIxzm9nZgYNCk/XANJPD
	/H4G5btLYg2bulJ3C7ZPAkqEeau9Sv3M89P7p6135OcMOIpqIlpulKLZ7rQkt5or/CuVTie2Czp
	KgtRlowARAK0HyKSSAeQJ28S6U4eqTsHGjxZQmXtuKcaCcYtDNWX/Qe/j3cF9ABLSXvs9znA6HS
	teFWuW9kIXRD5eLYd+pX7QbmG7shF0o84pK+nl8BPV4D9ib6ezyhq0mLnJlpX2/AMDDXZKJHEc5
	sOc47Lxo58wh+eWpklkjukboZhZsCjRDASr7/MMntJLxErgb4W+IlvR248A==
X-Received: by 2002:a05:6102:5813:b0:7b2:508e:3d57 with SMTP id ada2fe7eead31-7d72b3688c2mr30160760137.4.1796333144859;
        Thu, 03 Dec 2026 13:25:44 -0800 (PST)
X-Received: by 2002:a05:6102:5813:b0:7b2:508e:3d57 with SMTP id ada2fe7eead31-7d72b3688c2mr30160726137.4.1796333144200;
        Thu, 03 Dec 2026 13:25:44 -0800 (PST)
Received: from [127.0.1.1] ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm1383440f8f.43.2026.12.03.13.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:25:43 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 23:25:26 +0200
Subject: [PATCH] ARM: dts: allwinner: nanopi-neo-air: Add LPO clock to WiFi
 pwrseq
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
Message-Id: <20261203-arm-dts-nanopi-neo-air-wifi-lpo-v1-1-e768313a9e9e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3NQQrCMBBG4auUWfvDNJUqXkVcpM1UB3QSJqJC6
 d0bXH6b91aq4iqVLt1KLh+tmq2hP3Q0P6LdBZqaKXAY+8ADor+Q3hUWLReFSUZUx1cXxbNkpOk
 8Hiee+RSYWqW4LPr7H663bdsBGLhtmXEAAAA=
X-Change-ID: 20261203-arm-dts-nanopi-neo-air-wifi-lpo-db864b0c0720
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Ripard <mripard@kernel.org>, Martin Kelly <mkelly@xevo.com>,
        Jelle van der Waa <jelle@vdwaa.nl>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1907;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=9HtrGrcrTJInwtOsHCSklhENHjFgPeCtjUTaAOPP+5o=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrEd5VlqPya+dT6NaxkAB62UOhzkJMZUiHCppdE
 UzqxtCu+mGJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxHeVQAKCRAbX0TJAJUV
 VkjIEACstXKstnH5rdvEJeURBbBf7V7lSjokLbIpSlk2D/tm4NglxCVHGkNL2xyMrqtRJoO8fh/
 DEGQZgwnxKj/Yj/Pczmmb27qLWPPD5UIEq+u2AGwytZwC2jUDbe+H6cYyWLq4y56UpahXamno6U
 o0QOGAJXUDKR8QgswVSo51DWsXSCiKIuN26YqGtTnWlZU9mNRKZJggLAZTw8JepJFHmMoIjh9wn
 UTZNhOaLv9tGS4h2fffH2qO/3Xt5eFTkAVFqlzTHsMgSH4LN4aapXpuWg0x9k4cI3DjaeI1VJPg
 GtKUrmJrJJ1DnFsSCEYGOvNGdB8Mu2rW2qts46Eejjr3qo0G0vRgkvO1rSqFGTaCTaDPSTsglek
 41Hmic0ssZ/Ec0eC7BSosuVGH3sWGCL2Am1rnG8UPjl9z+7IFzT/cLrECglWRJ4ZDul8gqb1qzN
 Fk55Ca94VDDvgg6SolMjUzT16ZLN2R49O5t2YBCzCDDiT8pWTtMkRDntT++WOWPEvzBFVICLjie
 RVDibOyV2kxRCNMUq3IMQqxYqzbZ/oblAp1LHGjpNUQfQAegkGSqBtfnWAkrgA/zRQpJR89+a5X
 /+NXvE9ejaQOYm00IUN467LhMOz59ITgMxaXGnTneQRY2y1MuSB59wKQyKg2URYx59kB1Swy2BW
 nYQF/BZJ7FQaeEg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Authority-Analysis: v=2.4 cv=aaH0Dhot c=1 sm=1 tr=0 ts=6b11de5a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=DdMHk8KXRaCAtrCsSC8A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: hWrZ00yanRPGJKDQuqyXArwl91jKqYzn
X-Proofpoint-GUID: hWrZ00yanRPGJKDQuqyXArwl91jKqYzn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NSBTYWx0ZWRfXwMvPxkEpO57S
 Prnen34b616HVoyP+KnRNKVOyNV7/pNHJ/zqxa0DtqyQKo7n9OchDHn+KFlRKaZyInaqd6Z4a0a
 U5InHhSNtlMfHBuWjT53UEWKLrjBaEXjNtaUcTfq5/EIkbbOYKCPceQrYD0nlDA6P8HUNvH3Jq5
 m5lpYJnHf/fndWT82ipPWQL3242xiXkFZh5S8d9a7P0uV5TcuTHP2kls+17Rx/MeP3xCX16uWl5
 8SM4Rz+dSFsr+TDCQoNn+NbnHSxDO/LCLQzV744N5a+g7TYQ5RI1H4k0G6bBV2H+wut7yFAo30B
 m567kQO1bRDzR4e6fjYAKQWpkPHmEmf1FNO1axCRnjlTllkMVSaWwsa/yjL7lDHUMyTOhlkfFcD
 Mj1cIJTMk2u2u1FSbTk8hjKpNLmjkTYVTeXKJuMl6GJmjGE1mJYzEhx4MzcjhQUtYDoHSMbjRb8
 qZ3yov4vipQiirRko+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NSBTYWx0ZWRfX4d0Lsndn+xT7
 JrVj1Z6p7V0LJMmVNEFzeiPDGh5VVeCu37noKKdgMwJxPJi1/G6Bs+dKq4EOi7fyK2B4fxJ6ElQ
 Um/tXSc+uZLauutfsBCidzMFRTWkfnQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 spamscore=0 priorityscore=1501
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030085

The AP6212 module on the NanoPi NEO Air needs the 32.768 kHz LPO clock,
which comes from the RTC clock fanout (CLK_OSC32K_FANOUT). That clock is
currently only referenced by the Bluetooth node on UART3, so nothing
enables it when brcmfmac probes the SDIO function. The WiFi probe then
fails with:

  brcmfmac: brcmf_sdio_htclk: HT Avail timeout (1000000): clkctl 0x50

and no wlan interface shows up, since the Bluetooth driver only enables
the shared clock later on.

Describe the clock as the pwrseq ext_clock, as is already done for the
same module on the NanoPi Duo2, so the clock is enabled before the
chip is taken out of reset.

Fixes: 88c23c05ef18 ("ARM: dts: nanopi-neo-air: Add WiFi / eMMC")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
WiFi on the NanoPi NEO Air does not come up with mainline, because the
LPO clock needed by the AP6212 is only enabled by the Bluetooth driver,
after brcmfmac has already given up. Add the clock to the WiFi pwrseq.

Tested on a NanoPi NEO Air with v7.4-rc5 (multi_v7_defconfig): wlan0
comes up and associates, Bluetooth still works.
---
 arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts b/arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts
index 9a2742363cd0..ec9f986ded7e 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts
+++ b/arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts
@@ -76,6 +76,8 @@ led-1 {
 	wifi_pwrseq: pwrseq {
 		compatible = "mmc-pwrseq-simple";
 		reset-gpios = <&r_pio 0 7 GPIO_ACTIVE_LOW>; /* PL7 */
+		clocks = <&rtc CLK_OSC32K_FANOUT>;
+		clock-names = "ext_clock";
 	};
 };
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-arm-dts-nanopi-neo-air-wifi-lpo-db864b0c0720

Best regards,
-- 

Abel

