Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074289;
	b=wCbwTJ7VXrUxK1x2sARGWWZacgcUUcMBIse6MKJVf8e1zG6owDqpJsb5Zocs8OS96WCi
	 4sxH90Cz1iQlBV4QtxhjYNSKmJts1eN5n9Ld2V7q2exORhOq3VTvtC2KA0wVJJ+LLO4N3
	 HvKyT2S41NlTgRgowDyLwQJGboewzVa0D/7LqhkYrWZljWif2cPqTI44AvRZPOfWbwxiJ
	 YeMzEiaRR+gkgymfWOPmSBFDML5lZJcDvSFdMoD+UAf7T0BGpnAQ3t9szzFDsfDU1uU+e
	 uNiGunlX12Ugri8UL4tuMD/AeJozIDx/PoK90wkiD3lI+nHxUZ0FNlAs5kM81vl6FAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+HjMQH9uVzxiOphgUEHYzhZi5ZbXsIBga80+EwiBPX8=;
	b=VH60FhnizG+SmxxWkbAguZrVhkAQI2mG7jPvut5Xd8Zk+bs6Hp6aqVc/N5yTk5k1c9e5
	 luvCY5IHB80uyuajipRudBrVQmWZZvUkak47ISEwsuqPUKLV38cbNlOTgIJmw7A6z6IGg
	 xPCKRIPglu6cl9/qahPqsFmdjBjZ2TgB9+tAJhqJmfMF013IGmiE/DHdbGWZu7ilE19Gv
	 oClRHOi43dAkgWYra+ixBHn/3nSth5SxTBW6vMGBxK3/WTQOx/1OP+BFAb4zzkkIdipoy
	 +8AMJIBPdRCv6ann84AMllgeT1zMPeqb4SEXlCi/wbrAPgHLbY22JQKUki2Ko0uuA7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMOHC3KE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4ayvJs3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B334B606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B334B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMOHC3KE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4ayvJs3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDtc2032742
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:31:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+HjMQH9uVzxiOphgUEHYzhZi5ZbXsIBga80+EwiBPX8=; b=AMOHC3KEAPs+9Th2
	4uFWTr4BHsp0z0gVcnwMOx3JEv+Llg67afN7nNX5YaIMjrpOPJvQfr1Aey9pXGX+
	cH40uVe3U5PyRjsQV5SDcCCxB4KXcQDfgfbXj/Ck/cujeAy3VYTCEkPAbjdEU512
	QT/0uE2W0B+FjZLVTyVvW1p352vqkyfckfWARQh4OUbdcSb2kTKcTKshDh79DQwx
	iWHUe/7hlBURyEzKPa7VrJ5lzuZJEuw8WFk0kf9AEjIvFMeAi/R3bDNp9Mufn9a/
	Ow0/EtrqWTJW86UjkiAfbZB9N5Lor43GOABoOFYeJq+fraaQThV+FtCmRs+ie6JU
	WcM1YA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0jba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:31:27 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386b8624cf7so5175204eec.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074287; x=1796679087; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HjMQH9uVzxiOphgUEHYzhZi5ZbXsIBga80+EwiBPX8=;
        b=X4ayvJs3Yjq4IIHNuz2lt775h/rG2BU9aHlAj1W2a8zbHk6izM03X9XKesZhIHxlF9
         19hjDomg9Yrw+ReGw+icB+IhtM4M38zmQfSOAtLVyAgJg7KyWFOo8OfGybkMcddgqJ3L
         ThUOXZt+5erI7OSIsO04LuyVLbjRhtM5pitgn+zhyeO/wUToRsJBn5kNiS8SXst6CERQ
         5eyWOlF3TcrZ4fE28LPxMGfpYpBwcYVmDCfNnIOf7jvhFBdlhB+QsUdgIXbR4rKSyBxQ
         9BlhPOEOtOVGgkF+kuslMfXcEojYp+QQlm2Y2KmnRp+fTDDxNi7hp5v2e8n/oK71ndTu
         mr/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074287; x=1796679087;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+HjMQH9uVzxiOphgUEHYzhZi5ZbXsIBga80+EwiBPX8=;
        b=EUiq5YWhkOdtVL0rw91EIcRBkeI8O2kh3uIvwkzERXzKa8DkJe7u8tsB+niV365CEG
         tpZDbT7FW0bWqabUiL0uCabqVY7YhIvB6+8kYEtBKf2NMldbm/0XwZMJnrbUUjGNOR59
         uhL6tr50rWCV1LNnlr8odz1IGjsTLgxcfDATGCXBq+RsSSVYE0T+9Hdx5WdZRNrRseCl
         in+1zy4cLPVqZyrv1jE7XYQSxxCpLT4gyXHPYQOUV7gxNu1J+0tbEj5F/SW5mQPEDer0
         eGxXT24kfK3BQq9oH4UEzi4aox632n3JFwg9DrRiOgWmmV3G4TOpKcbSWN4B6fJXPu1j
         BJFQ==
X-Forwarded-Encrypted: i=1; AL+hErF52DsugkewgeurBfEJ7vQny3SDiGzmJ1LqUD8gQN7sh3eFcdxOdtkL/qvZwVNKe5O4yCdn+uIu69gY@vger.kernel.org
X-Gm-Message-State: APuU4Z8hHdYfdmVD2u9YNmQuaL5hQ+g4lXIUmeHZb7PGXOBHXHkrLy3v
	baPOExNJolTPMi/JlqvB9+EdrlO4DBvInHi94DFUaoPywd/eNoM1vdNv5k0sXIl6gdCPCQuahln
	T2pBPwggSCd9O/l57/Ag7JdU67h+VZhnBKJKy7F2EskGA5wTB9M+HU5tiJapzq+AW
