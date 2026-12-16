Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408256;
	b=ACCjJNB+QYofZI6DmkGMeLd79o8zUfZi5svm3PlcnrN/Pj/IhDjldAsfbspEnh1U25Yi
	 pOCouSuIfMX5N8x6O6ZaJkEu8h/LKAUg5Ou5cF8rWcjmETFMQqND+6QJ2wcqi2vb8XmML
	 89QdoZJhYbMibioAXA8YAvIVrsNaYFgPRLS7VtPkvxsGf/RJOnLuwCoJeaFgGbHOUZjuo
	 tmDHqb5VvQZO/aS/W6Q0fj+wc5Cnc5eRagA24TvT/Nli7PxLeQAoCP/UQ1JIzVDk6gcqW
	 heQWmX4gW6xODF6dHRwxvM1U6F1PMxa61VSFA5ocJYH1Pr/vWUm3XebKisjJh7UpRCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I3xULyPLBodYd7PU3ipk5yiGl5O3boapqY8KjvBvM7c=;
	b=cLJRlgRkKXTHKHXUB0rgUOmS2gUQBT2JoGkn2HEat4zbKARhIgYBJ3kyic00uBm1/D4E
	 ZBULHnpS8i/J5sgkbFRwien1MQunzaYaCTPWWwFQgbgYPGiY7ZFcJW/ff2HvE7/qpzwlF
	 +k8EIYOYMD//8n1sbH61P9qrbSR2RuCuFe3VMU5iz24Hgj6dTWAQASM3cTcIYk71I/60S
	 QxfySzdgo2d+70Z+fO23iPCREtWRvgzYOOSctUuTVIFb2i/5DyF+uoeOvhCyHrhimV65i
	 Icy/NoEGf/Smv09ACL3UN+7RlLr3zkv23AKaOP3nM9EZeb4HoCEMoHRtV5zdGSXq6Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZekFmbj/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3+GIpYb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4506160A6F51
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4506160A6F51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZekFmbj/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3+GIpYb
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7wZY52956201
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=I3xULyPLBod
	Yd7PU3ipk5yiGl5O3boapqY8KjvBvM7c=; b=ZekFmbj/WiOc05tK1jUT5NXZETT
	bSI+R2+JcT9ZEQW+I2T4a4d7vKHsRBgB/sFOTdetZs0T54zAAcEGTb0Q9TwkZTtt
	dU14iZyoYJ1/wedFaHfnEvJiQQS22rJsdcELUcwbRdn+F9MVawoS/y64pZBl4mlc
	EtXoev+PNmlvCsIGgwp3mTyrnM29NY3NS1RXvPHoYQbWD+LWh9xxmZRX5iV/70c+
	XLrmzGZPdOQhnFEODTkduKSVnwyzviAxN72PYYQSpugnBbKFIUaDUNNOeVcGXXOr
	iyeT1SFnkQfAkx7WaHcRbz3bY1FzEj9s3Rb0gel67rHi9DWnjwzV3JYxK1w==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bwg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:15 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f0286c75bfso514258e0c.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408254; x=1798013054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xULyPLBodYd7PU3ipk5yiGl5O3boapqY8KjvBvM7c=;
        b=A3+GIpYbvUA6iY9jJXI1+GqaL4jXrIjhKdOxN9f9sjwpXVOEcCsdaJmg1QbPJguObJ
         7VmxbhHS1qp1WUlQjiKwIFZJfub21+EW6Z59sZX/RxJrmAE26jJXtB2SvoOQ0bz1xqMD
         HG42i27oAg2lLq79ZiHO+plrwtE4kGdGx4crte6UfHGFjyoo6oMYbGnVdmcypNbuJq+f
         knvYknf0lIZPicxI49Y7YOFWcikAhY2vTNuY6i6Llt6g6JBdMbvhc7w1QERjPxoqWa+d
         8B+HBm95YHWVADTy6Egcb/fffVTAOcldP92zpTbIfqrxCMkrnjYTPa/Cx3e3AY03IRaQ
         BMvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408254; x=1798013054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xULyPLBodYd7PU3ipk5yiGl5O3boapqY8KjvBvM7c=;
        b=cfSqVzJBN+nG3h/ftT1bOV77c5qkNctgNe35o1RkTvGMaAGeKqd8V+dl0E8rmd98tZ
         I8DibfR66zMBbgmuBd9lHK+PLk07SQE3kHrmIPUaxX58J0zsCML6rT1sSwwMpwQFfRZC
         a5Jzak5R9v137Mz/WWlmyQjFnQ3FuaF7GfZ40JGUVYubZDsHpb9U0J1XJFgZK04nbapx
         6RDLqus5c0sfqSJKPuDFWhpHH26eiGtYS2b0u3Q7yurUqe/6RioTBL0cfcr68wN1g446
         vM7HOzge7jIES0sKjvQhomjOPzuaDuoq2kN2/E33NYPcOeYD2HR7JhHvqja4sq7dIplR
         LJGQ==
