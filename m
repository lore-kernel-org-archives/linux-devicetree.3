Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073832;
	b=slBTjer/TFLt+iSaWVvqqtCcmsbMwNnZ9H4wwBMAdbe+hcvmR2lXHhDGVuBm8Nh5+dSB
	 DPUtHkk61Rt/Ol2d3sdasiIk91nK6SQRhhZvo4n+OW6w+KaLfPmdvMrAsdLZ0VbnY3Ude
	 x5mMqD2l6OrPgcLhCAQ2B4lOX2bvnkZUOsbWkwc+D1B8JEM9fQtIHuUtg6MY6qN3P95sU
	 0l1v/EF671inOHMo5qy3HLOXJG0YAffiZ7dM+lSox8PeUYJezFQOCL7y2uCecHk5dDpFo
	 MwxUwV+IoRIFtXjSTEw6P54KfUdfOddde/h6joxHsyZfPXKOrNFLUJ6He5PiW5soiqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
	b=pJZBjDiXPrVBy7NuFX6QBxs6QeNWDJnPPbl66bNb1wpyXOHFzvoeCB3EzprZRWaSm10N
	 qjozVuoB63NuFPS4CAKlKjrpvQwT0Xb7j+0hqB+wpIS2yYZVGmJMMejn2K59laXQ778bQ
	 7mS973tzPWZSpqNL7ROEdCI66jYWgFdvOdurY/i7MZBjgSy21BATx9fgKSbeMRKWlBNo1
	 Rf8bp3nE/murTB0vz/86txdOMfzExJ+TjMe5npqt3AwQbTPJd5rzapGKaV7XHhG/yFNGz
	 /ewYSNNtSGhG3EzsacM5/EAJO9WQyJa3pjqFj5+Res0qWVyZw6FRaoL4CydDmArvcVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IL9KtU/e";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DchEq6yU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4858560A262C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4858560A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IL9KtU/e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DchEq6yU
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQJJS289694
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BPVuQqCEwTK
	kNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=; b=IL9KtU/eAJsDlYLND2xaTFKswxE
	rZx0iZZkMeL6icJ8ppWIvaE8Bpqyzl33eX7OnXKp6JQ2ITOBfRkmilX4Vo7TN5PG
	+IxL6zj2gddWaOrK+ZKHGv5wbwRQcHs8dYwpvM5W3Cl0/lr3NfLN4xK74HrQhqag
	A9SX9olehQvY36qpjP292Lm9uh3vitP3NyxWPFJfUJzIwn2PRQqugI+krXcuguti
	subTToBVb/PtPmg7Cq9cBgmomVQhhjTp7kjrs1bTyHEzoZtudryaADQSsQ5rXVCy
	ydSEvS0GrGLELl0fvjR9WUoCyi5QuSG1Ocr6o/IBdBGMVUweuKHl6zOhwUg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpkujb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:50 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-946038e22f5so1064898985a.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073829; x=1796678629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
        b=DchEq6yUebqqQQiQLnDmIP43juuqDUkXUVZqIbaowJTq3V21cLfryFHoDYPpP6n5gO
         QqJtvJWtgfgjklhZ/ZaqkTMTTHhLv0kHk6uhfeeJ9pvq+crVMBRD3QkaIoXX3jxZAvNy
         em4D+I2QwU8d3Saa2M/o1R9GrSt4Gkqcg25lmN0vPgkHUNfFOAEHUB1sNWwmevAOnzMJ
         6yvagT/4g+UesYNA8ibgpe9yxxMmreIhoYVHDDZ48U5lS80Pq1Iyf46WvavYGZVRdM5k
         rwJxNnjXdbpg9/PXoW+bWQ+U8daAjbA9EFP5vudN49Sbywg0JXqYzUIxHrde4ShL7LLY
         UPfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073829; x=1796678629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
        b=M7Y7H4gGBBjEF2u9NhrhXnwo3y6t0wjOW1ynumC8Fk1FKuQbmXQnoDsjefHCQmhGGl
         Q3zTIWta9vOcETH/0TMXrKoEoDURe3PScN9TpLuqrQCix9CAQ6S1jj1LDIJlsIc35vXi
         2us1nDeesJai3cJQwaw+WckWe1yXrWn5MWisOuKDRZB9wCuE7pAEmmSyxAUXAvM6Jvp7
         p54PNCiYgVKVpTq6ZtG49BywCtS6AamnBd4zplK8j1TXI3G6kowSqlwrk9S0SjXOuzQD
         xw0zHlyrx75DYLxui2cFg5E7MRyixa/K2o2k6zYB6+/6PvgTgMlJ26lfc04Jgx2XnKpt
         a1vw==
