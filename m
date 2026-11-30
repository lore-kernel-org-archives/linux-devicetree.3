Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073830;
	b=jA1uTQ/fvf3h7nh1k+2c4DPeaxsHNa0LyELjRkTiQReeJT5h3odQHC4u+TDgO10tv3a4
	 mJ7zByLQmcPoUn0LPIT1WdKk8GOqMZONtI4Hha47IdNV9zuE8W5lKPTKcM0KlMty9RmCM
	 CInZT0lfj0vBfuvh6kCDMxtTt39w9ki0Z/2L317SoSg2VTY07ju2XHdsbfRudxA67WQqc
	 teLd1LDVaLEGjzvLnS2EgwXzwezB23PUOpMdvYROsTXONOsO6TEPCG3pzIscPnWVNVPdn
	 D4dWExgISu9vziZV/O3z9mg+hL1uic0CW9kY9l1zt6xgqV4lcmWMm60Q4RJJLW1NxKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
	b=rsa+tToKliBjS4sOlyVjf6q+AZv91JhfKUu9rsMlVFuCaBR3IyItM0kB61ujVAOA3Ddi
	 Tbfr/NAt6nbbr/IgDroH25HaQn0tbxp0UdiSO3S7Hg9pdjq3Ryori1/NDCLpxy8lZMEO2
	 IRLnKTQk2rxu+5MHACigACV3wsXZQmxrxY+rjKFEycWVbxuaheLXO3rz6n/oskesSo+Zk
	 8+rzm61G6qFIrClZavHNcy0SFYv1wPA82ZGY19g84JtjFbPXi7dVSHd8cp1ZOvRzHABLX
	 TvGt4U98mBvYyRdm4XFi9KcHnUxPVGcCyIFD3FOfmLjQiFSzqeEqsy6ZYpw8Xm8FzEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MeZnCiRU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f2Z6BQ4V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7364C60A2628
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7364C60A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MeZnCiRU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f2Z6BQ4V
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQYCi487369
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=wgX1SDVgjT+
	JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=; b=MeZnCiRUnJJD4nP+NeCgOkubiLl
	p1i3wrrP9IRBn9uyecXr7YJHNd3hLfNV5SL7ufJjud6MLYt8I+qL274c+4fObXoB
	1EWd/gf/j0M0KlHZQWZn3GjKaL3vELHJ+RQxeYpuBfzknZG/QtY6fnt7NMe3j4Nu
	21kr7nfXQGYpFFfWCZVXzcDpg4q84Kf+pvvfKzS7+1jTX9YozDCwolu1pleOf8DO
	Oeq6bEcmR2jSI9TIVBIVMPLUDCa9Zcf3IVq3DLe7wwnTr3sdSMIV89cIKtXiY9vV
	V2pEqOapqJoS8BmDNmB60I6sxwsPRlgZOeVSVjLPXpc5vntlPVlLTUoyJ/Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyjf5y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:49 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so2363346485a.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073828; x=1796678628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=f2Z6BQ4VKQF7bH0pG+X8pfWOmjipKAiuYmZMXGRgkM0f1tUsHmq3B+z4LdrZd30aCk
         rXQcdahmd1/yTxh3floWDyn3yaiqBmG7Ft6nkQVGojEfthh14Htjs4I6ySKnS0p2IYsW
         Ua+TVAbjY1Dr9YH6Bmg0+MdJ46L1VMdKYcONjhIaYz0hTYjUvteUlGZm8IVr4b2gqdaR
         bWSte4pbwpmoWuYwYDfs+fkFMO+rWd8ntlBd3gTnJ+9kI42j92NpB5BPBbQxuqZRTu1P
         KyBlyVr6Oze1wlzouXMfLhCoTa9uGuMa2gDjXFxKPifa98Z1zq0B4iFcW1rbCkH5GFRr
         5dbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073828; x=1796678628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=vu83MOyRcs1XzjfN4UN5pXBe3M9Mc1BFf4vzvgr1CwJY6ZH4tWgkkCCiszjn9hYnXM
         e01bQjiwP+L1hOBX0+xMeVHOQkFBWQdylF7hOUK+2E0VoIghNzr497G356vJMwYYbUCg
         awwu07cMF9d6Be9sMRSwH42UgdUHmf2BZRu6m45y+u2Ms6R87gN5ASeeWo74CkvKzrxj
         5s8yPTtWBbNOfy2fb/5/iphVpF1UaaVH8BJsfc1lvFkfXU9EOrPKEWzzbooSr+bkfEQD
         2pvoPf9trQ4219fGTKFdFkEv8ytqe2yooLSSTG7eJAuJaewwWog5TE/uo+9hJvQXiCe2
         PwAw==
X-Forwarded-Encrypted: i=1; AL+hErEN4VTc1Sqr60C2K5yoTvNdfzf2ZsbJ0yPczfi0jbPsjrr2eOM/Mu8+nC/QFTzPhj6e9qosSawNyjsK@vger.kernel.org
X-Gm-Message-State: APuU4Z/cnQZlEN7bk8/2uk1vjewTvYDBSaM029/t2B4pFz/avQlZCVU7
	CsWwiff3YiMr6GDF2XZD+9xEXF6SRp416A7AoYibF9i6cwZv/FnsxzoN/l9cU5B6a2kzlDMx6vj
	YNSaikh1ZiZWY3yzJyaAtUK0FCuHsssV3+9+Ow7o2fEJuSDdN9Rh7nsmiVlqSQaj/A4PtkAGS
