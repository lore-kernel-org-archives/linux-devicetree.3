Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408262;
	b=cQ6Myk9hKKEq55RfxbFk8NvhQiSw9NQNZKlamn+tqQ5+FSUutr6+wfcVisVV2DAaXapf
	 xp8uPjpOISAZz528sMAMVA+Ykyu8dL07tfycDXL7P4R9TFr7UkV0SG+SmsJssF+n1Eg/f
	 d1SeXHZQL49cSfYGrESy7C4g0glVGUv8JiFWeYZfn7TSMFvpwTGUlEsn7iq7w6wv3m3lm
	 ofKmIJsMe9FWxk6fpjcFtazDttcVc1tCUdpsRMhC9EeqHdvIDYxuLh92A4PBiZv7i+tqk
	 C7bT2Etw58g/bzhyEguDTrymoGkW1PjQQiS2bNhFoHgqXbNktlshyXEHSUhK7Leyrvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408262;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
	b=Ozl9F83NXCnSVexhcqnw8ma54RsoalQKPbf4SifrefNq9LNkVYA+4+RGfVXterj0HPqh
	 tt84b4QPUigP5jK9xBGQp0qanudi+3fOYAgQQAEyFJixvssf6HN6e70yn4QFikEmTIeNP
	 MWgAJmN0m4Pn+FD/5/Ol+TyWT2D9fNdMvPKlhGfxzml+3KuIgjp25gM7//GFQ/AuxuGYP
	 P9Sf0ArDSK+0jMk4IIxLQCgqq/ZwPVftwcTq/S+PUeVvYYX77l4qhUjMFy+STEHesaj6X
	 PyAeSADnZHENoiaQjSSI5WTk9MYbIOgarZYCU/FD8GfloS8GdDa+uYncU+kO3d73VDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CE1xhZJX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYe7czLx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F920606C052
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F920606C052
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CE1xhZJX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYe7czLx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7atHV1744495
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=CE1xhZJX1n92xjjc9X1hxT832+b
	+tIW3cLf0CrWhwERttUUm1rt/A2hytloNrL5+MT8GQ7g7QS7BL7iz1T8QQeI2ptS
	JzY5srdeFuHzMpmBwdM3zlU/meCq6Zl6//CWVqXeyIVloer9py8GnngvLKj1w0zv
	EcHmQK5mnF3UuLwURu5q0O2g2rQIhd4al01nzadVBVZjCB9MHPsxsSMRQqI6vWBv
	aGNGWG1ISjSnQbvbhJHaBTyW7O7LC6EoOiZKUwaSD+pAAr6mpUIUYZSoMq20Y3Fo
	S6STqqdvWo/fi5cFIypfQhtdsmHyVUxGQgnVLEpfLM49DfHfsEM7gZOVx1Q==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftnfs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:21 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0286c75bfso514291e0c.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408260; x=1798013060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=fYe7czLxGfRlIG1xnqW0WXRF6qu1STQoJXZTl2cF234r4GXlDa42yVpm7MTQXl+iGA
         U9JNu5Ljr1O8aVx/SJOS8H2FNlY5HOcBwpZPBEkQtfIqigQc5qDxAoID26W5LddXMbva
         h5PTLxxa+verILmuAv7QMVf8qVcaAs0+o2iU2Zr3lzGz36RJdXhi/ukiOPJB0d8n/TTA
         0p4T/4zRcKYrXqQQgchdo7tuen1YEXhKiLx8WsRNM9ZkvCxbAJaNpixEP2e/i2VAkAmA
         767jCusPx7jQp9042XBAML246ugUF1pUQ6ihpaokkFfjNyeE8Huv4O7x1pGMPSCp8c1/
         +bpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408260; x=1798013060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=lxfz+x0uQhhx90aR3RNFHYxspC1xel2nF/XBtPrOrSEKARXYdUhkpApNvXTV4zyNjP
         vDq2kpzSdbkpETC2FH9ZRPVW/OO8n9zSW3ZeHZj47xg0bZNzUYrLYWrlNU7mK8EzxP1M
         opm2EhvORDow/oV+jDSR0JnHjwsvD+ZgLEPdgCJQVm47qQYkXeJvGTf5whX+d7g+5OLC
         RjYXwchYx4QL1aX/FYSEapymwon9m68XZ7+MtxCteZIGQ74yqQjrDrqDWpU909wlp1zT
         hXx7i127dHgMnEkEo6jQEECTpH5RueJLT8RgSt+l48zzn/JSirfpGrt6swX/hfT2roFc
         XBow==
