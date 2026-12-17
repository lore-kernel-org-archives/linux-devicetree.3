Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528654;
	b=DsTj1VMIxbWUu9IeSs2u9DRUvJ2/sWwZJJAYUnwOpG63JGuraw9M0q7C2GK6lcphWTPw
	 gvVSlR0vW20W0mVTegS42e0WjaUsW2v9BZd0x8X85qOg9BImK21roAauEvG1In6NOiprE
	 pZlLXcn/zquS0Qjqy9LYkTA3bNOzWf/htHGnf5A+x+IeqL5a7wH54XDb1aZ8lLLI39QIk
	 3hSxSgCqxvxXVojmqWZ27tO//mOSd23qoN+/lN+TCbJuakdmLhAlWQQ5NerKs/RYnVJ5T
	 sbpA1JslNQC5nYvU4ZXpntey51Dk3QnLjNx+I2F31L8UkFMCI6wuZQGGSF6D6uqEYNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=;
	b=Co5W5xUhmOX3k6ncpW+xJgRT3m4YnWHRPatC4YIG5A721+EE/6wXDsNQzcKyyMrenunz
	 X+C3h3OG+eiwSGhsDVqn+grJnoK0D9fU6d62nj0rCNfM34v7dN17YfvAc2ddI23zoWXSe
	 Is1pfpkQ8jPKBmXRdl/GQDOnUifUPHcB3rqB8OvUY9Cl8T82r+9PWCs+S/HsDX0ibSxc6
	 Cn5u4uDe1qmkexgJt4w0BBrThmY7kDWkV5hwB02n/8eG1lanana95YI/qO3oE7wnH1G8m
	 dU7x8elPpdVD1CiwZHH+FQDBiIudACGooMntwy/F/xn5Dp0s06711BPv52scYbQGKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sb097LAR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DNkmYWqZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B863606A680
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B863606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sb097LAR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DNkmYWqZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8WTs4068245
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:30:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=; b=Sb097LARdUuF2oqN
	Mu4DECd63sesNRVtZMDcwRoJ3KTW5VAtSlwHQHBi42JsYY0zo3GJeB1R/Pl+zdhN
	7nYdVxkxRKTC5Xrl1cYpy4hrPugSKrN3Lc0d5EJl3wm6fBXsHmVo2P49bXB81aTE
	gnZr7ZB8Xhlwza7+Y/r0jg6RwHAjcKYq3iYDvElSomgnUqIXHjufit+i7u9OcUEg
	YZClYbQyXIXy0NlZ0B2RXzq3TWZOVovSG+OECWeD/rOaxjihCw1+xM+flUBxzdjy
	v67OZqZdfGEEXS2czqXCmuOkcGHeTpCrPlzETfxQWGGPYDU6+5JR4vliGCwnOwP8
	Zxd/lA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yjfrf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:30:52 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e09c4d687so172795185a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528652; x=1798133452; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=;
        b=DNkmYWqZkgIAx5pRWIeY30DqRrurtlUrZ+xyXfd3DzUHEhP6ZH5M2gta7R7zFGi+gN
         HXtV3ygk5q/oK7BFF+Mj28sokh9bE7XCv2K+A+Lch9WbFCQMclDocNNWZQnwrtts697K
         YKbaGWuS/ToZZlWm96OXcdY0uUsLij1vbX4d2vMqwGsC+Jce/rDGRTT5lo+ZRGmvZqYe
         3C6+r3g2G60uk24RC8Tulo3NejkXhFT5QUizbNaKQ7C9Ymsn7Ql2YByY696aJLhSrdrf
         Q0iroPSnPJBS/9mnF0n/0uf8HTUad1Qw/cY/ULGApnJhSNLO3plFwlBzKJsN8ZvM1bNx
         eiLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528652; x=1798133452;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=;
        b=itc1ZHygYy0YBUEF/HpdECxn7uL2A7Z37Bq//8ShteD5PdlEVNCttFzLZMNRjT7eXJ
         ThC7er3bU/1owTMaq78GW1Wg6ulNI3Wdm/o8sd876iI+r2ODLeUmX+fFXa8TbNKOv2N7
         kAzLyb9AMDDj7VJa7R+BoT1U7Jz4btrqPadpo1nTGf+TzGsxxMBLJ/Ad+iaTdlAR4wtN
         FVJDy0OBnBE4YrM0TkdgRsxQGjmmItuh3ArZqU7ovj/rXHfLgYL9JK0iaYgTC63Rjp82
         nlVS+ftJFKEvQyXmiAgpYu1QiwLD2vNQmVN1Ep6eBnx6VwuBW5AsjEdf1BbhkSU4AD6J
         EniQ==
