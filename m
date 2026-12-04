Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383921;
	b=4PEo58CZvU+N9xbN8nSkTkpQbw4tW9VxRo5ySFlAkbc462A+2xFwvSfYnpnB86vUh1qR
	 EhXJKcy/6sqyLqfErLLUO01xVwLEU+2Piv5MFPPRpxAU4Q5lmh5xBSr5E+XEh4BvXDaUu
	 2/snPaC49J2SSWP14gk0mhwokoexki+EXMC8lbH8Ul8tU3gXZcMKX1FXp2XmWPTBUGWA+
	 E7gQ64fzusfkHvvzpQCZ4m0AxS+DL+mPf/qjVSBVKhYum5VfaLiYNGSqLJoEBXGjnxG8L
	 ZLBosQHZTG2EYeDmd2LT+UYquOdR3w/QRYbYwL42JMm/UaY6rNLFjU2ES6CDavMIK+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
	b=kViWoY1wwexrEX4OTntCEwni0WGJHFPAnOJFcNnZG0bybQmTJgChBHPmdhNmhKtLUmDs
	 JZZhzS9BV3b7hZA0/5M3JcY4fOR7sqvNd2nNtOj/UTtIEmHeM1iPIVa/xdBI1RBA1nHRB
	 AdCOWoznuWkMxwnEeK9++fHjcIdyIysTqfY12zgHhLaneUZcIai6ttfidKaTWrXSeUF5G
	 wfcyL6ZntcRAMXjzA17P2imsODWpsc0gjVbwDROtvmh8yLAF+IjuQIJ0JPelQTFPRPU9G
	 tyr/la6YplgHCfa3+IZduQGXjjGNGPIdjGM3kXctHQZEqNT3rmZFssKhAw+4RwJmSmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjmyr5NN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB9360A3810
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB9360A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjmyr5NN
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BI4Bo2756305
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:32:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=oh3oM7KHSflWmy4EXqoPaNLcXtS
	/Km9XnooQcsX1ZaDPHX0LBmD9Ibcy+dLQGXYHS6eaDquvZdJZ+qWodyaVGuYXUoh
	gMerCSGOztgSJFgo9ljONYMMsxW8yqUlGn9eA6A9O6XUtFm+SVIrQ3TURGYo7ieO
	CQzsoTdfdYPwRyd8IN/D3VILkRv6semY4GbEWUxe5unIer55lvbtDzZ2udCf3m86
	YlO0AWNEBxZcuWRawCWrnVMEUNm2ZbE1OxiuMrr1H+IeLIvSAGGM4K3DWmHdOWhl
	2sAA1JILk/0M/0yvWnJn4VXeLzys7L0O4ymIfRdfUV1/5eAkRCCUpRjxVug==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r13e0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:31:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2c0e6653so133020585a.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383918; x=1796988718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=fjmyr5NNR/fDxSJ2pNtf/ZWP8k/9heNmDuFjqex/afJH6tyQOpthWGHWGFCdK2kLMC
         Sw5Nu2Bc4SKY6E3s1e61ErZUiCS/bw8eL7E/NkoGTcxtraSaJsu51CmZ1PU2MN7gfJ10
         Bn46ZVaNh5wpa4RtibxVAfGlCQb2lxxbrCWfkARKZ0WkrZ2ZcJVigDUJ9ABIJVuGdNAc
         yS0sv3IxpI/H+btQax4y7hkQ1+glOlR49bZKSh5rgaOtVGhYcgpUb0REz377juhz0yBK
         4A2wWobM22Ylxb/uYaghy7L0BvSEULQP6pIWbrHTwdvdRgWZu+34cBOoW76feHYOhc8C
         92zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383918; x=1796988718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=sbJAy6WsycVbGT937VpDjYMgiEj95monS48bQRiUipoBZ104zcZUx2vXCX3ziGFf6x
         ThQoKPg9Ezi4A6qBltPJi3VYFEi+N692yT4YEY0oom40tcQ2ACTCtH0OJF38b+Z6ryMe
         1AvfPnNfJ7Ns43RY6hkWCTL2jaVyrK8CYUQ+A5AnDbNh5PkeRUt1Uc5Bvamn9S7URDeI
         imd+kafJQAX/Ewxuy+xJmmCjm27DQV1QZOsBRhekoW9tWfpL4c049RrqDwi/Y2TbFfDm
         5wggXLobYWIG2egiDsRO5EWqM2hNJgVxq3MPjPXi4l3iHnyorfqr0LwOA+qV+B5Cxd0Y
         VCPA==
