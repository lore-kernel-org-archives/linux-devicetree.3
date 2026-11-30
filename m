Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073824;
	b=IMZuQfx1dGN/DzuR7ETr8e9zJaB3Y528RedeR187atot2W/3hZmcW4nhpVVUO5s2w9lh
	 s+H37c1zxxrCedPFK4WSR5HKT6YCYsoYuPiBYB4YYnFTemfdJRh+xtDXSfHvlVVnUK6Pv
	 SeLUeD9iGD4XQ8+pSpG6U2pghDPnqvNo0fiW9Vgtu/9HsF/PDOWjfogZH0O9XYynRRySk
	 r2rDN9Y/g4FJmjvs98jAxJRBYI6Bg4zJylKQRt8m1iEEiQsypDHzb0hxKJwyPhfHPCrAt
	 oJWtq8TdsNoDDbx9IvjmyqBbNfGxr6GmdKbBUBwZTj2gfOsjh4lXp5AqsYij/G+IZsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OJ/t3yJRSO/I8Krm7cGvb9xURXfceDUgpjT74EYPghA=;
	b=1Ym1A6pZfWwnOHpOLPh9yeyn1WGWYdhu8FV4HjyE+U0KPINSsyXVQ1CiiQGcvDJumWja
	 zhj+4Y8xtnSVPpT7uBXO4vH0Q+KgZIx050n9+JWOUWTzic+o7c3iD3W9QkW7o0bYRtFe7
	 Gdo+2eWO8IYjW0Im92iZ2ClfCedBGwqPU6mho7DtWjsXNOvIlFdozV5RAV49WkgV7vxAN
	 FbbhDyoDcrD4Ec5ocVvZrT3mSkdwmMbolcAWV4PPFaG3SzPbpWQeCkhfpvrZau4/4iz+C
	 2YeWrodKuN85lun769ulUKHIJSDJTWFMucEuGczfC1l9pnr0RwRUix0XZO01osFikFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIEmpOW7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXrcLQfj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A832E60A2600
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A832E60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIEmpOW7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXrcLQfj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQAhW4082901
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=OJ/t3yJRSO/
	I8Krm7cGvb9xURXfceDUgpjT74EYPghA=; b=IIEmpOW7h2wFnAN7YzuTh74sNIK
	JNynQz0sLDR+uArbpPLWb8NyM1bP2byX/GdblwRdMPT7RyE0Bw4QKoECW+sComTH
	gjPkNWC4mgC9YVTGPWoiTtNvqk7RC3e5p4ps+mZRh4cjt40BW0EuGS42Rb7ceR9J
	RGwqXrxmybEAJoYCB6DVW16somQGhCnAv7PYP25XohNBfA8rTknHEo0XeK90Wcwi
	GAPFKFMZUn6qiJvsAY0SVxz4jNriuhsl/sQryRWkGI5M8PM09tOAk5AbNZYNKcWE
	lrtywTPhMUbLH5IZTWaO47sfXQ1lsh/qjX86AjUAxfzZVh4RNyFgGM9fg/A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98uda8ma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f26dd2165so2631733885a.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073822; x=1796678622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJ/t3yJRSO/I8Krm7cGvb9xURXfceDUgpjT74EYPghA=;
        b=PXrcLQfjcDMgFzytaABgcWPgoTIgkggZgYxlNTro+Exlqwcxa48WN/q0UyqxtW7wI3
         wTQnHujs9w//7xlY8/v03S3S3u7vYMT2/iL48fGuJvNc6kHB9w7MgQ6YFcOKXvkF2jO5
         Fm4Jyj1CfOB4J6bu8bpSS/Lpsr+3WP8ZoFqgIuwEX2allEbotGyRvXc0Jq+BmEFnc86F
         zIcmpVcG6fF8VIZZCK5IsaD6+ZAv/Zki5XSQR/tHlscTHEGkxiiH1IoifooVKzs07wCr
         3HiaXgsYyAdJvgsDnrhzQnjDejkDDXzskJ1IMfmazXnC0h4vBJ+5zCfNXDhyv1KMZqDE
         +iWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073822; x=1796678622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJ/t3yJRSO/I8Krm7cGvb9xURXfceDUgpjT74EYPghA=;
        b=Zq6FI6x/LgObknpRcJKiAQsCkKXzr+5DnOdTcTe7gEW0oR8YZUegt7OnT1awTnRIbm
         Fl7Z3aj9qrHso9TniFjTXg7b0QBWNP0MNSaRgqSu7nT1kY5hsUpKPyQDW6ytWojw/FDm
         5vbzBy1KJZmeri1nxkIDI8q3x15+HCZgD2SfzOmO3pyl3xkTeGUZLQ0nLuTwpfnMCxgD
         W0cFxjihfB0MfM5ISEGnpamPWVGLxafycEOO1Gnrgez7NVMMdvLMlSAavMPJsO5/hOGu
         ElhbgYyCIg6ZvCxwBYgpux1Gtj7zWhw26b0jvJT2POgxlkvWZFAAMcyjSzQ3QbsYBeNY
         iW4w==
X-Forwarded-Encrypted: i=1; AL+hErGVXDU95ydcvpktNVXArtRbaUEeFen9f/j82z7QkR0aLPNeJqc6a0jVbQag1Pfd6JZ6svtWQ8SXJ9Mj@vger.kernel.org
X-Gm-Message-State: APuU4Z+2K4M7/GnuzmPCHCclnkCijb40v7BVIPzEr03PAgsm8/uHi7Tt
	zXyPYGQswzRqmup41wsG7vHv/Il+V1tC1eRDL20D5OTNL6qRD13ujFrAHiqg+ZaaXDm8HpbPNdu
	l5Y8dD1fnoO9jzs94LjhfCl4B/2azOWkH1PAfs5pFEjYur2HDaRF/CsmRPu5KnFG2
