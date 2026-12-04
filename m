Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383918;
	b=si6KAv7CHudjVf4WMOszlfJl+P6dMhS38O4T77YGxFtDl+UVwRHHuxscFKgGAgMZWiY4
	 BphegXm/KDa0MjlUo8d+c9HmXpjxEY6n/t16jqYPWikjRpbwl+XtTyCh3JItpnNsk3Bgg
	 wcFTIGMEO6DeAZ02OMKM75dqLHHlfUeCBgk3ll2olXkOYcPT9prWHaLSiKljQ2QrXMZ03
	 uLLSKQcapEp8wisZrCr8ZNF2+AxALN7Ycpv5eMtyWKNDkSHXOOd5VjUMN65zRq18aYqH0
	 W797yoPZLwhQSVsje4ynvTDsUVdi8SNnPrOY1CbE66bU+Nb9o9e26Z0jeVpxRy98pYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
	b=Gavs+pX+t8dwROJjILpqGeSxUb+48g3JheoNaPOJ+kL4h2wvg15EhX7YCPyE8e7yfctX
	 AIRgQmqljrs0VRvQOq3LZuJoYsdsmlTHR5ox7x2dQRmx16e7qtKDJEpjYyyX5DG3Hzcq1
	 sLEGqYm53af/zdEkKvWBqeEGR+lhG6nUXOHblQsi4YuF224rssaTZOTKQXR3FNdxnk94w
	 M8bZ3D2HB2d4XI2nkL1Pphc8gt+NoMFKpowWoIRYqNnBqT1l4zhZCenPzwvusKRVmbo2h
	 tHVcRrsZmD+D3VsqhxmCu94HjsUmapGONd2715uVh/pCyCFw/1hiVZB4MipFGkMBfpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyKVjhwz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5Twj9ZI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CF060A3810
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CF060A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyKVjhwz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5Twj9ZI
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIPmf2223873
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:31:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=WyKVjhwzgI3Br1llHfpbXOvv3As
	OYgwmjs3n73bKy9DTd/YQPj9RA9SZA4ekzVkNcGMdEubK9VLePbNi2ajUyyWGOUr
	DE8F8wWO6EXLXa5SXckHVuVewIvhP6rDs2wCVgqHLSq0rIW0IZisgEDoqLpjrmK5
	EOMre/wqx9C0Vrja74qNv//Gg1wm0iTyUAEpdemq7RlFEBO/X1xziAwVjdeTIKmP
	h2JiKRSyXZfCz91qh0HX7XDEt1Tzx99aZeGjB8phOaYcbJbgs/yclk1rjm/9UBYU
	XRDIPvQedEu7NEEraaDIq9Zxit71Be18gR3LLTDiLnDhPuuhYRPQOkyojxw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7rh34p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:31:57 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d304016194so600459137.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383916; x=1796988716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=f5Twj9ZI5fZgLul3BaHntghAlSJuQuGruPljZL5yebjUG5qFri9IYgtsL8TfMV1xSZ
         nSutsB+DdJs4ND0LkRiKM04QhFiszjOLb+8T6GfZQythOJghTT7njDyvW4RlkdMq+BFO
         WNx+HQrxqqhgnQzwevL1NjeV7Jo66Zg79BTB0DKmvPdpJwEOF7EhSLUjE3aVM66sHBIu
         cIC6pHiOpQeJ3QJqonsvUHxe9LxPlQGzTkfM0DusEQBUQqz2JllROkTS8XNDfzcqePM9
         r1onbascn0eUu03tgpYUs96ZIIzAIkAqN5vAf/vcrwytNdJ+luZEyhKTmHYu/hzW410y
         nDBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383916; x=1796988716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=NikQos7439c3Fx5sAWqPsDP/lsjRGxyyQKLU/KjaODz91qyPFEUC+2a8EJxFRReN7N
         8bKnAP7+GI7DhIoxmVWO7NpcU6r8LkTXvAckHyFuFmeLJx40lBrHvg5lXz7efBiiP6OW
         KGjEeUmUb9tynIJD5svalzBLlQ/3LT7qy9uL0nowQEhm+zdNzWNHaGTbM6R/zHAGRF5Z
         EKTptH7RUkXT5FM7ym20yNMrxRH7I40vFO7pcxwGa8eLncxzFbE2zYMU4qrvjpst+U9o
         t3PqeSc/prhsLRUKXJGgBGaTsuQvGP5M0N6CUXd98yJTAPTY8+QZyHLq2mx5xdclDrLi
         eDpQ==
