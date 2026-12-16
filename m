Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408233;
	b=5E2fpRVEnlzDcBSkJ/3vETDQeMMmGJvZWuOotg1gw2tjwXrdMv/gW0BY2wAMtVig6UOp
	 +NvaGd14NbP3LQex9jdlu73/cWaRj4kYEJz8vYJtxMI5DC5+oYM819VI1eX2wX6LNseRa
	 wgu2iDaAVqfXbzKz9kxopUJHZZ6CRtSr4PFGF8PlrKCI77J472PsN8GTF1KOV6tofLTmV
	 E2cv6qZeBMIJPq9m0a1VpQSkIZHdn/C4wqiTv38+ZQ4LJoWzYfFBF7d/Lj1DsSmuS4+B4
	 M5c53ICk2KndWGIn6xoVbYhNlBVFagxqgw+maX9R4TmGT1n7RT/ZBO3hidZJ2qA8f1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408233;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
	b=tHpW8ROdW48lq5d0dcVXFpLslBjhcnJ2nVB2JWIp3P42wQTo+kSjAoMT6ngrwn8gwcPQ
	 3hB9eCNECfRFfiArg1jF4VgJIdWUVtE6oW8IOntK7QQ8/4PyF3OWzpNEYSWyEOhv5RqWs
	 RhNmYwtS84ZVteSqSok3Is35F3MltI2DkchXvBo07JpVeg2rA6AMMcbwVXtsbwQoDzYF5
	 nZ431426pKTmjj4adRe6kx/ZInK4TEXUOpPW7dtQdYGCYjYkGYngdBy3zStv/KT2LCqI2
	 XnMOwryON3lEV0iFeqEcaJVodW1WkM27UfA7k6Hj8UZ4p8nuEm8t6Tn4rq0ox9xYsDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QZT/2W1b";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB53B606A6AA
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB53B606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZT/2W1b
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG4dZC33323452
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rgfxun2Qp3i
	uRz13yFVgrN+8700CX63E0+H3JIhASQM=; b=n2rj0KVDacTYuBmIKVv+xHFzxI3
	CSx8cVhBkLC2RD/+Mf0LG8W0TO1ssz+Kud/uwOBL3JXDqU5OlhqJ6ueB5FhR2PzJ
	djoLngZC7pBEbjYGadO/VhQxYkaZ2UuYpUejP7YQ1SZiQXessvZjcFwl8376Fvt8
	NJjKDExaSx8bH+G5U3nwau6YA1bCLKVHN4EGecVWmgAVzu4EDj/7Xc/MnHFxA/Tp
	W4ZyI5S0CNXRov+i2k/1UvByUDSxLJrBVtK6WStjNSQljayJGmyx5nEyVkvWCAlF
	s50mnnN1pL6Q/VFenO5pwk3qnVCM/KLG0z9hb32nYaFkK0VaRqnchKS8NLw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bsf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:51 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01759ea54so1388208e0c.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408231; x=1798013031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
        b=QZT/2W1bX5eyHYiJEQ7SOLQv+zwCTPS6AJCLz3S4qAK2Rj7KfzwajRnHWCakDKhKgE
         XtMwmAzl/Vo3UvaL2700Ba8VaH5plTb+fSB45Wo7aggg0mF899FM+tLf/kPyg8tK/yUi
         qDh/P0Amrs2+m7H52k03w5u+pzK4+3/m+daKqiM+lf84VluGIk4dWIKCNG3PQcYL5vwS
         TC3kG7UNiOo0vgOkqYeEB+aJpYA2oWc0kCCnGnhAnYqPgZEFq8A88oeMz6Ccwe8K4VPC
         WrTLJkWXYTWhJ9ZCZZjwqyZwQz1rIX/1Gzo3DW+wB75zf0UN+fb81EUuYQSkLDT4bgeN
         ggnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408231; x=1798013031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
        b=HLZbE8MaIGxGR95PthagkGQ9xUPDEvzVKYxTgaXrtyaiTt9NM78Dgeny7+mT1/c2mF
         I436honW4LJqbULZLBCHCdsJOP8BrhYEMLvxscHIxy1QvrH4X13id7lYz6n07h3rZhTq
         dQtyStv8AiXe1c/e21c/BzPFPRrt6+uYAFWTBFVciwz6b33FPKjQ7Ef18LGng8sY9iOz
         CCsOkvBhgHRvzgZASJQGwevfz9CfUOe10DeJR89fevPB5fMLHswRLU8QzpkuuxbWKYr5
         AvBlZ/ZsRCjbBs34ObtEbP07XZXwjCJqpHX0fs7O+Ne88VtHr1SDXzI/gFuefvp4yfXe
         6cPA==
