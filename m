Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408261;
	b=LqIoLOsddAEZqMAEbGfZLVtqoE4sJSqsEw8Tl1r8L+ksavKUJEBSWUQGGPBsDuoy/Ztu
	 /975/WeNUT4nyZ071ploFJmtotBcx/xOHm+XbVRn633Xw9NP56/fKZvg3W5T3jOM0lEPR
	 xvQctDx4D/oL57U69K8ibbcYLcZdURiBZXmLTKE6gaBTRnnEOkTegj4iIoNIpk9etobVx
	 T+VHpMJaUjP2X+PvdM5WOblBtAQNH3Gx8dbOuyU27ZnhbvrLhnhQsqd+F5p+z57pSHq7C
	 WnCL/0AlqBkd2ylp7w/Ns4ttLX+hUIgBUEakM08ZLVwTtACbU2++qwjAsofZJKJMjRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
	b=feLZXYQorsMCNTLo7PLTTALUXlHot1gXl/gKq1Gg+c/3FdRKmo6JvB+EStpoNYSK+F/g
	 oYQwShcsIO3bL02rJV/x/DiWo7er2KZwrL4OUwA858PDFjemMbhXkvbt/xywsd6KEEVxv
	 zrYaFa2njHCDimaAeTUlmMxwOW8Kg7z919ogBty2AIuUxvA+HV0xutMVEu6Q3kdx7iJd7
	 nzSxUgU+rxkUqKvbkHAoDDJQpCoj0WMj4TR6eXa9tacNz8OHRFUZEmJ79JkPpoCVN6+ke
	 I4x0oUU5zPGFCj30aAC0VmzUNVh0ful4AzRrRlNYsOJmI/7G5SLLyJbg8BgtCGt8Oww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZunjbYJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="boPITin/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A87606A32E
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A87606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZunjbYJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=boPITin/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG83Z7d732715
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=AZunjbYJmbzOxbG82d5XDFG1Nna
	Sb4ezVmmwqZDNnHNMlgKOJgnZSNQg19E+pabBVcqFTA/Y/wb+aryCK0mFsjlboLk
	+khKaiRfx6I5kxkcYiIa3tYTcNxqq0W3jKsHzeC44mJvIA1QI501R08SGm2lRU20
	9+MpG59wk5UttxJK6m7fWLXMRBRD1C/R0osv6gxFpTeaUJ7z3zkP4Oiz0RCA5pV3
	xj+pUHGOOx/JAoYeO/ZA9QdavQ/B8aeIMPrfkLN3fNTLfZbq2uZ4moVFIlPsh2Cz
	xihF3iQcnArz/0+nkq5vSrM4rOccUT2xlGIY/1ONQf3YnBiOX7a4jzR+1UA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjh9dk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:19 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2c415bb8fso152761137.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408259; x=1798013059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=boPITin/VB1M2lwNzxT9WhA5zE2rf2DpUUX9rFe8JFbTJH9gdiXu/KvQ8nNHrAJBmy
         DtZ2NKOkzaC5nbO2Wq2xeYM3nYJk8mhmBrKdDdpxw66E7FKSOrKwTyrIVYB5IaW3gDoX
         BQRMWrzC4lLFhcWfCGgqI3VbItt2CPrVtpr95b5a9RUhWHLfxYX8E/O2FA+d/oMiRlt6
         dusU/jDl3cHgrbGdbr8psRleRwg4rEak6ijMU4EqlXLJVcHQ5Fpt+tpcnThBihDxryrs
         eUY9nAAaYmY6UYtmm6t7UFwbOFwWi+6/0gAUrkfLhx/e47bCpGOqPvxGwlNgJVJf6wF9
         /7YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408259; x=1798013059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=V9Rfp6j0BMF628rK2JI0X6httcQjkATdxBn/yM5NIqFTEgOF15slSKYzf8eBhYpaI8
         WyWVxYbwD4O2dRRI9GvJMjp/bc2noBFm3p8ogNjwI+4kPv2sXIbve8OdEmWRwywG2Kb9
         93HCZU17IL/BYcHpa6DxuLLUJ1Na2nHzkppV9UcR/ktABgRnl+Yp8me48AyFhUSHvHAJ
         hmvVo5XzK55EmTovla0fNmhPOB7fMIJhRHW1JDveupeZeQJTnpFk3wJW5siks6Zpo+ui
         Eqa9r6KUZpU7giBUgvIm6zF93vSH+LuXozP30X81/U2IckCqekzDXWQWljhSc1zpboC6
         Ogdg==
