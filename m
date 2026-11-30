Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073828;
	b=xbDZq5q1+4H638KZuUODe+UVlYo6x+/9zIPolTLnTGgCS4aKo7bD3sP4qgQsWgbYIyFw
	 6Uv+sbFM8lnKsdFzryVNDiBh7IG6OP1QUytrpDBavM8zD1v6WURJqLVcQ3QAK53rNAe+H
	 GnRl8aGEoVIDrmHOgpYHPWcEDAwDjIsl/0sBj+1PCKKD+smIRPHATUb/gI5WSC5AA0I9M
	 QTXYXSsNmFpgbZc2/89p6iAlzeFNapKLEXLOpmIiRGCTP5IMtMsQFBdJJPJZb44sJOP1p
	 PcZO6o0uQH/E91DbGpnkWFzxz8sr9m0aBD/edVXFFPH5VJNzTtOMojttSJHvSD/e+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DPSuZBKEHsBttV+8gV20FedpN+Hq/mAwMV4aFDPfRZ4=;
	b=g6AI8x85340uxqs2ywKL1k1jam/ETu2zinkOnkFusHQLNzZwKK9jpgOatFGZ3tGpT0TY
	 hZm1NpKnU2ZxL9sILAiMa856pUVpnCrOrr8VJRX2SQ0LBAwr5NniWs+24KtvBVnf1iSDA
	 Uk4NQCXh9B2EGRJ5TjFev1WgLPKeDqpV5MiAw8niHBjO3V14ZJaiaIoZq2M53xkSFKjNR
	 cLSijKXLdQ7Vqn2vySXkir/cS4oddzUUts7Dnr1W83aw+0ggvDk4gJBGNos/HjRnqe9/h
	 p9xUf1o9zLb/CnBCwHEr6kGuNjxNAU4rx/d1Qe2o9FyYx+JZdXFiNuZvZU+j+YtNwrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kEBWxSdv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WF3LLB6s;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1342760A261C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1342760A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kEBWxSdv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WF3LLB6s
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKRS4k1194906
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=DPSuZBKEHsB
	ttV+8gV20FedpN+Hq/mAwMV4aFDPfRZ4=; b=kEBWxSdv+J6vdSO2P2KvMRNXY8z
	d9DNbt2EHfDbVa74VRTyH+0YfPkDfTPnaYSr96Ds2kdUGcXdwtfP7KPepquOTmnz
	ImSHLMpM6PFcu2+/LCawP2a/xYPEVB9ApR2H1uW0eO7kUGsj4dTapnZ1KIlM7Yql
	jB0MpZcW76Tg670XumJKxUG9cdkNqMhA9mWPzbyvgxE0zh+Dhgl7utg7dVCxMdh0
	IFwQ3k1+IKnzsuLC9tEN+T9sbSeyTdmYo7jGMuYFf7Q4U+XP+ACLICzdSDi/h0ab
	OBbLY3JPjiCuRYaD1T9AJpdY/K5IkE5ba2+y+BREzl4QLwC+KDNUQpHL+iQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphs53s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:23:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f2fafeaso1186838885a.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073825; x=1796678625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPSuZBKEHsBttV+8gV20FedpN+Hq/mAwMV4aFDPfRZ4=;
        b=WF3LLB6s5CYgA42wEUL0cQKs2J5xlxhXD+o3zlcgooqcE7E0Q8MJMnHFOey5mpWWkN
         g5UHdnvVyjIeTKusYhPKxcIKLrjUWdhoA1NR8C6LN1tWWAtaL2FA+5gfpshRATAt5wJa
         LqkR54hkwmpD6gGkumMFwIfLjOyxmBY1bhHPq37SqZOCVH5I8w7DGnajCxgDWR+ik9FW
         KjTL02tEgQKYR0yLOBOdIpDbVo0NLN6WQF2qc6t66tzOg00lBae4qK4WO3pgByLmKL/F
         xOg/RDlTUG99pRs/kAsfwAbLthN7NR6S3bFMhYCEEFEBxubfB378Ur5m5VZ0c++5lN/b
         LB+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073825; x=1796678625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DPSuZBKEHsBttV+8gV20FedpN+Hq/mAwMV4aFDPfRZ4=;
        b=x4VdXa7QKqKj601tzhoZUuVq8bQHGrYCXzsw1qtkHkhN6Q1JLri6XoVEruFC6nxuEk
         Mi+BFgdi+YdQQmvUWj2NDng08wlhV9qXP4ftZHMe12fUwhcDQ9qubVfrvJOvS3PbDPvM
         snmKh8MAfKEPO3lx8BG2JJmQMFi9bRrmu38scD4lwKOh7IRxS7+mV+wdXBAv+DXZeIbE
         JpgJ7bzmeN9toJ+sMU7hojfHGFjliNyZKvotz55whpbvR7mbsIdVXEAOg5kXk1HIa8kU
         6LuYuncjbk2q/LCRN4+Uz8sdc39/tO0nJOpEKchtAKW6xkdAzRnDQ3wjQ6utZCnfTxzU
         B9dw==
