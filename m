Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408245;
	b=AuHF362GuFBhKMUEAg8WJL+vZoDbLAKQ3EjZbGqmUiwA/LHC6GWnHS9p8Ge3DK7hVCx6
	 7pZ8NuEi9eydxpcQGKOfOqZkxV60m8WIIOtQS9Eq5Oq0wwT6305s42A98CtpOdI80U+10
	 Fh6hgO5HTXaJ6wUiHuV1fvCbMWPapNzABG2SREcDhoKcdORq5XxY1bDfsFCWzokzg+8qv
	 sBmvGScw+va8FhmNOL4tEmMcr2aIIOzWwrP2xBpplU3od+q4hAOxLheiWwoMJ9hCVMIDb
	 BPubNlHdYWMNm2XgzncSf319fpVV9ARUv5PeuUxDQsPu3IZ210tcBcEXxwiGkSgFDdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408245;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gOMBzyzE98DhTdFQn9pGnLTdg2xzI+Uir4mJA4sHes4=;
	b=g5e5lbv8XV/d0B07MzmjE2GUL9R5J3wYQDxopJamjpoxAiZQCX0MOlaxCK/IJ9FqqCEm
	 TS22SjyyLOsP/pDQR98AtFXJs8lNO9RVqydnKpO1bu3RdgKWGJldtKhb07FO8J5v4QmlX
	 W4FTiPcU45tST671fBFaxBuc8dkFImZdocF/zZ9pvSDw2N2ShLg5VdolQF6tKNgroTdYX
	 kqcgsk2xpq+/nWyuM76AyZ+qtVfJcvRQ5LqBz0yMaQxNChKepE9ei43V2FCGhWs8IEk0V
	 tQZ7qcVfxIp/3yzTdYwaruzU2nLXeVhnGMhfegqrSos9VDjL5FlX+GTIZ1EbROz/gbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPzwpB7o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ODD6u9UV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE1760A380A
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDE1760A380A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPzwpB7o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ODD6u9UV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7mR3s978244
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gOMBzyzE98D
	hTdFQn9pGnLTdg2xzI+Uir4mJA4sHes4=; b=XPzwpB7o5scWuM30nFd8f2Y+RJt
	9XX9u9DeUCQHGlWEQL8vsDjFf8+kI2QTbsTZnMKWzm1s07vaQYexcBRNjeaP9Jx2
	HW/dnwSdahfebuL1ubYserVn7sfK2VN+xp4MuFxrYm8+5Tgw+Vl1GaJlfWehZ1/E
	aoqLxszRBZ4kAhj0E05THiNfvmz+8Ru4Sx6+Hxa8tkjQ4OW/BL2/3ZcoGB4gcgRY
	a78qUqgzRGj0fx1/FiVw/XxpEnxhQHLv0JrYJjbtvFTNP3pwYV9sPrxnGCRdVQ4B
	RXHu4rcbBIJ9LUGcWiOZmmmZfORa2EnFqF8ZyHlEjzJTVLBfrQ7aNym1q9A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn52hq7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:04 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2c415bb8fso152739137.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408243; x=1798013043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gOMBzyzE98DhTdFQn9pGnLTdg2xzI+Uir4mJA4sHes4=;
        b=ODD6u9UVDl81DIz5AcpWIUNw2SHQyAJkI0o2EzALw2z0SVcqsyQ4D7fBsOhm0yipBl
         8WLTQBstvhuL/Ioo6JsJ9sTyOwUeGLzmWbUe6jBW0qemZhrUz8wjg/rF/1dw32TgGMc5
         pft+NrzZ5CW78cPz7BB30rvqI3bDK/eXApeZ3fRKCQme0UpsPWRvUUMAShlV0k67bFaZ
         8bCLebO1pLEEZ4y9iJBDljPYgPEU/MLrmxWdzIaCtGjnWGPVPZf3hBx/KDA6jTiWlv6B
         ESDrKVoJPcrWe4RpKw48SGaVGj0/srsED+Bwy1CY0vXuB4euOy4SvynlPMrkUYL/K4PM
         SBpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408243; x=1798013043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gOMBzyzE98DhTdFQn9pGnLTdg2xzI+Uir4mJA4sHes4=;
        b=Q8xmUqZzUCeuxu5h/MqyiGN7jwH3JIxxykXlRkhvqTxrxc42pEPxu+ViD7TcIwS0xS
         rdv5dXQikZCoP+DRIxYsR9lSPEvfPKLpzsfSwcjsjgINFCzTy33Q1PBvSLNn2tuxmGXo
         aErX+pv49d7blA8DdIvO2l0PjTGHQ8aoHc2cdqwAXFQIZo8un/Na6zob2QrgkKKQaGOJ
         28S04hPwFykWz0ZTJdCLVD/oquoMQgTKCsBLR/7Al1FrE0tn+aVSAORuUrQwL/lbuZd+
         rpMzCHQhMqVEgOoritQnjVVm4VBwhaSwHnwUU++0i1EV3sch6CtJHEP0y0BiV7wWJ4MZ
         kReA==
