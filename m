Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129323;
	b=d3uXrDMW8ETqVI5jukd+fc1CF/8/evRBp7zEX6anIJbq3nqofGbo3PAo8ngbXOds2Vr2
	 c9cpAYUifcabJ784180AvjTbHJKA68tAsH3F7/pUnrZDGYwD7eh00SICmgzsWAhIhRBFV
	 ERknsG2otbm2bP9GMp7iyGqiZfMv37iTgF7fb7q1Hkd3xSYlTHmxyRnJGaSq+2joJYo/b
	 YwQOjKVj2MHTW4uBXxqs3RW2IMNLp0UiKAFBALy07dBsv0wJVmDm4s3PHQoMNNfAS7X/f
	 qhrfoARj8vAAuOMFCmJX66R7+SVaQcyTiOnKHIre8PkYQkirzRJ7CAwmQlYuKnognUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
	b=RSGjr6A6cdkw5w0sQMzwVVKFrF7Dqhz+8Kl+oIJT+zdQlpAhfPZkZQT2gtR9XlFedJri
	 x3Buy+jkdY8I/HXwv0IDUTU4o9ppUI3BTV9R430ZGw1qUT/cRyFQldo48IjW9kUS4Cgue
	 8N3WW2yz/FvOLUUEaEgV3A+WmFEk97hUFSro6ZW9ppK5nS22pyomMprSBI8ZbC9N1K8oG
	 PYexFb/W2PHiFD5tIMqLd6prMXwPweh1F8tDysFU77+21V9ab3+fvQpfPQym64/RwZwyN
	 K+uMmJenlM8YX8DsPbdyJX8ypSu2qMDuOXqK37egTunNxUTm2lZUIyhmABg5FqaD+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH9vwGEv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dBO92zwV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D1A606AFF7
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D1A606AFF7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH9vwGEv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dBO92zwV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQIfL827643
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:48:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=DH9vwGEvTgxxOFlNt2YsftAdRxY
	XKFtzfadFjUish9CDTo9ihjzpKO8fSu0LHPAaSpMdm2yl4AmwZF8PR5LGKJ3iY4o
	7bsGq4ip1KCnMR3n1ONLfSogPXX6KbPTFOO7n3gSAyHi2+u2ssyFagUrG4BHu5LH
	LO0RqLwskufoSCjbifDIDSARCo2Zdaq+WrU38biZdYih8iH0FYD4KvOqc3xYRAqs
	8G8QCXQwMUYimoQ/FTh8ntyjRDIz+sMYvqTXyvSQr5A+YKlzh+n2CB406kqawa2n
	T2oM93uunQQlEVR4Bqe+JNOt8ijJKKPDoX5FBwwz9dwY7V5jX+IBiBehklg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts22aw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:48:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a37bdbae0so377593785a.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129321; x=1796734121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=dBO92zwV/Ja8w7hp+veiEFDUzqdTGB5adtF1fosaYtO21J+VLt3KdX2X5ow5yomM+w
         qu71/yZsewjoHMuDIqeXF1+nific/NYsDHP3CLRIMFZys78uaFn1ydd1TO4OYy7GEPmI
         +Kqsj0Y/TU1Gxo+qshbJH66td2jmXazYup6llyzuGY6gTwIX0jDIQT3DS1b1RzLIWaa6
         7H+mmFwA+5vGntGcYBbsTz3J8OQUBs6b3FRCbLCiBiW5Z05cqmePDPmDPHTOq2IkDDzQ
         Lat5eEgoEbiHF1Y0VDyDtuGnwjB0aueq0kcuf983+MTMlG4L4x7eyHiYjH64doKHTiN/
         NP8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129321; x=1796734121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=1VmGpkyu1/TXK6GjaOyLaNo/aCb/HvoXPJ1e/yAcp0uUY/PpfRxizLehPdIe57EOjc
         ADE1StjucHNUjDNWr7EZULcg/NYXPhWDseQoS40DBp/yA0BhOD04pT9BxFxusaDz0QFx
         R9Yh8dH8xG4urQSzLgoVMOZvMvUF+xZVjRNRdzziiluj/S/vkKFSILm7WFmz8LnfT/7+
         ko/6bAPODsUMufesidTqK1vudhFUDXoRw7u8dOgOikXTZ9MDzLlQ2mBy4CGSMNggTsEb
         H/EyKUcpyHSnGe/2skSQsNWmsyCQ8QBzY/DtiE2OD2txUpi+k8ORAKGbJWOto1GTKnVy
         IQCA==
