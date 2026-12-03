Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279859;
	b=Y7sODuhE7/p82y6lwAdTvHAFzBXCPeIFJvpyjWd9L9yZC3TjJUgbHgVRO4PZUG+am+xJ
	 WVgcC3tXNLIPsYUHBl8PxlswvGIDSGBgcHMnra9hk2/qUm/JqG7mBTwnDYmsmOQftnEmg
	 LL49SGqZXHjEa7OEEuOVWtNjn/kI48/JzVLqh2VQC3NJsksDdxBZI9TAcUAa3NqAokT7+
	 RaDSqYHWgcBK2C0KLygoIaeEzLEE+0xEYSNdT2mssotWAIsOWW3Xp9trXt8E4c5MmR531
	 MPu3s7Xqvga4v6UtCEJR7VYz7QWVbNu8VVvN7WaPGR9LjqNdKC3nFL0QyiN9bQz3MqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=klD5T9nAyjgAfVqnqRPz7BTCKzHQpRYtKY11u4RF2A0=;
	b=HSAugVtWgbSVSYN5M0p/QUspu7X4GHg5b3dm6hTfVt30jiha6f166+ZAjzUxdNrCz5iM
	 e+RHUFkKxtLw8l+YKoBIanCl1HhZxKwkUzFvPd4qUl/pokaVcIR4OCwSPLnNcWu4oT7Rp
	 qolVQQNjxtROIsUCw9kLdLPPbEUUf1Pd56OZ+AhCQBiynnx99drxCSrjzU5L1gzJmXsXg
	 1o8s3lBwASFOTT71z1HrNNC1wsWxZ82yeqXTpFqvXe6xpLnxP/t7vhpqAdBuHzNqrVhgk
	 jqxSdG35juuY37fjEfCrZh64D2MI6XcSx8nBbNBHgQGpGlj2CoSH0HwON6E6h729A+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I3wHR2Eo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9KZpdAO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618E6606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 06:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 618E6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I3wHR2Eo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9KZpdAO
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B33673f707837
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 06:37:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	klD5T9nAyjgAfVqnqRPz7BTCKzHQpRYtKY11u4RF2A0=; b=I3wHR2EobxWDXj7G
	cR9+57lDi//rWVZuRqDM03TGeIpUVRbjwK1GP9K1026y5swsK/NiQNqwo75e3wo4
	zNFxnTJaDKATLhKts5/G8jb0o1GrqVamFGYURdafI+eqheiYivyDN8XKF/ERjs25
	gqhtRksn/kcmH9+3qH9xZlGK/tPzxuhh5VFD5463MhGg7L5QGh2Ez1GlhwyKxYck
	0Lr32EofNS2W3wYQwiLWTEBVpHoHX8LKFINVjEl1MZMXNFHUINhuJyyWqJE+O2iJ
	EFO+FL6FQN1uwJNlsYvIrcr0GnurP7io7U4NRoG7Kl8PA0dOVZQpQbG9T/N/ZUDH
	cLvpTw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrtatau-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:37:37 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3854627c1c8so18100784eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 22:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796279856; x=1796884656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=klD5T9nAyjgAfVqnqRPz7BTCKzHQpRYtKY11u4RF2A0=;
        b=O9KZpdAO3Xhcs+o6dMyxDwghiEL1NYIJR+sOc/KZj9xgr5IBdROLCCxjgeymJ2Hkac
         LybGYf/iBqbkBhL3haiV98LRB3NAxwYQlTtFXh0pAWQSBwegt/QQnYCXoIgkP9fhf4dD
         lPSJpiLCj6EUR4EX/ivpA27CGvZBJ15pnn3CrACWBgy5Mgu0EgPtiKuV/p2fIkXYhBEC
         5bFC5t6xlO7TfOsVF9afhjFA3aXgrR7LtcCPEFGJxjsO6l3RshEFdpX8RH/kOW3myKw0
         tcKpH31szU6SvYiqpzbfAY6ZoHvy8Nl4ZfoZWAPSKzZ/ZLrrD4gcdSoUjHOcGW0d/uCo
         oQpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279856; x=1796884656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=klD5T9nAyjgAfVqnqRPz7BTCKzHQpRYtKY11u4RF2A0=;
        b=IuFRA3bgXMh5HpsmEsJIPYKu7c/MUX2j/CoE42L0OIkH+KTEKss1IPsjs3RxS1sQ/f
         KftfnN8L0ywxSOFZN5i3YpnPD5+6RiF2MQRwSu5o2Spqokz0+MDxTPhUVu7tisYOY5vu
         BeFqBSwLzjHI7yX2WXGZ50h5dYOJW3jEj3bR7OKD7swkvsZIJkYNKqQeu2q8IEc8oMOF
         xnhDA76OMJSOno8rTalITlPVsQ9/eCf73Jt4MiGqJEDFoU2W5o/14aUH6u8ViihFZIPf
         wSN5xBJFxEXwaY31db+4F5rgxbJlfd8Ag5EwC+53QjlOCIMV06wC09C96fmCH2BlRTdp
         JxUA==