X-Gm-Gg: AZFdTZfjxLQ5XIKUWcp8BJlulEPt6sA2jDR0HzL9d1uK2vAAytK3C4Np+n+1uw3PbKa
	5GXDUorcPo2nzlcrYm1IMDq5HO57dpoj51ug3rwIsWSSdLoNRDlHnuagOSc0/B7qXYGXuni0jFy
	GdmOxm2XdozxJUrSs6DlzlQ3nDQv3g0fngAEcnrvAQMlKK6d11RQFzOOhVjoKcyiT+7bsrtxBo7
	Bd1iUrez2kJ+OoaAsD1GW135gn1t1UQAvWS1P408mLaAC7Wj0e+LPUg+j9qsQjBB/oG8xHM3bpm
	rTW/3oqeXfGNiZ3TsVZDvM0ci5NQ/XrHZ/d0MI2qprhgE1RnIzy0wIuvv2syioaWZA5FhJD5TRY
	EYAxbiQXCfw3K9JyASIOXxGtDWXS6niQJK4tFwtthWojKSDoumbTSPD/JDHNoqVbIB+TboVenUh
	f9Mi5t6Ac+
X-Received: by 2002:a05:693c:87d2:10b0:386:effe:512 with SMTP id 5a478bee46e88-386effe0580mr11093787eec.32.1796074287265;
        Mon, 30 Nov 2026 13:31:27 -0800 (PST)
X-Received: by 2002:a05:693c:87d2:10b0:386:effe:512 with SMTP id 5a478bee46e88-386effe0580mr11093762eec.32.1796074286722;
        Mon, 30 Nov 2026 13:31:26 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:26 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:37 +0530
Subject: [PATCH v4 4/5] ASoC: qcom: sc8280xp: Add shikra-cqs-evk compatible
 support
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-shikra-machine-v4-4-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=1890;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=QFil+xfDG7tXow7Ns/4Fv/Lt1yFl+NnW0vp+k/uN1To=;
 b=R8dkB/TRFiUu5MfTpfroHGkAZ5XL3BAM7VYhgtQP1DOSo+KZ1JhoyYignGz+fg3J0pD6R7qsb
 4wDLks2DrGjCv7gNLgpXyzvQKqxTUSBMDom9nLnGR+KLrdKWMLQ4qPZ
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0deb2f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=wXg-2A6JSwDC41Kdh40A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: TMQBO1ZFPUPw6AtFMg_I0CPDoC8vH5Rs
X-Proofpoint-GUID: TMQBO1ZFPUPw6AtFMg_I0CPDoC8vH5Rs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX9UP8vnVW8SNx
 RuO8L/QkBQrAInzN+X2KGf/WpoKeVk0vMOKXQJee6ur+KLK72VO0H3DMosKAFKdsGWFbq96DJhN
 HijQcyggbtZGwhaNnEez1bNJCrVLs8M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX4FojKV1A2seZ
 1CWiTDDcRafz4jq5aMadpfrMKYQ+Ums+/fpDbnUMyuHJrtygxA4tqh/3GJa4nHh5VnelsJogiKn
 9w8oge2ChqWSiG4uC2LNREYAK02Mf7N2975YTRQvLkvh1vTAWuWWH1+gSsU8zCTtz/GT0Aw9Cy4
 e7e3EJm4cevbYb77C5jpmR6DhX7JoklacoHdZZMcF2oxO4qiHOyk55XapWvFLksaAlGgEi1dayM
 eUhbtPGKdU+3p0NV7J6lEUU31IkPH+nVCKRjpERnogIW10EXZhQ8FvOiVLJyuoFFHIc5ZO9qaM1
 u/YiHddlJ0iBhpA/l0manmd5BFzJqFVxzTTwxgCmToTZ8xy8/ENFkokN+03UoRQo658VBVncQXr
 e3z647zdHzaArCqV+AWiHOI1we9VNRFS/p+sAiVa1+JSywH92h+gquw8bDNlqd1970Fb1+85cKC
 2Nff6cLF2Kzs8qe2Ryw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Add machine driver support for the Qualcomm Shikra CQS EVK board. The
Shikra CQS platform uses an I2S-based audio path with WSA885x
amplifiers and PM4125/Rouleur codec components with modem-DSP based
audio processing.

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 4beab1b0e6e8..43e6c3e882aa 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -748,6 +748,19 @@ static const struct qcom_snd_soc_common shikra_cqm_priv_data = {
 	),
 };
 
+static const struct qcom_snd_soc_common shikra_cqs_priv_data = {
+	.driver_name = "shikra",
+	.dapm_widgets = sc8280xp_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(sc8280xp_dapm_widgets),
+	.wcd_jack = true,
+	SC8280XP_DAI_DATA({
+			.id = AIF_TDM_RX_2,
+			.codec_sysclk_set = true,
+			.mi2s_bclk_enable = true,
+		}
+	),
+};
+
 static const struct qcom_snd_soc_common sm8450_priv_data = {
 	.driver_name = "sm8450",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -818,6 +831,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,qcs9100-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,sc8280xp-sndcard", .data = &sc8280xp_priv_data },
 	{ .compatible = "qcom,shikra-cqm-sndcard", .data = &shikra_cqm_priv_data },
+	{ .compatible = "qcom,shikra-cqs-sndcard", .data = &shikra_cqs_priv_data },
 	{ .compatible = "qcom,sm8450-sndcard", .data = &sm8450_priv_data },
 	{ .compatible = "qcom,sm8475-sndcard", .data = &sm8475_priv_data },
 	{ .compatible = "qcom,sm8550-sndcard", .data = &sm8550_priv_data },

-- 
2.34.1

