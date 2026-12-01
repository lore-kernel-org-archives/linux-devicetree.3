Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129321;
	b=gwMCXX7XT6QDuzE7jK/RHCy/CJIgICiOwm/F1kMleqskF1ThcTE2cw7qHQoLGGUbmcja
	 Yc+krDHLvKPSLVRtDNAc1+nJgA9I4WC/CdM3vzg4HjkexjIL5p++rfIcOussfMiQ9eXiB
	 TdfpWp9dpK/salCfFlp8l/8jObpKFCn0kwa4PfErBuysZVKtAKswrscs1EoXbl47bjfQh
	 zWqYQqgThGH7ac3ZdUJyRSWAGh5Uz0CIn7vDjDqXZTQk4dHhZAEpF4PakTOOTkpwMTmHV
	 7nnwmoMMHDCX5LMN0p/Ep3G3OAMy70tR5hRHy1EZGjmyisNr3w9M2hW3ihP5sGWw2tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
	b=sHqeykUxxKjn7XPgsmDPgFSTFkrC94etpEvhW33jxJRRO2KqUGMMFNXdcOfesVfDYntG
	 5XEUjaQqsEA8K6/73ZJpemIzJOAMnbYZYPXHHbCnuMKBn3cVwPk6KGcavCWo01y1889Hu
	 C1kcu7aja6jrvlhO671SznF13SOrBgiLG9AvO6s3tU+KSHIUFYZbUo/o+2CRahu9K5yA5
	 +U5uaaT9+BkFLdtOLWrW7fZV7TDZladpm6SHUePGpoEnCO1zcv+Xy78Q10kvNYtvMx2UQ
	 nevIw4mrJgqlPV/BKcGHJng7NfLt3th9kifY3HkfjTbacDHJ6GYW50PrgpmdDX1j4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNWVWVyv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aD2bGYn7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097FE606A6A4
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097FE606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNWVWVyv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aD2bGYn7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7NX1722698
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:48:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=VNWVWVyvpFZWBNw0ljGL1Sb3g03
	0V5oF7mdiZWmfyJXRN7PAgRam3T4heEbhHdWNCCwXdDrhb/nE71JX7ONy1xrGEx1
	321btTnZoyZz07kFglJiYtaQ3KliTJ/v5RbEZ4PSUhsqUyHbm846h02vzAezyJs/
	/1ImoHDQiCGM9e4PU84Hlyv8HfnWXWU0pAufl9Xvrn/FjW3wPz/M8QcppenjO5+v
	CDKOu4dnX7qSpQJIwpJVYjVOqWTvNiRyGVnq5Uj05Q8gGK9C13O3vOmps/8MGYBJ
	iAvbnMQfSDFjx0UrXxM0hL+4cJ/oPiq5DAW7zRJIE5wr6J0Si9KyZDoc/XA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhfs8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:48:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f20addba1so1750828085a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129319; x=1796734119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=aD2bGYn7AJL0E/LdcjKBaajg5OvBOvn0sEVVA4yXqyYTwUr3hYST0890WDcq0nQ5bO
         ZBoIeXMN4MrYH9CboWy/jGP5LMT32HBChSgu2oDg78kLQirOg98492DkpL3J1icvBf8c
         rITc2TXsK3mtELcthihCTJHi26H6JA/LqQkqTjz14W0GcBCfliFZYi9QlNTWjtRtF5ce
         MDs6kwO/RIp2DdniZneRrPVL9tV4cTtP18x0S2WFqZv8VEkwpc8qHQp7xypYnbdQUnw9
         SqWkWStPZd/l7laa1MacBAU5DrHxM2nUF9H9vrCgmHNyUtzKvm1S0KNsJRggm1cOMQdt
         uVhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129319; x=1796734119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=gYru9cwi6+qatuLUhhtIN/ejgX8YoTSZtkjQW5U1xlFJXe2RC8uXcoyh73hk31TyE7
         vaGHR12xv2uD3F4YDeEEGWVrfNNt/i7cCu53Q7b8C9ZPDlanzVk8kqxfxv9Lz6LK1bpI
         yR7RVdILtQvfFvbwJfnZMREJVhDZ1CSyvhG6vL0FIw9rYwLzzwRMkFWajmGJRaIMiD+0
         pLWknRYIHvNchPyfpTbQMXdERcQH0zJPziKgyQwCOR/j2ldEzYKR/q1hSm1ENFKjG4B3
         v9G4CEFXolwDD5XRXZTPm3gupm8x2ozHU3v+66RFLt8je074u7tJbvitHOZBhRio7++5
         /jSQ==