X-Forwarded-Encrypted: i=1; AL+hErHXIZHDK6jU7GDCGNjz8CaK0h/5KPrzBtnyWhEfuCnXQSgVbrLlQbCDS0JRcsfuV1bX52xtbVHkMt2c@vger.kernel.org
X-Gm-Message-State: AB4q+uFySTHJFzQ8cGJSHJ362wzPDHNUZNtvP3ONSuExZtAcFbixdp74
	JxxmiXozZ7vSG/EasrdkIWQdhRACU+eXvuRkCnHV+6AHBMfS/FlMweACCj1vrN0nN7ZE/ceTzJY
	Pfi8aw6yBSIXpgsNgCbqoykWGRPKieHY6CG4/666WBVzmjPBlCqWI/fchWaz5t1+n
X-Gm-Gg: AZFdTZd2FNhaeXDgKoWEiLtQFHOAf7SMiexJ+dCIZ1ZvBMp17SZyY0CxOX8KaXuYI3o
	+pmfXnMVAXQNMiarRhkhY8+QjSAn1EUe1XRn14m2WbS2wNd1R1Nh2nLhfHoiBdNiqzf5h+82gQG
	7bLzPfSBEIl6pQy4v/HoOe4NUCpuSlPp74mEdEy4mivGmKEAdguAd21b9LZl9AvyhxEL1ojcUXb
	q1UGE6EWYj+CtUdgWelsI9ObHYAxjwR77Bud6vzXMG07X7gs2235nbh8A+S5uxH8g/ZAtQXlqyx
	H4JEF3/cvqP+23dY82YN3O2q1hAAojJWYhb/WMfCgthxWjhro4pho7/KA4bq1HDM7GJruPGxpTi
	/9ml2ybSoB4/X4l/R2baGLcs679dZk2kxgs7PI5biR3KblmzHeCODB7rbkPjcXmc1prnlyhy3X7
	o=
X-Received: by 2002:a05:6102:290d:b0:7a2:7ccd:280d with SMTP id ada2fe7eead31-7dbd02f1c07mr837891137.8.1797408258847;
        Wed, 16 Dec 2026 00:04:18 -0800 (PST)
X-Received: by 2002:a05:6102:290d:b0:7a2:7ccd:280d with SMTP id ada2fe7eead31-7dbd02f1c07mr837874137.8.1797408258316;
        Wed, 16 Dec 2026 00:04:18 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:17 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Wed, 16 Dec 2026 08:03:21 +0000
Message-ID: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: sDXSa9s0GovVNoDcww59gljDkqaekS7r
X-Proofpoint-ORIG-GUID: sDXSa9s0GovVNoDcww59gljDkqaekS7r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX2SpkpYUiU3OY
 UKmF325xT84lv/tU9H6Rim5I6N6rdUYPEsTSP1YYDGCqfN768ZtraAHrkaZgUSWE5BU76jEu+f+
 9DBF5AENsQq0WTu/MsIBot+Tn2W1BxM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX78cGxpfIVBje
 UBvur5VQX3ggoOb6iAX3+xFENZW27DAFC60Dp1J0Ve5zXDwB7G1Qxn0dXviyRFAh6taJQNLkJtr
 8pMddYaJC8+VQVuq7sp/nmHvUYv4LAIB9QfnioqkkQMs4kBtqmL3VZspeAKOMCYtVt7BunICIMF
 UStB/nen9RYVZ0i40U7tux0cfaR1mI6aN/GHsGfNzO4gLrNAqdPXU2p0/4pgGcY5jRxbT7bpbnI
 yCAG5yYjnLyilJZov6CEdliwbN6cPz5hGQlr/AoTGIIvocCYiZ0N8Y1rRbqbTf+b2dolIbsp/Mp
 m0ebJbhi/RpXIg1eaUZ3fkr7gS5yVM7TbX0G9yZFPNY4GexcXT5TivacQeH+ShlbmnERdw49G7G
 ouF8hlFULdViSw0Kg2NZ5RNKJf4IA6XOOECn/WiAkmsl1OZttt7iXNl4wf2AlyY+ba/Z1LFLpEt
 NA5xSOUrLNW/kGiSNWA==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b224603 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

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

