Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408248;
	b=Va9nB2o7uLzsjSrAq/I63r2gHBIOillOaqC3bz1nr/gsfYDkl81t6W1kNla5cd0sWZC2
	 gizSRd+QEHIe9bdpF/1gCvMO/PXgME4ZtK31MxNQX1kSdCA1LlMAFQ8do/cFi2YI5Oo0y
	 aJ5SiNAPSOAQSHfU1Qr/rUSBl/MBQdsz2xcsvoFCnKFaVgni3mizF5MkQL3xcXlqAZS3R
	 Z+J9poc3WwXNXRrU4T3S+deVxaGsFQEMn/OJJ38g1KOFqSL+H+zfxeuQEYojLKqfsUd2t
	 7d9n18aUJeL8uIB8j2WCdYi4FaJ+n6awvpfStvqL0K2J44lsKrvymcbZZ53721yY45w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408248;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6fDpFQWLZybYvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=;
	b=uivcHgF/usqPIf/BsXfwqD4gOkQN8v7Rou7nNhJ2TjlYW7ZXQ20++Gc2IKsweGs/ims4
	 KxGsltjRuVNBAHagmFc879wzcTs7Y0fYGcTHPIZmOIWv6xBZOpNELtsD4gcERRToCC4qn
	 12XqT39EPWkZt5R7hWd0RHZZhpXues3rjZLb1Ciw3E7sEraNwfnwRGj4JsZ/Ugodpsh/4
	 G7uJOYCbOlYIeDsWbVDpnnqgfWrnpsf2N4SCew6NFFlixt62nUmvFYzeyf+jGYzDm2gTe
	 F+Bw2H110fw4et+mUUDkAO79Sza7EKbcFHWlzCDnC/w9McBZ+3Uux6HC021U8zkD9Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGed2UBH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJj36njf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C179260A381A
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C179260A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGed2UBH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJj36njf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7lQfw2956716
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6fDpFQWLZyb
	Yvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=; b=DGed2UBHkZt/OOoJLS+vyJrvHO8
	p8IrmtnG9bhbc/xkaUpcXkQz/1EvWQPSHW+O4OMQ+WV76pEzTpvI/RKSQeyIFho5
	L0hMu5AI8VcjPFzf3MUhdJUC6pvM7lOYkr7LJzJPSFKDZXoBMeCDFAtCkLFfvlOz
	WtXm3HKXHdGiT78LHM6pZVNV9z0mZ2iSfEXDuTYRcmJjyouUzE/Vm6nYSQL1jvAm
	XPZS1imUGAtkhk+txBPJpLrXLB/5/jWd3WGvmYskUiUjWu3729OX+wPRcnWMY1kz
	3YXwKY1VMbZ3xwsrcAWEmtoE6ISdmpqj+FhmA8ArL2gJQAHJHlaskwebrgw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bv9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:04:06 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-990c957f129so1541925241.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:04:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408246; x=1798013046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fDpFQWLZybYvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=;
        b=PJj36njfbjXR4ZrJVjoKb9Zm6Wjj3n+r5J48JZowCKGBZ073FaRlkuXiRSroorFP6U
         dQstb93/tycWFH6cH7se4ZE6oxKLZ4ivIaXJQ+ENVWs+7jLqarMXpawmBHC5sbtyLaYE
         fSVKhOrIqc4SO/t2iaGW4WrL1yt7hOx02uhhHaMU9AiB4wXN0xX1purdmzijxM4iiUiD
         Nsv8r+uEKT0gye9L1B2wKGYyt77Zhf57DRThJOk/NRhTzexHTUDnKE9uhBqbMsjxx2YB
         jrcWX/9DmasVsR/o6cdXlpbox9/zcZsrfcUZUq9ziCOOVaFGqPuTvUim2fhDn2yHNd8u
         dl7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408246; x=1798013046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fDpFQWLZybYvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=;
        b=mbFVX+cTAW3+qT+I7t2TmeikYPhRVa1ccTFnBK+0GRkKJYEJY5dXbkzoq68FIzdEdj
         TCYB1GJjJ0HRgKdAw78A5b5U0Ib73qHSwz7CJt6gwbDJDQwKzQW9qUaLWaEDBwOA/hee
         OzEzxNtQPijgsI0OJvrO1vZlMGeWbHMqNbU04Y07KLjJzlgBeAC2qwZBfuhUk4DduQKU
         YzXYY18GaTzRqEyukMXZYl+vvLQ54nZr/u0qAj1XyEUSLCg8lbv33e00dM+sMnqU421G
         VbJ6D8CyQeQaNAwOW7KmQaK8Z2LXR6LEJry+64Kyn9Y8kKmwJeC48WWOanLCUFXVhaLr
         7dLQ==
