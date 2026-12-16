Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408238;
	b=1nAsrfG+Ms//VaIyLBYviTbnwci6aCEjgsjBDLVRewX4Q7MoB5MH9490ReOU7MYt1nlb
	 5nUWC+gl4iBw4WKMmgmLtRJ7sijA+Icnyii5PLGzomCl76mm/sUsLlRHKHzXiiRiPe2Sb
	 z9NpwrxIg4oTOFoPvz1OPar3capHQhVlB9D0GtJP6GyX+YKMPFrtsbECmpS8dmR+9QP+x
	 TALYnA3n442q2LK8xOa6niXyRxFK4O8PmWEn3HQe4J3INJOlVULawIcpDA41aB77hvhP9
	 n9XBMhdEJyTNg/7Uur3JvjRJdv6RnT+u/le5GvBcK0tu6kbLuEur49EceZXbaJNyXPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dT4SmGJP6lQhJGh2p7IGrNWj2J5rF3BJ/MxqQWJz+1Q=;
	b=2LLq+MLiPXNPTnHjWlaFFwhkpoDvYK8QPQoI3An543g6TuNxGXm9HeoZ03IkGoUB3LIL
	 v6HxcC7H1XFBgg8mVNUC653rpWDorSfnggVyfCeaOH1vHs641bOFoFphGY62hZjI9wqSq
	 8nbLy8A0PHEl9pefPNmNtDp4t0+b+GlnqalTW8iPSbN+W1owp9/S4NDbJkj7VZxio3hHZ
	 Vzxg2jkpKdhsqwdip327cg/OYTT/AzImTePQ54m5njeYv9gCM28n9IAvHPmJ7AZZuPwCG
	 OmWSVjpOY9Z+bC2TDX9J8PrgZFSQ+d7V7HGx7/OgiN098o7PPQAlC/3JauHhMGUFHEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y7dRATo7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HbYNGUne;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D119C606A6A9
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D119C606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y7dRATo7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HbYNGUne
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7l4On1573708
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dT4SmGJP6lQ
	hJGh2p7IGrNWj2J5rF3BJ/MxqQWJz+1Q=; b=Y7dRATo7zSplzlLYQwM1IlMducz
	JhAO3FK7qdvF2cu6V73urz1zW8X7P2hzSpX3IXnVs+b05NdLBIc8P9wX4j0TSNLJ
	zPCQanaVdM37sXNJCMskE0VrPwCruenRaFRCsS1mCFMohSdtMgeKS/GgSOvSSkET
	cemJT3kV825/wuNOD1qGCNdzMcoZUvt6oK13f55HZvtyeHrSfVFWfsGu+wWxb4wd
	kgU/UNGSSkMdbuA0chzIQJg8ePTuENJ5KQ1CGD+QxUZBr9nsqKMGTfwQxkvuYovC
	VtZ36MTE9IoAQXKxuSlsqqrq2caULT48yCk8h20c8Jdu+5Aec+s6Q67RIcA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8up9s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:03:56 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99076c676cbso364197241.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408236; x=1798013036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dT4SmGJP6lQhJGh2p7IGrNWj2J5rF3BJ/MxqQWJz+1Q=;
        b=HbYNGUnelRCNWqZK/5UDA5mkCu+LoW6xTcw1gYhQ1CDNrdmD8F83A89rI0of24Uxd+
         IeHbnyLN+hz/6hSS7fZWwkamhk4L11Yjwp4EWh8cqPXphrgxoB8/ebNbmFXz4tAQRjXR
         ly2awXhcElW7UicQgrn78N1Oh58d347/Vd5FxmIqSjY5Ajd3/b3ZUw4huX9LCNdj1L7F
         ln1AKm6BCj07uD5VztYtckQYvKSLapyfzKbHETr7nEFKzIX8I+oGc1XFDqLa0wZ7E0Q5
         E4V3u3rDn5BEJSd1AHIN3Rbww7zpowor6nCxpOWknAbZddwKJw0r3g/cB85xWBp/AnDF
         cNDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408236; x=1798013036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dT4SmGJP6lQhJGh2p7IGrNWj2J5rF3BJ/MxqQWJz+1Q=;
        b=SUpKX7aoZpRpQYhz8emIgdYD2CK4CHF33rXxDYRfc5GDTmvLgGLQ6ao10pPWydG6vM
         a2ngKtZBoMKsiyXH6lf8KGT1YFoNyMrapUlZ4qePlu3UUJO//fU78LRGasRBYZcBsTM7
         RRm10zDTr/OOLaRMb0wUoaPaXsMotNXqu5+8g0x9WUQxd6aVx5ItwGnElCO8nHsHbTbD
         7MH77Bp0UnH9GA5FFw6jJMiRRbQglLO+W0BrxWmEp+lkFkxUJ9uNAl/VTjuKiE90SyFj
         cRDVGchykcBYXhqtWi3XUSkoPWkbqFevvZO8XFnHRfhWJ4Nco6lLtSNuI4K6z4mTTp4D
         XYFA==
