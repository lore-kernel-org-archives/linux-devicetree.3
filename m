Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073835;
	b=ByLGiCCeZRqEKTGFdbITpuKJbOab8IC8ogtnOOugGpCH2tGm1ZAef/6mm/MKEF/QsNUx
	 wbyzt2/0vbBA7NtNWSjf8Hp7EU6oB4bVKhjsz0OVLn8pC5exbHFksAgQeA+BJiW29lb2c
	 4BA+q8QfJ76v7lfiEc/TnFM4RQx8CvIo8ad8SaOzqeShTdLxRQ0T2MkTiWcWCNSGoFj5N
	 Y776MqIjH/l/tnAwW3FfobRXocMLt/fppebj0UiKuxAuPOT8LLaywOmeb3aIXi0COVeAf
	 XEpcM/rExzwauvSIFzRf1ylpo/C9zb1CfR7d3fJ0UD31hWsDPmk1kur2FP9onOabKRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rKCI5Ok+ZKJpAOxqGauVLesIbv0sFpRIB7mWggRGEMI=;
	b=XoLtAZKBBkY86A/HMkS0RQB6UAiOM5pdudS7PUGWwcRobS6cJ1royYcMN/EPVIdLLYpS
	 dcfS3OHseIoTX969vyMdvuAouR2WlUlU/NyNRcKO6CiCzDyA/hj/JOEpjmphZnExpdpxn
	 wUIMRO0MiUq6o7l4ukxjEQdb7cINTw6alUcGc1Pf+OPkixm/n5aSPoD+a1DV3jJwnvBtE
	 +QoKQxwI/7Jp3xGhmJdF4CbfT3vRk0ggb5inCBAfxYfJDeQoiLfzXOB/jTCQfemDY0MTJ
	 3OQrkZTptGNAIr2IhT1Bm6PqVAOkQQF3QUky0/futfIreE4XcJUBy2GyBK1W2HFMjAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MMsdKONr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C8fLTCs8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1945B606A32A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1945B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MMsdKONr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C8fLTCs8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDgJ2032730
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rKCI5Ok+ZKJ
	pAOxqGauVLesIbv0sFpRIB7mWggRGEMI=; b=MMsdKONrhvIeNjZWnfEry0tvCf1
	ctmP2VBF8MUNFvE5y0nzbAXa5YpC7iShDJTxMTHT8E4jO192DJKiNPq4ZtHchtqm
	sSBmP7WzdzAqr52q7h6rKjZtsyZDYnCoxCGL9mpzIep44ZWsP219NDzcVLrpFf4s
	LV7l6n/wuQUPdrB8PxA4RPuG/XXnFjJ9OMQ7LxoUh/lArBEebPgSUEQn6HyrcaL/
	i8mJPBylI+3ZCcbzSwnqJhfS7yCkf2yCtPuXK23tjU/eYyN9ZdkNicI9v9s1GvM9
	sxrsYeAybboWlcyrGrcuPNPWXRp0aAIXw7RLM84LdQzUOjaIheFSdDzlPbg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0hnd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:53 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94970ad532bso997841385a.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073833; x=1796678633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKCI5Ok+ZKJpAOxqGauVLesIbv0sFpRIB7mWggRGEMI=;
        b=C8fLTCs8Iwd/Q1JvQno/uich/RiGtaO5rxMZuLXPQ4eOHt81oaXCst99HFdxWH2ik9
         4BuHNSzMjwS/gqxdqVxA2m0JGu1NLh+b8z5pnNy6tT6wdZ4diUs0NA6b4NmhWQKUHUGj
         w2wsO9/votN/NtExF+zQXllM6hjKO7X5LsqsdPELaLXqRVgaruenvR/7Hh20NxI+TJxJ
         iJP0YX87BMtU645Z4yNrgf1VUJkARAXQxRAnF10i8C+eYK8BtrpUa0ykxAvKgxxwz5MS
         YqJ4NEsrNviWZ93pjgvdcWWw9JWqYd1IxcFfWzFklB5JyjcG6lIlKY73P3n0QwW7wEUD
         XTpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073833; x=1796678633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rKCI5Ok+ZKJpAOxqGauVLesIbv0sFpRIB7mWggRGEMI=;
        b=fdcuEIuW+2CBjSS0arKKDortLsDsUUnkgrNdUEk+ToIB6W+/3Mwy9Rhu6LBWUc7Mx2
         AvoVSk904I9eFT46LNllnd2FnKo0xOLZlWjIeJGTqqdruCNzUH2z9FdGGnuwuPtocRDQ
         NEDmnQD2qlSmJRMSZ4n7Resx9BovrAG3/Qsqq4chr94bOO7QEyS302prlpauw5jSkiNP
         KkLfqitE5QNPtj4Ee5ByCl4rHcjR8frk2eW6P1FH31U3lRbD8rv9REnaA4g44rMs95Fv
         13/T3g9iLrzdMSiNAM9v8NGraszJMjQzFZJmxC1i8bNXSmzdfDZUaNoSAtSP/dSK2gJ0
         tRdw==
