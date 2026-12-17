Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501894;
	b=gbGA8f4sCM+MF5RfY0R9yh3fxfcy/auQy6878a7IpHvraz9TeBF8WrkwZ+1tubdyA3Os
	 /JIkf25L19K9NXJSnxDBWPcvR3o/H6pDhLkN/oBz4DXevlUGYfCo5kguAQY1PhDhEDhkM
	 pah4HvnyuqJoRxiDK+XVmhUxngqawcP9nDL4dBlagBvKUtRdJlsH1K6WJuRVi4/2zxUDS
	 RwoLETnKFBp1wr+EA+XkDs0qVNysSr4TAlUURsCkRAkaL2j+VkOUjhS7+AJ22Rniaom+6
	 ZsoMzXHuFhF2JV9aiTnt7P2DJy0UduZcU324o8v3eljQIn655tFr7W8GntTB+5MLA8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
	b=WzE+eikzGsIOpDcmYPN3p8jFUyHNtBH+QkgtpCNu+3OfzxvkzjZ3XrFQGpdyKnslMbw4
	 vPlA3f86n7mizmzf6fLrs89+Wk9k1r7VGuIK5llmb3m/zrOxm9crTnTJ7FaaXdCOcfs5K
	 Kto4i09J545lTaxmAWAXBDsrR3v+DTjkmWe0U4mpYdLgpN9MY1POfYJ6BzfbCCtFF/6NW
	 ZUQGyJyp5yQxZRhJW16LJoPe6F4aMYitLcuh1PhFLJ6uIRtGwEkDR1f36/f7cJ+8UdObl
	 hrZzmQzQHA+ZscGCIUfgf4ZHVPOK/ig63HhvfL7mr2YwtFoTS3+RI0ej09Fj5WpuyWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZr9aTRX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0m21jMC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576E4606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576E4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZr9aTRX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0m21jMC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2Vg4071294
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=NZr9aTRX9qwbeSUf
	Cm4Pi/O1o/qRf3niKyVgFWbnfEH66oyaGRZXBk5l+BMFzXIMZ12IgOkZ3rw9W9m4
	/3olp2bAX/2LwOTQdbydVgcpJpVbggVTO765+NOsqJX/JGMFnkXMsxDVDVLi6atc
	ptTl5Pm/YCuTcYqIJToxKgeT8VbhZiUI3lvmiG7hxySamZmvEG3mAO7PZzOxxVpV
	/H1GWHABNOaMwuksT8UXrhRn7l0JTzGiInRDwV7gVE1JuZl1Ie0vvz1BYi95GUAq
	voYLC54e53aW+7Z1UMlpqwvnHMfLK8EvKfkBes/yHHcsRkpv+CPh0MvaslZPQbdk
	W9ZyKA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h4f7x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:53 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f533b196e9so7633075ad.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501893; x=1798106693; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=h0m21jMCAB68rlaM38E3sZ7wUFTvLf+5opNb4cOMwrIaOC8v/k87kCo+Ftxjy+B3Bx
         RRah6GQLcViM7c2EEoX5NDYIS7c2Semgp9YmUkj8sL/p//RogPITSjF7BBgZVO0zWVvo
         OX5ty6SN7x2BOzJbU23XHxJoKjPS1A4/ul3DPRMY31VszryGafpelPFgEGauCHxa8kjT
         Ev15R00sFL47Bl0+wppS7P8NbIkXZUMZcoWxR6dXnYzI05sfIeYdDzxHeQP+kkTbWCr6
         30u3vEeDamyPep37Qb7uXSGbtIPH27Zwgyk8VlwblEoPHWpaDY3fMZJCRXbi4zP/HGtu
         6rIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501893; x=1798106693;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=1PELzZnGGARfIsiR9VY/vrkeWRdSoE7bxC11AlOboRy3uYbSCNviCmo2bmHH4QR+9A
         gII0LXjk6EgHuGOPKVjZSrSHduLle5RSasI3a7ldkSuIr4+d/9kVITAWB6rfpVVyMu+E
         7Equwnwx9vJq5OzJhbAkB3Rjxt6ptUUSzy0m19IMEXyGSmN+XCpseHNWuxd2yaBcoxry
         DOqYD14TT3cFS/mRVJJ2V5tXIO7DxH2aTsEUZPMnKTelyCclP5lREjh98VszDH/4lmqD
         mWXA5R6iRkySfhYLCwY47erHUOM9p9VIu4ZxSyj1dXHLoTcVKEXSxZZesL2vtRGciZ1J
         v9YA==