X-Forwarded-Encrypted: i=1; AL+hErEkdnQAgT96J7uvFHijAqQLVdkyOmWak7B3mBUHJTnqu6fvyiHdMm0rKW4lM6aa2YS9HnBMajZyWdmX@vger.kernel.org
X-Gm-Message-State: APuU4Z+uRasVpJdtGGe/l0OE+c6yM4UHHPNcGef+CH3VBxg0CbZDYVza
	PSJd3RmRR9NqHrvJdskmpfY5ayZU3xLulfS//4UV9783jRVJVepmYiAVxQkzSPEgpmATGIc1osj
	DOI0Z1k5MV4R7Z0y0/UJLx6AG24BB8MVO4hsXeYCv0yUbfdrMndh9LWhrLlCGT7OA
X-Gm-Gg: AZFdTZdxrp+03PIv1kVs3MP1f1alCjH7wW/ZR2+Wkr4mjxmCfVmJ/wzAjHOl2iUAVi/
	tDvxgc2S9pP4dmvNzPyrSZNsGABl1a6N+8557+DPjLizmY6jgjtdN9ybH9OrjaWi1Zm+maQWn2e
	dZh+IaouP9uEQfmbz+qiiyHQtU8t6P1/Ecz3tOf2/nbUIKSp4lWncgVIqfi1z0N8KZKhP35srpt
	+4tgKTKI/qT9me0ajs53RkR320UkaI6Zz8scDoCxV8a5s1UVe74996AB1iq5X5pjQua2cxYSIZz
	Gsioy2UvujS80Rl9CUsrkeFnhxYhsncvHl9sKfDVqf3sFnRiwu6sXLYlDZUsxBCJBFpg6LDlc7J
	KVWseA22gRzdBbA9AykSGjjq4x4Q2DkgDcUhzVtizaza1gOosHQ3xjQWeS7X+BfiM
X-Received: by 2002:a05:6102:3f13:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7daec7e29cemr1190646137.20.1796383915917;
        Fri, 04 Dec 2026 03:31:55 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7daec7e29cemr1190628137.20.1796383915552;
        Fri, 04 Dec 2026 03:31:55 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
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
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v5 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:30:58 +0000
Message-ID: <20261204113101.1141644-23-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 1nkUJ0sNaEtLVBSxMUb2Pzo9DEKaEWbB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+pWH55DGKdNF
 Mzf+v0x0+/JPWS4W/PVcTQPtCJgtW/7fYaOTw4Tz7OR15Kd+q8iQmz0kHuXzLiP1ygjsLoXWOb1
 isZVH8lKL61hbcI1805dAnF9kT6ccQY=
X-Authority-Analysis: v=2.4 cv=PtEG/AM3 c=1 sm=1 tr=0 ts=6b12a4ad cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: 1nkUJ0sNaEtLVBSxMUb2Pzo9DEKaEWbB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX28s5SH2SADGl
 kOR3cuXyP8O9lnQwptUFovt7xbz8KeUrNMjhR0QHtjmmO1C+ZJe+R8mXyYuT37M3I63LPX43DXt
 qWo8LwZENUx3pmKz9vca9e/7TtRsd9jGkJyRzJfnJbjZXlJTInf3ORgISzXhfnfyJbJpsxWr8Rj
 MyLVr0q7NyrLkOSPAHilwyrQ27O1MotwwOfISoIClZDU5iorGo5OLc8TlcXNw2NtcFWI/SllrLX
 L9a6QTevAzOrh7vqbiww4B2UUXLvGFUWh/OKsUWwrg/T90yySlg4XRzucdy/jl03II0cpE0jgxX
 Xpxukxg0khuRNSSoJVurjSbEtlkUg0AlussDMvIO4vLVANxI+YrZX/EDkZpbyYlRhio4aiXaniH
 0GWDN4kTmCUNuBItRjb8WaUh0fvxlpVstzDh9XYKDw9+/Wc0G+Gi099JuKgpPHXxPk+ly4mngt0
 HwNQ/J2Xzu7SNmiO7NQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAIs to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
buses on the same WSA Playback link. One MM1 playback open brings up
both chains via the machine driver's multi_direction_codecs flag; the
SP<->SP_VI control link in the topology handles the DSP-side pairing.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..93bee2a97e54 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -257,10 +257,16 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_woofer>, <&left_tweeter>,
+				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
 					    <&swr0 0>, <&lpass_wsamacro 0>,
-					    <&right_woofer>, <&right_tweeter>,
-					    <&swr3 0>, <&lpass_wsa2macro 0>;
+					    <&left_woofer 1>, <&left_tweeter 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>,
+					    <&right_woofer 0>, <&right_tweeter 0>,
+					    <&swr3 0>, <&lpass_wsa2macro 0>,
+					    <&right_woofer 1>, <&right_tweeter 1>,
+					    <&swr3 12>, <&swr3 13>,
+					    <&lpass_wsa2macro 2>;
 			};
 
 			platform {
@@ -923,7 +929,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -935,7 +941,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -951,7 +957,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -963,7 +969,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

