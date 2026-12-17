Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528667;
	b=AvMFpr7RkUqC5eclJbdLgBN0wV9jG5ZzPG4dkZXFFkbokGb3uyIZSfi5nYCiQtP4c9JR
	 Htwm01NxATMLzgntLhZnovqvqurDbBoWU06ITaH9P6axtXicfV0icima7S+p7STvwOkqE
	 vCIFy825eKmoHd4iSiLIFpsg/Ii0OEP7GnLFAd9nHzsVYlT/Ve0PBPxVz0ZdW/c+4boOV
	 JaE0hvNthHz2b337P8gg82/pIoEjLAbLxG6Bj9HiSX6f+kuhhask/7rD1E3COnHehtL+g
	 4bgvWNYUQsRlzGxj8QtLKBaYRHwF20AwKwv3/r2JEkhg+LrBVDG0QltO5SJoZRDplfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528667;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=;
	b=d97HgavgeQ/digctBm+9zrEsDbW/zkAMx6gHQu7p5p043tv51kez+OCqde1BgemcdemE
	 vbF3+ZDuCFgx9s2GaVKabo+mbk4b9TP/0kfldE+ap/ntzZVDM2iIar+FOCwAKbVB9R4U6
	 DOWCsuguV0AdeqLi+/rn0LNmnCPTEnihuZKvWYsGukm1FH3wu7vC7vo6em1tSBGlbG0p8
	 U9St3JVxiC+7/0yWRSZr1CHArhynWbacr9DECT85zRBecfKdkLeH3K8tG4xcUldHW2SCz
	 z5kVsqdIr88yN9mocRlpw63u/mo6dofmDeCXLLQ0yizmTUfs6kEf6J1ptsar5XS3Yog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VTtSzSi/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FNjcPV+N;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978C7606A6AC
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978C7606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTtSzSi/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FNjcPV+N
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Pgj3696416
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:30:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=; b=VTtSzSi/bvfSiem+
	EsNUdm/CoEeKnIwmTd3TC3lNLQL8OChAf9GvVpWh8iBKuYfvaoKbnKDqoLNENHMq
	R8eWspDOSX3KIuMxOBTbTMsAuX+Not7q8AmoVrY1RCefhnuyyWpYuKfLHX8wU9kW
	Yful/2vaBbpPZBpS1uFZEGNbyfrBGK9gsN2/Ig5XnsPd3QdiQPJ1OW5UZAb72Pl/
	wXXfyDX4cSddGWwTu/UuNKqc+GXZ8vETIPDPZ6lGuqwGm6ABR9q0ApbqBKnmg66X
	mL6XOMMz/XgStaapcgQM0DRmUTDjIQR15bEQ+iHTJ8R8V8+ix2pJrWDa3+5xVYF6
	AdtWdg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwrt7x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:30:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so214150985a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528655; x=1798133455; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=;
        b=FNjcPV+NHLg46YDWDfgdXyd5Ro5QHEkDLs6URf7Hw++lDEzw44YXKlRO59IePjtzmr
         4dGv/ATvgzggI7s4Yqs0YC90XdxS8jqKWJjoemzu6A6RomIZKEqKcLm+Yqmh0fLW9LlP
         j3RE8BbT8LtMmIeox8IpqqIJcM1JPWky0rXoZzXnc5MLmFdGPsCHa6iNI7fKJ5Y3+0S+
         jRC4+UiRmyMyfKvR1y8Hhze4yjo8GW5olAes8jiqYPT+dwCc/EumZPIDtNQuaJvOTpuu
         q2TWTvljBoRLv7eUgQoU+rSHDoQihwb0CPSgxqAGI2UKDUbpoewtOgrCLqQ0wnflJvuL
         je8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528655; x=1798133455;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=;
        b=kk8/6UAI0j/bhj+TDdgAUloYjuIP79cP14FEif2/5DknHky0nyfKrQSYBfMQqLbo0z
         7ogLW8meT+P0HmNFkkm0PGURF07cWQ1RLwYpwTi0D8Fb+S2+/dFe73CJ/6VTytfWtmia
         kPUfjIria/22Ev/ZHrZewXiIWXsfr9ctISr9ubP3lELaLxDfgLHoFiRvCkobzXU3DRHB
         4sYGlMUuVX8lPcOBw9hUlrS3kIbkCTgbo5fDTGuFZd2uvkNIWl9Bcrnm34GMIgFUVOsz
         Ces3BXH6adhxiTGKIz/zAZUreyDfwdJaEH2J9ee4fGkf/g011UXX92oSX49z84aIbt5K
         uM3A==
X-Forwarded-Encrypted: i=1; AL+hErHrTgQpdA+Se43lFwE6AKVVEkCRHvyNZE1PYUHF5QYFdSCiaiFjXDYPXI6J37oid55YOSsUs723urhj@vger.kernel.org
X-Gm-Message-State: AB4q+uGc5/YEfPNWMzajA2YB0JNQU4FmPyxarynj58+2UMQaQV2sBWJM
	IusdU1BFxx7Ifw1GF3Nxxl8ZV98C2Uq+Z4GdXR/cu5qPW+t6mXW9pi0H62hub+2qTTf9SI+pF1w
	/WGDhAc6lG+VPWmwMOdHX7ZNl/PewEqO36kuHpjTBCl+z07dUe3rjZUDk011Adn5DwloHaq5v
