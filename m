Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408263;
	b=zlUEugFACubbxCVJ1N2KGmQqcykScmOKBzucWro4nK55244sz0pGsFrQad3EtXzulHdA
	 5RmzfAwSE1GyNugtiv5UK8wXnX5ilncdv9EL4+g6y8x029U72sjGqEk0PKlSsY+Dp30x1
	 4cXubfIA9LB5uz0uPyxkM6BVBeDWo96rE4IAbaFrHNk0OddhKrjqUwJfaXy+A/JzTAvMk
	 pjKuJ1mJSMhxgneA2nt/Por5+spE5rJ7kJPyY8xENZbVOgTdWo+G76+gA+BAK+vnvj1KU
	 Fpel4s5IRE2DFfcq5uDUvONJQDo/3wDwajqN4pCgYc+MLAqsSQO35fb5Q1B59GzyYwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
	b=qzuEdI9CQCQrQbJre7HKprUPMPEsYTJIgt1crUGyHGw31jgxwmOPDj96M/LI8skb7jDV
	 QSN5ddYbJ1u0BH3ErOuSp3idzZJPC938SGi7P30JyVuj9jZ/JhK79NWcXS8dsNw/j4vjr
	 +x5DzYisygbA9kEiSYSU2o4M7KGGIW+6+WdssZjF0OyUcboWoHPiPLhG/ykLi4cOZElIo
	 Tp4ImAgAxxoSJ3gEgSr1ZQJP2BSudtlIWSzOTLfB+/gTG6c4op5aUCjqLU1y+QWXz+mJx
	 /DcMvS4pSWvmUWpIHhPRxS2thLJJoFTe0mxqbH42z0o61LzUtud5p6qEoCrPF7KJiIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkbtuPBe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CDF606C052
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CDF606C052
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkbtuPBe
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG83RT52956668
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JuorYAq5Coo
	e7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=; b=j2xaxioiWjMWmGEekMMEPmBNOyy
	ifWGNjUTX4JP3uS1PXshp2mDcYlq2Q665weYy8sGOplz4mSCPVdPp1h92vi0/vVD
	uTvn0XuGx1kr5UQrn5f/YcOYdX2FLliWjuFLBDUWQQ9paaKVKPQTM/wS4Zb73fgI
	4D3kcanD1dlCWJe4085tk9BWNmFy1/UY0sl/zG7IGerYMSC2Fba6tLB2tZTDzoSw
	qQXQGawXTsgFCnsIPH8tqifEpV07kmZ2svFjUujyUCkADgltaStBftGcgJdpGxzT
	12Bv5oMfJP+gPz/Ybv4JtO50dtQZvnnKXMldBPyTHeOCWKSMwSRnsJVKqmA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bxq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:22 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f047fc136cso557510e0c.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408262; x=1798013062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=PkbtuPBerCPbLd0Vz5qco+8gUA65gWS26myQTbv+hutcTc/XanNagv0ND5Wc/ugESE
         nb+74Zkb+Jb/W+1cGt30aYvGN7CA4zWfI2kORkc6U6nsaeO9cmR6dpeKQ9Hdxfi25Fwz
         FJHU8E48yYcwaGtPovlI21Ig5b5FN/IKDvdxiCEZvLQf+FtMNhbJ92sjiUgfeMry2Vvm
         65zvkYOs6pLOevYxzzj87dmfnFIPtqyHVxZjCDrsMqhWZ9z4F9pi7MUKtiHUa0qN+tJ5
         Vwq6PX8u3hkNVMjaJNs7+RTTVC7wzJprehBSf/+89t85B5wXKqBwoNAu3jASOC5zCQHi
         8TQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408262; x=1798013062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=x7O+y/semF57qQHsn0ijWMgvbrGlVwI8WepO0wR4Og1EKwT3eN5W1qqM3rW9rU4LGE
         iMX0d10mCwiYizsaVHdapjsjqNq+qh1NgjLeDDUFccecKv+hdItDDSt+2fwWNybkSPIZ
         bCWExO/62ygJP2w8rGiyl4OtHp4PK4zlcQcddDW93kEWqqLOBICQicsGjthBkoVffG9S
         PZqDTaoqC7lPjYaBiPXn7r6ua73hZZihakq+ugj3+1acBDjvlmBB+QyeaONPlGzZH1W2
         XNpwPnFJyZX0yd+/Iy9DaY25Ju73yPK+n7by4EZs7vUMG4HFR8vlzmUNJ4Wig38lCYHg
         3YwA==
