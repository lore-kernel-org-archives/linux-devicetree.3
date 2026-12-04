Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383909;
	b=ZGYGfHrOf+yOqJ4f7FthRPUXyICzkSwxE2E5dzJoZhXRFdNoOrFqwCbIRdbt2SDNkd1V
	 sK+q6nwcwMxsJ78YwBHUpoMWK4U/0tK5oNUE11IdkYWqwrBGmN7UKNUvyRMFUsR0XATrV
	 KPZMqEgn/u80Yy1KyasG+IUnWCcUhpL98tctsFqUG4VGGODcAn9i8cy8zfmRGb2VDiMrY
	 85BDlSd5OeWW4rqQV9coNslOBr29iz/8MiN1IS+R1xKquUjtv6ywkutiNQVInjn6qCimT
	 jU4OQTWPx1KVvr2cVVTwKZCs66UrwFwmJRXKWk0GWrkjIlrh6bGc8ORh/tavrByldFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
	b=fO3uMZcElYBtrGYiAgZQQqXi0yVDIPslijFxRI8y3FT5SX3CGdgn5Ng5FHWp4lY/IKE9
	 8gvYkzF2kUhLvmqzAMR6dcF5tGdSoRSu8tval97sNhuCgtHq9kCatVnHnnk9Wg/tAl01n
	 HuEQIRoSfP8e7L+u/OTTegWSDn2s2XXO0/Elddepb2R5X3LS8q/nljdszsvEqOJZBj1KX
	 V0xoy1To69e8k61wZPEBdSZK4mqZLn+fiw+MCDcMU7biOg1aPBVlhj345MnnweJj/mIdo
	 9uq2A7sce67fjUKAaTffhvUkFaShEBnBpb/V0YC8VWe0B7yJZZK3u1T38rYiheRVvMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPSOKtVd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ObCJGB++;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E932A60A6F4A
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E932A60A6F4A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPSOKtVd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ObCJGB++
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BI29T2756063
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:31:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QwUOiNs7yLe
	HGaqrTVWxGp4yINu76FhTSOHEzS1iazs=; b=XPSOKtVdWCwW4yHNYTO4F9w0Ule
	8YS7uNPlSqUWqBJ+3CnNCKouIDp0SYFwFlA/8jwlBLU0/NKNfnZRAsWQmfRGH41s
	zqXq1q0b04+c+2Sf65vL65GR8BBfkjkQ8EjZ6GDMI6jQdr5g8gsgnulYAlvGPG/N
	w2x77/uaFdAe2vpdxFkS4aejvBpQvtUGgP91lMhWqqKzE0pu9NxXKhonFS+icxX3
	9qSkuV4MyIlzKRzPGPo8bHenPhOUW6GfRqIrZn8kTRz7ECy1A7DJoyXUh630X9o5
	1z2kCes3QplXqg4hZLn0BB1iIt9Wmg2uhSv02CanTspq2TW3OTDakTGPGFw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r13cq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:31:48 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ec691518so1611079137.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383907; x=1796988707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=ObCJGB++dcwJpYSHFqu2wgL7esBsmJc9U23PBP99p7FHeNEpCRgA6f1xrnKb49JB7C
         j/gmNVVHixdrrUYubb1wo4SpPWy8zf1TO0pogZBBCCbiS+739NQsploG0vT4t8foIYbQ
         mflvtC66+c2Dza3D6BSdA0B3kDteFm/GpVIrP96k8mBVnxSg925Y2SIhR2xll5BopffV
         d9Qe7ck8YwiID5DuMj5PGBXn0I/tGYM89TT7iTBq74RDrlexpLiPe5FJ+rxFQ+gWi8i7
         jalvl1KMgHOPH4I2GB0NonHtdV8lSTW6jxFyWjuaKQABedUJyoSxEA/A6hkrYAJ4+Dw/
         jm1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383907; x=1796988707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=0LEadwzyfwvyyYfEzQsHsSCR5bSZgFpSLqycGpzYGwpESrFCfclcobJhIrGFAlHwwg
         XsT2Q6L1EKpntPHRuXdMkgtNTZWZ9a96mVTBDXzPz9M5bF3kWMN8JhkzIynwnuvyngka
         0JZtLuOtJ49d7g/XvbTWr+lpAZvwiluso2s7TEYQ/kfMjekZBPYo61AkVGMA7Uglt8PN
         id246c5lVRxmfWgachFXWwCl5JE+Vo6y7AMbQlW0rkJWiZMj74fVBXgSp3DMzQx3amL0
         0oIL2TkC2QhnuD0SbMo246UizyOvo1j+ZQtHBQq39Vgad1IuiEPCewFnL6coc6eH0/Cn
         aUYw==