X-Forwarded-Encrypted: i=1; AL+hErHrehTre8Fr5uzbNt+nr8qlYm1SnPiG7QLsfnxNT5tVlwEhfj8M6h7hDJhr+6mEZzIA15g+FShIqOzr@vger.kernel.org
X-Gm-Message-State: AB4q+uE9Muc1fbP76KexMPpObrvkjpqMvNy07mpV0rhUdVOhGLzNx1ZX
	v2yNKAOlFqw1jdtA2dgsd8ibKgKWvZFCC1PZKHmqwGGayjTOGX8by2CpqaAPVhel//flqXGRSBe
	mGnA0w4d+NBAtOaS4/8Kx3gR81ImjhF+F9f36J16fhKayMycOzuBWwbATljFMOzZN
X-Gm-Gg: AZFdTZfQjcY/ynRFi/YWeCpkYsxMfvkKS72yy6vah6ohgLv2vdGF++ZRkDe5QaYZEEm
	m5HqnWmpHhIi+hbByft81PzlXECJGCDZj9FtKZS6DVTLkAIxzBMbrv/EG9WjiK7CAKPynfGT96j
	aRwwWkYUEohPu58dzph69XtI1SfMjlPppcEKWTcgXN8QB/b/v2uiyQdQ26yojb+h0HCNvBE5537
	Km/2p/tUB+/Uu6wLQQUWR2dT2V6ZTGjFpGjA8xqzrFQmSmm3dePC+rKGIkDCCwBIV7dK0F3UvYE
	4gGQcTBAI2xNHa8FELfx7oBljiNYDL7wuKiID54iHQNs0pVdzhB4Y6xqI+2PjYvLTzxYL32/kuB
	nCndrv7kZDKOFSYRPqE/zDdP2Il/x81BiyAqXWGaGWX9xyZq3tKjpGioYVBB0x9DIOK7ho8zNCi
	Y=
X-Received: by 2002:a05:6102:441f:b0:7cb:cfcf:3d01 with SMTP id ada2fe7eead31-7dbd2486cc8mr322894137.33.1797408246074;
        Wed, 16 Dec 2026 00:04:06 -0800 (PST)
X-Received: by 2002:a05:6102:441f:b0:7cb:cfcf:3d01 with SMTP id ada2fe7eead31-7dbd2486cc8mr322872137.33.1797408245555;
        Wed, 16 Dec 2026 00:04:05 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:04 -0800 (PST)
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
Subject: [PATCH v6 15/25] ASoC: qcom: audioreach: send cached R0/T0 to the VI module in normal mode
Date: Wed, 16 Dec 2026 08:03:13 +0000
Message-ID: <20261216080323.19893-16-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245f6 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=DQPIJUV9FfOCZasrw2UA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: VAxLF-l7d1ZUUc-PGZ4fEuCABTQK1qNP
X-Proofpoint-GUID: VAxLF-l7d1ZUUc-PGZ4fEuCABTQK1qNP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX9w43226GL5k4
 3lOmsKOqQUDxTQoRU9SuQ+gukkSXe01YATShjuSr9VHv9i3MqMXhy0wZMhyn/E3SvMb08hBR+yr
 L2Xkojbf3uGosk31GVI+mkJ49XvXYr4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX+AdDDv4DYFDu
 vcwrpACrHHdQvf3KY4NJVG49hiB2O6SCptRZGFpdZ9+cjUYt6BKMfFVCYDVS6Gx1/fn+WmiQl/S
 t8lSmJmVhWTrhDC+npCzSNh1/iGOj811OowKicLiWi+3I4AQTI/HAdihF4Ly4l4HhC7gwqrt/KX
 x+NSXikGx6uHz8ONO4ly3Ge6z3MGCkbrk1ghNWC6lzxT4yNQuBHkI07RTEpuiL2UMQB3yJvfuQJ
 B1Lc9RfEkW4N8UAvUQcDN+SK7gKq8LD4bWt+YWZKaiqDqlTBswbrc4nxZo0RHFjIHEWEj5WFDGA
 dsthyxV4pATZGqguRXiBLkiqv3yUcflteRBestanRRQyT45NaTWVAcMKO6y+FDolAA03mFT+Uga
 pSL/ZlImd6mip6P7OiX7t543F/e8TpT/a0w2jA19xnyVA+4zoOIqCUBo2WsX2aqo/IAtBrD/z+n
 sEgEYByHWg2wls5mxgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

In normal mode the VI module needs each speaker's calibrated resistance
and temperature, otherwise thermal protection has no reference.

