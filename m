Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129298;
	b=i9LhiFgtwhlW04fQTjFAqQPVQlItg/EV/EXC+b7IU87uqUQX18pXi93Olr9xz2NlO9rX
	 Q9BGg8O4ZslRIgvFaQGyaL5Bhp6CmDKfrDjxIq0RKumqhXLG/LdDf9y1vXyH6k4hTqf4m
	 CS78nxqh0TaLoAghXJX0BJakm2fHs5HyvjpyhpYo8J8m3tYr5fXBY1jgPF5h+xBTS/fek
	 ABR+j0ngvTcI1nGw9b+LeeJyXJl1DHy45NJS7xOF7JL+PU5cdFEmfjkDuxu1TXMaxOKGv
	 2+1EFH6T6otWJhcb+aJsIXVZlhNsr7gOpgkRy1rtkCo30uFmJZqGY0/+XyHjRqOcvTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129298;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
	b=xE03I7ldNce3VqUyPUO4jULmnB2p9dyKt8kY9uiM3yWgN87Q1W5gh7UamH1C3k3Aa1lA
	 3xTuXHp9CcmucVi5NLJE9rGGe/Wa47jikHa4My8L5D7Ev8jIBDLEdwdW9OLLrcbqSn9Xw
	 k2CPJr9d3yiw4VwSR6QVlDuzN/lLLv/hbwmbNEremd+8l3e4oLY0HCJO0M9c6I+NR0pt8
	 eJ+AVEvmaANClf/h6aaFb0VmFt80uhl+6k80COt9J7520h4E3FFdlQ4pl/o0XLHpywbyO
	 s8CL6G3dZow+ivT5xW7qCuIjtv8zwosSsMjsCdyACqiJqzsQ8i+2UZGNN8kD2uIS7qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ePNuGoN/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9WLXqpL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C8B60A2636
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C8B60A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ePNuGoN/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9WLXqpL
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQfrI1379262
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:48:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VGMpmYFw4Uf
	nxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=; b=ePNuGoN/YgMzHrM2fzJBmCGRgWw
	PQcus4uL/XfT6B8xvuZImF3DwLm3zfor8GiotAGsFwKsMxee0WKo633EooM9eAIx
	0wEU0T2GOCUXQ0J+NhVchyj+T3q2jIN//a4eBeIFIMXDzsNVm1Pryz/lPfegPEnQ
	A84Eialw5Kn2FdeqSvEH7o+tDWHoCHaxCIKhmzD11xe9a0dEiZgn0ZqayKtHJJWR
	OjTncIoWMe7c1lHFXRfoKXqnUvtv+8GU0UaICvDcBhVyS71Ird3cR1D4HaZLppvX
	j+qKE1t2nHnsmrH3TNWjMXofb2XO270Zuz207LN+OnNa+IgNpcOXc+Cf3GA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkbje-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:48:17 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94961511b61so1851941785a.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129297; x=1796734097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=U9WLXqpLwXH99A6YX5B3UuV0Sx+k/Mn6uJFaDzZBab06KZ4tdivBzH+5gzDQt+5Qmh
         RWXMnqy1Zt7/xQ58yfdc6neIj7Kg7cvqTu4b/zv63rTbuDnmALpnb1EMi6ydTTd/I64e
         CNrQZpoBYzBzGxw1obgEL+yvSCKhA4v1hhS9wzRMgaId3kMyFPDCK5bYpEw6B3E19w8z
         O9Tn7ux1Hh67TCIMaNuEgEyMJfVCNF7bDeQxE/tMTENiF+U3ZUwjhvNfqsmXRSIvxszp
         QQmt+oadoMs+A0sG3CvkEAjiSSFvBeL8kxLWSNfPqCgYuPRNz3PnFZUfvR4jYzB56fH0
         bpnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129297; x=1796734097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=yD1c6MRKkBWeSdjTtq/pYdui4HXwUSNJ40pS7mEyAyiW0BmvHdQqhs6W37RRUuR1kM
         LA/aB8YyiJhDlIJ3IjDWxMOQQwLGNhXsLy1zwxJDz4SjYcbNk3WAgeSQ8oQ/gJy8kAwr
         o5M3SMRnb9JdmXCQYZIZIBGni8p8srH+oyYLX2Hx9tEUfo+AbLeFG4PcWEeVy5qvQrpc
         CTRn1Cwmm9bQjkIuFuZCJv9mshyaRKL4qOAMQq1UR7ERa71Zz69ylGbS/otT+TKpJt+z
         C2f8VyuiOFG1ovYLzbL1HbIjJKObkxiz19bldhS655SrzdsqwcMujs5vIp1mcvomkZsE
         olFg==
X-Forwarded-Encrypted: i=1; AL+hErGp+vEpaut+WWEwmhrzodfDYaVpQm1hFwuK9Pj8EA+KK8V5aGwo799PdvQdq3MEVoyiDhvngbjCJYkI@vger.kernel.org
X-Gm-Message-State: APuU4Z+mwlJoVCWi/EbsN/fbnrx/qrlkIrKcSORl4Lj2P8zK3YoQznfx
	TMD7C3Vm1EO7vq/88sdxM/U/ehiHeiZfhbTyD2nev1Nn1+Ln7YA/ZrEfGs/pP37wGDAt777fca1
	BEMgbdZydKV+tYGS+IUr+1EeaNkehE4MhQLy1EgokXURICZzegYt/SgdJ2iFc5+qU