X-Forwarded-Encrypted: i=1; AL+hErFadts4GMvgohtOc8mV370YGbs19LVtXFwM8NjRy5ffs9gS8RAN+Yuf4n5H+2K4VRgZbJT4CkGZZZ/d@vger.kernel.org
X-Gm-Message-State: AB4q+uFJygx01ijt3igvO5JLUYqlPr52zPBJfE9N4eT6xxls+yVW8ceB
	AO8NvdYzOA6O64UqQslPuy7RwpVPDRafMcq1roY5ANvOxbeswOlDePB2rydzeUpmNqgE//LzeNO
	WmN0ABmCSwqm+rIOI+oJCW2ua3ej+uQg1nc5U8xLxItPV/v9MjUn1kT5jgZtMoPHv
X-Gm-Gg: AZFdTZfEM8Ox8HCcTRPcEYgJIJi0t4gXI0mljcBaVs8Mns1v+Wka6l3/Bo0NsGks3R7
	lRctAVDgR0PPqzOuxJHLqmUbeFEot93LerywWfBltba/lqwgsd0kZGZwNkKNpoZK6hNsueEzhd2
	5lJv35HsKbehEonYo2yBYWrFeJJjsHxq6lPSFgKWKBUsmazs7Pc8OIwBQTpTDDypmVOn3EO6cPC
	8A61pnW6bjyhx3LEDefAz2IUDGSyVX/5iV6Pf29qElGrd9vt7BbqGs+Z3t19CZ7WAzZsdYBCqy2
	fJ65CinEtAzCXHNBkGTGjuDM6ddI5+F8Mh/CdLS5fBoe8WxmJnGdXQr6jJdMKKAyEPyd/1PqCCi
	HBlGUT9lmjyrek2p+ouaVYJDPhv+4kxEdJ7fhiOLBFNeS1kFCu01lamONgihJQQ5qcBGW6/qMxp
	w=
X-Received: by 2002:a05:6102:374f:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7dbd2520aa0mr604483137.6.1797408235828;
        Wed, 16 Dec 2026 00:03:55 -0800 (PST)
X-Received: by 2002:a05:6102:374f:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7dbd2520aa0mr604471137.6.1797408235271;
        Wed, 16 Dec 2026 00:03:55 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:54 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 08/25] ASoC: codecs: wsa883x: add VI sense capture DAI
Date: Wed, 16 Dec 2026 08:03:06 +0000
Message-ID: <20261216080323.19893-9-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245ec cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=oWCxSNl6vTUgLWVSTv0A:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: PSp4BWNNv2E3OknOxs26fFg8IDERxCGg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX3BCGC33wnONc
 yyDuCshPViaMr68AOhjnc+EzvGEzyXzpguaBZAu5HYMXKnkNzvqk6OKpk6J6/VMSUMCDBw+8pyI
 hNPkWtUYE807Xi5/dCeZ/HpM9ETkMA8=
X-Proofpoint-ORIG-GUID: PSp4BWNNv2E3OknOxs26fFg8IDERxCGg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXxoWbRiHww+Vl
 Cnyw22cgzBL+thhw/8YFJfkXD0SDxBLnYwzyv+FpAHxg+Z4UaP6JIeoJi++23xcQRYIAP/JG12i
 1FVMFZg+8yqTChupSuNiTub4uH/3uPi3uFAigesN6/xz6qBlp4AWtbvTeHVjzGxl1CLTP4x0oGe
 Y5fBWG5WSmxozploYz3cYnG0XSMfVFXKmhSJf4WksIJOEneKOG7UghzihdB40lT5GU8kUaCPS9R
 IPZoyqVJKHvHJjBGp+UolmHsYz9jOUWp1TwWaPDVqhLJzZJJVv+x9rla6durGAqPsdF+EEuQq07
 g3guAJLapkLDu1fUKMfBzVS6HqNNXoSkxgKADHjdjiw3G9Q9u78oq0QA+VJzQ8HecvFgrjwSAjY
 8MnW/6Bvwh7WsDOXTzbuVemXw40b/OBBZBT9LH6A9JD1ZhSYS5hKiCjDObEoj9n7h8QyvOZ4XVJ
 OdfF8FEY3E9UjXZABNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker's VISENSE port carries the voltage and current sense data
the ADSP speaker protection VI module needs, but it was described as
a sink port alongside the playback ports and had no DAI, so nothing
could capture from it.

Move VISENSE into the source port mask with its own dpn property,
give it a capture DAI with its own ops and stream runtime, and skip
it when wsa883x_hw_params() builds the playback port list so the two
streams are configured independently.

Each VISENSE frame word carries the voltage sense in its low half
and the current sense in its high half, so this is a two channel
port; a single channel mask would deliver only half the pair to the
DSP. Matches what Qualcomm's own driver uses for both wsa883x and
wsa884x.

