Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140083;
	b=UpSWB/W5UpWSpAFdKqa3DWW9dTuZl5s1KUbgjTjTGFDjtKGRc8dqv/8eJxFy8VxVnzlU
	 AN8zFUgFXrZwLQCt51UGXhvLPE2jl1SDx6IP6kAU61r9zCvqjeF3rvF12OAjnnUE7Qh1g
	 4GXTxGs5eeOl9FppoMax8YUoEN0yJrJimApxzU4sw448pcbdU3idAaOEOFrudD0223/XK
	 g/Q5OCthv9srxXyPwYTIH568ZPoJO2Uf13CyWKpOZwC/V5HgjbFnsrhCmphrO8d3Rryuc
	 Z1uotMUcv6KMnALuZmsRcgwIKoF+yB30jz1j1g2ASJqmSdTLflq02rSfowibJjW8z2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OGiw4vPTh24msrxI13BIFLte4gAcg4neBvZuL63tMdY=;
	b=XGSFK3QxPi3c0NZWiderFmo/rGIjLFubWOB9dlp4IERS0w5H4x+E7airMYlCISdjh7oA
	 b1YzFoBsH5STq+ujr7TET+AxazP2ObVFW7nWZ6Hb1/PWLwmrYFX0I89MipDDdp0+h3LUz
	 0FIc1smz0uUAOgakDTcfh3g+JZoh3+FwfTidj8pysEuTQ5AxzsmYojDsocFQD7UXRzciR
	 Vw+UoCSUzxKPYzi91Dg5q7MHOMjNhgLRSBMtiTQXP2pjM3nBADAIbFZJdEW3Mh10rB8pV
	 wxPBg4J41Iuj6wew4wJ5KmpXB16L/ltaLOc0Pwaq2LnucW+bAesj5cV9QkoAc0RUWtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mpgGC84T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3E9ECOf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9E0606A32C
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9E0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mpgGC84T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3E9ECOf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6uhs2101063
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:48:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OGiw4vPTh24msrxI13BIFLte4gAcg4neBvZuL63tMdY=; b=mpgGC84T+Av6GYsy
	C44/ZNVLezfpLiFEYgQidMRq25x+aYifZkqV1mAfrnl9M8BOhWUJPKP2kHOhvlPj
	T0ZuKtEvPezUW0TIX6u4uv96ro6kb7e9pq4y3sB7smG5eC9BHSQ44qZzHUVwaZAW
	VWjpmmxmzKzyh4mxcpkXubK2UiPWBu2iDanCeWTumlToi2FeU+Q5gBClsMwjqywH
	gxkGvP6KsRYVIUzb/YGpOH2EPdqKk4CxNKHPBTTu5OK0KDXeH7eU9TjBNtULuDSm
	L7Ev+2n68r/fpW0hAee4Sy7Glc0M7mIX2mS7dBstCniMBajxOaibaHARz+8Fxw+W
	sTiMSA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tmb1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:48:01 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495a1f5e47so279302785a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140081; x=1796744881; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OGiw4vPTh24msrxI13BIFLte4gAcg4neBvZuL63tMdY=;
        b=C3E9ECOf0ziT3/x3LsDflvJ22ULHcEDvSLhOyPK4jnztINISD6VPyIZVQ7A9VG7cQd
         4GzBNjDoZAE47km0k4wp2mU1Xb3+Ge6nb6niVn9G0sTlGMvXIpfeOdK2NzZ/VPwx5bWE
         hNAWmof/MfxLqDxaxaS6BkjSdwMInwcEwU8bKT7K/jNLoKJjDSVPopTPIwRPgwCDLCOW
         zoJgq8fxmWK/hA0lfprxp6BxLAniUODXtFHM9H2X8RrpkPq7UOs+dr5IfjM8Pqf67AXD
         ecNFSEK2zFmUytTG4fBUEbHGDqJj614HGtvItk6LCQqpBdlVgMJLp2P8yDrYWucdormy
         IsNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140081; x=1796744881;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OGiw4vPTh24msrxI13BIFLte4gAcg4neBvZuL63tMdY=;
        b=tuCu9Z567/dhVXcylvaZUYRuU8384ik4wJ0T+t3LyIkemuIPWQUTm9EpTs7YLfhBpP
         eCk3evlisT45eET0JV3B31d+wja7illdV1iHsQ+Bte/snFZjCGLAF7/W1OGPcOthXjuZ
         4X6JoeG8AS0pgA1zV2ZQlAgM8WdMw49cB4WSKTyEJ/+oSyEqMWjqZxZekJ23RUA6yCLw
         g+OSo5Q9rEp8/bXLUCCIj+usMPeeRoyhpUmtVS1DmTsrwtrLbqgIFqdPeJ05oC5/AaVn
         IiIEHR7z8Y8BZRkOiaP76YL5dxYAO5lElTSDfiiHackXoyK12EStPiNE8NUjhh0MNyHQ
         zV1g==