X-Forwarded-Encrypted: i=1; AL+hErH6IpQ+JkipP1A652vewToQPH7zb/TkUIT7fnaY43XmxiVeAsIie6GkOOSAHZbbRzORqWul7kTy9Qgi@vger.kernel.org
X-Gm-Message-State: APuU4Z+aJrCKDYRH2peW3qP3rwtIw4pi/pdmvoFrCqztOdXzS/2VitXt
	OGVuryQvBU59SdzyemLk3POXqq8sl2R9N8ERxghhLNNZJLpcsYGJi1+FhX1hmGqjU8U3112fWVD
	MTBU1o94YJfNqiSvNUcipx/tep+VpqrBPGbi5G4pZrdi1oDcUzxNIkd7Efwx/cXY4
X-Gm-Gg: AZFdTZe6L85VhCTLB+dAc+kdybIfiAK4J2X1FO3zO4XBLBfBl1b6DDCfBoQK/D5HqyD
	CUc8sr/cNLeIxlGdayYibNqa7MgJPw5m+FHWYhqRNSbTBoB79vwM/y+hjaKUnzvwmbkvG0Uz5XT
	Vd+tSyponqUM5HnhaQokizFH7czWp+cPn9JMr/nEOlMH2toP67AOcPEukXFsAiKtFuZnd0MQ8Yj
	7hlR2+G4l0IRtJzn3VrgWrEL2ulh4xW6XN47pR7MN+bvDuEhJ+CDcBQ33Zc1wZj+tBWxjf2d/of
	uXszkVI9zLy3JliLB3Y46laTpjud/WqXty7bwEuyUiciuNSSfoJ3p8Uv5tPWiG4KOjXbiA8AXi2
	5F8LYDTTui1BrDv0Mb2ffZRkX1ZAWBjzrmvHgtPzrsoTRds+8KisAcvlDiuW/gDky
X-Received: by 2002:a05:620a:4551:b0:93e:94f2:ada5 with SMTP id af79cd13be357-949ba965b93mr6195351785a.25.1796073825157;
        Mon, 30 Nov 2026 13:23:45 -0800 (PST)
X-Received: by 2002:a05:620a:4551:b0:93e:94f2:ada5 with SMTP id af79cd13be357-949ba965b93mr6195347285a.25.1796073824633;
        Mon, 30 Nov 2026 13:23:44 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:43 -0800 (PST)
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
Subject: [PATCH v3 19/24] ASoC: qcom: audioreach: add speaker protection calibration state control
Date: Mon, 30 Nov 2026 21:22:53 +0000
Message-ID: <20261130212258.7376-20-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0de962 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=w_sgUqFDBmVKUPfu87UA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: QzKEBUS7ajasprwC0VRrBJM9ikUBDxKX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX7BTDSQ//RmjW
 84jueONVzW9/TeeiMZM5AIhLyKireVxK19+kzhSKZFQluXBxo4tHCK6qLLGEn8TA3J7QR6EtYR1
 7F7HnObQwuzbQCViRug2wOT5MejJ2b4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8Huw2r5TOcxS
 dRYJ23AJgLmrqVGuwnjfSzZelWE3e2WVK9cdLtPLSZGOBSPN9lDPkGkdi9c3ND9CjmI7H7FIBU9
 7whSdYJnzdmg5pT1JWfqrmgCwC+AMFWIgjSQsRSXhlK4v34JkJB8f9eRTv04w0XZopbDU/p1M1A
 MNDx7D0OHfXQjfsFW18aY8LQIPznTP1W0iBeH49FneG/28qsHO54ZkFGnekmeae7+REkLLHlYJ5
 qtDFaIKa/IYtwG4uAhl3U2wZpzJzik8JoCvud8PWLwD1CRT8YPG8dhKhShzmPGWwOJDL8BJPMrf
 L8XvE9JZqxKVJxAWtB25Q8fAWI/o9ZBrX2Xftq4D6RGMJ+ZccuPP6h6RZSAxuVUIkR20MEoMltO
 mrydC0x1UtQiL9tDKkJ/t/2h8uXUewa4Cxx8KoVgP896abpAUG78r2S6aflSeK0TeGCTl6053Zk
 aBpzC7NqJw1WNVb+4bQ==