X-Forwarded-Encrypted: i=1; AL+hErHZ3xnmnVqWlgtaN/8I0jKzdUdg49A5jDI4+w0klCY6z49nfScENEG1CO2PPKYUQVL1H2hr6LGAtDAC@vger.kernel.org
X-Gm-Message-State: AB4q+uHNZxKCVIf4Z+qr6etNFi6xj3eBbezFRcbi8abfzGe9EzlZUWuc
	qMZQ3nQSYdg5u38qBgXBWNjLaTYVERYbStXo67eC6ZX3DFqIDO+nFM4gGgzPfOxDZcVzID/rUQo
	PM0FfJEqqq7qjZ0lg3t/7t4XVLHS0Vwp3k2zNO0JfgHiepQPUSs7x3a2atPeHvLZk
X-Gm-Gg: AZFdTZfLZDAF1iriMtKTw2bAj16IHObiz17Q7M3zrswARnBVXpcX5Y+lg1JPtuf3ZgK
	+/ArAe42mvtW5vZSi8PcTgFg4yQuqYl+qQNeFtWEDaX8fGDa1yaXEV4mSb+tOMDmO1dZ4bYwhTh
	IL7hfPzrLraTsNCEKTPCTSU/rypUhcrma4Pwsv1ussuDw2o9vDrsznlOWeZUrdTamY2n82CeiFd
	bJ0+lePDCSNEErbsAGVkoGbwCly3H22sNkzhzq5Pr9A1OZFSBogZ0RN673DV/baV57XVx/L2thm
	KmqZsxY552Bw7ns0ppk8xG+VTTp0/G7uRzYbzidmyE33ldJPF8+wACh25xHUXjj8kL/7Q9582/Z
	FOlYEDReCzX4mZh+AkbdP/L+MFkPE7zmtfV76a7l6VKX9SjDWz1HaAQmJglJhEsQ8KRltMS5ACe
	Q=
X-Received: by 2002:a05:6102:c16:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dbd02616a2mr1017450137.14.1797408254474;
        Wed, 16 Dec 2026 00:04:14 -0800 (PST)
X-Received: by 2002:a05:6102:c16:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dbd02616a2mr1017437137.14.1797408254012;
        Wed, 16 Dec 2026 00:04:14 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:13 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 20/25] ASoC: qcom: audioreach: add speaker protection calibration state control