X-Forwarded-Encrypted: i=1; AL+hErFmZmaOt8VqOv0rmWa4ouUQ2AGkJwqwTISOnYFZwNqs8f1ISQ6BtCiIqDe/ZTbkGYRzWblx7T193R8K@vger.kernel.org
X-Gm-Message-State: AB4q+uERUMsKjYhAndkptzVPRR3P8h4jERo7/wq83RuH33LNfTVryTZM
	G9BNlJ7/XlVykfv1a8KGj4vgnCsb+RUIvqHsKbRXR1M6uA1xmnZSvFhKsK8puqkW4wgDt0bCyGK
	fh7viMC4JXfPz+MJvqhvokIhfUPkwqGZW5PRXNAzUOevUg6kth7T8mEdoHcfxMY4Z
X-Gm-Gg: AZFdTZeBaQ9Efy9YlGu/tO4nkurlpH1Z6CX4e1UmLXYDjduYBAZ9iwp/sPVu5/3T/N7
	t0wIix6j6DJopr/9ztvQVMUHJ8gLYytDyvHLOABIYxqMKDanHHQgGbN8saML7+E4rSPg9EEJoJI
	pEVaOZ4mBBf8HobCSU8NhChP4qOVOOfwyOVGcS/jAxRsALsfmaGryMEs6zNeWAIOQienX1C/gH/
	DrlyHLCS0VP8lEEpHu6uUJ6ifBJu21DKW4hmaNvYik4mfiT8l5f3llVzWBHNtlSyOMOoZmPhpvV
	MRf2LxldTzbUTIFEvPY+P81EJhY0DXFVovIKwYdeVLJXYRR5+HZW2QUguIQMddKtAaZHUndEWUP
	O8SNMpVat8v2xaJKOXOzCeCjatpEp0mwd12aj1DH5lQQ3opdNC3B3fzLm19nnWxsZvC8syRivqb
	E=
X-Received: by 2002:a67:e257:0:b0:7cc:9d82:ae17 with SMTP id ada2fe7eead31-7dbd02f2e99mr719522137.11.1797408243062;
        Wed, 16 Dec 2026 00:04:03 -0800 (PST)