X-Forwarded-Encrypted: i=1; AL+hErGLzRJtuMJSTZ4eRqBn81zM6NJ+aHVNWUQ1htRbWc3TnZQYgrQXw7DBIvol7LhpXIN3z/8AUpe3v4qv@vger.kernel.org
X-Gm-Message-State: APuU4Z/MJamn5H2aq1ey6zZ2mNmA3yUARj6nT88ymPKGZv3q8oastM7b
	xbLbldm4qtIObc7yHj7aFgpUmT51px/4OmHjOUv8RyjL/bVIoUNQ4WH3SlTISdONUXqzPWcuQBE
	P38k+EXZO55hGl+eq06qg6LLlP9HThGByGtEd3MwqElSz+8v82AoxNhiC3CZewmq5
X-Gm-Gg: AZFdTZeNiIDAjMAhdb4e36IRnFU9iDtIlp+SlZ8wUfGXO+P98RkucE9vgcnUm0Uoe/3
	UKejzMLWr/dX4XElTwAu0SgAq/duPL8xDkEtrL95y9cif8YHw8LZFR+GU4u9pRsOdAVVc5NhYjz
	eS+QVwwuk2fp24CNa2GgvUVGbaOQiLiiAa3FbmKOFh+3Wm4DC1g9yshUPvw3ZbCZvZAEmxpkgG6
	YeUFYlikIv7KT6mmbuXkwTrvva0MCMTnvXTWzWWaJ+xcAD8o4+hSo+F8Vm9mS7mowbHJEZmVrtf
	LoTFUKSMW4aaecKKs2DUXd+EAUVLPb0Z7PZtZ41IaZQdJzo4cEvpXDUqwOJ3OhB7uphiGrRmIJP
	G6XjJnXXRamrP1qC7IPn4Jtzj72exVkZyO/R6NI8stKLfxaoWNzBzFg7fE3+8GPcH
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id af79cd13be357-94a82e19051mr255096785a.69.1796383917528;
        Fri, 04 Dec 2026 03:31:57 -0800 (PST)
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id af79cd13be357-94a82e19051mr255091985a.69.1796383916964;
        Fri, 04 Dec 2026 03:31:56 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:56 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v5 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:30:59 +0000
Message-ID: <20261204113101.1141644-24-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX/KM3Fada7xy6
 B0mJPIpE7kzu/4A/vSi2fePTbItxAG4qc8Kl4V/MMWiQ9juGDP3UufwHx7XfWhceCelUoP11kn6
 UWXYE0rQRbV9DEPq8Ez4p5Ejw7bSlBaIN3uNfhmPF+fJpK0yWjrFyKDSmUfIC3I4gVMe554mUl3
 pBRMhU8jMVy1HcdQuHm2KmRUCzd0pnjlfCO4b8x2uRT1Swe96CrNosL5FSx0ezoIrHv22ahMhIS
 ztPmENwgsHqMvpmRR+kJ7AMpWuFkg5vwT7vc5gIjaYgFgExI9unkKSJVTnTSxuCrTSejYPHwbgt
 GJmEI7bsK6NZeWGGxcQ+drKidDEfQFsb2Bj2GVmOYHF5rApBtDVNsOUqNR6X7Ezo+L2wR/NxfKw
 DPFNuNVj30qRlUvwkZgE9DC4BhjVadz/GUiq1wokzop4JiRXnUpcifgyjyNnALWxiQspZsA+7vt
 e+XM1ls3JAPGmiwjD5w==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12a4ae cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 0ZQNh2N8GPcNzgnmwsSOz75GdzunTAIQ
X-Proofpoint-GUID: 0ZQNh2N8GPcNzgnmwsSOz75GdzunTAIQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXzQBf/YlmeFoD
 P/6rcOjO9LBJbvM1mUv8hH4wiilbBcp7FwJW80tupaOwVpOTJmxbOZVNFtQol1cQM33GX7eaKow
 o64PiXpUBeMZBaHYWdgilobdMheJAW0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on the same WSA Playback link. One
MM1 playback open brings up both chains via the machine driver's
multi_direction_codecs flag; the SP<->SP_VI control link in the
topology handles the DSP-side pairing.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 26d6d8285e04..35419545d715 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -269,8 +269,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>,
-					    <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -928,7 +931,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -940,7 +943,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

