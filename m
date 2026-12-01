Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129293;
	b=eTitc3RscJpYvgoiizR6HKzDPZ95BmizGbU0UlWVPe4aFDPjmGfAQDr2TOYN6zWJ7SgT
	 CoS2DjEvPJNeEXR4/Up6zWsz4UA9ldAHMCkwaNi2p7nVof1iwFkT453GAto801CH9/gUD
	 vR1r3mHNT/CcgRSCnm1ajjcUwB1I926DUmZcRU4smRSbr2PruSei+G6/PxB/pIzjgZok6
	 3HXn6g+oH0LfWWyFVFW6AUFiyBKlAWMK1CgpcBtqMnbCfDfVnzbLgjvI0JeKTtTN/VKfY
	 qVW8NuQPnq5QdXChAp7K4ZJu3Z4YfQ06NIgImFmwK2120FRSgWYk2SHab1cI5MDyuVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
	b=MRhqAPJsl8ecqsP+qg4SMLtV7mjcRSE/tygafVILq0ZgeCTLfTiHsyQLtF1PeXbLyIlj
	 hLKTdYgtG7AgrnogCI7oFwmLF3DAlR1cruUOssUz2PCDOye35dqtnAKzvgCLxrevh6x7S
	 7ug2XIOQBE2NJDkKYxz/hGOngGW2QBhPtw8UX7j6zLwuarlO2XRPrsoWhbQVWpvUrhVsm
	 PPLX9j8xOf7O1YwT1crALMJC8Ws/tY1htFA9MUp+dUvedF7Vvh25zuQTyc6PgmeHVSVw4
	 IoRTHkIIMNls809TE9TZAUa6JPBgm+aLmj1m0Wj/p30KACW1pEbUc52PIMlfrws1RpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VZ1/pRQJ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLsPiF3p;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D20B606A6AD
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D20B606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZ1/pRQJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLsPiF3p
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQAWX1722911
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=VZ1/pRQJjyApxuir+vzsaAoVRBh
	dTqgUDEL855WeWwUjkT1UjP5ANWFOO0odHD+wE+u7rCJiqKBqgUBLa/Lwima7Itr
	JYryY/LSDdTh6PWF14uyTywOg/IL6doJRqE1zyGIVX53LdKEsRxpKA6wtFKxt+5i
	nzuXl/FN3+gx2hTcn3OnvudL2Ry23/M+ixC1sO6fr9ShSWTfeM380l0MTfQE3XK+
	2cqUPNdRppRy6sVzSItxoNSZbMbT9Ay8F3CqA0gsUdMzW88t5GHMADKtcbpKrC9D
	VHqVJbleSOHWMqTIaOFeoXhJbj53845jBBeGSOoFBzLOEkKHiS/q9Zm2ASw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhfm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:48:11 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so2007499685a.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129291; x=1796734091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=hLsPiF3py3wL9cqoiP1H+SRL81IHpYA0Qr42nh9B2eMRA/Dcg2PlaVA6lQ55AO1w7G
         tc/GyCjGyv72QYFTfeAYmsVHIoKTwxwrmQWapnmPJDXJueZ93GI4rWzGJggveTA9jLOL
         Qls5YbzqdeUvZY8O6wgz0mFsgeLbB+tNqFGVs2PcKWOg7sCfvumnh2yu9Y0Enf0WCzmU
         8XgS+vGmx7GuLt4C1VW5zTfu/Jujv2PrVWjnOQDgo9NRdLFGISjDt+mpusuWq/A0/HO2
         aNpWF55s4nXgtWW3y1g7aokLM8pgg7FmAOBweVo1ScIfJB9MzFIB9QnJ7cqYfkle0xaN
         BfNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129291; x=1796734091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=b7TpKo+kLfL/u/ef5PcJey8ybgc0BA6M3DyguPb3+AKiyulVFCbGsG5ix923bmOfUL
         5xd70DU3/GPcFdTYtFnGWwz4nBRepnixLP158oWguRSdnMVq+RZaWEmsOhX8tnD6opp/
         eajANJTC5iXr310QOPjRLaZFdc8hsMfViQDgQNkKgAoTa7Ia4wX8bu5seT8ufdOBzW/u
         NItgijWReyxET6DneoU9OTZalxvftFuozvBfpdOMOWYopWNdfoemLUV2qpAtl/n7ItZR
         RnqPwJ74UUX2RtDiAwwcCm8F+hTSp3M4Lk/ZfjA7KDjliQh85z8aWnR2IhepQmhjYAHO
         L17A==