X-Received: by 2002:a67:e257:0:b0:7cc:9d82:ae17 with SMTP id ada2fe7eead31-7dbd02f2e99mr719499137.11.1797408242591;
        Wed, 16 Dec 2026 00:04:02 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:01 -0800 (PST)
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
Subject: [PATCH v6 13/25] ASoC: qcom: audioreach: cache VI calibration results per speaker
Date: Wed, 16 Dec 2026 08:03:11 +0000
Message-ID: <20261216080323.19893-14-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: R3prWcY7c-DOi4F2w-THlR8df0CLJDpJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX8NfsKvIhTz7A
 eBYu6i4RA4NPQhdT6h88ayAGBPkbufe4ggAwnwAYa8lcS2XoFeTMNIKJO/F77+57FHqLfHl1QvL
 NExD7pn0UVf6S6fw0AOzNCMiokjlN48=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b2245f4 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=9ZV4jQrK44SIZejVWmoA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/M4u0PeJAmCz
 49ID15cwdkV0IYqRIpf2ANTfkYkI2deooq50GLZ/VDyeIHuEpEu51ecOK3ebtrZmAvr0fY6ekTO
 S1fg5neeQEnNf1FD2TCFGJXJz/ruhM9Rpb0QJMg/FuZmJjaaqAcobXsQclfHCXsgPiUrW3WwREG
 /deX4aPXLKE1GlpwfH2Sww7pH1b6Kd9OLlqR16I/RUrc8Iz1m5EM4Od4Tn7CYj2VxrEzeIudYlQ
 tFbcOu8ugGxw8KJIW6dCx7OMvLGAFwcVeVPhtHDLr6qXJcmQiPirZht9BGkgHME+W/Y45PTUqEF
 Vl3VcrRKx7evShjcl7zQx9aaeqSgxu28AJPaeErP9qws0JU1q9N4jMXZvjE9AFm8/xtdPjXVxUd
 oT0xWfpr4JFIv1qc/Ylgz9VZNyu65l+KGZG3yUutOMUYN/9XOU9qzkZgmscV1MiNXl3GkGODGuC
 bpf+L0qV9mC3LkT3I7A==
X-Proofpoint-ORIG-GUID: R3prWcY7c-DOi4F2w-THlR8df0CLJDpJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI module reports EVENT_ID_VI_PER_SPKR_CALIBRATION every frame for
the whole run, which lets the earlier simple handler flood the log and
drop the measured resistance.

Keep a per-speaker cache (R0 and seen-states bitmap) protected by a
mutex, log each state once per speaker, and record the measured R0
once every speaker has reached a terminal state. Log R0 for a
successful speaker at info level and for a failed one as out of range.

The cache carries an explicit "armed" flag that is set at the start
of each configure of the VI module. The first event of a run clears
the previous result, so a graph prepared and stopped before the DSP
reports -- for example a sound server probing the PCM after a
calibration -- does not wipe a successful result. Turn the
pre-existing state names into an sp_vi_cali_state_name() helper and
add a Q24 formatter for the log output.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 140 +++++++++++++++++++++++++++++-
 1 file changed, 136 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index b7a5b1625e66..c132610a8391 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
 #include <sound/soc.h>