X-Forwarded-Encrypted: i=1; AL+hErF9bfo+gLLxUDLREStNrtrkhNjCPvz2XyrIlwpdY1bPI+3dkAOONtGhzBNSwtcTM+NUwZLE5iDazQd4@vger.kernel.org
X-Gm-Message-State: APuU4Z+zLF/fIaJibtGhpHbo3YrfDS7aZm62BQFPL5ZPDfqRRnKeqo2u
	1OieJdNzomMAd/eSWG9JmiL+bZ7zasnuY/PwQhrlpZbgcIdHEytZEgejIKsoXNo0P+gsDEYB1Dp
	rdmWLjeVKTIlclFH4adAByZNE4jgF2iw9KPl7oa7a45cnaDX2MDr+9Q6/bed4ogzk
X-Gm-Gg: AZFdTZd7Ib0kpJYcZ+GaOQHzSoemD/PUJQqoxTAy/QiMKMFUVnxmhQRwLyQtzVw/MEM
	70zH3rPdHMEfos7azlNYoi+KJXwzeaRlsFIbiFVT8R8V166lw1WUMwM0jZnC4JrL9OO/Omf1DPO
	RgIDoJIbmklOxUWJmRAtfUoV6t5jEv+f6I9uwQmertU1XfnixYxyikkuIv3BHJKcs9CAWNxvzWh
	lz4PzZPR4UjtotwDXw1CVsUXG5kMNiiRX0OGSb7P/9vH0M4TXC/8y1h23y464qAKfXVAsK7DHCf
	nLZWJ3kMcmKgYEf5WVAigicIAQpCtCKYC1aGr3+mcp9IlBHG+X/U3PpH2LArIWKR0Yx9UHi4GQe
	ptYnT5JCSLO24htIAS0QoswmKPMlk0q9O7/yl1PH+iL0NukZuvGJYh+mM85x61YTIZNMfykObD9
	tSvCNt//Euk89qFZRpNheg1/pqROIrnk95rGpQPekdF3E4irxmnOogY9JkdI8LZiM=
X-Received: by 2002:a05:620a:2803:b0:949:6e15:e1d7 with SMTP id af79cd13be357-949ba96f2c2mr6467251685a.25.1796140081004;
        Tue, 01 Dec 2026 07:48:01 -0800 (PST)
X-Received: by 2002:a05:620a:2803:b0:949:6e15:e1d7 with SMTP id af79cd13be357-949ba96f2c2mr6467247885a.25.1796140080561;
        Tue, 01 Dec 2026 07:48:00 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:47:59 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:52 +0100