X-Forwarded-Encrypted: i=1; AL+hErE13w6b4uP9iVA2NrtghzIZ8Mv5jvOpPNV/fRzzmlHnV8GP5TynQXJFDaFkKuu+pFBGOMBIp5VFpzbW@vger.kernel.org
X-Gm-Message-State: AB4q+uHcm1NkspFR7EN85nEk7O+EgwEh+CnYtT2jEWPobkBx9YrN6Nbc
	xRac7M0X1s85abjcE4HL7yEO08tZQEGmgCxcpgdQCkpLD0tB5rTaRewxi/XlHuOXcUrizqaBBQF
	vKRsX+uxCGnvkdb0mN3zd5EvRDp3j0md40V1RQZMbSeE1tUFSUZo9Pivnt9JX1u0R
X-Gm-Gg: AZFdTZfEyzKZtbdfuJ/J0SgKFZJEGx9eDVpkvxExMGZxUOgCOYCUljjLv2agJh/rwX/
	unGiWvkqWHolh9VZPBO6GIe0QdANkRJdsMlC74jBt7VVUjTF7YS0XU7VBYnzJuNQ4p/gL/I/djL
	XK44HA/RYPxjy5PQ8SQjupCfh5yo0YQKlJYUBadIbsayfFiW4lAppsnRPpK5gHeN0TPPbcz8/0A
	02beL/FoP2ta5X3PURND/02Sf3HuzWWp+fKv7a5PR/nz6e+Dv43S5j/IDIeZcHmagLwVJVQbK59
	AVy/rdcCcJC0k2UhsFZ+4tiWnQgn9uvIHKuEN+2r1q3l0mZq2IxF4joVOxRV9jTVeFXcaaoAh7V
	2oylbBrO3AcvkajfEuTsvCs8d38O9E1aeHMd1zSR4gLBirD+hR23MGSLW9u4Vy0JfFa5W/ROLsR
	DgBXsAO2tF0nZ5GtMbe+DKeWB5LXyT2AZ02dLnsFArS9JwIXkweA==
X-Received: by 2002:a17:902:cccb:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f548eb797dmr13422635ad.43.1797501893037;
        Thu, 17 Dec 2026 02:04:53 -0800 (PST)
X-Received: by 2002:a17:902:cccb:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f548eb797dmr13422335ad.43.1797501892576;
        Thu, 17 Dec 2026 02:04:52 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:51 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:31 +0800
Subject: [PATCH v27 8/8] arm64: dts: qcom: lemans: add interrupts to CTCU
 device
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-8-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=769;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=H7DVeAEbHtXjXTSFqCLHvC7U2tJyZH+fovXbYP6ztKU=;
 b=CMA70WN+5kRZHm3vyCEqQg2LJBfh4i0YNiSoy1/jQixfP3aZDRd2F0PlqGeeGwxkq7fC2OnPj
 JwPSeli/HPuBVVVCPeBF+5c+z2UabMfFGgbULuoTzl1S6YgG6MHsf7x
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXyHV7McRgzRjb
 FnqHnIBx3auzKPyj7HbMMvS+3aJaGyqdPMwrKYWvnVqVPlrY8n34mL5tx7f1XnlhvdAn4mOLE0e
 3CO23xz93lCmgVAELm8flJFhSwf5YHLcuFfsDADK9+EOnAHnPgeawYPRAao9jJfXh0yO4g0pCmM
 y4VNOAR7RNmusXipfAPxTUqDlrh0t85y9T+lUxmccvOSz1oGB+0KTp8yJVaOurKhHmM8Mq7nv5i
 GNHk4tBdSamPY2d6m8fYFnulp549vsI0agff1G6ihMpVyAwvp5qjsHOu7spPx5TdmtVJZ25G+dN
 8NWfzd362wQyAZMbHyRVXrPOIgorcMJBIWd691ounlK+jztYn+vW/mgo5y/DUzw86D0WirzhX3x
 g99fOXzZ/964SRzevgee4yvu8k3FfL4g5mQudBNfv7Q4cd6oKCD5S0tyq6DbDu/a4ul8wnTgC2N
 +3atiEv5cRsrTXIZs7g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXxgP5ys3PZryH
 XmYH74fezhTgM3LJUT1YjvhJgaFwQ+tAFKvhwnYpPl49KyfTmkEO7sgaQTKzJIAOOs9m8V08z65
 k4Bp0xw0w7YKGvn+97dVZduMY6/74qc=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23b3c5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=gBkj9RZkAcI1HbXH1KoA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: nGteYkiTsjKU36L7NYsKUoiIIYd4iBry
X-Proofpoint-GUID: nGteYkiTsjKU36L7NYsKUoiIIYd4iBry
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

Add interrupts to enable byte-cntr function for TMC ETR devices.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..0f2c4879b4f8 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1771,6 +1771,9 @@ ctcu@4001000 {
 			clocks = <&aoss_qmp>;
 			clock-names = "apb";
 
+			interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
 			in-ports {
 				#address-cells = <1>;
 				#size-cells = <0>;

-- 
2.34.1