Send the stored values with PARAM_ID_SP_TH_VI_R0T0_CFG in normal mode
and store the result of each successful calibration. Values written
from userspace are range checked, and a graph whose speaker count does
not match the stored set is refused instead of being partly configured.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 176 ++++++++++++++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  21 ++++
 2 files changed, 197 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 42efa9a229e9..bce31501cb4b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -37,6 +37,15 @@ struct sp_vi_r0_result {
 static struct sp_vi_r0_result sp_vi_r0;
 static DEFINE_MUTEX(sp_vi_r0_lock);
 
+struct sp_vi_r0t0_cfg {
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	s16 t0_cali_q6[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
+static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -287,6 +296,15 @@ struct apm_module_sp_vi_channel_map_cfg {
 				sizeof(struct apm_module_sp_vi_channel_map_cfg) + \
 				(ch) * sizeof(uint32_t), 8)
 
+struct apm_module_sp_th_vi_r0t0_cfg {
+	struct apm_module_param_data param_data;
+	struct param_id_sp_th_vi_r0t0_cfg cfg;
+} __packed;
+
+#define APM_SP_TH_VI_R0T0_CFG_PSIZE(ch) ALIGN( \
+				sizeof(struct apm_module_sp_th_vi_r0t0_cfg) + \
+				(ch) * sizeof(struct vi_r0t0_cfg), 8)
+
 static void *__audioreach_alloc_pkt(int payload_size, uint32_t opcode, uint32_t token,
 				    uint32_t src_port, uint32_t dest_port, bool has_cmd_hdr)
 {
@@ -1607,6 +1625,86 @@ static int sp_vi_q24_to_int_frac(s32 val, int *frac)
 	return val >> 24;
 }
 
+#define SP_VI_R0_MIN_Q24	(1 << 22)		/* 0.25 ohm */
+#define SP_VI_R0_MAX_Q24	(64 << 24)		/* 64 ohms */
+
+#define SP_VI_T0_MIN_Q6		(-30 * 64)
+#define SP_VI_T0_MAX_Q6		(80 * 64)
+
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	memset(vals, 0, count * sizeof(*vals));
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+	for (i = 0; i < sp_vi_r0t0_cfg.num_ch && 2 * i + 1 < count; i++) {
+		vals[2 * i] = sp_vi_r0t0_cfg.r0_cali_q24[i];
+		vals[2 * i + 1] = sp_vi_r0t0_cfg.t0_cali_q6[i];
+	}
+}
+
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
+{
+	struct sp_vi_r0t0_cfg new = {};
+	unsigned int i, num_ch;
+
+	/* One R0 and one T0 per channel, so an odd count cannot be complete. */
+	if (!count || count % 2)
+		return -EINVAL;
+
+	num_ch = min(count / 2, (unsigned int)MAX_SP_VI_SPEAKERS);
+
+	/* A trailing all-zero pair is padding, as zero is not a plausible R0 */
+	while (num_ch && !vals[2 * (num_ch - 1)] && !vals[2 * (num_ch - 1) + 1])
+		num_ch--;
+
+	if (!num_ch) {
+		dev_err(dev, "SP R0T0 has no channels set\n");
+		return -EINVAL;
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		long r0 = vals[2 * i];
+		long t0 = vals[2 * i + 1];
+		int r0_int, r0_frac;
+
+		if (r0 < SP_VI_R0_MIN_Q24 || r0 > SP_VI_R0_MAX_Q24) {
+			r0_int = sp_vi_q24_to_int_frac(r0, &r0_frac);
+			dev_err(dev, "Channel %u R0 %d.%03d ohms (Q24 %ld) out of range\n",
+				i, r0_int, r0_frac, r0);
+			return -ERANGE;
+		}
+
+		if (t0 < SP_VI_T0_MIN_Q6 || t0 > SP_VI_T0_MAX_Q6) {
+			dev_err(dev, "Channel %u T0 %ld.%03ld degC (Q6 %ld) out of range\n",
+				i, t0 / 64, abs((t0 % 64) * 1000 / 64), t0);
+			return -ERANGE;
+		}
+
+		new.r0_cali_q24[i] = r0;
+		new.t0_cali_q6[i] = t0;
+	}
+	new.num_ch = num_ch;
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+
+	sp_vi_r0t0_cfg = new;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		r0_int = sp_vi_q24_to_int_frac(new.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "SP channel %u: R0 %d.%03d ohms (Q24 %d), T0 %d.%03d degC (Q6 %d)\n",
+			 i, r0_int, r0_frac, new.r0_cali_q24[i],
+			 new.t0_cali_q6[i] / 64,
+			 abs((new.t0_cali_q6[i] % 64) * 1000 / 64),
+			 new.t0_cali_q6[i]);
+	}
+
+	return num_ch;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
@@ -1675,6 +1773,14 @@ void audioreach_vi_calibration_event(struct device *dev,
 				 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 		}
 
+		/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+		if (success) {
+			guard(mutex)(&sp_vi_r0t0_cfg_lock);
+			sp_vi_r0t0_cfg.num_ch = num_ch;
+			for (i = 0; i < num_ch; i++)
+				sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+		}
+
 		dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 		finish = true;
 	}