X-Forwarded-Encrypted: i=1; AL+hErHjeynagr/69Qhi//vrUrrINKtDoA7h5RE28xbvnI01xkLE2suRtuWK7w0Gobi0Mf3LrQv68bhcPa0H@vger.kernel.org
X-Gm-Message-State: AB4q+uFkjMQcu3tKcudaEWsZKFb4Don+PqEEZpOvU1h0+sKctGq6OpO/
	f1hbSFn6xnpSwRhwflZtFKZQkhmktXDVsFBsi+Ag0HdCFJ41jXc4DnRyxHjqsOTnVuMoKhYCzND
	Er+n9DSsKbBnetuGrQSOPIMQsDd3/f0/E2SsTnOeiWoR4im3lDXrLH4NU643CxlhF
X-Gm-Gg: AZFdTZcQ5WML4ouVsQLkL5CI8qoDAdzQUZ54x5COYnMjAZDLjgRplp7kpJh+bdyO6mA
	I+mpdQrkCQdVFPU07U24/wt+IQ0dri1dAV2jrf9bi5gOfdLFuvr6FAR4A47bRv+PpfZulhxvRhU
	pnEIwP/J/L8nLTI0Epe5LySxTuE4evE1U1xN66afRPdGD3dmMq7+U+B6N/jLE92FNgFBT9Gx2W0
	0dSA9mMDSxEiiY0IEnJidV6IaH4knFtV56E/WhUtmaGoZo6lQ3Bhlvfcw5DW1gABXbmcG3iRI2K
	e946ISKSxiYQl06JHLP6phIwzpVvyIYwCAPH16e8X70mhQym/35sWlTWP5y/fO0HVwZlz4ojPU/
	xKRTTGgDf0i0Auv5dD0fK/QbSG5pJdOvYhwFu0MyPZKBjdVJQwdP1ZHn+4OeoSEMNBuaS2qciEH
	L20ya5IUDGWlHy+9NySs6R9TqQhBfDuTBQVSSE52JnpLob0o6R4FNgxiHgjN29NzWyKEGYuagN
X-Received: by 2002:a05:620a:f04:b0:94b:735:c04d with SMTP id af79cd13be357-94f123dde28mr397722085a.56.1797528651531;
        Thu, 17 Dec 2026 09:30:51 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:94b:735:c04d with SMTP id af79cd13be357-94f123dde28mr397712285a.56.1797528650807;
        Thu, 17 Dec 2026 09:30:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:30:12 +0200