X-Forwarded-Encrypted: i=1; AL+hErE/a2K/hn+U0dr0QDovul2Zs2xs7JE/puA8TKjEIdhjouyC4UhK5YWtGzGSMYadYpWNwUlU/K38MoC5@vger.kernel.org
X-Gm-Message-State: AB4q+uHVFJYMkc5yPpl0DXbvSBhWbz0wm/rV+cTgyTLlR4e0x1E2v2yJ
	/Ucpsdonk6p+R77y3ITRXWC5BIdLbzqgbX/73exakylCF3f9hJ8Qg2Sg8ly4g1PR51dFZhi2hbp
	EJZq/PUrSt1O+stLVzk47NreNHp7JmciwCDu5yFnGztk4FuMDRWmJG7SrnSUcciDC
X-Gm-Gg: AZFdTZdI8NypOc7IEMbpGFH4ivwj8DOd7Qfz87W4J/9Es4dn7zQOJ7RfU+YzxMvU6xT
	jlCqWkxB8rp47wfYSNvvFGog5Iu3EmhbTHTpGaGMR4eJDOPePwjgoKzcqLgmWdCrH8ywgXKSYbz
	xeS1+0OTQXGvVd6OrgxYmfT+RCQwA+fodvH1uk2MTZLqxSEtKsL8lxxz/2DHQWI89ssP1QcOaBn
	WP+TYQeMQ/zG/gQMWuiVkACgiqknhdlqdRwUo9JXz1p9i4rlJ+/donLKWmBEg5EoR9osgBN9d/l
	Z2dnL1+sAcYqKMp/xgQAoOxGJAvIPOe29MvJGNSCZcrnylKJc2IadPMk4KqEeBlalsAnJg+ldmO
	jIO24QFha8FG0QcisPcIjf0cH5sH933aQNyW725Pz7QWIQz8xJKhFyyMEolTWVoDOQmfxR92v+q
	8=
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id ada2fe7eead31-7dbd2521ca5mr521727137.10.1797408261785;
        Wed, 16 Dec 2026 00:04:21 -0800 (PST)
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id ada2fe7eead31-7dbd2521ca5mr521708137.10.1797408261286;
        Wed, 16 Dec 2026 00:04:21 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:20 -0800 (PST)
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
Subject: [PATCH v6 25/25] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Wed, 16 Dec 2026 08:03:23 +0000
Message-ID: <20261216080323.19893-26-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b224606 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=1BEd9In6Z6Z53C4sQqAA:9 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: tUV3HabFZDAbYo43qZnxITqHacQleRz5
X-Proofpoint-GUID: tUV3HabFZDAbYo43qZnxITqHacQleRz5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXw2Lfw9jf9bhr
 CpTJqf51E3P7x3mJvjdQDOvncQSNbfV/X3jVXPpn1D1rYoLOXFcOqTPmej3DQvaQEcOQK001LKK
 E4Cu3bShb0YsuGIKiEdrZqZIjGxPPsk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX4nZmpu/kU+o6
 2Wm9MRzHmjfat+mEMSkbw2kx9cTBc1KzJlbBWxSmoZOi2b0uriKscuX9t/L6FAMtLxCeii1WS68
 ndfK69PmgB+icav/H3S1U52eShFsmcAjdWGz3hhgSn19jSufoc4LirL0whsVHZBJTgI5CQ/nxXo
 YUqzygP7u+6lBk6VD3sP1FuRc184L6y0t+8+A3QCX+8NiD9e3sTnylA1uEuglL6IUGMR/Md8+nm
 Ov/bgGT98y3/C0J2rscHGM7bdqeBjoSlog5pXrJZX7qfHIfLxiG6BcePzPHOHzZtNjhUEvd0Jz9
 JVPFvgQiPtUJjXbz/+zi77rnjBILPPsO/y1IgIRIEzAfCJG7dmCcVIsuTwBFnrLnISQ3Fyx9NK+
 GQ+DX3M9HcyyOOAvS9cbzPywVGSFjzTFiLur1NCoGzndGGwA9Pw1gm8Vml7eBLR5tj2vOQLs4LH
 20NN12oQU6ISBiu+glA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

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

