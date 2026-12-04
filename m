Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383921;
	b=ACNDQtR2hoXGQbLvFWOfn8H071rBAyx4icyLgQXbK4f5Xso3Tsyv3E4vKPCkL5ye28B2
	 PEA0xnKo9YcJnkyDzjTKiCsvHCwXMoPtK2IgACnxxrYdCiDvzY+A+mWE/E6xDPlwaG0w4
	 nWf4dIiX2V1NK/ntfw1yb7nruAiQ8tn3g9f7XKNhSO0urWLUgc/HDWsRFiuIbbxK/XghQ
	 WkeVTB6GVGcF1a4qyFrVLUkM4NuilTGtvFs2EnlFgzttOXryqocXNXrbRO1M3lQTKiPl8
	 1mARJk2dKTcMm9URnT0dPrKhxVrNj9MQsW0Mls/72nBLH8MRMgkvTVxyanFtmA+egxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
	b=YJaj41yIWZIxVQNhCIrUJsQA8a1HHuQulEVLI/QZzWiTecowFCEyQh1ANnhF6DIDZjzt
	 ckDfXbSDKNaLC6jqMhy8ZardNevvLiNu12TrM82Wta0VMrqb/uexeEUiD7uyfz34SLbaH
	 VTs7pgVqQZrhsNUh8aW81VsxWPguG8SD8B4DLBRiGjtb1GCUaHtwxa3tfPWZJADLXV1w0
	 I7ygvr6BYHMyP+QoQQn7F5GA1ZMaqbpVxuX9ZW7QjkmRhM8sNHHxTdF34Lnf6uJHiGJRX
	 EXi7p9ih7tRtk+xD7n4FV4QBWpvR/XGpt29BCcAs10sHhqEeJQuy2RWhOmSVbVI/oNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atmgi4Ke;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678B2606BF39
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678B2606BF39
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atmgi4Ke
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BI4Rv3128824
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:32:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JuorYAq5Coo
	e7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=; b=jKvW9Fif6L7wKG2WCeIz0KEiB+8
	CyMyfur+UNbmBGnqvjRhlozp9F7d1gVxn3UrRG9Tnk9ASilSFKO0k6e1jEqkc07H
	JH61xQp2h8VQSQEmbzjZPwo5M85tA/MoqGgBUrPu9MOvLVWeVlO5H5Go2rc1GNco
	mfjEVJjC85xw54lq3kQQo9NTIDnT4Qntw/GzPR3rkJtaWBHpysK5AFLMwdAcfwq7
	lEr6tkxK+leJ2ECV7Qa+7QFUNozNlnGkSzeRB6LRbd1f/4JBhrLSkTJ8LZsiZcqy
	vk/mK3/Zf1TBQnHr4f7IJ9FvB3dUjep5HyWRwkD67Cxbu3sIG4C4SvreEIA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uh38j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:31:59 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990835cec5aso560637241.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383919; x=1796988719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=atmgi4Ke2a0MZznunRIljgev2xbxrmKsUj5lmyinST+fWDIGWlQEBH/+4P1FRRhiVM
         p5BldeBRjKuIjPTXSoFTsaRgIq/fXkY/NneWpzyAzI0wZLPnRCJUCBAyLiUYV3JNlf8f
         4tUPGi1HFNAIyGXXcAssV8dr1l6HsUx5UnbICAzXqSWjmn9IAYmAuSWKtIJkPpg3QKZj
         Y+FW03D/FPYwnTbnpe+cVHC4f/jixugBfQUtZ1vUMASf1KqpC8g/mnIwYGFLnH8y0Cbb
         MIDjbkiIQa7S6FZSMhk9AYkimmDzW9nq81JLXl00v3PO3U3BXjcDDIhqU0ZOjSaV4acP
         BLmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383919; x=1796988719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=utos2g519cVYbxKjpNYuJ36i66iOmw7J3VIWsnoRyyQJhfQJB3BERqPYAjVRcY2Ydc
         Xnc4YQi7kE/Fy+QA9Z2VIqy9CZgsiSTNsV2OespxYZhkue3e2zeBXsUQ6h5p+OS/74qZ
         udFng5qaq9jVKPJMzsgOmX6RleTAUOcB0aphM34sVhk8PGoloiJQWp3HmkDt2yLY6B2w
         SYf80uDWxJt9L4HxBwFyVQQcVwfVdXls7EL9vw82jyP5h+jOpw9TJyVWS6Z2ErA+3kYX
         k60QudsiiiK0wzUVB0sYVG5bT9OJsZ4fwLeg+eq2432aJgXq2VyZPEpHh/gThagaPdC1
         nfdQ==
