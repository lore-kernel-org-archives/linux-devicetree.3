Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574206;
	b=vcLIFP9EnQh9dSfENoM0esBayIvUecpsXzcpXZlyLOb+RI1GJrw8YVTESbTD9RJdqqxP
	 YTaVINsYn+PjMpIVE8jnpD4uWGVqwPB0C4cXV8pEA80HnmBwqhUHOhLLJPkD7yHpFYjd+
	 MW2DpkL5SZoHWzqTiE0gAwNGm8zdp/vs4ft7UoBg6KxeKxAjlYCmgNVaCiulYgdVsVoNr
	 cznV+yT8rn4usH7FNAphhV3z/tKHDpk6kY8dp7mZk+nXSLAyyEGSBZsheDTLV91yM54WF
	 XXNr2d+tce11aXtfhCfjnZJ4n1m+rrgthqoNAaJkdy88NUdDzBGMcPN2LE01hPIfOCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574206;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XY4fK4wFjwcm57G4SpOLgXx+DP3vNpiD1nWfcWqTqj4=;
	b=pM9v9Irhw9sIxOor9/r3v8Y4kttN1tGwa3GbvZjCDokidg98mcNHw13BY0nCTqRBJW9C
	 zqUMHvBeMl3JzffyEJfupGmAcYvZbC2kfp4fEA4poiBNX2LdBBkWAjpjqgd3Dpl0uzdqw
	 BWpU1FeWNFapoeOfN5Fh3ETi7lhs5yF8D8vQurFzDEOoIQTlETqowkeR4B0ASJZdWtZZl
	 k25aO8si/dwFGRCjQvRWlkDNYVl7tUyHHKfnMeJkjyheJZEqk1t9wSsr5+/s0Fzc1lZ6P
	 RtCY9hnY4LPPPel0gJXCTmcdo5Nnho9jZD7ImPWKduOLjXtPnQxYNwtQhVrOlPG8ktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eq/D51gn";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hEWCQPjV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870A0606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870A0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eq/D51gn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hEWCQPjV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bJ2K1305356
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XY4fK4wFjwcm57G4SpOLgXx+DP3vNpiD1nWfcWqTqj4=; b=eq/D51gnOimVfkGX
	CHdbdGaVtRqTlArIrKmRlTB030T2UFE/BXJPsHHjUGUNm017kJlnVkjWKwlCZKQ8
	O2whScSuJqBmO7YQFOQMTS6A5uQJW4W83sIpIUMbDOY3niJWWfJj+/j1a1n1uVfh
	rH7SqnIruHsuUh8RSrW1SRrabqFkzejSW7aDj2QxQDthBtbTf5w8j2wTnzTAt42p
	7DzhHK00kU7xjRtbaLerdeCcvjOOUq4aGbFtUw6egnkPURmKNMMLdEjj3ydNYKro
	/J05aPMRpXuUuVSdVE8e9WhG1rlg0Wlch4p42zpYskMm106gAwNhDdv4/u9F8K+l
	LYNuPA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a146j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-948d83322f6so278711785a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574204; x=1798179004; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XY4fK4wFjwcm57G4SpOLgXx+DP3vNpiD1nWfcWqTqj4=;
        b=hEWCQPjVeOEaGhoPy73Lh022avkWbPJO8CCaHzXGxbG1PXTeeQg7eW4oeM3bItSl0E
         7LMj8n1rWrhOilamaE0WUNtWML0VICuJn9wAKq1s6b2pGz3N3Mka+VNNG32DEBqJ+EgR
         Rp5e0J1x4EB/zNelsY9xi05JEdCZNK973y26K1kC3hVADwfmcVxyuD8RN89h17FS9skY
         wRbXCRQoSi/etCICuK9m4MJg/pCsXv5PY+8q7EkcYrkvr3uykDkuIBkOO/Cj/d/QTSE7
         QMDqcQo348Ug+RiLSJ6PguU8pwBUtc56UMc/0uLlFQQyb9Oygo/eqQ8HQVAnI9DZIP/p
         Wl1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574204; x=1798179004;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XY4fK4wFjwcm57G4SpOLgXx+DP3vNpiD1nWfcWqTqj4=;
        b=noqYs4ORD+CmKpFtrmIy/r9PZZUtpya+Z5Jdeh7r2C57jEwEsLwGy+A0kAzbu2Q/RS
         693jqIF7+BpHbDotQkSaHYvMqxcmQMLnUUF2U3cLodhOkI61PB2d4tqhJI2gXhXzb9Dy
         dFQPtvyblNoYIUKW2mSPhBOMkwyAAHWimG3UjZku18zOGoHOkrfCFuL7FCwM1mwcGGy2
         CM+iVczumKQ+MDYdocNQhWZHMW9ERSvI+eaRqz/al+JS+Zv7vthEkRB5NncD74djOMMt
         ws9GtZWIXWoj2WYAKTFlD4Y7B7RUKHAgpxGb5I/XWteNxvN1EjoTpcrId9vX2+JBrhGk
         56nw==
X-Forwarded-Encrypted: i=1; AL+hErHKByU4G+eO2xHjKUDNxGAZS+yV56Lei3IBn2KU7qStv2CD3mgbtigXYQfZ3JJ8hvgevcD3F0nK412w@vger.kernel.org
X-Gm-Message-State: AB4q+uGFFmoXtVgtFRnX4sZWUJhQqvQfF29aiYx2ZOL7um9lw+TO0U90
	ZSuPsPco2v8Myb8QE/rm2+pYhYVpn/DjXoZPwwWGDfMEhc6+XkL8F513L5beAmoVUC/WI6FsLsv
	mKc40CWbLeddsXxTFJYaM2kmYmdKk6qu8mp/Pa1TxTCe5KRVJx24GLjGcKgAMDGAU
