Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383910;
	b=rmgeBNpx8/oeYPU44MimBhkd12VVce6pVLZSrynbWuvYXRfExGKc2O78TplxK78YZ5YK
	 gTzqNRu+rioZKjCrc0JehcvMwMaPyIxSGTRJDfmAZuceU3HgFWZ1ETOsX40qQlaOavOo0
	 01epopidqFoCBktphOtTfRCYAXoVv+HyN9X5JYSz/Ak33wcNmOJYHz0X8QKFxc5vh1Hjb
	 6OFtWRhHx7Kww0aFro2A+LspSsYpv4QEVKJpvLbpuvRjpC+LwbW3/8FNFM7XCWbC/27gU
	 /Bj5teid1JucTQ0sPEryl/e5LE6IJ1hFUv1Ageq4BSCFXKcAUdWNohopI1S3u4H8jMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
	b=qjCTRqx/N0yEK8iHlJGrGXQXiPSEx4aQB6wmWtVmFL2660utLIjlGNVL6OzM2RszGn4/
	 rga9cdwTducsoC9TS3tNki/KmHzUT9aqa0jctWSWoDgZVoFrr5Eln2t+gPM93W0IM6c/Q
	 gpycQNmghJNsZseYy+va3emPuprMnQUVYR2i0i6wcz19FB56rEIQIzDz5Vpfs1rCeK+OR
	 60rsUq6VEx6V39Twxz+nHJ4Kx4ITq6ytNq22DCxhNgVR2M6wQMWD3voNg4DiduOVhlFfX
	 COU7tgXe13cT2RAc9YffuEysfsw16LSI6dZeotg/KDqb7wKE4bc18ZtstfZjooUc1pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LyiSYpv/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkSYNJTc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C97E60A6F4F
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C97E60A6F4F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LyiSYpv/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkSYNJTc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BI7Pf2756529
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:31:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Y40gGs9NnNb
	34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=; b=LyiSYpv/fZevDIo88div6VcOfCW
	CwnxNBbNSayMxthZ1IIBzXv6TmleYT3LIuyN8v3DkvwnDIVptS78KjPYiMi1o+i6
	VDlJ/xt57AzRx3LV5cKco/dieK0NNyJizH0FWtDRet7j7w9hqm+787iCBlSpamyv
	v7FrVuO6XTOwaLRh+dV78EXZUUu1tB9o674ZZa2O3tM+So2DQHrcjvuSDXmFYcCN
	buYzwOKGYXWk0Pz5JNjTlRT0R2qTIfpjItfm0UCoxXCCcYQPCWoDbfCS5YlZJeD0
	z0Tih4uaH0voTj51ANyJ2i0cuifubYOoEsDg3MWiFu9pTyJ2yKjoVzTSI4A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r13cv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:31:49 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so615077241.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383908; x=1796988708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
        b=KkSYNJTcR2DE2iVSiKFc8mZkDLuPWBha5uMY/x2FOHchQ/LstiaAcP0WUKT2YdT5Qr
         7VJ2qPrD5DwosabdH9Vvsib83LDFryzRy9pUz9d7wuLHilsPIXIO2UuYCMifsBfeoB4Z
         OF4IbAXl8+Dz7Oxiy/ybZ0OrZ4cdNqcIOhw67wjNV4jaquVBlLhXFoJdzgLCZelfRq1Q
         6bCLN7qAGPkrKF51344uxKfUqJ1u/M40zB0IXShbnZbtQPpLsk2VRLG0KRykh2lmW0s9
         Hzfi8AZoe2cGJqqukx/0jrxxgkVh0JkZoejSkf9CsadxHu2r8kMT1BwLiAQBPLif26bq
         khWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383908; x=1796988708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
        b=xLKRfcQGu5emKzx/yiO8yA5W0pykHs15nDXTQ5i+x6VNCXqefnNBkTzMwn5+0Fbbqp
         2E4WSpW91o8tllkwqnCvVYFDFqNCwktoh6Ielm4VNMGICfg5uxhp8B9W6YcIZjUe3Qyj
         /+by0iGVMwUw54xE0Ve4xntaabXI83r/HaE3ywvhhh2+N7rqFBs6DG/6qm7YcNgUlDjS
         1i7+vnHrSD+eUVsIFY5hWO5bxEm0ydOXlsIZikL4fg7eJLrIdWDXegee+K3Pqaf2iW/+
         OW57AvwFiTVOSocS2Bm9YCEed/b2nZ/n3tf2C5Cs8hK5R4urZwZpCrw1/NFAEmv4nlab
         UMdA==
