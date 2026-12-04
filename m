Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383903;
	b=OgspF9jfRBlnDLQcK53t/EEnnjeVG8knFnsiptfedSJ3SFuX+wgsuoS1xO3iMBCUY+ub
	 zaLcfF/5vYvTpnQ88zF9qd81fZaKTzWbbN4akEWWSn2mK9DwBY8COf/eXHNXI3G5gH/Gn
	 Ctyg8KWSzuAvKl65RdmTufyhJpx+mtediPQkZFsfXkD4pSCPlFezSLtHrBj34c1iHKsmt
	 S9CJXRVfCDkiWl4lxIhbJqILQVCOKFjz/+OTHpZxwLhLqu9pX2HYhPsKMAbsC59P+HIaw
	 2mOUBJSj8JTnr1NEM4It8dHA+7+KIFDb6/IfLhqYXIceSl9yIsUZ8ImxY+KrUGzeTqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VeNCnVlQIalUSPQmHj0YhvT5xOZPpGH7FS+9Ev44tBg=;
	b=aLSc/Zz9HkaB9edSXJlkyFQ2m+ztqqW3SjIJE2xQCf8q7LYX4IYDzySE6AlgGOXzf4WN
	 wE3rPGqmOj4tHgfwJGj9Bnwal9vZJLVVUhK3omIxlt5QOXgHY4VAZYvqMGlvRhDrVQ8rc
	 HVBu8zO7ZOqP9XUGppmhcz7VlS0HMneKA6QrYJw2nOjFNY3dblm0Oycq4JDH5C4l5r0Rh
	 1dobpRhfP23myg6wb2tdtOTE+DEAjlXGVgsv9waS6mAXrI5dvWrZqJ2V0B4T11u/dWGTe
	 o9XYuKNDGAHji/i8jOqyqMOJodAMT6OxvrSyr0mmoXgkkujdrTD2Zug5ur1JP3OppWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLtlrZFK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TyJxU0gJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC8E60A3832
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC8E60A3832
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLtlrZFK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TyJxU0gJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJ8YC2472508
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:31:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VeNCnVlQIal
	USPQmHj0YhvT5xOZPpGH7FS+9Ev44tBg=; b=QLtlrZFKcfzBRg9sXJPaoJlRG3K
	Q2tWzq9PtBkV6t+raNut4XMVL2sgIWDSkWSK0lXp8JTtLYJbYcokYTbHW+hrJPaF
	zShtjfx0ldmu7N4CFLKp5JoBlid4JgXuL0WHGHh360rxWPsprmXps52LIBzv6GYs
	OuJU/9ibhQjZFeXpP256ojk9OSejdbdJbSQMR9k2bxHdi7Ewv40QUu+uYsnONqm5
	0oQpE9mAGrVfRyCRiSqcIiB787fPgsr4p4bSoQEsOP2Mh7rL7b33BZiU3Cd5EH1p
	ZSJoSwBf52fGxeInMa21F7+Et2nZAy68KZJEGVz3LCKQVxnHvnak7rIajew==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs47m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:31:41 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e0e6de971so130247241.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383901; x=1796988701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeNCnVlQIalUSPQmHj0YhvT5xOZPpGH7FS+9Ev44tBg=;
        b=TyJxU0gJIQucLwYcj//sFfw9wzvy/585rAEHU6nHRr32yfNo2IRfLDVO5Sh6v6y51u
         Hs4TJ0CtXMPngiUc4GxzIimqTlbcFaOqfPbqyXY8n8F0+j++r1zHwhqg0hla8XHY/0TL
         NnaSjot9/gNV5BJMicE6S7iE83qQ0zmIg/czBD0hBOawqqEnWBR7QorYB4tR9Gk4rGzv
         zdDKQAsamKGlgEX3+CXzxAPKMPAQHgg3xRLhxc262K4S/bXpxJuD4zljZFjP0wvVRixq
         9ZJ/uEkcegAiUOOQ7/xpcL5raobxnoWwQ0qwbfkEIX6ZseooOb8/k3bNwqAl7wEau/E3
         AU5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383901; x=1796988701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VeNCnVlQIalUSPQmHj0YhvT5xOZPpGH7FS+9Ev44tBg=;
        b=JcG8S0Nyg07TPQRcBTMgGLdx3xIWBd3iUd7FQnWQbYMCviF84dj48dFuEEwjh0A+Q9
         2DhQGZaX46Cb6t8qocGRfiY2Mnm1dsjEWzqZlCa/aGpWepxK6ZJhTdZx1KIcMc0cxiVU
         J64hGZ8J0LHYaQGuW54UkpS2KsS24OF8AD/5hMPbb54XGEL12G3zPxp88gxthCrpp/O1
         tEO9RLTUYyFjmei2TwRqf8f7a/w74oYRNvj3dLcUl8e++WcNgpUQrx83vD4FF5Hyy6gY
         SW3Xd9vwsiQvImsU/5cLeO+KQfwNegtP+HJ39VTE+3pjhHjPVMdve1FFCuLave1zpRrG
         +lWw==