X-Forwarded-Encrypted: i=1; AL+hErEyFcqlzPaHMfoqQMKgSKuFhJ0RHMI8NqUg+7G1arcRU3YMv4M32ozN7MxeU2mYpH0/X/GOihjYJEF0@vger.kernel.org
X-Gm-Message-State: APuU4Z/lZ9TgYP3ONvp/w39nm7eFNCdPAcBLfBNjWfuxmd7HyxrRRWwU
	ijsBtNmkgA9NtoXwwIRFtWEgM+Ye3gW0AzzCAxIgj7K+quhmoOAXa2uwbwpfPwcNIu1qDCiNn3x
	P6CfP1HDE6r2CytZcMMCvT50dyR1pEylkBDeqbPSYJhhD+cnlTN6xEhC0w4PvZV/d
X-Gm-Gg: AZFdTZedar4H+EteHyVwZejrSnzd15ioQYh7Ywi+JftO/WE9PE4KSHg/yzRyVhf6Gw1
	8cenHY5Dbh+fUgeoP2kghdXManJUN9DWoW0hWGWGU9ODHuYz3oF6GXebI7MQ6bPfr5WmqO//h76
	QUkUSoAM12mWMROInloCMC0yshuMYOLpI/vqz1xWjkRkpee+5A9ZKaeDsdsJItJQk7m4/XsVwAd
	AZxF7JLxfBE7tkg8S2EUs274AEI6EEXvmh9nyWF1W3Xq+n8otuW6SOvFexVPQxgZf7H3gNAedWK
	IEaVphmBLxANBQss5C9+vTJK8/to3kayokSTWyfJeJ9JjM8dAEqVhpNPcHLR4kmSNn5w8dhhCrk
	BzYz+mbFKV8c/e22gLaX2ufFrJjk2rhbnv71cQfF4zTKXZcnjY/SvJnb1zEtfBekc
X-Received: by 2002:a05:620a:4627:b0:949:7759:7faa with SMTP id af79cd13be357-949ba9f7e60mr6448140485a.60.1796129319246;
        Tue, 01 Dec 2026 04:48:39 -0800 (PST)
X-Received: by 2002:a05:620a:4627:b0:949:7759:7faa with SMTP id af79cd13be357-949ba9f7e60mr6448135785a.60.1796129318794;
        Tue, 01 Dec 2026 04:48:38 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:38 -0800 (PST)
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
Subject: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Tue,  1 Dec 2026 12:47:51 +0000
Message-ID: <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: t2UblHxjS4vQoQLsArOObYD-DFm4Q3_K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX4cOy/6ekHPOJ
 OXVoEEd9TAQRcROwk7PKi8iqnudLZhYwOQZkyvpGgQFcwJ85mVKTJqGWXNcBIuJgE8LTrnZMtve
 Ic8esW9+YQRthfTpo+5QhghOfck34Xaai6qVK6zeclGmT8ZJ44UJ269Km7GRFT4cF3xg1z/Eq75
 WBVzniBXH2Swt+39r9wVHbIUL62q6VJz+K4xryqchjoGIyfAcwdzYX1qyyT/uQloCmKBSzRbr+v
 gyk1YndSscU0S8XjSrMBTuRPfYKM9Xr57jXGam0Ad3MLo1ftQj+0hSBADomK/A2q54AaEgmvu2r
 0ECLYAKKL25G+IP/oNb/jL4vd77yazwk/MLQqT6m+/XZ5ES0KuO7UfoWC/eGrXE0Q/jHSAtZxbh
 7RWrP8YYD2rdLeD0srUc+D7/D4TRGJLRnPZ0oq0ArPoFJsR/iHmx71+9/hRhlp0jg1tWnP5vLIO
 mnBae+E2UvTIK6QHOKA==
X-Proofpoint-ORIG-GUID: t2UblHxjS4vQoQLsArOObYD-DFm4Q3_K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX982ZUPFAoSk/
 nnwlxNtSrQhoEKyH25+MeFjCO/YS1Tkym2X5X2haZ0xDfwnzfW4wYdh5gok2IAMzu4A/eVNmF/9
 cEZ8J3fUO+xw/eS3r5d5vHC1EocP/iY=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec228 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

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