Subject: [PATCH 2/7] dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent
 gpio70 from pins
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-2-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1103;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=2Uwwn2FOJWf0F6dBNtwdZuxaczUthYqnzUOYBjmqydk=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwp6iLIkA/FOA6BZNXYtJqr74iED0kSSeW3s
 RUYg5Nd+S6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKQAKCRAFnS7L/zaE
 w7/qD/9QHxR2KItaQ52UBkyUG6LHznt4Xpkmk874p5ErvmtdY1Y+HjdR9F9KQUhq0YdDpZ52jvp
 aiW/ECL1TVqz4GwmsQgBWXNHkIE0FRPK6ENiZFiH2G02FX0sHDesODBf975suGMZ+Fw7eadXo6L
 Ew/QkwVilMXvVKhOSqg8y5vhs8d+X7wqTEvPKfbmX42hdAVeaK0C9hVqwxzqY3PBznWNfw0wzew
 fakLaTwVYlENk5Haal2mYpRJqPPXUWDEo+QZfi4nK3SgePmu6dZaTTrXBqTQdAY/5nayKoFLHy1
 LOA6xQ1bSxrHA9kp94EiuReiOGWircKqgcaCOj+aPNuMTbxD+6y29AXzgNK7FcGLDof/XsoVSrh
 /vIb4FZr4wER+LuXVzmCpjqD5ytxsyenVA9lqj69bQ931Yy4tA2X71LZC//oOP+oV3unxZG8omp
 dt2w8Ig6vE7dSkpYVhbeqkR/6NVCGPkQj7sItUH+/O5F3FVon7F7no+FT9/DO8+25U0GeVWBkEj
 wE8eYGUiDwVbmn1zaWJwP8aXVcWbiWF+6GVEWR4IzcmAYtC/uGllao8BFSlIjLF/7URD/q32Py4
 Nafi1LMhgGweXz7K40aTdBnUP6cjthxEPCxaPX50192bPSGmHni2pGfk91BjKYSBfqDao8wlWdx
 MNCwvMk1ly5iLNw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX9ZxEAi6EzjqJ
 PkXZsqL4GX6otseigNcc2zovZ7XM7KKLJoa79Xn4GI3ACzW/fclKPsPc+XLWJpPhZl9gVnGtmjn
 fN8LxrWzLUtgCm5l8YtICE8sN43WPYUSxsYY91lA3VMlqUMF/mrkQOm+Ucwwm+CiOsLm7rbEKgO
 SJHZcGGhjlpqSZ+Bvq3vKsrbTz/ogI0P26BjOXvtQp30/d/75m+NeT5P9STmKPreMl6JroIMVzO
 KvoYT0xQ/9IZnRUTT44V3Pa7HkLeJCSMPtXA493GhSHjPnEcNe/McjX7UeQOMCKFBKg+8bBTNsr
 yteO3e72rmM0BMDB7SYUdEdwngMWqFqic5xq7NYM/njTYYy58Czuzzrdx9Z97r05T1QUf8d79Yw
 5U4BLGKyNtI54Ed0AA3VCk9qcupJhVhwwbTivGlOgLwcFXwsib5op3nmxaTP5d0YVlihiXsM+eP
 HjUrM0OphGdqAnT5YfQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0eec31 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=GBjOM8RHf4mUdXw0OMEA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX8sGxyi5x3+eO
 J2fVLLQZRtspJxOObGVSgAtEPVhcuDlYk63kAqHAaPUQgvHK9I2143vjoVMzSPswFan3yhQGmrS
 zmE9t9jDXDSWwy9o5lwA/VHGYmnyQXM=
X-Proofpoint-GUID: pyEbz6DrCXyS7ZZ5H5KkT8ZlEBED6GcJ
X-Proofpoint-ORIG-GUID: pyEbz6DrCXyS7ZZ5H5KkT8ZlEBED6GcJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010062

The IPQ8074 TLMM has 70 GPIOs (0 to 69) but the pins pattern also accepts
gpio70. Limit the pattern to gpio69.

Fixes: a4c54f830da8 ("dt-bindings: pinctrl: qcom,ipq8074: convert to dtschema")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml
index 40def3ac3bf711f2ba25f30de20f8e5bb48942da..7bb8f095ed6b8a03392b8883bad8f618fc551d3b 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml
@@ -54,7 +54,7 @@ $defs:
           List of gpio pins affected by the properties specified in this
           subnode.
         items:
-          pattern: "^gpio([0-9]|[1-6][0-9]|70)$"
+          pattern: "^gpio([0-9]|[1-6][0-9])$"
         minItems: 1
         maxItems: 36
 

-- 
2.47.3