X-Forwarded-Encrypted: i=1; AL+hErFwM/AVcBnjuCFTnt6ACVSYkJVPQzXvaTm8IzdzKFjLD1szHxgj1xZCa9KuIXwvo2prT/S7yWjXtDMp@vger.kernel.org
X-Gm-Message-State: APuU4Z85OWnMzC1Wo/b+zd/nt+C8aPtYTIRlshYiQFY0ptpv+KD+RzL6
	Bkt+B+3cTkJibjxSTsTrUeQUEIyQ33m512/p9b/uoy17ujZFsOEgcW+aT5tu02cIpaALan7iumi
	1siysUdkLLcd1wOKs2XanFq9IE19BZYIUw2sAT4ZNCmCp3NhrxbQZQ/nZQuwGQiEN
X-Gm-Gg: AZFdTZfIafNUevFjvCikDm24io/HS6KArDgcRTg5m5lpPuCrip90EGXQW3KjREultuO
	jo878uFg6CdkgYboIMEivzmKqaz+sc6+3Xw1IzlPB0J2DUiUAlLFXbRxxEIL8AmiPOansOKGOvm
	elG1rV6XA8eSdX966VVSMr4TTK+FBGin0g1fALGci+TCJTMYj9eb6ddQ9C8DOl9bG2Liql4CcVk
	JYeuMxSmMUUv7faU4TJb7hNbCCl5AOmzfJtKEcLbxdv25ISDsYpQPE0wFu7//w3iZANkLGrehnX
	tYQQTfVUba1lhgxmJMccLHSydMcPWHjc39pv64TpKQlMY8T8obi3DjnTBUC9MNBBUXKoU2Lkd4N
	mcK+3YlbWl1s4NcpL8v3B4DeG5LYzyAQAxWsyz2E6KCXB0dIVoOCQ5JeaYCbQKAUU
X-Received: by 2002:a05:6102:6892:b0:7d2:d570:4742 with SMTP id ada2fe7eead31-7dad6acbbf0mr3722456137.32.1796383907157;
        Fri, 04 Dec 2026 03:31:47 -0800 (PST)
X-Received: by 2002:a05:6102:6892:b0:7d2:d570:4742 with SMTP id ada2fe7eead31-7dad6acbbf0mr3722427137.32.1796383906652;
        Fri, 04 Dec 2026 03:31:46 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:45 -0800 (PST)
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
Subject: [PATCH v5 16/24] ASoC: qcom: audioreach: add speaker protection mixer controls
Date: Fri,  4 Dec 2026 11:30:52 +0000
Message-ID: <20261204113101.1141644-17-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX4zJ6wR2iAD2m
 QxwYOx3QvF+bk7u4wjWwzjWdc6VePkAlbZZjHKn0W9t0G8+i+SU1PwKRGJbiZnp4AoHKhQfdHOU
 Qv3jP/mbB++p2SLvSJ56Xj0OPtoZyKqGeUTterJ4g0iCVjoLH0HPW/qda3BChzsd0wX7QX4gpLx
 p5GNKqBN6ecDNS5p6UPsdKeHfxNyRj9fWQ/h6ex6rHFwn7HwFrkF3wV1D2jNdHNrSBwkqVoO5tK
 Iz0G04huUho7fd2AByU9unvC3du+1FWPXrLIt4gemXxodkZU0Xjd09YJev6UlLhSlbd7AnQTKba
 +z1sZI107egLTNsS+taRS0Mz3t406DGCdtiBzLdnZjGPVSCMPd8of7BtMfzbbpzvwf5W2PhVtW2
 wQ+irUFXRQ2Mifc8hlRPMLBZWnrTcw+MtmFBt3UtjvwdDUC/1tqwXIoAbJ39A0/u8fuDrpjOlNg
 X2aOUHGMPYhXZ/JaAHQ==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12a4a4 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=U_FWf4IRJOzsE_kR7ycA:9 a=crWF4MFLhNY0qMRaF8an:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-ORIG-GUID: _d5f9Kv2tIacJyQKcpoMKF-0OuSrixN6
X-Proofpoint-GUID: _d5f9Kv2tIacJyQKcpoMKF-0OuSrixN6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX3lw9NJZJc7Zw
 nWRCZL2eJByxMHRhFHc89C6Jc4FSTLjko7mhIqFQuuiIfdqYdHFKOsJ9ArTJw74HdZSSBgMe0kY
 gZXYTbu2VfgwfyX2td1Pn41CqXA3cfY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add topology mixer controls for the operation mode and the per-speaker