X-Gm-Gg: AZFdTZcoR/z5gj3+p/bv7QxVidoTfwJh3f86XA6pzSxrewlINtqEn2bQ5yZzD6qxhve
	LWMwrn6h0h3xEzLSgg4ptSsZMmiLRfXEzJtZ2GSq2ujwRr6MbvOX+1c1rkTO3o7oHh3uoEZuxbV
	3ml6BayOL3bx9wU0o+LYObFz5+6SAY2yODUu5HQx6fzb9cmYTC0sWPoqszesY5jH2Hku7tODnbU
	yHDgdv/NL12rI9/4x6fJg8V5sI1/e6nf2nR6/SYm6li9dAOZidoOC9yEUkBrMCxfZBWVVS4QqLF
	45jTkDUE2NH+VSrIoSsE9h92yepToWHALu0QXi18J85N3I7Fu7o2zhY7zfGN7bsqfthVuHES8Vi
	/53xQJxiJi5TcHn0NI9ruOctOtPxA8kuyw8ylmKuZQYJmTy85Dqr98yNyqGgSPqX8uvockbo5aD
	ZcS/2VTKtnxIddlNEQa5D2Jv46ChJ4JE8beCYh36k3AWPfJMSF5LpmBCOoi6GosF4JUDE+Sc3+
X-Received: by 2002:a05:620a:29c9:b0:94a:8da1:16f7 with SMTP id af79cd13be357-94f1326ad8emr806146085a.57.1797574203564;
        Thu, 17 Dec 2026 22:10:03 -0800 (PST)
X-Received: by 2002:a05:620a:29c9:b0:94a:8da1:16f7 with SMTP id af79cd13be357-94f1326ad8emr806143485a.57.1797574203021;
        Thu, 17 Dec 2026 22:10:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:31 +0200
Subject: [PATCH v4 10/17] ARM: dts: qcom: ipq8064-v2.0: use the documented
 tx-deamp-3_5db name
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
Message-Id: <20261218-msm8974-usb3-v4-10-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1046;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nYGa19elYJgeF0LCkM4despC1WUp3aJ6cR2Ow6yb3LA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4guCqu56fTiXysDnDxzxK1ApUpqsSdN6EHH
 Nbtptsy+vOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIAAKCRCLPIo+Aiko
 1a3FCACjbY4W2oE3LthlgkkxsMaHlmTvLPqWbjpdl7UCDmaa025NvIXnTPs8yj+lWvK4mQ+ILha
 MpYn5DvgTfuA7Pd+kz5+/T9I+K8nrEFsFc5N31MlZrZCZM8FcsPiUDM089CadJwHBgXpoo0ydce
 GhjmeisP1CBtaCuy054oNF5agI0/GLBSeupnarcOLcNga5eixZGNionWvp2vTpI3R0pmGWO5Tcx
 rGm04RmpYGICXJ1/v9VMBLcGrlOaMKvMlcZPvsDh2ZmeNF/iabDE996tODN2eiIqaReJ8p3LBLF
 A0wN1Ib9TPbKhFpeaN/vAR128EBiZ5j2QM7Q1LbD3RulsRW5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce3c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=7gyV0JKufgaRcpYRVwAA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX1D3qvsw/B3O9
 MMeKlWPzBpQsXuH3zSkNeC249TIDfCC3c1t9NH1V9ksTBTPtajyQL0VhUG694PdS1BnBU0nIXyN
 9Eyg5l4VPuFMUJkqakzrIdSB6lDnumQkOahZX4164oHd0V0Uo7Cp8XwLGd6W1OdblZTPk6NI1eQ
 7USwFfLcuihrb1KCQc7OoQSKVS6CQgYcpx9pk1sg/BiKR2tYQapLcOIP/lshT62kf4mB11kJmD2
 l0gn108mJuhgyAZR5DPNlGfAXjZYu64cHFW7exPIefO+in15Aesc5SkSHCariQpEEK6GkPNkAcV
 tAFDa6VW6oOvo3fIIm4ONMgA8Dryf64h2G9udDm7S6Coj0R3a+ifInETyC6RoYryDqV4fw/Ovtn
 B+87qP72EwauulqoVmkIv4FTmcFt45c11Dkyg4cELSLKDWKiJ2QgW9APHaBUuk5vrdn5gzQOIFF
 dTMkPZrZjeISnf5WfbQ==
X-Proofpoint-ORIG-GUID: rhPV_NeH2VYETkv6NbhywvVPV6sc3JrA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXwcqOfGdgzdxb
 8IZJL/xkSSvzOCRR0EN6FSvUKkzaf9mVHb3kdFcrwTm41Et/gfJ+IcvhC9Njdz4HN9bZ9GCd4k9
 rtwX0Qda6pvMfy+D/O3/QmfjRgRji1w=
X-Proofpoint-GUID: rhPV_NeH2VYETkv6NbhywvVPV6sc3JrA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The SS PHY nodes set the transmit de-emphasis override using the
undocumented qcom,tx-deamp_3_5db spelling, which the binding does not
allow. The driver now parses the documented qcom,tx-deamp-3_5db name.

Switch to the documented property name.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
index deece92f610f..a937271e71d2 100644
--- a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
@@ -59,12 +59,12 @@ &sata {
 
 &ss_phy_0 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };
 
 &ss_phy_1 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };

-- 
2.47.3