Also install a bus_config handler that programs SCP_HOST_CLK_DIV2 on
the next-bank slot: wsa883x needs this to agree with the controller
on the bus clock divider once a VI stream is enabled.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/codecs/wsa883x.c | 80 +++++++++++++++++++++++++++++++++++---
 1 file changed, 74 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..f901ef0f26ba 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -437,6 +437,8 @@
 #define WSA883X_VERSION_1_0 0
 #define WSA883X_VERSION_1_1 1
 
+#define SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(m)	(0xE0 + 0x10 * (m))
+
 #define WSA883X_MAX_SWR_PORTS   4
 #define WSA883X_RATES (SNDRV_PCM_RATE_8000 | SNDRV_PCM_RATE_16000 |\
 			SNDRV_PCM_RATE_32000 | SNDRV_PCM_RATE_48000 |\
@@ -468,8 +470,11 @@ struct wsa883x_priv {
 	struct regulator *vdd;
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA883X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA883X_MAX_SWR_PORTS];
@@ -522,7 +527,7 @@ enum {
 static const struct soc_enum wsa_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa_dev_mode_text), wsa_dev_mode_text);
 
-/* 4 ports */
+/* 3 sink ports, VISENSE is a source port */
 static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 	[WSA883X_PORT_DAC] = {
 		.num = WSA883X_PORT_DAC + 1,
@@ -548,14 +553,17 @@ static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA883X_PORT_VISENSE] = {
+};
+
+static struct sdw_dpn_prop wsa_src_dpn_prop[] = {
+	{
 		.num = WSA883X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
 		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa883x_pconfig[WSA883X_MAX_SWR_PORTS] = {
@@ -1125,8 +1133,15 @@ static int wsa883x_port_prep(struct sdw_slave *slave,
 	return 0;
 }
 
+static int wsa883x_bus_config(struct sdw_slave *slave,
+			      struct sdw_bus_params *params)
+{
+	return sdw_write(slave, SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(params->next_bank), 0x01);
+}
+
 static const struct sdw_slave_ops wsa883x_slave_ops = {
 	.update_status = wsa883x_update_status,
+	.bus_config = wsa883x_bus_config,
 	.port_prep = wsa883x_port_prep,
 };
 
@@ -1335,6 +1350,29 @@ static const struct snd_soc_component_driver wsa883x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa883x_audio_map),
 };
 
+static int wsa883x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
+
+	/* No slave attach if userspace has disabled the VISENSE mixer */
+	if (!wsa883x->port_enable[WSA883X_PORT_VISENSE])
+		return 0;
+
+	wsa883x->vi_port_config = wsa883x_pconfig[WSA883X_PORT_VISENSE];
+	wsa883x->vi_sconfig.frame_rate = params_rate(params);
+	/* VISENSE carries the V and I sense pair */
+	wsa883x->vi_sconfig.ch_count = 2;
+	wsa883x->vi_sconfig.bps = 1;
+	wsa883x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa883x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	return sdw_stream_add_slave(wsa883x->slave, &wsa883x->vi_sconfig,
+				    &wsa883x->vi_port_config, 1,
+				    wsa883x->vi_sruntime);
+}
+
 static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1344,6 +1382,9 @@ static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa883x->active_ports = 0;
 	for (i = 0; i < WSA883X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA883X_PORT_VISENSE)
+			continue;
 		if (!wsa883x->port_enable[i])
 			continue;
 
@@ -1363,7 +1404,10 @@ static int wsa883x_hw_free(struct snd_pcm_substream *substream,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
+	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->vi_sruntime);
+	else
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
 
 	return 0;
 }
@@ -1373,7 +1417,10 @@ static int wsa883x_set_sdw_stream(struct snd_soc_dai *dai,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	wsa883x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa883x->vi_sruntime = stream;
+	else
+		wsa883x->sruntime = stream;
 
 	return 0;
 }
@@ -1401,6 +1448,12 @@ static int wsa883x_digital_mute(struct snd_soc_dai *dai, int mute, int stream)
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa883x_vi_dai_ops = {
+	.hw_params = wsa883x_vi_hw_params,
+	.hw_free = wsa883x_hw_free,
+	.set_stream = wsa883x_set_sdw_stream,
+};
+
 static const struct snd_soc_dai_ops wsa883x_dai_ops = {
 	.hw_params = wsa883x_hw_params,
 	.hw_free = wsa883x_hw_free,
@@ -1423,6 +1476,19 @@ static struct snd_soc_dai_driver wsa883x_dais[] = {
 		},
 		.ops = &wsa883x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA883X_RATES | WSA883X_FRAC_RATES,
+			.formats = WSA883X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 352800,
+			.channels_min = 2,
+			.channels_max = 2,
+		},
+		.ops = &wsa883x_vi_dai_ops,
+	},
 };
 
 static int wsa883x_get_temp(struct wsa883x_priv *wsa883x, long *temp)
@@ -1636,9 +1702,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 					WSA883X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA883X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA883X_PORT_BOOST, 0);
+	pdev->prop.source_ports = BIT(WSA883X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa883x_reset_deassert(wsa883x);
-- 
2.53.0