X-Forwarded-Encrypted: i=1; AL+hErEuGiTwwCLEk2VHMTWhyZ4N5vuNgV60mHkpsFoD+w9pQKs2w/pkIpNqDqHVEf5QZY+4QJq20F4jpntv@vger.kernel.org
X-Gm-Message-State: APuU4Z8p89CZao4mAvfuKtQxNbwI5E90zBiuQJKE+/FQRx7yz8Je19Bf
	3mvKvXdxncOUDxGL+D5XjJpAetrUSG0wfCw1LWce5Z5iyvZM5ULtgWksB2juxqD29LHrF7YKMeJ
	NAjLcOqi4RuYrK8ydFw8FwCXBp41RNDWlNgYXl7Oy3t/C234eS86K2RU/ceCi6lOB
X-Gm-Gg: AZFdTZfWBVsSzKV5eO2OTO+vX/lnueZDmWE1mzLgBWBqHD4G3GKhJW+rpNNkStKt1wG
	WgUZLX4QHq/COsZQjf+KvLkeMTMBLU4V/gwqTKi+4+baBP2mI0WC9mG7JP9Yk59YiJPdAvILhUv
	kdhhe1oq8MdcuZHsmPTAijJGjoEeU1h5QmDVx21iyP5wIqwmifzR5vWKx3SSQMAKcTWMH0vti9D
	5+ZIaKDvYCm4AoEMu/0aoBc8DC/+rHd0Lje8D66se3vQ6Kwun/bJq7P++mCWMn1Wa1pD5FU+RnA
	sYoh7Yvh5MPXnAE7bCIhL6gsc+aQ7wbHdJ2t6XNWQpB70cZfVC+lLRo7qFK2FtGJUvJayti9aHD
	QyogCQ1SgCqaGo+oMkLjJA5hqXIB8ci3p5JDWDQ48B+3+jAjRDxTQ2tTC/z0g4oC8
X-Received: by 2002:a05:620a:27c1:b0:93f:1ed3:a9cc with SMTP id af79cd13be357-949ba9b3a47mr5871637785a.17.1796073832706;
        Mon, 30 Nov 2026 13:23:52 -0800 (PST)
X-Received: by 2002:a05:620a:27c1:b0:93f:1ed3:a9cc with SMTP id af79cd13be357-949ba9b3a47mr5871633985a.17.1796073832306;
        Mon, 30 Nov 2026 13:23:52 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:51 -0800 (PST)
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Mon, 30 Nov 2026 21:22:58 +0000
Message-ID: <20261130212258.7376-25-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0de969 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=07M9w8tHMIt6-5hUJIIA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 7CTxfEvaHHVymQAFpusod4i6ivpv9f6z
X-Proofpoint-GUID: 7CTxfEvaHHVymQAFpusod4i6ivpv9f6z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXxqZvr4z/5XUg
 XmGrgIUECTD4eelGoK26LYaj9cEz4Tb5pPsen9k1BdxVaa6vrM3bHamsH4G0mcmREAYQLVR+JFh
 XfZFbCjeyDFhhL/MlAKFHqviBzIWN/Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXxSKTXV7sopqk
 U6V8CwmjFa5b/kPCfR4+F+laU4NWDYubsjkpVmIDAA4dZreDCo/p09JT/fuP6ZOchFgGOFi8lty
 I0ed9ovYN8aH3gvnIGsWXdpcvt+v/RaN6Iz3aPk3aRWpTOk5qE1g9IPFd2m+NG0B96UrmmdOAxt
 Ze0ZIawNqt/WvpNtiuWwCWvqIYA2RMy/UJHTZK9zikSS5BA3tJxqZ7E0Ll+qUkBProGlI71fLpf
 2rK28FApu4GRl77oDehZLYw1mpUpqgi9dxVXdHnJUKkYhl4hHKMVOYkSWyQ8Tdx3T3AQszyGaLT
 mwqtenhRZpImGzbNwlT7Sfr1SIL/hQqrjTfIOw8hXrGC2LowpdS7em9swyW7mMF+F6XkUWdxwUK
 ipXoLR/d0e6dTfikZqyCgcEJWaco+FNNoqvIgWqjJ2iCSMfYFP+NmeF3oJDNhEgg8BNL/aIseZ4
 OfsZr4QZhR9QZUsw/ug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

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
index 1536ad8d4793..2c7166e15097 100644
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
@@ -1452,7 +1464,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1464,7 +1476,7 @@ right_spkr: speaker@0,1 {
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