@@ -1835,6 +1941,76 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	if (rc)
 		goto unwind_cal;
 
+	if (mode == PARAM_ID_SP_VI_OP_MODE_NORMAL) {
+		struct apm_module_sp_th_vi_r0t0_cfg *r0t0_cfg;
+		struct sp_vi_r0t0_cfg snapshot;
+		int r0t0_sz;
+
+		/*
+		 * Snapshot under the lock so the SET_CFG build + q6apm_send_cmd_sync()
+		 * below run without it held. The response arrives on the single-
+		 * threaded qcom_apr_rx workqueue, and the VI event handler running
+		 * on that same wq takes sp_vi_r0t0_cfg_lock -- holding it across
+		 * the send would deadlock.
+		 */
+		scoped_guard(mutex, &sp_vi_r0t0_cfg_lock)
+			snapshot = sp_vi_r0t0_cfg;
+
+		if (!snapshot.num_ch)
+			return 0;
+
+		if (snapshot.num_ch != num_speakers) {
+			dev_err(graph->dev,
+				"SP R0T0 is for %u speakers, graph has %u\n",
+				snapshot.num_ch, num_speakers);
+			return -EINVAL;
+		}
+
+		r0t0_sz = APM_SP_TH_VI_R0T0_CFG_PSIZE(snapshot.num_ch);
+		pkt = audioreach_alloc_apm_cmd_pkt(r0t0_sz, APM_CMD_SET_CFG, 0);
+		if (IS_ERR(pkt))
+			return PTR_ERR(pkt);
+
+		p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
+
+		r0t0_cfg = p;
+		param_data = &r0t0_cfg->param_data;
+		param_data->module_instance_id = module->instance_id;
+		param_data->error_code = 0;
+		param_data->param_id = PARAM_ID_SP_TH_VI_R0T0_CFG;
+		param_data->param_size = r0t0_sz - APM_MODULE_PARAM_DATA_SIZE;
+
+		r0t0_cfg->cfg.num_ch = snapshot.num_ch;
+		for (i = 0; i < snapshot.num_ch; i++) {
+			r0t0_cfg->cfg.r0t0_cfg[i].r0_cali_q24 = snapshot.r0_cali_q24[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].t0_cali_q6 = snapshot.t0_cali_q6[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].reserved = 0;
+		}
+
+		rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+
+		kfree(pkt);
+
+		if (rc) {
+			dev_err(graph->dev, "SP activation failed: %d\n", rc);
+			return rc;
+		}
+
+		/* Protection is now active on the DSP */
+		dev_info(graph->dev, "SP active in Normal mode (%u channels)\n",
+			 snapshot.num_ch);
+		for (i = 0; i < snapshot.num_ch; i++) {
+			int r0_int, r0_frac;
+
+			r0_int = sp_vi_q24_to_int_frac(snapshot.r0_cali_q24[i], &r0_frac);
+			dev_info(graph->dev,
+				 "  SP ch%u: R0 %d.%03d ohms, T0 %d.%03d degC\n",
+				 i, r0_int, r0_frac,
+				 snapshot.t0_cali_q6[i] / 64,
+				 abs((snapshot.t0_cali_q6[i] % 64) * 1000 / 64));
+		}
+	}
+
 	return rc;
 
 unwind_cal:
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 9774c6edd421..3204244e8eb3 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -723,6 +723,25 @@ struct param_id_sp_vi_channel_map_cfg {
 	uint32_t channel_mapping[];
 } __packed;
 
+#define PARAM_ID_SP_TH_VI_R0T0_CFG		0x080011f5
+
+/**
+ * struct vi_r0t0_cfg - Per-speaker calibrated R0/T0
+ * @r0_cali_q24: Calibrated DC resistance in ohms, Q24.
+ * @t0_cali_q6: Calibrated temperature in degrees C, Q6.
+ * @reserved: Padding, must be zero.
+ */
+struct vi_r0t0_cfg {
+	int32_t r0_cali_q24;
+	int16_t t0_cali_q6;
+	int16_t reserved;
+} __packed;
+
+struct param_id_sp_th_vi_r0t0_cfg {
+	uint32_t num_ch;
+	struct vi_r0t0_cfg r0t0_cfg[];
+} __packed;
+
 /* VI per-speaker calibration event, raised every frame in calibration mode */
 #define EVENT_ID_VI_PER_SPKR_CALIBRATION	0x08001511
 
@@ -1117,6 +1136,8 @@ int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      uint32_t param_id, uint32_t param_val);
 u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
-- 
2.53.0