X-Gm-Gg: AZFdTZf2HdDsFHimjZzK9bUHardPoJPrOTlfBAQxQhN8uQGDfKhFz52UAKNbrk+3DxL
	2mVO0DgwBp+HLBQLFyPCc+UBuK7x1RmbUswvOicFRkAYYkDRxDdkwgA6xKSiZ7fDdn1dcCoVKw9
	TExRXLRIdJAhl2MKRgxKQrOJkfdiXYQFDRrMOGqjZpwlQcyDiAEwLWXnHV34zk2Vpzy1x81oTN3
	Vonv+YLiPk0XKEkIazO7LeL67JBpqSnEty3EhxBshgVc71BEay6AGeYiYHT3DacHs9Klo6AoVBm
	Qn+Qabas3rrlkFVUxkAWUCxsIc+hoz44+3RVSTMAxEPbzbDqBx4MC2Jo1tFFv1l0ftOOMxDGMvd
	d8PdEIuwhIkCYtmN5Bq+aoUjb/r98aFzURcHY88247H+OsqU3T34iv4gwLR8KII0PUVSYt5886k
	PpgEzEyILiASeljxtdK6X9UNns8m18w1//AAl74Xr77gcUw6Bjr/dqpb1SzKwbtixCqOgwMTF9
X-Received: by 2002:a05:620a:2412:20b0:946:1219:89ee with SMTP id af79cd13be357-94f128b94d2mr341466885a.45.1797528653431;
        Thu, 17 Dec 2026 09:30:53 -0800 (PST)
X-Received: by 2002:a05:620a:2412:20b0:946:1219:89ee with SMTP id af79cd13be357-94f128b94d2mr341460285a.45.1797528652818;
        Thu, 17 Dec 2026 09:30:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:30:13 +0200
Subject: [PATCH v3 4/4] arm64: dts: qcom: shikra: Trigger the uart2 wakeup
 IRQ on a falling edge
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
Message-Id: <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1098;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=I0cz36hWXZV8k6n+yzI/Ra7v72qj7cO2Xc1EjH34KOA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw/uIyUlAp7bejA5rJFjtHJ9y0reVlqVXXF+
 kzdu4ZFGFSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcPwAKCRCLPIo+Aiko
 1a8UB/95eLRgytE0apVVUAeot5jjhm4mfJaw8Y533SOaTBv/98kRWHHxfZKz6czfj/oANiG4Nh8
 +V7MzSrSo1FI1c/PHZ/2fdWSBP5LbWL+0TdujExmLe9x8TIf+cs3s6rRkTZpOr8eV6Weq7xEJq3
 EP9ukjmGnXLpnMPD9OnzjNEJYPDGXtI1jp10nf8DyrcMH4PlO4QrsfduOkLjGQJ2fSomAbVPGm6
 HRzkN8WAq6VUUF/HaFAKpaPwlFMEdYJn+jEUqUmzhmeTmg8ukk5OY6SYMhuaf97bP4wvfPLQK4o
 vy56nE85SUj4MH8JoAb3Y7t7pmGmKfgcE2wAyM/dma/j2GrN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX11SsqjJUJOWS
 j8Xcl/zXLV7gTkkrt7YfB8sGtz3bmrKAe+kn6G/OfsHjqQayxOnBn+fF10z2hmH0tGaovHUqwLf
 1ttW+VXy19hYP78B0rauU5bV6XgsOXo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfXw7A9tUzDlBuG
 djNepUlbN+6+NRVfdYZtLKS8tV3M8F3lhmXs0ANEq2l45x6X+CG4L39U9psk5nw2pX4HWI4RunC
 3DF0Lj+uQJC8/ASgeR6/Iqr7pDlDoCELZhEwZN+Lcww1P6JgihnJnxeSUUAp8oiKP060tF4C2Af
 dSqaM1pFOpmcTsF0xJHQdYH+XOPM4tFdRhbr5rIe+SXBBleLx1HOXda1iA+8EHSs+i6iFgEDQeE
 prhYOIo1i4TA14Q2bjaf8KnHvv6P769bYVXffhwwEQqWL3T/P90ds0KhxoFmyaYbed3vBl4Khnp
 zpbLwy+z9Nu6EblwPQY7MCs5VSASj6e631xiPwmHC71vAEhFNIp3vGp7M1OLY0jFIPtpKIDZJdp
 hbAdrmyRABVoYhkcWIPkoxPUY6ejhR7qdNbCrl3oRxD3598fF9p3kyGaQnhorwIS0GlcA0ciR5y
 wkV98ezNnDCqIIJIkzw==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b241c50 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Je-HSj1cPlR2RAhmBNEA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: a1OSB7XnK-ttfx6QyWqcmZA5jJVzjrlC
X-Proofpoint-ORIG-GUID: a1OSB7XnK-ttfx6QyWqcmZA5jJVzjrlC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170069

The uart2 wakeup IRQ is level high, but RX idles high, so the IRQ would
fire continuously whenever it is enabled, waking the port as soon as it
is runtime suspended.

Trigger it on the falling edge of the start bit, like all other Qualcomm
platforms using the GENI UART wakeup IRQ.

Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 96bde9296bdb..c301581faa7c 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -1731,7 +1731,7 @@ uart2: serial@4a88000 {
 				reg = <0x0 0x04a88000 0x0 0x4000>;
 
 				interrupts-extended = <&intc GIC_SPI 529 IRQ_TYPE_LEVEL_HIGH 0>,
-						      <&tlmm 9 IRQ_TYPE_LEVEL_HIGH>;
+						      <&tlmm 9 IRQ_TYPE_EDGE_FALLING>;
 
 				clocks = <&gcc GCC_QUPV3_WRAP0_S2_CLK>;
 				clock-names = "se";

-- 
2.47.3