X-Forwarded-Encrypted: i=1; AL+hErG5hnwtiyjOODnTIp2uwPhhS4zHbTVl2zhzouIQne5A9ehOOvPHPc2XqzOjfsUgORBm52W+VrXhVwUP@vger.kernel.org
X-Gm-Message-State: APuU4Z87g4rjRcrOJxNPCV599ZE/aSk1gWDfHC9a+VNOln9QWqtdAMZt
	PnmH3bsZY/qnknPrLQ9ady+FSIg9udn8E1JQpJASPYPJL43k8vhQ/M09W+mtO3nIpccLXSBYIrB
	oPvWH6w0MCo4jDbbkRsqM4hHIwIYtjBCTxlUJBuesQEE2KV4KolzPUooOdgojOf4T
X-Gm-Gg: AZFdTZcn5rA9Zu5bonyc4jjkMpD0ltN81aLpuxG0v9nbk4RnB7qMJocrNEFrOxWf6jW
	gjMOeBIplEwDhW268pEtDULP1dPBVvnSfN5E1IA3uBcHwwlvt6BSxMYSO0R2DbgeNJlt8eQaLag
	SxjB4Il8lY6rn52UVWwDikcEruHkYZSK+3RAeKRBRzLlskMfL/HKjfXV4j7/QnMATumD6hvMNE6
	jJG65MUEM1eqtOv0sBp35/s4OxSBojXi4ooiS9D/QsNP1GmfwO56WhGa5nYjST1BrDAp6EX26sF
	CallBOKvHd6Om1HrLU2fom4xfEoX/z2gNriEWrszgdkmZBVIz1YmzpREU/9QV51iX0ERE6aUmGR
	FdtcCgWj5IGbIouSZpZeuIpXna9yFrd9PtSpsb9OWRZnNvuHmkr+5kwRoXSKt2LU5
X-Received: by 2002:a05:620a:7118:b0:93e:c12c:43ff with SMTP id af79cd13be357-949bac8120fmr6578144785a.76.1796129290596;
        Tue, 01 Dec 2026 04:48:10 -0800 (PST)
X-Received: by 2002:a05:620a:7118:b0:93e:c12c:43ff with SMTP id af79cd13be357-949bac8120fmr6578141385a.76.1796129290153;
        Tue, 01 Dec 2026 04:48:10 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:09 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Tue,  1 Dec 2026 12:47:32 +0000
Message-ID: <20261201124753.196748-4-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: dbgHiTjYwgZdo8J2JsdRq-uTZdDiUQSe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX0xbomSfQj5ds
 vxC2Q73BMDA8XSvBclxXCNgPKCQeIhxVAEqluwS/8zSqWNbmvl2hMj6MlHjnGw/qxYhzehmLjF3
 o9Cj68YF59rS+BgNYH2OuLR1DgJd/fCE451xsDtjkYmXRz/EOpUfJyyUtg5hK++YSyyvCZ6fNBq
 MTVftULho7Vd8liQqYGD4BGiv83YDOt3mRzHGd+NO0OtTwTCrHgEWFka5skoBktwhNc4PAOyoVf
 wmNx4tt3GbFPl6LnR4DLiplhA6/XJpZAat8fe7di/tnvJK9/eurqdZAkYTDv7NUxbVwAwJ/YP3v
 VwD4voAkLIUz/ln5fZGrHXtmqUpwjIwLDA6Y84kbquJpSI301KuWKHZlLxq32N65eKLwKIOiyyj
 N+jkWv68UCdTHUHSZ5pYbBsWWGTq0+fn/HNIA6uVM3Ryi17zce/agTWkBcnjqxGCH7EPTej/Z3f
 nsEjL0YPHcZVlqFytKA==
X-Proofpoint-ORIG-GUID: dbgHiTjYwgZdo8J2JsdRq-uTZdDiUQSe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwMtMrxItedu+
 JlgxxBEGe435FFbHYdbxQHd3q67YaBWc1owrASd1MWliSW7LIMZEf49mfyv2WdUyN39sQvE4k90
 2qxLv19k9DRc71/+C8OtlcqMSFqYENM=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec20b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa7..8224f12d0fb1 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