X-Forwarded-Encrypted: i=1; AL+hErFke86YlJemPpW4mwdMjjBnObvoV99l7l0dnnz6IbX+Xmiw2l5kHZjFlX42XfRZuXd5vcbV7Dq7HRog@vger.kernel.org
X-Gm-Message-State: APuU4Z8VpbfKnEMbf50r9bHY+rGDrjZ15n5frocZe1X3LBD5NOpN72HH
	1hBF4YmtltmS6X185SURZKYJdu48wrpbcDpVEMS8VWA8CgZTyGwAPbd8xinSt48HUY+XCJA93gD
	eD5E6dgvGO2TexlnjAgij1cRpEWr2B9JfNWi0yrYCY76nmVFSN5F8lQ1VAf1JQ0bV
X-Gm-Gg: AZFdTZfOwN90s00TMNjS0eup7VAV4XRDe0K9xAFii4WieEi3T/43bj7CiMs2VUE6lch
	2UNnWqHV2diRFWI3PYd21Acm//QlvhnpDdY2QYungXV4Mj837XuKlMSRUnWloPXJjWv3Dq6x1k5
	jFKVURWhS1BJvLdLcWAMPG3xkMXmyEWubbCFp4i4D7+0YUOiHJCc4+hvFbUJCRwmFyqrJEvL5Tz
	9+V+aW2fu5zsw7mCTUzbwwH2eRYqDpfahFchWPGuArSU1QZkkaQdINE0tpgcj0aypc/HONqwNSf
	xxBZWfqu9fpHH8qW5K2Nvku8xotretnhSVP7uoVWFSP5H85gB2U5hdxGQUtX1gUqEGb3SjFwTJ7
	7QaWOs7tsP6hqU7jZHlXP3ESN1wBp2QIPBgfAz0Z7NPHIlSh8+pJ53Ss9quZrUdXa
X-Received: by 2002:a05:6102:c0e:b0:7c2:635a:4f4b with SMTP id ada2fe7eead31-7daec8a410fmr1125614137.29.1796383901192;
        Fri, 04 Dec 2026 03:31:41 -0800 (PST)
X-Received: by 2002:a05:6102:c0e:b0:7c2:635a:4f4b with SMTP id ada2fe7eead31-7daec8a410fmr1125574137.29.1796383900459;
        Fri, 04 Dec 2026 03:31:40 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:39 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 12/24] ASoC: qcom: audioreach: cache VI calibration results per speaker
Date: Fri,  4 Dec 2026 11:30:48 +0000
Message-ID: <20261204113101.1141644-13-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a49e cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=9ZV4jQrK44SIZejVWmoA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: 8u-GMZAUaiGm-v6___gYOipNm9Rb6XNI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXzsO5zrWfYs2u
 KmFrGSRJ1iWd40Ca8zljEyMcVuNUyvXTXfdK0BTLu27uUGJotioIq4tW3r67wInrfHRXftEGt9V
 8ZyieSGjtEL73WtAwx+RClyTcOqKm3Cl5s2OTqX4c9QLdgLyhO2hrBGQMlaUE6ndoYnc4CVWj3s
 YF0B2HQD8MZCXNB06q4+gttTYSON7+G1nPGpTAVnHs10pGfeqaSu1JnpX2qToSb3qfIHz2uAVMj
 ZTs/NEm4s4BisYxtoQUAseE2zOv/12ujeak9RAA+rG76QQoduEv/p0fg2F7R/jJ6HPeCNTWCoLk
 p18Zw7M4N/hz3MiBXX3eVwDzW4wa6ubeU+78DTNHy10EGKfLHd+bSEHDSIhQK/Z1ti9VLQ8ANkT
 CfPq/N1P3Cu3AqGGSTao33Ps74wGCmLTWFwsKeQYirCWxPbNc/DCa7OZo+x5DyRppbY2xBBgHBf
 7yjPmVRX/ilRSMGImOA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX2iSN6g3wJLTa
 aOhtPVDCP9RqSyabruAd0R+WlurEzn0DArFrrTMcJVq9MAGhUEieq9U0K6KQmk9gT+u5+giTknH
 C7wLtM3oHZ2MQIhAp1l5ahcv4LouOHQ=
X-Proofpoint-GUID: 8u-GMZAUaiGm-v6___gYOipNm9Rb6XNI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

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
 sound/soc/qcom/qdsp6/audioreach.c | 134 +++++++++++++++++++++++++++++-
 1 file changed, 130 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index c7444f8598c8..a187e0b13633 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
 #include <sound/soc.h>
@@ -12,6 +13,25 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+enum sp_vi_cali_state {
+	SP_VI_CALI_IDLE,	/* Not calibrating */
+	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
+	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
+	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+};
+
+struct sp_vi_r0_result {
+	/* Set when a calibration run is armed, cleared when it ends */
+	bool armed;
+	enum sp_vi_cali_state state;
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	u32 seen_states[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0_result sp_vi_r0;
+static DEFINE_MUTEX(sp_vi_r0_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1436,20 +1456,116 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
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
 
 	/* A payload with no entries gives no new information */
 	if (!num_ch)
 		return;
 
-	/* Raised every frame; keep the per-event log at debug level */
-	for (i = 0; i < num_ch; i++)
-		dev_dbg(dev, "VI calibration channel %u: state %u\n",
-			i, cali->cali_param[i].state);
+	guard(mutex)(&sp_vi_r0_lock);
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
+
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
@@ -1489,6 +1605,14 @@ static int audioreach_register_events(struct q6apm_graph *graph,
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
@@ -1516,6 +1640,8 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
+	audioreach_arm_vi_calibration();
+
 	rc = audioreach_register_events(graph, module);
 	if (rc)
 		return rc;
-- 
2.53.0