X-Forwarded-Encrypted: i=1; AL+hErEZv469Ld0sxvG2mnhVOVOW6l0IRE8leBDTe+zlvhhTDWENBlfwrI4NvwoZMv4X/hkR/jiQ2FpDi+6n@vger.kernel.org
X-Gm-Message-State: APuU4Z8SUx4BapWNV7e6zsgvLz7dLKaKVQE4s9Vk4z3rlQFTqhoFS73L
	9li/Ddzyqf7FvpHeKakU1RmeoCRaLYJ2EKDuQoHSLXSzivcPVC3fhU1qQq2Y+yCyvVRMthBUgDL
	s89dNzWqfrXkdDq7QWf0J/Ra+daVRWRU+Mcc+6DhBKDYGki5itQMY8V1HbMjUldMs
X-Gm-Gg: AZFdTZeeXwjdrm/wTg4sg+ph4t1CFg/97AKzu93kjNkvasmzOzewelfIA0cQJOBXsH3
	Plx00XJxnN1OcgMNfvMjHkPc/zqyvRWSPHpmxaHh4iehM00BtDYy/cFN3d+baVFKSSMrIGwqHAT
	7h8bX5GwOKcQiviTPhd1YIQvM+tVETLQs72T/f9n1wXR6iG2xnqJtoJc7zhqBGzinnnhvC/Dufe
	YRxUwOhfK459ZLy5iF8qDZvVS3ayy2bbS3qFpvEmDuui/S6epwrPoMqgzs/3SMcT4SbMXV+vuB/
	JoPgu484xIYaZ6DoqPJ1+9NQYECqkptLQmug25MtMQOnht5fGxQDzDrrYL8rkrfu7WmeIlDI4eV
	/MRYFs94D6YDcW9L/DfFdvh/V6K2uIkrQ+FLzrcK2PbgAL8a3I86zImu/5MIAnNhE
X-Received: by 2002:a05:6102:2ad0:b0:7c3:9982:67d7 with SMTP id ada2fe7eead31-7daec7a551bmr1387678137.16.1796383908525;
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
X-Received: by 2002:a05:6102:2ad0:b0:7c3:9982:67d7 with SMTP id ada2fe7eead31-7daec7a551bmr1387634137.16.1796383908092;
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:47 -0800 (PST)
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
Subject: [PATCH v5 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Fri,  4 Dec 2026 11:30:53 +0000
Message-ID: <20261204113101.1141644-18-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9hQDSQ0DkW+J
 dD5ULgcsztmQUm0v5xWGPmh6DJMVn0ZvcSbd8oxqJIi61gPvPDVr8Me0tb5WN4Nfs1XwzPWgkS4
 YsB0d5aDIP4cGzlQa2IvFM5IgCsMDgY2juhMk4bGa3wd9ny2rA9O0+Csha/WhZ3CBJ2fhpT06j0
 jTY0eoQzdCr4TUrNLz8kvlfvJXrXPsO+NJWYp1/fJ7Uv+8JelywU6o/qqmMYHR9wPvqLEmqQjA6
 iQCwQ0yUr9v/brfBrhRULbjXhtwfgbTvk7GA6z8vBEpwpE2+AGedDDGqrjQ5ZG5SEYGLmDkGJGx
 o3f7ZtGuwTy5ZUvDEXTrvsaRHVOwcTBO5fAzkX6RFKkg8GWCBRfXzXvr/CSUK4hM7KRSJH5g1nU
 a0qEwayhI9bsXsmvEGKAotRRBzj4KzSqzmjnMVIookH5iAI0dGpfX2Jkv0KlI8lyS0df6bB0fqJ
 cx/FxjeZSBQvr0Lfq6w==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12a4a5 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: 9w0tiOE5m2AW80zmzuTgMnhtVzcfGC7h
X-Proofpoint-GUID: 9w0tiOE5m2AW80zmzuTgMnhtVzcfGC7h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+w4YZRC6dPAF
 bJiflaj3/bZY3bcykvaf6t2HaFaawpgHPVtk95oFG5yhZ/9+jS01rRRfSlZvQGNh+kGdeUI8euV
 aJ8ZLxP5XvA/6lxE5CNRPpOA8QgqW24=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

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
index fd803d6ceccd..d1f6cd2b6635 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2064,12 +2064,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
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