@@ -12,6 +13,27 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+enum sp_vi_cali_state {
+	SP_VI_CALI_IDLE,	/* Not calibrating */
+	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
+	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
+	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+	SP_VI_CALI_ABORTED,	/* Graph stopped before the run finished */
+};
+
+struct sp_vi_r0_result {
+	/* Set when a calibration run is armed, cleared when it ends */
+	bool armed;
+	enum sp_vi_cali_state state;
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	u32 seen_states[MAX_SP_VI_SPEAKERS];
+	u32 last_state[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0_result sp_vi_r0;
+static DEFINE_MUTEX(sp_vi_r0_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1444,16 +1466,116 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+static bool sp_vi_cali_state_is_failure(u32 state)
+{
+	return state == VI_CALIBRATION_STATE_FAILED ||
+	       state == VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT;
+}
+
+static bool sp_vi_cali_state_is_terminal(u32 state)
+{
+	return state == VI_CALIBRATION_STATE_SUCCESS ||
+	       sp_vi_cali_state_is_failure(state);
+}
+
+#define SP_VI_CALI_UNKNOWN_STATE_BIT	(VI_CALIBRATION_STATE_LOW_VI + 1)
+
+static const char *sp_vi_cali_state_name(u32 state)
+{
+	static const char * const names[] = {
+		[VI_CALIBRATION_STATE_INCORRECT_OP_MODE] = "not in calibration mode",
+		[VI_CALIBRATION_STATE_INACTIVE]		= "inactive",
+		[VI_CALIBRATION_STATE_WARMUP]		= "warming up",
+		[VI_CALIBRATION_STATE_INPROGRESS]	= "in progress",
+		[VI_CALIBRATION_STATE_SUCCESS]		= "success",
+		[VI_CALIBRATION_STATE_FAILED]		= "failed, R0/T0 out of range",
+		[VI_CALIBRATION_STATE_WAIT_FOR_VI]	= "waiting for V/I",
+		[VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT] = "failed, timed out waiting for V/I",
+		[VI_CALIBRATION_STATE_LOW_VI]		= "V/I level too low",
+	};
+
+	if (state >= ARRAY_SIZE(names) || !names[state])
+		return "unknown";
+
+	return names[state];
+}
+
+static int sp_vi_q24_to_int_frac(s32 val, int *frac)
+{
+	*frac = (int)(((s64)(val & 0xffffff) * 1000) >> 24);
+
+	return val >> 24;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	bool decisive = true;
+	bool success = true;
 	unsigned int i;
+	u32 bit;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	/* A zero-channel event has no per-speaker payload to advance the run */
+	if (!num_ch)
+		return;
+
+	if (!sp_vi_r0.armed)
+		return;
+
+	/* First event of this run: drop the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states))) {
+		sp_vi_r0.state = SP_VI_CALI_RUNNING;
+		sp_vi_r0.num_ch = 0;
+		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
+	}
 
-	/* Raised every frame; keep the per-event log at debug level */
-	for (i = 0; i < num_ch; i++)
-		dev_dbg(dev, "VI calibration channel %u: state %u\n",
-			i, cali->cali_param[i].state);
+	for (i = 0; i < num_ch; i++) {
+		u32 state = cali->cali_param[i].state;
+
+		if (sp_vi_cali_state_is_failure(state))
+			success = false;
+		else if (!sp_vi_cali_state_is_terminal(state))
+			decisive = false;
+
+		bit = BIT(min_t(u32, state, SP_VI_CALI_UNKNOWN_STATE_BIT));
+		if (!(sp_vi_r0.seen_states[i] & bit)) {
+			sp_vi_r0.seen_states[i] |= bit;
+			dev_info(dev, "VI calibration channel %u: %s\n",
+				 i, sp_vi_cali_state_name(state));
+		}
+	}
+
+	if (!decisive)
+		return;
+
+	sp_vi_r0.armed = false;
+	sp_vi_r0.state = success ? SP_VI_CALI_SUCCESS : SP_VI_CALI_FAILED;
+	sp_vi_r0.num_ch = num_ch;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		if (cali->cali_param[i].state == VI_CALIBRATION_STATE_FAILED) {
+			r0_int = sp_vi_q24_to_int_frac(cali->cali_param[i].r0_cali_q24,
+						       &r0_frac);
+			dev_warn(dev, "VI calibration channel %u: R0 %d.%03d ohms out of range\n",
+				 i, r0_int, r0_frac);
+			continue;
+		}
+		if (sp_vi_cali_state_is_failure(cali->cali_param[i].state))
+			continue;
+
+		sp_vi_r0.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+
+		r0_int = sp_vi_q24_to_int_frac(sp_vi_r0.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "VI calibration channel %u: R0 %d.%03d ohms (Q24 %d)\n",
+			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
+	}
+
+	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 }
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
@@ -1493,6 +1615,14 @@ static int audioreach_register_events(struct q6apm_graph *graph,
 	return rc;
 }
 
+static void audioreach_arm_vi_calibration(void)
+{
+	guard(mutex)(&sp_vi_r0_lock);
+
+	sp_vi_r0.armed = true;
+	memset(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states));
+}
+
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
 					    const struct audioreach_module_config *mcfg)
@@ -1520,6 +1650,8 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
+	audioreach_arm_vi_calibration();
+
 	rc = audioreach_register_events(graph, module);
 	if (rc)
 		return rc;
-- 
2.53.0

