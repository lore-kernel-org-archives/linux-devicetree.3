Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129324;
	b=GVyFVcLhnf6ZnY5y6I/8R5Aq/oGZOD0dOGWV4fRJGxfMkrCfhK1f5ccxCMb+foREuEzW
	 cykHB/IipGUsHitudZH9oTqhxFSAXKE2hvwfB77AzDGAPQs7/A0gligdlK5FZvvAXU8np
	 e/wXyb4gROkr8jqotT+9Q62IHDmQiDi+4s416FjkM5qBprH8UNhWBdl65b2LEp06iCU7S
	 CA+q2cNMNP89jSEiSK1EyUSpp/h/ylnLKsOH1pcZykGZsi8BP/Eic2ssTFXfRKBLWK57R
	 ujBtwqE+MJaMT5hjLha4uPIM+uSTQyJbj3zMG2yXXm4DY92jbYc0OyQnFLusIvaHvWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
	b=2TaJspzAnHtrSxUyLHr/tXuOApaq3bKwq1HmqZxAIV53UA5r/0GsWmKfY5gCQYVSPYkP
	 VUbxHZFCALLzcwbEZ/IJwyqcoOTRrNdLJA1yb8ybe9uzFw1pUgYJ12YBQwmn2ma6PBL7K
	 oQPd08cjYUSIh7CrkInhkgr/U/J4pnckHG/DfD1blWH53NMn5xD+LbYVGIXP/STqwhYki
	 00myVxDXfm9Pe/nkyroXoydLm7TvuiqzTAyhOCZHLJT67mEa+DJ1LbZMuI3DI6D2N44bO
	 2Yli1QyRFzFPCCvU8jIz5r5Vr9Rn0qpOzSO7+S4vjxtNQtWYCk0WshqlRi9lHDqPZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwZ09V6l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PgZ8fpQk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED46606A699
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED46606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwZ09V6l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PgZ8fpQk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQI4Y827625
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+d8c0i3hNU5
	mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=; b=iwZ09V6lj5wuiOOIQ54sygbANgi
	Ez3l6dW3jJboCbQtdzOEulKTHImxQuS1XwqAA0vhWMAtJS6X3xP8Q4ooiwA0kfI+
	4M6dbVtueBecd6GQd34C4rtiGvS98DkD2i/dl6uR/XBY6xz3GWLh0EUDdf+QyHxf
	wt1PQYjqAAoDZX4LY7T2p176sJKhdJtaguKrObLSkkDVOyDnWUDuA1/JwTIsRCpU
	HKEdCwGNEhOeQw+7jFmCwmkmbKEBbYGq9AipbNGq24sp6hsnydtqvX/Mlk5SmXhs
	6VMcSntbecwww+TKcmuna3gM/1xKylG5wFA4rLo8H6PL6mC0Dsp3goj5Jzw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts22b8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:48:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94961ed97d6so1929331285a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129322; x=1796734122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
        b=PgZ8fpQkpcXAtbuRwKxE0R0GVvELDMmHmyGGwjeoxWvNiO1JSBJT6LRWSJDyLgeHev
         SW0sGAIEDjP4zmbZ3BFg35+zPTl0fo4FlMfTfMwbp1UcTxk4m7B4Jwr5XwyWppow8CRS
         Bd3wYhgutJ57Im+RvnkZu0qerF+WyLwgriet8lpjS3DmwuIA7l+D5WaPYRZC8OjHio3O
         XlhI2HifhnxySvZSphooqtn+AlzPek1AWKN+USvuhdlMlWaYkhel1ELiyt7USrrNYqZv
         ErV4x5cgEELyGcaXQbR3pZulPBJyzhQBfl0m6A1c12TVFXWnU08zLXkzeRlS547V9eHd
         ZSYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129322; x=1796734122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
        b=G61Il7jMRBVTF9b381mG/BdlML+Ssat2EKk/vQRGUoCZOdc48if5g5RF3BV+0pTxzO
         3zkeufw27DySmx7tcs/iKG5PYIGHuz4MHS+Z3t1b1sqOQ1TDEDW29t8goEOJQjsWCSre
         9OvtTPDKzcVgljtvE3b17hZFlCgQMkQVFkcIuGMDdE4+chKJqswnCZYsDZQ2ErSy077h
         BkuP23P0LM/dKz8kpesmfNpRRw586vIVgdYUONBBJMzagKdyT3jELu2mdxSpnAzTjK9l
         XTAIjWBN8fQW05t5LRi/J+55LLfU7tMTKHRZRtaHVwPG7oIhYwSpgn8Qyz6JBhC5AxJd
         GLDg==