R0/T0 pairs, so userspace can run a calibration and restore its result.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/uapi/sound/snd_ar_tokens.h |  2 +
 sound/soc/qcom/qdsp6/topology.c    | 75 ++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/include/uapi/sound/snd_ar_tokens.h b/include/uapi/sound/snd_ar_tokens.h
index 7ab8e11ca5c2..db62dc7f9c8a 100644
--- a/include/uapi/sound/snd_ar_tokens.h
+++ b/include/uapi/sound/snd_ar_tokens.h
@@ -57,6 +57,8 @@ enum ar_event_types {
  */
 #define SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX	256
 #define SND_SOC_AR_TPLG_VOL_CTL			257
+#define SND_SOC_AR_TPLG_SP_OP_MODE_CTL		258
+#define SND_SOC_AR_TPLG_SP_R0T0_CTL		259
 
 /*
  * %AR_TKN_U32_SUB_GRAPH_INSTANCE_ID:		Sub Graph Instance Id
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index 5dd7f2c51d5c..f9a3e9cf4119 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1465,6 +1465,68 @@ static int audioreach_put_vol_ctrl_audio_mixer(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+static int audioreach_get_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	ucontrol->value.enumerated.item[0] = audioreach_get_sp_operation_mode();
+
+	return 0;
+}
+
+/*
+ * "Speaker Protection Operation Mode" is read-only status. Enter
+ * Calibration via the "Speaker Protection Calibrate" trigger instead,
+ * so a stale alsactl state file cannot flip the DSP into Calibration
+ * and nothing can leave the system stuck there.
+ */
+static int audioreach_put_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	return -EACCES;
+}
+
+/* One R0/T0 pair per speaker, written as a whole set */
+#define AR_SP_R0T0_CTL_COUNT	(MAX_SP_VI_SPEAKERS * 2)
+
+static int audioreach_info_sp_r0t0(struct snd_kcontrol *kcontrol,
+				   struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = AR_SP_R0T0_CTL_COUNT;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_r0t0(ucontrol->value.integer.value,
+				  AR_SP_R0T0_CTL_COUNT);
+
+	return 0;
+}
+
+static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *scomp = snd_kcontrol_chip(kcontrol);
+	long cur[AR_SP_R0T0_CTL_COUNT];
+	int ret;
+
+	audioreach_get_sp_vi_r0t0(cur, AR_SP_R0T0_CTL_COUNT);
+	if (!memcmp(cur, ucontrol->value.integer.value, sizeof(cur)))
+		return 0;
+
+	ret = audioreach_set_sp_vi_r0t0(scomp->dev, ucontrol->value.integer.value,
+					AR_SP_R0T0_CTL_COUNT);
+	if (ret < 0)
+		return ret;
+
+	return 1;
+}
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
@@ -1505,6 +1567,7 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 {
 	struct snd_ar_control *scontrol;
 	struct soc_mixer_control *sm;
+	struct soc_enum *se;
 	struct snd_soc_dobj *dobj;
 	int ret = 0;
 
@@ -1524,6 +1587,14 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		break;
+	case SND_SOC_AR_TPLG_SP_R0T0_CTL:
+		sm = (struct soc_mixer_control *)kc->private_value;
+		dobj = &sm->dobj;
+		break;
+	case SND_SOC_AR_TPLG_SP_OP_MODE_CTL:
+		se = (struct soc_enum *)kc->private_value;
+		dobj = &se->dobj;
+		break;
 	default:
 		dev_warn(scomp->dev, "control type not supported %d:%d:%d\n",
 			 hdr->ops.get, hdr->ops.put, hdr->ops.info);
@@ -1550,6 +1621,10 @@ static const struct snd_soc_tplg_kcontrol_ops audioreach_io_ops[] = {
 		audioreach_put_audio_mixer, snd_soc_info_volsw},
 	{SND_SOC_AR_TPLG_VOL_CTL, audioreach_get_vol_ctrl_audio_mixer,
 		audioreach_put_vol_ctrl_audio_mixer, snd_soc_info_volsw},
+	{SND_SOC_AR_TPLG_SP_OP_MODE_CTL, audioreach_get_sp_op_mode,
+		audioreach_put_sp_op_mode, snd_soc_info_enum_double},
+	{SND_SOC_AR_TPLG_SP_R0T0_CTL, audioreach_get_sp_r0t0,
+		audioreach_put_sp_r0t0, audioreach_info_sp_r0t0},
 };
 
 static const struct snd_soc_tplg_ops audioreach_tplg_ops = {
-- 
2.53.0