X-Gm-Gg: AZFdTZd2dsEubzzQ9VmFa4/frLBN63wwsoqv0GujAgb+tNH5cZ5UnSWdHTHwmil/xoZ
	vcrFycQpBk33zX2leP7MeiyM7wgT8qVk3K+h21k7Wd7m8wiUbXXdZS6XTRQ6zKKagqlFp+6UvkD
	s1968eBY+gO0Drfcy0+OugcBobtDT2eiFeKVVprA2vClMntfzMAnYbAZWK3Ieq//AiMMMvTRzd6
	X765Y+PAghO0reZgPJrkJBqGcealrbBSw7YZH6xewEORiLv0r/UlBHjLBTELMGZO2r7OViZToqZ
	5E+vaa3QDKUHlJhQ68/aSuTrfskQRkrG+vvFQKic8h2rY+8fNoU+uwbllHgVB8cwgmo0S9bmS5v
	cvFFrTMrAulRHg4G6xaVhyDioGeHplAMO42FZMyfbpPNk6WxYdpvai3hHBayjuz8p
X-Received: by 2002:a05:620a:17aa:b0:939:6de9:4cff with SMTP id af79cd13be357-949ba9b7e4emr6928918785a.45.1796129296706;
        Tue, 01 Dec 2026 04:48:16 -0800 (PST)
X-Received: by 2002:a05:620a:17aa:b0:939:6de9:4cff with SMTP id af79cd13be357-949ba9b7e4emr6928910585a.45.1796129296162;
        Tue, 01 Dec 2026 04:48:16 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:15 -0800 (PST)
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
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
Subject: [PATCH v4 07/24] ASoC: codecs: wsa883x: add VI sense capture DAI
Date: Tue,  1 Dec 2026 12:47:36 +0000
Message-ID: <20261201124753.196748-8-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec211 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=oWCxSNl6vTUgLWVSTv0A:9 a=PEH46H7Ffwr30OY-TuGO:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXw59MxVo+5wRa
 FMGRSkSD5FQigVJix+G1uc31RlulFKPh7A53HI1fhDSG8nCif2czrh9kJXy3QSXlcgEdNFi3xNN
 cJb5JQq3w4ZZElb5JNZQM4hXzNo0Iyw=
X-Proofpoint-GUID: Yq3FGOH89-VjiNO-YnwBFG5crROzXmSq
X-Proofpoint-ORIG-GUID: Yq3FGOH89-VjiNO-YnwBFG5crROzXmSq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXz1aqH4s7DGFZ
 ICgY8C9sI39Wy6vUvoCADlDMbJKBqouj2lJlXkJwK7FalZV+WuQhP1vSGzxEY0ZiprKlY8rmdUP
 bIl3Tr2vUdOD71yx93YGQNfrpn1IYOQtH4Pa/NgZgSU6tOpjxkFRkWOb2JPgXpWbTU+NTgraHjs
 IXxSqFlkis9VQsbqXQozzP0EAw90usreI26fSuv1CB3hnaGLzop1K6DPg/U7XZNv4ORC4zZFla6
 fClZnYc1HdphstcBG4jojHtWI7UDH62thIbEMYxuMpTXZJTcau65AkYTuAnzd/umMHL/M7tIPo8
 k38cNq8hjHihqtbdYTid18xVLQugIaxyKpHfcKpciDgnGMJgedHUDu9GolRomMvY8B+qdSYSFas
 ot5psWca3ZslrErN3XCc9Mjwqcv754Xkib4coZWjkk+zupwl76nqFRTr9NmRQytWxy3sOPrUy26
 xbuVi3zRqM56qM8Jrtw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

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
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
---
 sound/soc/codecs/wsa883x.c | 77 +++++++++++++++++++++++++++++++++++---
 1 file changed, 71 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..6de669288d6a 100644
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
@@ -1125,8 +1133,16 @@ static int wsa883x_port_prep(struct sdw_slave *slave,
 	return 0;
 }
 
+static int wsa883x_bus_config(struct sdw_slave *slave,
+			      struct sdw_bus_params *params)
+{
+	sdw_write(slave, SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(params->next_bank), 0x01);
+	return 0;
+}
+
 static const struct sdw_slave_ops wsa883x_slave_ops = {
 	.update_status = wsa883x_update_status,
+	.bus_config = wsa883x_bus_config,
 	.port_prep = wsa883x_port_prep,
 };
 
@@ -1335,6 +1351,25 @@ static const struct snd_soc_component_driver wsa883x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa883x_audio_map),
 };
 
+static int wsa883x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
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
@@ -1344,6 +1379,9 @@ static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa883x->active_ports = 0;
 	for (i = 0; i < WSA883X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA883X_PORT_VISENSE)
+			continue;
 		if (!wsa883x->port_enable[i])
 			continue;
 
@@ -1363,7 +1401,10 @@ static int wsa883x_hw_free(struct snd_pcm_substream *substream,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
+	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->vi_sruntime);
+	else
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
 
 	return 0;
 }
@@ -1373,7 +1414,10 @@ static int wsa883x_set_sdw_stream(struct snd_soc_dai *dai,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	wsa883x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa883x->vi_sruntime = stream;
+	else
+		wsa883x->sruntime = stream;
 
 	return 0;
 }
@@ -1401,6 +1445,12 @@ static int wsa883x_digital_mute(struct snd_soc_dai *dai, int mute, int stream)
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
@@ -1423,6 +1473,19 @@ static struct snd_soc_dai_driver wsa883x_dais[] = {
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
+			.channels_min = 1,
+			.channels_max = 2,
+		},
+		.ops = &wsa883x_vi_dai_ops,
+	},
 };
 
 static int wsa883x_get_temp(struct wsa883x_priv *wsa883x, long *temp)
@@ -1636,9 +1699,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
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