X-Proofpoint-ORIG-GUID: QzKEBUS7ajasprwC0VRrBJM9ikUBDxKX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

Add a read-only "Speaker Protection Calibration State" control with
each speaker's last calibration state, so userspace can follow a run.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 60 +++++++++++++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  2 +
 sound/soc/qcom/qdsp6/q6apm.c      | 15 +++++++-
 sound/soc/qcom/qdsp6/topology.c   | 63 +++++++++++++++++++++++++++++++
 4 files changed, 139 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 789f9fc3c979..0a6c881f5cd4 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -23,6 +23,7 @@ enum sp_vi_cali_state {
 	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
 	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
 	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+	SP_VI_CALI_ABORTED,	/* Graph stopped before the run finished */
 };
 
 struct sp_vi_r0_result {
@@ -32,6 +33,8 @@ struct sp_vi_r0_result {
 	u32 num_ch;
 	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
 	u32 seen_states[MAX_SP_VI_SPEAKERS];
+	/* Last calibration state per speaker (enum vi_calibration_state) */
+	u32 last_state[MAX_SP_VI_SPEAKERS];
 };
 
 static struct sp_vi_r0_result sp_vi_r0;
@@ -1658,6 +1661,21 @@ int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
 }
 EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_t0);
 
+/* Latest calibration state per speaker, 0 before any event */
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	count = min(count, MAX_SP_VI_SPEAKERS);
+	for (i = 0; i < count; i++)
+		vals[i] = sp_vi_r0.last_state[i];
+
+	return count;
+}
+EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_cal_state);
+
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
 {
 	struct sp_vi_r0t0_cfg new = {};
@@ -1744,6 +1762,8 @@ void audioreach_vi_calibration_event(struct device *dev,
 	for (i = 0; i < num_ch; i++) {
 		u32 state = cali->cali_param[i].state;
 
+		sp_vi_r0.last_state[i] = state;
+
 		if (sp_vi_cali_state_is_failure(state))
 			success = false;
 		else if (!sp_vi_cali_state_is_terminal(state))
@@ -1806,6 +1826,46 @@ void audioreach_vi_calibration_event(struct device *dev,
 	audioreach_sp_finish_calibration();
 }
 
+/* A run cut short never reports a final state, close it out */
+void audioreach_vi_calibration_abort(struct device *dev)
+{
+	unsigned int i;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	if (!sp_vi_r0.armed)
+		return;
+
+	sp_vi_r0.armed = false;
+
+	/* The DSP never reported on this run: keep the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states)))
+		return;
+
+	sp_vi_r0.state = SP_VI_CALI_ABORTED;
+
+	for (i = 0; i < MAX_SP_VI_SPEAKERS; i++) {
+		u32 state = sp_vi_r0.last_state[i];
+
+		/* Slot never reported: not part of this run */
+		if (!sp_vi_r0.seen_states[i])
+			continue;
+
+		if (sp_vi_cali_state_is_terminal(state))
+			continue;
+
+		dev_info(dev, "VI calibration channel %u: aborted while %s\n",
+			 i, sp_vi_cali_state_name(state));
+		sp_vi_r0.last_state[i] = VI_CALIBRATION_STATE_INACTIVE;
+	}
+
+	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+
+	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
+	audioreach_sp_finish_calibration();
+}
+EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
+
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 const struct audioreach_module *module)
 {
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index fb3f2f61e2b1..4db93c7f8829 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1141,10 +1141,12 @@ int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int
 int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
 				       unsigned int num);
 int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count);
 int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