Subject: [PATCH v3 3/4] arm64: dts: qcom: shikra: Add the uart2 sleep state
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
Message-Id: <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2054;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IM/ZrGrZe4Qc9STs0G+9XHjNyE2o5KaxNO0BNiLrscg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw+TyeqWA9QqXrKdm7sEodg60h4GDHyb2nse
 268wz0WoeCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcPgAKCRCLPIo+Aiko
 1YFSB/9fvf1iX7snwtbErFyXa8zjMu9UT8VSD18wH5/8YHQENcKSoAcPnAirIj6ssSNGSSuhpAd
 AYDdisn2LMiox86bHRdS4nY3S19Ma82qQUVIDPVrw1PPtDk0l7udG1wJqAF4Kj4GxJKzgMsqXJ6
 2ufGEsPGa6ZwWq72XVWX29zsCDkeA+OutQcIesm0CdS/+FzpYSMvQ2KqAsu28/YHgYQejGaESI0
 LHYTXY6tW2t+KnIhHEAYpsmVRQ0+u8Y7ugLe7sTg9W3oaC61uBWW02Jei6f6qLwql8gZPp/VpOU
 ZSapjn1CKCuhSLLpbjdceh3gEIOsCC4f8uCe/7hWQ1sQAwGM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b241c4c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=gW_0erXYIfWoxU0kQ88A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX5diE7MOCLCXz
 +OOXd2Uh0E0SJtwl+p9lH+XQGJn/Yv9QWxu3tgiM91h+MBFh+Op45wRdP4qSLu8vwbkJ3K+Xfyw
 wOgsdMxIQFQLZZvN8Vhh1UhCmQL7t/o=
X-Proofpoint-ORIG-GUID: E2sSb67Nel5Nx8kA9JBmTr4-X6UXxYWk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX5GdsK6WQHbFm
 Y9/h2pcrUoFf33MF4d6ZJ/P6ZrCnIrFCgwevc4ebdz593uYGZRk+H03ONeIWad85IeJV1O+X0Gq
 WyLlff0pNzF1j05Fz4fYb0wZmX6B61/15Oba4ra8NnmjL0bRep4PBjRxypc14Kh02OXPYfUkhL7
 qIEDPSUPyHc7wYvb6iaa9pncgZzLzvu+EPaIYIFoTtIdvKa5ToB+Kak0P+6kB8XRxXrrAsr3FFq
 OOPq3+vjSVKEpJUfm2GsoOssIFMDx1sw+hZG3bFgrw4rZGKIEOwG77KgHFWuDiqeChEW4H+cdQl
 MFsUiXoZJkO4Cxw+xHQ7jn+gwTrv5jz2l/4bxjs9TIW3b2T3aJz0209whyVM+dF702clrCL7cof
 xqF0zfXBfI54OyfAVfdFQXOC6hqyS5RWtmiknXLQWJNGz/L3I5Sk0965uTn6Dud5mk3e7rxflsv
 U+5+4DCA+wg/8NnvA7g==
X-Proofpoint-GUID: E2sSb67Nel5Nx8kA9JBmTr4-X6UXxYWk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

uart2 has a wakeup IRQ on its RX pin, but no sleep pinctrl state.
Requesting the wakeup IRQ muxes RX to GPIO behind pinctrl's back, so once
the port is enabled it would stop receiving, as happened on RB2. The GENI
driver now skips the wakeup IRQ in this case instead.

Add a sleep state with all the UART pins muxed to GPIO, matching the
Agatti and SM6115 boards, so that the GENI driver can switch RX between
the UART and the wakeup IRQ.

Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..96bde9296bdb 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -761,6 +761,36 @@ qup_uart2_cts_rts: qup-uart2-cts-rts-state {
 				bias-pull-down;
 			};
 
+			qup_uart2_sleep: qup-uart2-sleep-state {
+				cts-pins {
+					pins = "gpio6";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-bus-hold;
+				};
+
+				rts-pins {
+					pins = "gpio7";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				tx-pins {
+					pins = "gpio8";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				rx-pins {
+					pins = "gpio9";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
 			qup_uart3_default: qup-uart3-default-state {
 				pins = "gpio10", "gpio11";
 				function = "qup0_se3_23";
@@ -1714,7 +1744,8 @@ &clk_virt SLAVE_QUP_CORE_0 RPM_ALWAYS_TAG>,
 						     "qup-config";
 
 				pinctrl-0 = <&qup_uart2_default>, <&qup_uart2_cts_rts>;
-				pinctrl-names = "default";
+				pinctrl-1 = <&qup_uart2_sleep>;
+				pinctrl-names = "default", "sleep";
 
 				status = "disabled";
 			};

-- 
2.47.3