X-Forwarded-Encrypted: i=1; AL+hErEIzKBPN9ulHaY61IM/RL6maiXuoHN2uNyLofTXbuqROXvLnG+O28nFupUcZIL9NR9C5yZiMHyCvvrQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+t0y87oQWthmbqwL++MVUHGIGE9Beixvg3vcsbFJUuKSlYXeM9
	sih5TvKF4doe5vDz1XgZmR7EXt/ibeNRrqXpeH+YkuRn9oUM3YSkopudZl7EGDNnKTJesGP4mLb
	K4QGnf0fKGFJ7OGqfQhbfKQ7ekaaqaDmnyldJYyddFonjXg0pz0teOsWMqJ5ZGqyU
X-Gm-Gg: AZFdTZfnjO6kkI04+eYXRiam+IrwUJZC6lnP9piqJsJqaiyGpOveOETev3MMHc3ff74
	p1GZ5oW1YCGvfihBK2tY8rEThxlHAuTpPVzHUVJJv++SrWOI+6mYKXNUF7zFqRYolVK+ITRdHVR
	BR53ET4ke+5JFJk+ZzaO79Ev+dMFQmblQOv/OmU7IBqMjq9Htn3g7tqXDOtFUTmwbzZpWxPbg4z
	nEId2rlZV06L6dY9/gvxunP4EYNBSogWdsJPH8H30SQsyEnHYDRSzZDFhW2AJXnI2omdfVvNkx1
	8TQqBzDEZ6aqiSgUe1Y2aannroZjfhxTD15nxykMWoLdhC9eW/yHUf/tY4lAlgwYBM2ETxrY8re
	5cQn5NActkrfArrJDhBgrV2SX6R8ISyu6S6AfYXHFoBig+g4HQ21zaNE8vc6IPwg+
X-Received: by 2002:a05:620a:480e:b0:949:816f:cff3 with SMTP id af79cd13be357-949ba82355dmr6917196185a.5.1796129320629;
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
X-Received: by 2002:a05:620a:480e:b0:949:816f:cff3 with SMTP id af79cd13be357-949ba82355dmr6917192985a.5.1796129320178;
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:39 -0800 (PST)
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
Subject: [PATCH v4 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Tue,  1 Dec 2026 12:47:52 +0000
Message-ID: <20261201124753.196748-24-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXyTYbxmrC5rNL
 dgm4NrrdljXgOwzIkyuu4gKBdCfayR7drrGuIUy/upRTrFdICOO/3V1pNaqe8ek1mtb6u12oEqd
 DL1GgM1oCXlooj06zu64NEtxkVNbXl8MgUXUq4LaMTarqZkoVYTERuEMcj+Vy5NVo64cxvkxkNG
 MbveltN0fiGYamO/s/kbson5qDbLUzPT/LdXMXo3SC8JLS2L2hqfuIFWSim05psPdgr8RdfwfOC
 QZr0YwJKUoLGvAgLBLgW6bRtUtOB7b2LoDWZxH4BkIVOplMgj5bBWH7DUJH0eR4f2fciGrAHniZ
 KJhic4xY9Q9m3L29c0EOKRAlfzSk1oJwEAyde/BSn2soP1bKSf5/0anjRS556ViR5sBOumXzOGQ
 qzLM2SResJ4qsWu2UeVbFn4teQEtLHMT7QQArqYTxWdthIVVahjDEqfRnvuGOPr+oqWdmSWNlEI
 Doc5DyuDvj5ONAdJ7TA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwGnudv+VZtvC
 yAHDwWMk7exw1dRqbPOZ393h8OA9veCBDFcjSQIEYwQK7j9edMDGZX3BcAnCoV31jQ7XYax961G
 IvgiLidfWkPKrMZi8bKv68Za5w8Pty4=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ec229 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: WXPympqLYScriNOUmVFXMSX4XopjsxqJ
X-Proofpoint-GUID: WXPympqLYScriNOUmVFXMSX4XopjsxqJ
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