+void audioreach_vi_calibration_abort(struct device *dev);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index c410e2f6e6a3..35daf763287c 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -815,10 +815,19 @@ struct q6apm_graph *q6apm_graph_open(struct device *dev, q6apm_cb cb,
 }
 EXPORT_SYMBOL_GPL(q6apm_graph_open);
 
+static void q6apm_graph_abort_vi_calibration(struct q6apm_graph *graph)
+{
+	if (q6apm_find_module_by_mid(graph, MODULE_ID_SPEAKER_PROTECTION_VI))
+		audioreach_vi_calibration_abort(graph->dev);
+}
+
 int q6apm_graph_close(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
 
+	/* Covers a graph closed without ever being started, e.g. on prepare failure */
+	q6apm_graph_abort_vi_calibration(graph);
+
 	graph->ar_graph = NULL;
 	kref_put(&ar_graph->refcount, q6apm_put_audioreach_graph);
 	gpr_free_port(graph->port);
@@ -854,6 +863,7 @@ EXPORT_SYMBOL_GPL(q6apm_graph_start);
 int q6apm_graph_stop(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
+	int ret;
 
 	if (ar_graph->start_count == 0)
 		return 0;
@@ -861,7 +871,10 @@ int q6apm_graph_stop(struct q6apm_graph *graph)
 	if (--ar_graph->start_count > 0)
 		return 0;
 
-	return audioreach_graph_mgmt_cmd(ar_graph, APM_CMD_GRAPH_STOP);
+	ret = audioreach_graph_mgmt_cmd(ar_graph, APM_CMD_GRAPH_STOP);
+	q6apm_graph_abort_vi_calibration(graph);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(q6apm_graph_stop);
 
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index 0e28c68c735d..a19efbb889a8 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1548,6 +1548,45 @@ static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
 	return 0;
 }
 
+static int audioreach_get_sp_cal_state(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_cal_state(ucontrol->value.integer.value,
+				       MAX_SP_VI_SPEAKERS);
+
+	return 0;
+}
+
+static int audioreach_info_sp_calibrate(struct snd_kcontrol *kcontrol,
+					struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_BOOLEAN;
+	uinfo->count = 1;
+	uinfo->value.integer.min = 0;
+	uinfo->value.integer.max = 1;
+
+	return 0;
+}
+
+static int audioreach_get_sp_calibrate(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	/* Trigger reads back as 0 so alsactl restore of a stored value is
+	 * a no-op; writing 1 arms a single calibration run.
+	 */
+	ucontrol->value.integer.value[0] = 0;
+	return 0;
+}
+
+static int audioreach_put_sp_calibrate(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	if (!ucontrol->value.integer.value[0])
+		return 0;
+
+	return audioreach_trigger_sp_calibration() ? : 1;
+}
+
 static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 	{
 		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
@@ -1557,6 +1596,30 @@ static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 		.info	= audioreach_info_sp_t0,
 		.get	= audioreach_get_sp_t0,
 	},
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibration State",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		/* Last calibration state per speaker (enum vi_calibration_state) */
+		.info	= audioreach_info_sp_t0,
+		.get	= audioreach_get_sp_cal_state,
+	},
+	{
+		/*
+		 * Write-only edge trigger.  Writing 1 arms a calibration run
+		 * for the next (or current) WSA playback graph; the mode
+		 * returns to Normal on its own once the DSP reports terminal
+		 * state, on graph abort, or on the watchdog timeout.
+		 */
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibrate",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READWRITE |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_calibrate,
+		.get	= audioreach_get_sp_calibrate,
+		.put	= audioreach_put_sp_calibrate,
+	},
 };
 
 /* Kept apart from the topology SP controls, so FEs have them without it */
-- 
2.53.0