X-Forwarded-Encrypted: i=1; AL+hErGiamzKKLfP5OKBbPuCBnCe87+w9266Bk1FbhHUWG1yH5tPrhPJ8xn2t84gS+nIqaIF/xnpktRpDYta@vger.kernel.org
X-Gm-Message-State: AB4q+uEYT+gTPPkfwulqB6jjwjloKcoKjo/B1I6eu3K/0HfwrGq4/9w4
	oVgi05/ScXVmlI2lgLc5lySPXGkDx4ShAZJ3rYZEtQeVQYPHwRybw/rV2v9STJ3pVn6Hsrowkmi
	qDe6HzBGteDr412DCQ+Bid/bt68gn1KN6egUx32PamKKzxCqbrY8zINQ4wWDVOGrw
X-Gm-Gg: AZFdTZd2F9kLxU+ySkj8PKKmJVyyOOd2xT3XOX3nch31KnkRgCfk2Vg/fp4MEYVQBPc
	oxN+JwEPapvhhjbNY+Zg8nbUNbdJmSh1P3n4N2T7qPooVsG75MibivyyXVMuAZOtOQTTnD/delG
	0P1LUPGop01PezL8E9CDSuv80M4R+HK+eo8muLq83ZBe5SpahSg0UkfVVL2gsPjOIXhvEVkRAy9
	DpX9vHBWmjB9SX70nqVNJCMFahkibO0naEx30P1/73iSp/ttgMydaYA+2NvHuL4hgJYj+T9gxNK
	7ON9ROCaMC1kZC0C1QzhSbeIIklgT7qRBI/BMS6wh2R36nJiJtEq/54fPMnvwRE8YRJX3K4SJaN
	2vMkGsZ5MJEj8FUfFSYFT5zhmGVOvQ4q9SBE2eb1SkdPGgO5TvGuuf7BWB8yM1D3RCGyohOhXNB
	g=
X-Received: by 2002:a05:6102:8098:b0:7db:28b7:b059 with SMTP id ada2fe7eead31-7dbd22f27ddmr284090137.10.1797408231113;
        Wed, 16 Dec 2026 00:03:51 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7db:28b7:b059 with SMTP id ada2fe7eead31-7dbd22f27ddmr284077137.10.1797408230663;
        Wed, 16 Dec 2026 00:03:50 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:49 -0800 (PST)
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 05/25] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Wed, 16 Dec 2026 08:03:03 +0000
Message-ID: <20261216080323.19893-6-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245e7 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: u9MfGkT2XK5rasNywkNdkttc4W0navCC
X-Proofpoint-GUID: u9MfGkT2XK5rasNywkNdkttc4W0navCC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXwancSdPV+CiT
 kjNX844Gj+hfJAO6b4fD+PbwNNHwRFaPckCvItUFpAXadOvL50K6brPDM+QRBGqsoMNxjzQCiTm
 iyCaB+pgcopnEkwSQTiqrv+Rf9m4PTo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX8YoqcB0ZuE/j
 MGTMS+7lsEuYERVJqaR2vfNtFKnBKCcun/QPVg0+yWngHVFocHFQ7x7nZePFHFUMiEPfDKJoXuB
 1RXQD5wtA4VwjKaRxTGxCx7QjHMFsxMwko0PfuWSetY1XFTE8ryFfTGiHdif6Z19WzujSSMPM5w
 8R45BCdpPp/1NDtHxOXbEAd58k4X4zsUlkbix0FuKDXNS98cfb9usZopgwL/eBQSy9jXPBGy4k5
 PQgwAPsOKDQrM03i3k7ajCygpt3DpCviJ2L3JAT2XVn0ZzQ02WQurc/aTKwF+QXxrt9DoC/wWnX
 TWVbhVXkMKBAJUirK9glr1ppuoGN6EO81s9bpZt/Xt8CFPMRDtFDcqXF110pLj3nFaKuBQvvMOn
 nNsE8dhdjvrExSVIAhOeI8af6DWIuak44RKJM4mxTOdu2Xw/Ur731O0e9779CE+2Q620delw+mD
 gwPiGiy6v6okdv8dwyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