Date: Wed, 16 Dec 2026 08:03:18 +0000
Message-ID: <20261216080323.19893-21-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245ff cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=PtZXKgXIBpD1pWcnlbsA:9 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: yN-hQKDbB76qckbLImsZ0yxYXB5ltsiE
X-Proofpoint-GUID: yN-hQKDbB76qckbLImsZ0yxYXB5ltsiE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX+OFEs3iDeyPR
 gtUBckXDm93Y6QGr3jnI/0bgxAiji7qDVGdUNNJwtV4HQIV8JnUM0vtLr9PiR1gDzs0kC61waSR
 gXHZ5O2jG4peyAYS8jata1OvX82wi4c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX50ogO2wDEEGl
 PxWpSQgOG17mntUkas1hXi8dJi/PttdmYEUMrYfTzJhowBCV3Wi8M7ZxGV2CCT4uCH66CyWB8hM
 onDR7o8LloLh/z7akE3u4VNklRn8DUG91L4tsqHqPs1SFzDsG4kS5RS/cFMvgcXKIfNSNmYbafh
 qvAqvnbkgxVWBk21jq4tZtE9V4gZ7ViGvm9++sZuYaIwMQOnK5fO7dlcZkZ8IKZ175wcpXYDUeo
 3GHmQRcOzuQOUCwY98hGLgMCh8a14xVsb3vJA8Skp+fTF4QNPopWwf2pPkx9KDGuGxnyVH+7Dua
 P24EPnZIzQxOUfcCFj1VeVaratmeyMXfQE4KNJoqiMjjDQ7UnfhVsiOYaBKvG9YMiFV6S1EVD1z
 WTpZungMmoHg7QTOhYQ072qYttMpnNlEK0cvfW0pl/8gCZXMvPvkdcECUfDsWzJmVpeeOzyeSHz
 vZ2RC15VdmE7opFF6IA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Add a read-only "Speaker Protection Calibration State" control with
each speaker's last calibration state, so userspace can follow a run.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 30 +++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  2 +
 sound/soc/qcom/qdsp6/q6apm.c      | 15 ++++++-
 sound/soc/qcom/qdsp6/topology.c   | 74 +++++++++++++++++++++++++++++++
 4 files changed, 120 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index cd572406f63e..82260a113aa4 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1697,6 +1697,21 @@ int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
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
@@ -1787,6 +1802,8 @@ void audioreach_vi_calibration_event(struct device *dev,
 		for (i = 0; i < num_ch; i++) {
 			u32 state = cali->cali_param[i].state;
 
+			sp_vi_r0.last_state[i] = state;
+
 			if (sp_vi_cali_state_is_failure(state))
 				success = false;
 			else if (!sp_vi_cali_state_is_terminal(state))
@@ -1859,6 +1876,19 @@ void audioreach_vi_calibration_event(struct device *dev,
 		audioreach_sp_finish_calibration();
 }
 
+/* A run cut short never reports a final state, close it out */
+void audioreach_vi_calibration_abort(struct device *dev)
+{
+	if (!audioreach_sp_close_vi_run(dev))
+		return;
+
+	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+
+	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
+	audioreach_sp_finish_calibration();
+}
+EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
+
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 const struct audioreach_module *module,
 					 const struct audioreach_module_config *mcfg)
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 18dc90b1f4ef..da33c6425e7b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1142,11 +1142,13 @@ int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int
 int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
 				       unsigned int num);
 int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count);
 int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
 void audioreach_sp_shutdown(void);
+void audioreach_vi_calibration_abort(struct device *dev);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 352ebffdbd3e..96cf252dfe98 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -818,10 +818,19 @@ struct q6apm_graph *q6apm_graph_open(struct device *dev, q6apm_cb cb,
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
@@ -857,6 +866,7 @@ EXPORT_SYMBOL_GPL(q6apm_graph_start);
 int q6apm_graph_stop(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
+	int ret;
 
 	if (ar_graph->start_count == 0)
 		return 0;
@@ -864,7 +874,10 @@ int q6apm_graph_stop(struct q6apm_graph *graph)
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
index a5468d1c252f..966b7c08b8db 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1545,6 +1545,57 @@ static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
 	return 0;
 }
 
+/* Last calibration state per speaker (enum vi_calibration_state) */
+static int audioreach_info_sp_cal_state(struct snd_kcontrol *kcontrol,
+					struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = MAX_SP_VI_SPEAKERS;
+	uinfo->value.integer.min = VI_CALIBRATION_STATE_INCORRECT_OP_MODE;
+	uinfo->value.integer.max = VI_CALIBRATION_STATE_LOW_VI;
+
+	return 0;
+}
+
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
@@ -1554,6 +1605,29 @@ static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 		.info	= audioreach_info_sp_t0,
 		.get	= audioreach_get_sp_t0,
 	},
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibration State",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_cal_state,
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