X-Forwarded-Encrypted: i=1; AL+hErH9C17MRLCTiBw99UwMLHhlEHigJ5CWM7UfP/9yaUyBopb9QcmuFcBZrpEuPXv2oGDdOM3Dbjmb8D0e@vger.kernel.org
X-Gm-Message-State: APuU4Z/KargsBvfDe5XydRt4NeIk16g+kf7jKDd6ZXNoqV0qj5RhYib3
	uFzDehcvuuSkIcsln3G096k6PtY9lBXl7ahrPvAad3oTC9XLvzXwGh3vDIGg8QAMMsR2ZXA3J5L
	JGTN4eDRgV7ORv2Vwmg4JWmmM9Cjqa2blalLSworf8BoaAIqOFcaRHcSpBNN3Th13
X-Gm-Gg: AZFdTZe7upaDbxmVbKYnHLFEsu5ylZPvZL1/8QGdNcjYceA8tCJFqKUhFIrDQdWbAtP
	31rwtb/ToSh3A+AyTptXZSxSru/Gmj1Rhwni50x6E/0AyMbH6yuFEpyMYEpd3ymfhV70uvED18X
	UH7l4V0mRfChKuln49WxG0+/mflBA/AZTpdHWiNB9yTBaRSryYxWbfi6Jo7rhvbARxX7irQgPZH
	yOSqZKS9jDczq67xDkTbNBI1ANSv7qw8X0GYr9iKPmAaLQ11ekhCIIDMAXQbO+HHwIFcAZmVPMn
	yZ4/mJYSgGFy73truQqAF0EzJPtlNzsxjK2OIYcf/w6pcgTQI9S/VsT49E4OYeEbqf7/fzYIU82
	pWS7vndNFFQO/mrxPHxo9kQ9N+YxsiAzn5lMJrzzAFjmg9FwAsjUJ4nb5u7657XyL
X-Received: by 2002:a67:e118:0:b0:7bf:8ec:4996 with SMTP id ada2fe7eead31-7dad6a16297mr2704316137.20.1796383918927;
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
X-Received: by 2002:a67:e118:0:b0:7bf:8ec:4996 with SMTP id ada2fe7eead31-7dad6a16297mr2704297137.20.1796383918460;
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:57 -0800 (PST)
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
Subject: [PATCH v5 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:31:00 +0000
Message-ID: <20261204113101.1141644-25-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: nNeTp1_CJ_VO0JbVvPhL4SIkROP2tBXH
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12a4af cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=1BEd9In6Z6Z53C4sQqAA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX77L7BWTu3udz
 2Mbr81rHy3R63v8geTU3x6bfcIFWxI0T8mWe0YUi47BunI/inRF1C3iNicT5vXHFy7TIwqgWmbd
 dt75RuNIdQCkuqBLeUlMRBP8DbBPKMPTGyWHBEgW7y7+JRI6e8OCO4adwcrf+JJzW1qIyLj742r
 cNAF3Yhf6OF7Td9IPcgTTcuZzNjhb51F5XUj84QgMuRAYc2Or0s4rFq+sM9bFuZnaxKWpbp0VoZ
 rF4G2dnUQMqj0kGK2IAPD2Sp3k9fCEWUjguFy4+3LdBX7oFErBWZSMDt6uCwT+t7zWTi6svDUWt
 R76YZaCj/W7j9M9ENBMnNh6L4xhqdz7P3TGVO0dwo/kAxNDLmq9V9sYSqYU5wCdI8sptu+iJjiz
 W7RhY3/CY4VG6QfFE36sfHYq/cumdBg75VpqBO6ntJcQIaiMOnwJCHiuZIUpqfVb/TnMCCFXtox
 D45ImrFlHd6ZRIQ8y1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXxQNFg/KvViXP
 JxWM6Uo2K+DcbdA3dZ3CsTmM97YeKYb9F78rgypcotppozoyYtLFwNu8ATOCS6FxFAz1vfYfiki
 /G8H/oLgd6MIe8P6K+7lbmqOcT8jwkE=
X-Proofpoint-GUID: nNeTp1_CJ_VO0JbVvPhL4SIkROP2tBXH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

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
 .../boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..2242bbe59d94 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -478,7 +478,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1344,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1356,7 @@ right_spkr: speaker@0,1 {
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