X-Forwarded-Encrypted: i=1; AL+hErF06i4IQD2XLBkzTYcg+4db1AXajmBS1gsInpaLxlvDJ9bVvjKdASyTJYrOBXutzL9jxKtwyjaKVxtR@vger.kernel.org
X-Gm-Message-State: APuU4Z9SxeM0qvu+fPLyynMcr6udAXcGwZtJrssDGCzz+4BjtuNqtvpC
	flkXCK3bT9eLciRUdCtMCTnh5dIyAuyZHq4KJ/46a1S0ooy0PF75z1yyifcRDQqYJl+bSqm5wwl
	C5lSDZkOwn8/wPbR04CwNyiplt2AVDLYUPvKZUv9y7l8oZVp6HiLPtdyNjvZugKd+
X-Gm-Gg: AZFdTZc/y6Gs1ziQq+ly++NFT3rPuxvyoGt509RtohDU8Kg3OTDiF2ltzoIJZMvRWYZ
	uQxvzwXfMB2sZxHRp8h+y7b4HwZD5Y6iB69VHOpGT3TvinsLnNSO4l0MoAUdHTKbx4P4kd5iOdA
	4lXBmTdefoKoWgcXDE0JxZ855edcLhJczUlxtUKdAI5nRu4xB/UvLQcXjhhqEoPh2JpRM3agPT4
	PfVcRKQkPTHpwNmHg3CumKYUxv6mxNDrB1N+up0sBfL6NskITMNfmB/58WlVlh/McPVd/NWsazh
	KoWcgeFK0B1nh2981L1Sqb92H494pl6QMhqlnOvtvZf+r1srqNUT/FHzwuh0BT5g9Fe+9w9pW2l
	+67InfT9dWT/7UF2rPwpfFOZuV37Dva9xX0a6YqoUtNprIIH1Ew9MCRmxCOhEP9lw
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5972244685a.24.1796073829616;
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5972238985a.24.1796073829137;
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:48 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Mon, 30 Nov 2026 21:22:56 +0000
Message-ID: <20261130212258.7376-23-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: HNrhxYOxnRUHSOv5QS4pzL8RIZY4M6m5
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0de966 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX9lXoJdOWVzt2
 VHj2MW8ryfsVpokZsxlnrsZ/pdYikY32Z/xWe+FzFG6g8bTZwT9o22/UiF+OGBDchJSxvO7AqG2
 XUFXMIKcKVU+BUq8L+dKMTX573sZqyE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8wZevFYWyNqs
 7w+uLxkJyM3svUSASbBIuorjWoyxQZsSm6ypAkfUSRkWF7wcbA+zq4QbE1MwuB9LkM8craO7Zjb
 LTeFT3juuK1uCPfKJMUKnBZQ9621/jQB/6v8TlJTcw34TnwzM5oaRQuwWrNNS5hokCFimzt3Mw/
 O0p2flkXuHiLf0WzOrzV+jFSHJlQx7t9H8W34S01EwDreLXuTf5riQM6MpX+CbpHjTUbG9Za9My
 BmBLn9zVAUMi00gRnpWNKTcI8q70+SiCrs+IpAl/8ZZgnQjV++eH827cF9ve90lJ/oGNK+suYlL
 xvX+S9Hj9+4OvAxatuhzVHvwyYuk5IlVVxd6NjXIaoaUde3MKFSIdKd+5+rEdlKt/OzsJarvUHX
 apkrfvDNISt8EuPO9PE0zvENXXo9VnAiEnV6j8a0grka+X3Zr/3BEzVE3MJjgTJ/PoXUo5XZMrJ
 Wy6PPLSm3xFAAdr3inA==
X-Proofpoint-GUID: HNrhxYOxnRUHSOv5QS4pzL8RIZY4M6m5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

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
index cdc24b273877..8da2d51127c8 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -255,10 +255,16 @@ cpu {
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
@@ -810,7 +816,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -822,7 +828,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -838,7 +844,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -850,7 +856,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
-- 
2.53.0