X-Forwarded-Encrypted: i=1; AL+hErEASIwiYKErXw7YVFqJK/PYeWPTX0dnU16Oao1y7Sb52n5RRkfEd6rxI2Jma0J8M2O31eyvqZXqlVkH@vger.kernel.org
X-Gm-Message-State: APuU4Z9g8yRCvKy9L81xjOYxxS8Tv3QwJiNp/gJVKgkfz4SnBHM6kfoQ
	y9Rw6821o0RPZLCsnRJ9zFo2Msr95koqZVcot1dcICBKORjk78LTJ+B9l0YkxlLsnTvEQEQjmCr
	5/fP4ssL0oPeNxzURZWFxcWmiqYgyNI9nZhrwQ0OfoL0x/OTSXFphx527dGWByezm
X-Gm-Gg: AZFdTZfCF1f5FrvLsEnRHTVuSRTSuOpuRacXbFp0Z5rso/RGYCoXqJf8/TXMOsSopT4
	d9Uz+msmn5CWxRFaRclROFrjIx6AKwAq+gua3SE53lTvTqFEA2CqHW88HA6bf5ha4RkvGP+Z9RA
	zgKgiRdyjUmUfkyTJm36WCs70vH/Cw518ciTfqCaABd8H30PzN97bxs3lXhNK3m89IPfxYqb9do
	B/tS0Xr48xnm5ImjEtG/UyNi5q78ZSBTSBKHtEczP6hp4cpsG0pMb8Q9oEamQwl9ue3JdDgkRL/
	ETDJtb3+dSeMeU5HbVOz+Xc84t5akU4Lqft+2JB7diPvj6Py6DdaWEJ684MenXnuuvhBuVYquTJ
	GTFt/KK1U4pdM68XM/IgbT2EoxBNPMN3btmAIbtVfUGkkxwuS08zCKlLkb53gwrbS
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id af79cd13be357-949b3402246mr6409563385a.3.1796129322139;
        Tue, 01 Dec 2026 04:48:42 -0800 (PST)
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id af79cd13be357-949b3402246mr6409560485a.3.1796129321712;
        Tue, 01 Dec 2026 04:48:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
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
Subject: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Tue,  1 Dec 2026 12:47:53 +0000
Message-ID: <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX4VpFV3qCA79+
 vCWsRyCmxysgMhRiibK6ILTO+QZyryWpnlwiEtuRl+1pxtG9sbpr1O3bSiu800HT7w/24mikBCK
 G9Mahg4hpQ5wM2Acsgd9ItGwEN/NoHc5a/D+BYhG3vWEypOwzQ4wlKaS3dsbAkepiWCFnFGYJM+
 ijD3gZyLaff7mXOMM1VsB6haHeld13MiRoDtV7INPoqZbdfVanarOgC2PtLmkywDSrh0HShpheR
 YMM/HfgIqLI34CUc4sKNfJCt+qjNOg4vbj27Mqjld09jR7LNMRv3HyJMjbp/epnhfVzFiVprVJW
 8LITU2gch9TKAgDrKIONHycwhRqDidzzTsDjwhKLI9au3bzo5r1A6iMuz6nJPJoZ3BZ3lloEojD
 Z5pT1GFuGEhcJUDsVOQhmJZDWaEt6lJEtn4TSi19TnbkF1k74z7zGwiV4OdlVlIg5Mc+XUimQqp
 TELgYnEYOpCNclhrfQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX+RVJRrMdlsLg
 +oOXXCwUPaX7hemSttmg/uu/Ko1pNDyckO9111OTO5Wfwmv7dJxCB55zUNuyv/5VCQuFaq5XqkE
 wBrJP4mXXRwrYkK1ipcxmcbDsSj4ni0=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ec22b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=07M9w8tHMIt6-5hUJIIA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: dPwO_eKiZIH9XiI12lRFQkYsG7ZhKCgH
X-Proofpoint-GUID: dPwO_eKiZIH9XiI12lRFQkYsG7ZhKCgH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The VI sense master ports (10 and 11) are picked up from the VISENSE
slot of the per-speaker qcom,port-mapping, which differs from the
mahua-t14s Gen 7 layout (12/13).

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..c5fb20ef9f1c 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -477,8 +477,20 @@ cpu {
 				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
 			};
 
+			/*
+			 * WSA SPKR playback-side codec DAIs plus the WSA
+			 * speaker-protection VI capture-side DAIs. One MM1
+			 * playback open brings up both chains via the
+			 * machine driver's multi_direction_codecs flag;
+			 * the SP<->SP_VI control link in the tplg handles
+			 * the DSP-side pairing.
+			 */
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1352,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1364,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
-- 
2.53.0