X-Gm-Gg: AZFdTZfR8pGwqF0ZZRsBEURkcc91LnjAspKA4OYwtT/tpc5lHhREEaqPKnb0OGy0F0w
	EMk0qGcZQbaKJzYnMQO+Iz0EQaxDZVucXQaY1yKBr9O0s3b50jhMTucXWrROzJzGgDzm97l3Sog
	7WjyqdM3jQGBiYNxlZEUcBgkOGe7SgSDYF253KmmqV1jpkD72vLih4SxFYPGKFZk3eC+Esilzta
	74R+C6cqen5ddgAg+eJt6cmNTy4efqlN6kMrQDzxVV/PaLjnVs8C/52XsvzKPFyBbSZKue9oAbw
	6ym0WcwFLAYGkd/v18Dy2fo8FyEN4DaNCpLfSXGZOpYhh6sj52uPxwMEi6kh11sFtT4t2sGSmt8
	yJGUoqPvEY5PzbJWJ8s4piHYcjcwCLkLvAvHQ+eP203zDbHX8JYzb60HPnOy8j/qb
X-Received: by 2002:a05:620a:4453:b0:93e:c12c:fbba with SMTP id af79cd13be357-949bab47df4mr6359672085a.71.1796073822037;
        Mon, 30 Nov 2026 13:23:42 -0800 (PST)
X-Received: by 2002:a05:620a:4453:b0:93e:c12c:fbba with SMTP id af79cd13be357-949bab47df4mr6359663885a.71.1796073821479;
        Mon, 30 Nov 2026 13:23:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:39 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Mon, 30 Nov 2026 21:22:51 +0000
Message-ID: <20261130212258.7376-18-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX7PHbq08HbEi2
 CdZlNJ+fN9Tb4DsQgfacBn5/VOVt1lOYuFDY8svnNh+d/NIkTH9Yej0MA+OubKVeQKdjnCR8aCn
 Iuu6dLeKwMM64wdGsJYjwVRWnqoOsl0=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0de95f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+Ty0hk/FBFMD
 eWp8bzNyqJRauf3GGQcak0oaEXodZ/MsfVISOYBeMSm4w2GEQjQDbbphrppnM0ASZVn632i1XIN
 uJb6or8GZD3/TYvC1kkSo+xolfLWjnE1GhSxMQ7k7YiAME2fZoPKcSiTvbMGoSDtreMAnIOdhsE
 y021FEbwThEBlmk2bKFPwHi1ob3FBKFDSLgJ3hpxLfSP8rY4sd92uKfoDyxqcnrZZjevoKeIcE7
 XyDxd5cwn46ha/DaOMoOB3kLejXNP/dwM9aeMfT3pCuriinNEwrBHkLchMTEa95BVX5XKf4qxwa
 aytQAMDlKUvfyh1YCnsEdlmu8GLO7tUyHcRLSSFcAkc556xDOoXNUC9YAapch5V8gqNvhBHxL6c
 1Nq+7epx3hX0d1fhUWCDkH5exTNWpWk7HxKH3I4/HYSm8lLy/G3qp0/zVXSpJb2XQ5XK+hkis1n
 sqDwVlVN4pTWrBH6cog==
X-Proofpoint-GUID: vAX8fQ_6jqlU5RAN0hIyHpopTi6HM4Xr
X-Proofpoint-ORIG-GUID: vAX8fQ_6jqlU5RAN0hIyHpopTi6HM4Xr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

With multi_direction_codecs the speaker protection VI subgraph is
opened with the playback stream's parameters, but the VI module and its
codec DMA source always run at 8 kHz and 32 bits.

Use those for the VI module and the codec DMA source in its subgraph,
and keep the channel count, which follows the number of speakers.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 436d33ea568e..97d8585a287b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2084,12 +2084,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
 	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
 }
 
+static bool audioreach_sg_contains_sp_vi(const struct audioreach_sub_graph *sg)
+{
+	const struct audioreach_container *c;
+	const struct audioreach_module *m;
+
+	if (!sg)
+		return false;
+
+	list_for_each_entry(c, &sg->container_list, node)
+		list_for_each_entry(m, &c->modules_list, node)
+			if (m->module_id == MODULE_ID_SPEAKER_PROTECTION_VI)
+				return true;
+
+	return false;
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
 {
+	struct audioreach_module_config sp_vi_cfg;
 	int rc;
 
+	/* The VI module and its codec DMA source always run at 8 kHz, S32_LE */
+	if (module->module_id == MODULE_ID_SPEAKER_PROTECTION_VI ||
+	    (module->module_id == MODULE_ID_CODEC_DMA_SOURCE &&
+	     audioreach_sg_contains_sp_vi(module->container ?
+					  module->container->sub_graph : NULL))) {
+		sp_vi_cfg = *cfg;
+		sp_vi_cfg.sample_rate = 8000;
+		sp_vi_cfg.bit_width = 32;
+		sp_vi_cfg.bits_per_sample = 32;
+		cfg = &sp_vi_cfg;
+	}
+
 	switch (module->module_id) {
 	case MODULE_ID_DATA_LOGGING:
 		rc = audioreach_module_enable(graph, module, true);
-- 
2.53.0