X-Forwarded-Encrypted: i=1; AL+hErHYJVXd7MlFOYfstQvKvoipuXWbgzyKSk/voXKy5Dz8mnXQVozWxJms11jHyy/Gda6wYLYLFcKFuepa@vger.kernel.org
X-Gm-Message-State: AB4q+uH1vbToP2mbquMQhuWpG7/K6Wf6zSvfHW/KQiXHBqsi8twblB+w
	3NnKdCFYqdIUolSPXecATVq23WCrfs0/I7QGpuuDfNRmgZndZye0m4MqORQscL1x2fK6xrfA+xM
	h3myZq26PytUNb3h0gkXcWxxdkO/1LeZZrowPpGmHD9lZgYfNh47fYE5FHYBfed/b
X-Gm-Gg: AZFdTZcjFzZBeIm3cie3UJdw3rx8Yi2CLwYto+p2ttjAnERJ5/UwP+BSB3PKVEsur7O
	hGqu+76nL6DHSZL53HN0XcelDfBqmUdR9BO/qRgxrl8/m1c1n4zsezA2w8vaezuC14y7UDdqelM
	9TrK3r+ssak25S2YF/yICb0ZHMBruAxBjE0dxU4sjg3BgzWE7FEKVnw+op7+dRWHC3qbxqvBD1N
	jjuzF4Wiwp3r7brPJ1NKhrZxHS4lFxU530FNsXxloBKZWg8mvhNBWSSVm8jgnowjyr0HavqgMsh
	gKsdo25YfkxE8jilEh2Do1G05FDYI5yN4xqOGPPrC9wxeQg0nSMqRqIwn0qpkYr/kXyP5vJVKTb
	iweibuMRKy5kmdhsTVfuB3bkx63mxJFPvS3/NiMyKqm3Z9fL0zALhR0v+gdKaPEHZLXBgeRezen
	0=
X-Received: by 2002:a05:6102:508f:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7dbd03a74eamr825191137.35.1797408260343;
        Wed, 16 Dec 2026 00:04:20 -0800 (PST)
X-Received: by 2002:a05:6102:508f:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7dbd03a74eamr825163137.35.1797408259799;
        Wed, 16 Dec 2026 00:04:19 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:19 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 24/25] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Wed, 16 Dec 2026 08:03:22 +0000
Message-ID: <20261216080323.19893-25-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b224605 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: pnuqNwYxeoE5CUb9rar0BuW8Vkn9XTHn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX5pZ7MDp2xPEm
 gBfpZHIcVGvgukEf0jeeUEOZhBaXu+gdZfcBPvIRSVuyGbLj6p8/urOMRHb2HOn7niySDRhdA0z
 qgVgxLuOrFKYm/5baCuPZcAlJ0tQ6+MfMQOPjTUk5FVBPnGLPUawburE2bdK1XL2GMAG448I6ip
 2VXN3+pxYek7Y7nJxRLcuQeu+MfvRNw56BURdG60CPaXQE58Kd9IVFM9xqA865Xa0oeC5Ttrw9g
 kN/zE+eUO8KIZ/0cftrh1IEgRYrUXt9utxSwFV/HjGeKrzV/IpH1QU2Mek0h5Z4VCadqbvfIv7x
 vda6bO7rAeGpt+EzYQpvTVJeQaEh2pvLrZ5xWGmzZG3g/0LD8BocQj+Ub5Z92ZTUOBqUsDkCOp5
 PZE0owelctkpMKXAvH+TP8jVyt3jRLvWJhl3OhDjNLI6glyGlZbFm9lljbUlvkr477t7DdwZNY+
 hWLuBQJr7gBOgP1IKYQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXzLYZfmEW29oa
 x3fU42G53BBd2dfOl3VmgILMwHPS+0ilskuRcbaZNmf6jqbjBHoFdiN+CkMZzNA5nyWAErbvR2T
 NwZ76cQ12y5bdtDlYK7RlCf/+bBb5oY=
X-Proofpoint-ORIG-GUID: pnuqNwYxeoE5CUb9rar0BuW8Vkn9XTHn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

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