X-Gm-Gg: AZFdTZcYctVIjmT1JQ1I60e4GWQkhG/izdUodTZPPxLWm3M6PRSz60lxFnUtSpt9BLe
	Pk7O/5RNvHI6FE9xpkotQCaEyPuI8cNcU0Yg3vK29b8pp5teT1Kl4GFUffswStfN6PSv2tJGAnA
	qfZMuAT7p66BDbtN5cX5Zfr9YGt7u27mfxtTk2rZt61sQtmxe66nZxf2i9eyg88D3gXJONpdGBj
	YuFWOrvGev2QmNnfkqPwtc3jSXRUSqOjRRaVlsEGeLpgekoNyQ+Pj04GT9To571g4oBkAtXVE/n
	UQK5tqpYdGu2w1ob8w5w5BAWTQa5u374ePm7tlMWZtQ9vPT7pfLJ+hsA4X1GwqWw7Pcz8PcFZpC
	Tun5qFEFCqEWZMg3RQyO5TUbCv8KgK9KTZ4zlkkdgXpdyPiiictneNtzxTAcEWTs4
X-Received: by 2002:a05:620a:460b:b0:93e:fa30:f1da with SMTP id af79cd13be357-949ba9e95f8mr6145166085a.45.1796073828163;
        Mon, 30 Nov 2026 13:23:48 -0800 (PST)
X-Received: by 2002:a05:620a:460b:b0:93e:fa30:f1da with SMTP id af79cd13be357-949ba9e95f8mr6145161685a.45.1796073827685;
        Mon, 30 Nov 2026 13:23:47 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:46 -0800 (PST)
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
Subject: [PATCH v3 21/24] ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protection
Date: Mon, 30 Nov 2026 21:22:55 +0000
Message-ID: <20261130212258.7376-22-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX5sKL9yHw8kEA
 8KSWj2MIpqX/W+tcnEbTm45I89AM91oYOeaKVoUdIWX5GrTMGcaqRd1ZjaR64Y3tf1MzY9BVGs0
 SrwtlUijjDzGZ6SBfLUl0FF5dfuqfBmAOcnPwroWgEPFukOKncEVGDS6wOkMKaBQkxiiuxqa2bz
 ISSspKZH+YhtKjSXOmGYiaASunP+glE/WulRhwX8Xy4CmaoAr0teEAyxLhUno6QuJ3eTLs8OcNL
 WGNgekuZhTKydKib2SGQntnrfL1yFtIFOkDRr8Ts6SG93Q/ez6QWXdKMpxiHRbiuf09XW/dzZH5
 u+/hzrbHC825HrueZ/fR1FtBsFmdvNXqRbp/dZ1n3QppkPKu6VymeXRCJUvl4S4u3grJz9zZZyh
 RKHHkWgZKQ/0mWQN1XQokyGmt/03P+Q+4KS3U0qCcGNsnL7kSNKSrzWwaXmc52yukRCp1+sMYUK
 BivH83cpN+UY7Cm84Nw==
X-Proofpoint-ORIG-GUID: oDo7jJvZ519nWcctR019GXlAp0YXJonc
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0de965 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=OvuEwESikzyZ2nAUfTIA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX3j+7oWfZ+UIP
 At1500YS8dDdRIXlbkDqvN5KPKkIyCyiZ/gfzB8NpgB3Uykjb9Z0o49EC5OkoSO7N6IQwPOClLp
 7fc5WttNct4Hqv3l5gqdbMPdYUTRDTQ=
X-Proofpoint-GUID: oDo7jJvZ519nWcctR019GXlAp0YXJonc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

Look up the thermal zone of each WSA884x VI DAI on the WSA Playback
link, in DT order, and register them with
audioreach_sp_register_speaker_map() for the "Speaker Protection T0"
control. A missing zone is logged and leaves its slot reading 0. The
map is cleared when the link is torn down.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 3262fa39ceb9..9401d4702432 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -5,6 +5,7 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -12,6 +13,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -24,6 +26,49 @@ struct x1e80100_snd_data {
 	bool jack_setup;
 };
 
+/*
+ * Register the thermal zones of the link's wsa884x VI DAIs, in DT order,
+ * which is the VI channel order.
+ */
+static void x1e80100_register_sp_speakers(struct snd_soc_pcm_runtime *rtd)
+{
+	struct thermal_zone_device *tzs[MAX_SP_VI_SPEAKERS];
+	struct snd_soc_dai *codec_dai;
+	unsigned int num = 0;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		struct snd_soc_component *component = codec_dai->component;
+		struct thermal_zone_device *tz;
+		struct sdw_slave *slave;
+		char tz_name[THERMAL_NAME_LENGTH];
+
+		if (strcmp(codec_dai->name, "VI"))
+			continue;
+		if (!component || !component->dev)
+			continue;
+		if (num >= ARRAY_SIZE(tzs))
+			break;
+
+		/* The name wsa884x registers its thermal zone under */
+		slave = dev_to_sdw_dev(component->dev);
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  slave->bus->id, slave->id.unique_id);
+		tz = thermal_zone_get_zone_by_name(tz_name);
+		if (IS_ERR(tz)) {
+			dev_warn(rtd->dev,
+				 "no thermal zone '%s' for %s (%ld); SP T0 kcontrol will read 0 for this slot\n",
+				 tz_name, dev_name(component->dev),
+				 PTR_ERR(tz));
+			tz = NULL;
+		}
+		tzs[num++] = tz;
+	}
+
+	/* Also drops the zones of a previous bind when none are found */
+	audioreach_sp_register_speaker_map(tzs, num);
+}
+
 static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct x1e80100_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
@@ -34,6 +79,8 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		x1e80100_register_sp_speakers(rtd);
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -82,6 +129,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 		break;
 	}
 
+	if (cpu_dai->id == WSA_CODEC_DMA_RX_0)
+		audioreach_sp_register_speaker_map(NULL, 0);
+
 	qcom_snd_headset_jack_cleanup(rtd);
 	data->jack_setup = false;
 }
-- 
2.53.0