X-Forwarded-Encrypted: i=1; AL+hErHc8+NR4ck6PoTzLRZlLGq3Cvbgkvc/gYEUkywRo+jMcrWcyFlWbkK//kd7PoQIlpJbms5uVHh3jYAe@vger.kernel.org
X-Gm-Message-State: APuU4Z9hkutATFkQ0TUAzJllqE0v7cYBdh5DQ2BT7s2cUslgZMBnh93p
	6pAX2FCU3VokFB9mGuDD83ysvqtPIdoEgStzaGpMxhQlE4h1RJv4tX34MNzWHKQmPcMRBbKmw+B
	TCZnnY+wTuYh3DK32Q43wv9Sr5NQT7gcHMbJ7W4+A7Xm2NbsqVnj1vD0k2R0TLDP6
X-Gm-Gg: AZFdTZemem4jUi/evPrGp08mWjHX5p68WMYwqZQJI6BvVpBOQ593g5sZg3euTl1CnPB
	yku+5QquMmhVUTk6cE7JklBog8ulADUYMAs6gW5iJY1QMOWN+HFTlDypfvggz9294m6Fu85g2Sv
	VJVosKbOsztxRkL0y2ZZJhfgm1jtQCm6O/WmOtqEdjkNfajfLPETG/WywyVaP50vyCLTo7Hl/tX
	HiZcW8+WWdcugxDi70bI03kCehSAVgthEt1Ki3JpsFabggOYZiMu6TVGHLMuTNjZtztwtWTaEuJ
	lqMh1mvBdktZX8sKvZdUPiCIcnKH+d3NDpsKZPgPbU8G7rvVAIiEzrLQQqleGhuREkItBZmwGA+
	5X6JEOtoqPzu/dwqYDnckZuX0fCUGCBpWSApTPS9/nOoJaNmF80GYp32nmpYLKhEu4/mBaha/R/
	52X5m1dvffI+B0UsOCL/cSSKPma4hW5RoGwwsdPX2PtHQQmo+x21Sv/k3b5C/y/Dfnqix9+v2Pf
	jpC8ggDHXql
X-Received: by 2002:a05:7300:f58f:b0:386:c6dd:261e with SMTP id 5a478bee46e88-386c6dd2a23mr27261726eec.19.1796279856301;
        Wed, 02 Dec 2026 22:37:36 -0800 (PST)
X-Received: by 2002:a05:7300:f58f:b0:386:c6dd:261e with SMTP id 5a478bee46e88-386c6dd2a23mr27261703eec.19.1796279855694;
        Wed, 02 Dec 2026 22:37:35 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm85547502eec.0.2026.12.02.22.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:37:35 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:07:19 +0530
Subject: [PATCH 2/4] arm64: dts: qcom: ipq5424: add reset to SDHC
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
Message-Id: <20261203-ipq_sdhc_reset-v1-2-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
In-Reply-To: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: hUR6pmIB_kdYjcGHGUoAKO742k_lU5Fr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX+27twte4ZL/q
 KL6zS55qiiM4ni4HXNKcSx/1u7ukLho1A188IzYi10QdIeUWI3VLnM9pgdmGvmazJ6rLkjGWLR/
 pElpnpIoh3SV+tCnY7aM8fY4/hceox0=
X-Proofpoint-ORIG-GUID: hUR6pmIB_kdYjcGHGUoAKO742k_lU5Fr
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b110e31 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=v-amYK1IqqXJikkxqtMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfXxraJn9F4/PX/
 FRN3Lc0g36ZOAKvgPkUhpdzlT0LEL2Y31XgfFd4iPOH5mpsDSdZvfoEZ6dW1vtGolR0/IvDB7CC
 JqM/kFqt76pg8ktDEDy0kjDIc4xByvehnTX4noHO3p4h4zxL3/oNXmJ9PPc/ueeTEQWysU4rrGs
 4j0vPX4+y9rXGXVt+FOGJltN4skAwOHXpp8Atn+EVxEIzIl8PO19TfOWKuIKttknz0l3c6eg41T
 Dx8+IknwczGGROqwLdCC9W5xObXd6Gaej8tB5boqSGqaA/NL+9ItaN/XRCjtdeVa42N67QVLxqV
 ja9wmNnzK5yO0QT6iL6rez1GLqR0UBtxKEQMhWiFgAP/8ZEJ7OGjK6haGkK3OXr02UYzHsh2H5W
 HVffpKqDQw6DMR4gHFcAZ51Z1BNXQMhPIMZixeF95Av3VdxjD5+sYZDxW9SM/Pr+de4lLgqUwd7
 M57ExMtVqVqmpW+84UQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030026

Add the reset to the SDHCI controller node, so the controller can be
reset to avoid timeout issues caused by the configuration left behind
by the bootloader.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5424.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5424.dtsi b/arch/arm64/boot/dts/qcom/ipq5424.dtsi
index 23f851e9241f..16e43926d31b 100644
--- a/arch/arm64/boot/dts/qcom/ipq5424.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5424.dtsi
@@ -566,6 +566,7 @@ sdhc: mmc@7804000 {
 				 <&gcc GCC_SDCC1_APPS_CLK>,
 				 <&xo_board>;
 			clock-names = "iface", "core", "xo";
+			resets = <&gcc GCC_SDCC_BCR>;
 
 			supports-cqe;
 

-- 
2.34.1

